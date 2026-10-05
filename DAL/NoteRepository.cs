using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Text;
using NoteVerse.Models;

namespace NoteVerse.DAL
{
    public class NoteStatSummary
    {
        public int TotalNotes { get; set; }
        public int ApprovedNotes { get; set; }
        public int PendingNotes { get; set; }
        public int RejectedNotes { get; set; }
    }

    public class NoteRepository
    {
        public int AddNote(Note note)
        {
            string query = @"INSERT INTO Notes 
                (SellerID, Title, University, Course, Branch, Semester, Subject, Description, FilePath, SuggestedPrice, FinalPrice, Status, PageCount, UploadedAt)
                VALUES 
                (@SellerID, @Title, @University, @Course, @Branch, @Semester, @Subject, @Description, @FilePath, @SuggestedPrice, 0.00, 'Pending', @PageCount, GETDATE());
                SELECT SCOPE_IDENTITY();";

            using (SqlConnection conn = DbConnection.GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@SellerID", note.SellerID);
                    cmd.Parameters.AddWithValue("@Title", note.Title);
                    cmd.Parameters.AddWithValue("@University", note.University);
                    cmd.Parameters.AddWithValue("@Course", note.Course);
                    cmd.Parameters.AddWithValue("@Branch", note.Branch);
                    cmd.Parameters.AddWithValue("@Semester", note.Semester);
                    cmd.Parameters.AddWithValue("@Subject", note.Subject);
                    cmd.Parameters.AddWithValue("@Description", (object)note.Description ?? DBNull.Value);
                    cmd.Parameters.AddWithValue("@FilePath", note.FilePath);
                    cmd.Parameters.AddWithValue("@SuggestedPrice", note.SuggestedPrice);
                    cmd.Parameters.AddWithValue("@PageCount", note.PageCount > 0 ? note.PageCount : 60);

                    conn.Open();
                    return Convert.ToInt32(cmd.ExecuteScalar());
                }
            }
        }

