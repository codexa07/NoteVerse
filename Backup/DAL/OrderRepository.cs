using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using NoteVerse.Models;
using NoteVerse.Services;

namespace NoteVerse.DAL
{
    public class SellerEarningsSummary
    {
        public decimal TotalEarnings { get; set; }
        public int TotalSalesCount { get; set; }
        public decimal ThisMonthEarnings { get; set; }
        public decimal PendingPayouts { get; set; }
    }

    public class AdminFinancialSummary
    {
        public decimal TotalRevenue { get; set; }
        public decimal PlatformEarnings { get; set; }
        public decimal SellerPayouts { get; set; }
        public int TotalOrdersCount { get; set; }
    }

    public class OrderRepository
    {
        private readonly StandardCommissionCalculator _commissionCalculator = new StandardCommissionCalculator();

        public bool CreateOrder(int buyerId, int noteId, decimal amount, string paymentMethod, out string orderNumber)
        {
            orderNumber = "NV-" + DateTime.Now.ToString("yyyyMMdd") + "-" + Guid.NewGuid().ToString("N").Substring(0, 5).ToUpper();
            CommissionResult comm = _commissionCalculator.Calculate(amount);

            string insertQuery = @"
                INSERT INTO Purchases (OrderNumber, BuyerID, NoteID, Amount, CommissionAmount, SellerEarning, PaymentMethod, PaymentStatus, PurchasedAt)
                VALUES (@OrderNumber, @BuyerID, @NoteID, @Amount, @CommissionAmount, @SellerEarning, @PaymentMethod, 'Completed', GETDATE());

                UPDATE Notes 
                SET TotalSales = TotalSales + 1 
                WHERE NoteID = @NoteID;";

            using (SqlConnection conn = DbConnection.GetConnection())
            {
                conn.Open();
                using (SqlTransaction trans = conn.BeginTransaction())
                {
                    try
                    {
                        using (SqlCommand cmd = new SqlCommand(insertQuery, conn, trans))
                        {
                            cmd.Parameters.AddWithValue("@OrderNumber", orderNumber);
                            cmd.Parameters.AddWithValue("@BuyerID", buyerId);
                            cmd.Parameters.AddWithValue("@NoteID", noteId);
                            cmd.Parameters.AddWithValue("@Amount", amount);
                            cmd.Parameters.AddWithValue("@CommissionAmount", comm.AdminCommission);
                            cmd.Parameters.AddWithValue("@SellerEarning", comm.SellerEarning);
                            cmd.Parameters.AddWithValue("@PaymentMethod", (object)paymentMethod ?? "UPI");

                            cmd.ExecuteNonQuery();
                        }
                        trans.Commit();
                        return true;
                    }
                    catch
                    {
                        trans.Rollback();
                        throw;
                    }
                }
            }
        }

        public bool UserHasPurchased(int buyerId, int noteId)
        {
            string query = "SELECT COUNT(*) FROM Purchases WHERE BuyerID = @BuyerID AND NoteID = @NoteID;";
            using (SqlConnection conn = DbConnection.GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@BuyerID", buyerId);
                    cmd.Parameters.AddWithValue("@NoteID", noteId);
                    conn.Open();
                    return Convert.ToInt32(cmd.ExecuteScalar()) > 0;
                }
            }
        }

