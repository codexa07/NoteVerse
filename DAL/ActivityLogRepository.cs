using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using NoteVerse.Models;

namespace NoteVerse.DAL
{
    public class ActivityLogRepository
    {
        public void LogActivity(string actionType, int? userId, string details)
        {
            string query = @"INSERT INTO ActivityLogs (ActionType, UserID, Details, Timestamp) 
                            VALUES (@ActionType, @UserID, @Details, GETDATE());";

            using (SqlConnection conn = DbConnection.GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@ActionType", actionType);
                    cmd.Parameters.AddWithValue("@UserID", (object)userId ?? DBNull.Value);
                    cmd.Parameters.AddWithValue("@Details", details);
                    conn.Open();
                    cmd.ExecuteNonQuery();
                }
            }
        }

        public List<ActivityLog> GetRecentLogs(string actionFilter, int limit)
        {
            List<ActivityLog> list = new List<ActivityLog>();
            string query = string.Format(@"
                SELECT TOP ({0}) a.*, u.FullName as UserName
                FROM ActivityLogs a
                LEFT JOIN Users u ON a.UserID = u.UserID ", limit);

            if (!string.IsNullOrWhiteSpace(actionFilter) && !actionFilter.Equals("All", StringComparison.OrdinalIgnoreCase))
            {
                query += " WHERE a.ActionType = @ActionType ";
            }
            query += " ORDER BY a.Timestamp DESC;";

            using (SqlConnection conn = DbConnection.GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    if (!string.IsNullOrWhiteSpace(actionFilter) && !actionFilter.Equals("All", StringComparison.OrdinalIgnoreCase))
                    {
                        cmd.Parameters.AddWithValue("@ActionType", actionFilter);
                    }

                    conn.Open();
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            list.Add(new ActivityLog
                            {
                                LogID = Convert.ToInt32(reader["LogID"]),
                                ActionType = reader["ActionType"].ToString(),
                                UserID = reader["UserID"] != DBNull.Value ? (int?)Convert.ToInt32(reader["UserID"]) : null,
                                UserName = reader["UserName"] != DBNull.Value ? reader["UserName"].ToString() : "System / Guest",
                                Details = reader["Details"].ToString(),
                                Timestamp = Convert.ToDateTime(reader["Timestamp"])
                            });
                        }
                    }
                }
            }
            return list;
        }
    }
}