        public List<Note> GetApprovedNotes(string searchKeyword, string university, string course, string branch, int? semester, string subject, string priceRange, string sortBy)
        {
            List<Note> list = new List<Note>();
            StringBuilder query = new StringBuilder(@"
                SELECT n.*, u.FullName as SellerName 
                FROM Notes n 
                INNER JOIN Users u ON n.SellerID = u.UserID 
                WHERE n.Status = 'Approved' ");

            List<SqlParameter> parameters = new List<SqlParameter>();

            if (!string.IsNullOrWhiteSpace(searchKeyword))
            {
                query.Append(" AND (n.Title LIKE @Search OR n.Subject LIKE @Search OR n.University LIKE @Search OR n.Course LIKE @Search) ");
                parameters.Add(new SqlParameter("@Search", "%" + searchKeyword.Trim() + "%"));
            }

            if (!string.IsNullOrWhiteSpace(university) && !university.Equals("All", StringComparison.OrdinalIgnoreCase))
            {
                query.Append(" AND n.University = @University ");
                parameters.Add(new SqlParameter("@University", university));
            }

            if (!string.IsNullOrWhiteSpace(course) && !course.Equals("All", StringComparison.OrdinalIgnoreCase))
            {
                query.Append(" AND n.Course = @Course ");
                parameters.Add(new SqlParameter("@Course", course));
            }

            if (!string.IsNullOrWhiteSpace(branch) && !branch.Equals("All", StringComparison.OrdinalIgnoreCase))
            {
                query.Append(" AND n.Branch = @Branch ");
                parameters.Add(new SqlParameter("@Branch", branch));
            }

            if (semester.HasValue && semester.Value > 0)
            {
                query.Append(" AND n.Semester = @Semester ");
                parameters.Add(new SqlParameter("@Semester", semester.Value));
            }

            if (!string.IsNullOrWhiteSpace(subject) && !subject.Equals("All", StringComparison.OrdinalIgnoreCase))
            {
                query.Append(" AND n.Subject = @Subject ");
                parameters.Add(new SqlParameter("@Subject", subject));
            }

            if (!string.IsNullOrWhiteSpace(priceRange) && !priceRange.Equals("All", StringComparison.OrdinalIgnoreCase))
            {
                if (priceRange.Equals("Under50", StringComparison.OrdinalIgnoreCase))
                {
                    query.Append(" AND n.FinalPrice < 50 ");
                }
                else if (priceRange.Equals("50To100", StringComparison.OrdinalIgnoreCase))
                {
                    query.Append(" AND n.FinalPrice BETWEEN 50 AND 100 ");
                }
                else if (priceRange.Equals("Above100", StringComparison.OrdinalIgnoreCase))
                {
                    query.Append(" AND n.FinalPrice > 100 ");
                }
            }

            string sort = sortBy != null ? sortBy.ToLower() : "popular";
            if (sort == "price_asc")
            {
                query.Append(" ORDER BY n.FinalPrice ASC");
            }
            else if (sort == "price_desc")
            {
                query.Append(" ORDER BY n.FinalPrice DESC");
            }
            else if (sort == "newest")
            {
                query.Append(" ORDER BY n.UploadedAt DESC");
            }
            else
            {
                query.Append(" ORDER BY n.TotalSales DESC, n.Rating DESC");
            }

            using (SqlConnection conn = DbConnection.GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(query.ToString(), conn))
                {
                    cmd.Parameters.AddRange(parameters.ToArray());
                    conn.Open();

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            list.Add(MapNote(reader));
                        }
                    }
                }
            }
            return list;
        }

        public Note GetNoteById(int noteId)
        {
            string query = @"SELECT n.*, u.FullName as SellerName 
                            FROM Notes n 
                            INNER JOIN Users u ON n.SellerID = u.UserID 
                            WHERE n.NoteID = @NoteID;";

            using (SqlConnection conn = DbConnection.GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@NoteID", noteId);
                    conn.Open();

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            return MapNote(reader);
                        }
                    }
                }
            }
            return null;
        }

        public List<Note> GetPendingNotes()
        {
            List<Note> list = new List<Note>();
            string query = @"SELECT n.*, u.FullName as SellerName 
                            FROM Notes n 
                            INNER JOIN Users u ON n.SellerID = u.UserID 
                            WHERE n.Status = 'Pending' 
                            ORDER BY n.UploadedAt DESC;";

            using (SqlConnection conn = DbConnection.GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    conn.Open();
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            list.Add(MapNote(reader));
                        }
                    }
                }
            }
            return list;
        }

        public bool ApproveNote(int noteId, decimal finalPrice, string adminComment)
        {
            string query = @"UPDATE Notes 
                            SET Status = 'Approved', FinalPrice = @FinalPrice, AdminComment = @AdminComment 
                            WHERE NoteID = @NoteID;";

            using (SqlConnection conn = DbConnection.GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@NoteID", noteId);
                    cmd.Parameters.AddWithValue("@FinalPrice", finalPrice);
                    cmd.Parameters.AddWithValue("@AdminComment", (object)adminComment ?? DBNull.Value);
                    conn.Open();
                    return cmd.ExecuteNonQuery() > 0;
                }
            }
        }

        public bool RejectNote(int noteId, string adminComment)
        {
            string query = @"UPDATE Notes 
                            SET Status = 'Rejected', AdminComment = @AdminComment 
                            WHERE NoteID = @NoteID;";

            using (SqlConnection conn = DbConnection.GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@NoteID", noteId);
                    cmd.Parameters.AddWithValue("@AdminComment", (object)adminComment ?? DBNull.Value);
                    conn.Open();
                    return cmd.ExecuteNonQuery() > 0;
                }
            }
        }

        public List<Note> GetSellerNotes(int sellerId)
        {
            List<Note> list = new List<Note>();
            string query = @"SELECT n.*, u.FullName as SellerName 
                            FROM Notes n 
                            INNER JOIN Users u ON n.SellerID = u.UserID 
                            WHERE n.SellerID = @SellerID 
                            ORDER BY n.UploadedAt DESC;";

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
                            list.Add(MapNote(reader));
                        }
                    }
                }
            }
            return list;
        }

        public bool DeleteNote(int noteId, int sellerId)
        {
            string query = @"
                DELETE FROM Purchases WHERE NoteID = @NoteID;
                DELETE FROM Notes WHERE NoteID = @NoteID AND SellerID = @SellerID;";

            using (SqlConnection conn = DbConnection.GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@NoteID", noteId);
                    cmd.Parameters.AddWithValue("@SellerID", sellerId);
                    conn.Open();
                    return cmd.ExecuteNonQuery() > 0;
                }
            }
        }

        public List<Note> GetAdminNotesByStatus(string status)
        {
            List<Note> list = new List<Note>();
            StringBuilder query = new StringBuilder(@"
                SELECT n.*, u.FullName as SellerName 
                FROM Notes n 
                INNER JOIN Users u ON n.SellerID = u.UserID ");

            if (!string.IsNullOrEmpty(status) && !status.Equals("All", StringComparison.OrdinalIgnoreCase))
            {
                query.Append(" WHERE n.Status = @Status ");
            }
            query.Append(" ORDER BY n.UploadedAt DESC;");

            using (SqlConnection conn = DbConnection.GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(query.ToString(), conn))
                {
                    if (!string.IsNullOrEmpty(status) && !status.Equals("All", StringComparison.OrdinalIgnoreCase))
                    {
                        cmd.Parameters.AddWithValue("@Status", status);
                    }
                    conn.Open();
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            list.Add(MapNote(reader));
                        }
                    }
                }
            }
            return list;
        }

        public NoteStatSummary GetSellerStats(int sellerId)
        {
            NoteStatSummary summary = new NoteStatSummary();
            string query = @"
                SELECT 
                    COUNT(*) as Total,
                    SUM(CASE WHEN Status = 'Approved' THEN 1 ELSE 0 END) as Approved,
                    SUM(CASE WHEN Status = 'Pending' THEN 1 ELSE 0 END) as Pending,
                    SUM(CASE WHEN Status = 'Rejected' THEN 1 ELSE 0 END) as Rejected
                FROM Notes WHERE SellerID = @SellerID;";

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
                            summary.TotalNotes = reader["Total"] != DBNull.Value ? Convert.ToInt32(reader["Total"]) : 0;
                            summary.ApprovedNotes = reader["Approved"] != DBNull.Value ? Convert.ToInt32(reader["Approved"]) : 0;
                            summary.PendingNotes = reader["Pending"] != DBNull.Value ? Convert.ToInt32(reader["Pending"]) : 0;
                            summary.RejectedNotes = reader["Rejected"] != DBNull.Value ? Convert.ToInt32(reader["Rejected"]) : 0;
                        }
                    }
                }
            }
            return summary;
        }

        public NoteStatSummary GetAdminPlatformNoteStats()
        {
            NoteStatSummary summary = new NoteStatSummary();
            string query = @"
                SELECT 
                    COUNT(*) as Total,
                    SUM(CASE WHEN Status = 'Approved' THEN 1 ELSE 0 END) as Approved,
                    SUM(CASE WHEN Status = 'Pending' THEN 1 ELSE 0 END) as Pending,
                    SUM(CASE WHEN Status = 'Rejected' THEN 1 ELSE 0 END) as Rejected
                FROM Notes;";

            using (SqlConnection conn = DbConnection.GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    conn.Open();
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            summary.TotalNotes = reader["Total"] != DBNull.Value ? Convert.ToInt32(reader["Total"]) : 0;
                            summary.ApprovedNotes = reader["Approved"] != DBNull.Value ? Convert.ToInt32(reader["Approved"]) : 0;
                            summary.PendingNotes = reader["Pending"] != DBNull.Value ? Convert.ToInt32(reader["Pending"]) : 0;
                            summary.RejectedNotes = reader["Rejected"] != DBNull.Value ? Convert.ToInt32(reader["Rejected"]) : 0;
                        }
                    }
                }
            }
            return summary;
        }

        private Note MapNote(SqlDataReader reader)
        {
            return new Note
            {
                NoteID = Convert.ToInt32(reader["NoteID"]),
                SellerID = Convert.ToInt32(reader["SellerID"]),
                SellerName = reader["SellerName"] != DBNull.Value ? reader["SellerName"].ToString() : "Student Seller",
                Title = reader["Title"].ToString(),
                University = reader["University"].ToString(),
                Course = reader["Course"].ToString(),
                Branch = reader["Branch"].ToString(),
                Semester = Convert.ToInt32(reader["Semester"]),
                Subject = reader["Subject"].ToString(),
                Description = reader["Description"] != DBNull.Value ? reader["Description"].ToString() : "",
                FilePath = reader["FilePath"].ToString(),
                SuggestedPrice = Convert.ToDecimal(reader["SuggestedPrice"]),
                FinalPrice = Convert.ToDecimal(reader["FinalPrice"]),
                Status = reader["Status"].ToString(),
                AdminComment = reader["AdminComment"] != DBNull.Value ? reader["AdminComment"].ToString() : "",
                PageCount = Convert.ToInt32(reader["PageCount"]),
                Rating = Convert.ToDecimal(reader["Rating"]),
                TotalReviews = Convert.ToInt32(reader["TotalReviews"]),
                TotalSales = Convert.ToInt32(reader["TotalSales"]),
                UploadedAt = Convert.ToDateTime(reader["UploadedAt"])
            };
        }
    }
}