        public List<Order> GetPurchasesByBuyer(int buyerId)
        {
            List<Order> list = new List<Order>();
            string query = @"
                SELECT p.*, n.Title as NoteTitle, u.FullName as BuyerName
                FROM Purchases p
                INNER JOIN Notes n ON p.NoteID = n.NoteID
                INNER JOIN Users u ON p.BuyerID = u.UserID
                WHERE p.BuyerID = @BuyerID
                ORDER BY p.PurchasedAt DESC;";

            using (SqlConnection conn = DbConnection.GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@BuyerID", buyerId);
                    conn.Open();
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            list.Add(MapOrder(reader));
                        }
                    }
                }
            }
            return list;
        }

        public List<Order> GetSellerRecentSales(int sellerId)
        {
            List<Order> list = new List<Order>();
            string query = @"
                SELECT p.*, n.Title as NoteTitle, u.FullName as BuyerName
                FROM Purchases p
                INNER JOIN Notes n ON p.NoteID = n.NoteID
                INNER JOIN Users u ON p.BuyerID = u.UserID
                WHERE n.SellerID = @SellerID
                ORDER BY p.PurchasedAt DESC;";

            using (SqlConnection conn = DbConnection.GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@SellerID", sellerId);
                    conn.Open();
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            list.Add(MapOrder(reader));
                        }
                    }
                }
            }
            return list;
        }

        public SellerEarningsSummary GetSellerEarningsSummary(int sellerId)
        {
            SellerEarningsSummary summary = new SellerEarningsSummary();
            string query = @"
                SELECT 
                    ISNULL(SUM(p.SellerEarning), 0) as TotalEarnings,
                    COUNT(p.OrderID) as TotalSalesCount,
                    ISNULL(SUM(CASE WHEN MONTH(p.PurchasedAt) = MONTH(GETDATE()) AND YEAR(p.PurchasedAt) = YEAR(GETDATE()) THEN p.SellerEarning ELSE 0 END), 0) as ThisMonthEarnings
                FROM Purchases p
                INNER JOIN Notes n ON p.NoteID = n.NoteID
                WHERE n.SellerID = @SellerID;";

            using (SqlConnection conn = DbConnection.GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@SellerID", sellerId);
                    conn.Open();
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            summary.TotalEarnings = Convert.ToDecimal(reader["TotalEarnings"]);
                            summary.TotalSalesCount = Convert.ToInt32(reader["TotalSalesCount"]);
                            summary.ThisMonthEarnings = Convert.ToDecimal(reader["ThisMonthEarnings"]);
                            summary.PendingPayouts = 0.00m;
                        }
                    }
                }
            }
            return summary;
        }

        public List<Order> GetAllOrdersAdmin(string statusFilter)
        {
            List<Order> list = new List<Order>();
            string query = @"
                SELECT p.*, n.Title as NoteTitle, u.FullName as BuyerName
                FROM Purchases p
                INNER JOIN Notes n ON p.NoteID = n.NoteID
                INNER JOIN Users u ON p.BuyerID = u.UserID ";

            if (!string.IsNullOrWhiteSpace(statusFilter) && !statusFilter.Equals("All", StringComparison.OrdinalIgnoreCase))
            {
                query += " WHERE p.PaymentStatus = @Status ";
            }
            query += " ORDER BY p.PurchasedAt DESC;";

            using (SqlConnection conn = DbConnection.GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    if (!string.IsNullOrWhiteSpace(statusFilter) && !statusFilter.Equals("All", StringComparison.OrdinalIgnoreCase))
                    {
                        cmd.Parameters.AddWithValue("@Status", statusFilter);
                    }

                    conn.Open();
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            list.Add(MapOrder(reader));
                        }
                    }
                }
            }
            return list;
        }

        public AdminFinancialSummary GetAdminFinancialSummary()
        {
            AdminFinancialSummary summary = new AdminFinancialSummary();
            string query = @"
                SELECT 
                    ISNULL(SUM(Amount), 0) as TotalRevenue,
                    ISNULL(SUM(CommissionAmount), 0) as PlatformEarnings,
                    ISNULL(SUM(SellerEarning), 0) as SellerPayouts,
                    COUNT(OrderID) as TotalOrdersCount
                FROM Purchases;";

            using (SqlConnection conn = DbConnection.GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    conn.Open();
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            summary.TotalRevenue = Convert.ToDecimal(reader["TotalRevenue"]);
                            summary.PlatformEarnings = Convert.ToDecimal(reader["PlatformEarnings"]);
                            summary.SellerPayouts = Convert.ToDecimal(reader["SellerPayouts"]);
                            summary.TotalOrdersCount = Convert.ToInt32(reader["TotalOrdersCount"]);
                        }
                    }
                }
            }
            return summary;
        }

        private Order MapOrder(SqlDataReader reader)
        {
            return new Order
            {
                OrderID = Convert.ToInt32(reader["OrderID"]),
                OrderNumber = reader["OrderNumber"].ToString(),
                BuyerID = Convert.ToInt32(reader["BuyerID"]),
                BuyerName = reader["BuyerName"] != DBNull.Value ? reader["BuyerName"].ToString() : "Student Buyer",
                NoteID = Convert.ToInt32(reader["NoteID"]),
                NoteTitle = reader["NoteTitle"] != DBNull.Value ? reader["NoteTitle"].ToString() : "Study Note",
                Amount = Convert.ToDecimal(reader["Amount"]),
                CommissionAmount = Convert.ToDecimal(reader["CommissionAmount"]),
                SellerEarning = Convert.ToDecimal(reader["SellerEarning"]),
                PaymentMethod = reader["PaymentMethod"].ToString(),
                PaymentStatus = reader["PaymentStatus"].ToString(),
                PurchasedAt = Convert.ToDateTime(reader["PurchasedAt"])
            };
        }
    }
}
