using System;
using System.Data;
using System.Data.SqlClient;
using NoteVerse.Models;
using NoteVerse.Services;

namespace NoteVerse.DAL
{
    public class UserRepository
    {
        public bool RegisterUser(BaseUser user, string plainPassword)
        {
            string passwordHash = PasswordHasher.HashPassword(plainPassword);
            string query = @"INSERT INTO Users (FullName, Email, PasswordHash, UserRole, University, Course, CreatedAt)
                            VALUES (@FullName, @Email, @PasswordHash, @UserRole, @University, @Course, GETDATE());";

            using (SqlConnection conn = DbConnection.GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@FullName", user.FullName);
                    cmd.Parameters.AddWithValue("@Email", user.Email.Trim().ToLower());
                    cmd.Parameters.AddWithValue("@PasswordHash", passwordHash);
                    cmd.Parameters.AddWithValue("@UserRole", user.UserRole ?? "Student");
                    cmd.Parameters.AddWithValue("@University", (object)user.University ?? DBNull.Value);
                    cmd.Parameters.AddWithValue("@Course", (object)user.Course ?? DBNull.Value);

                    conn.Open();
                    int rows = cmd.ExecuteNonQuery();
                    return rows > 0;
                }
            }
        }

        public BaseUser Authenticate(string email, string plainPassword)
        {
            string query = @"SELECT UserID, FullName, Email, PasswordHash, UserRole, University, Course, CreatedAt 
                            FROM Users WHERE Email = @Email;";

            using (SqlConnection conn = DbConnection.GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Email", email.Trim().ToLower());
                    conn.Open();

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            string storedHash = reader["PasswordHash"].ToString();
                            if (PasswordHasher.VerifyPassword(plainPassword, storedHash))
                            {
                                string role = reader["UserRole"].ToString();
                                BaseUser user;
                                if (role.Equals("Admin", StringComparison.OrdinalIgnoreCase))
                                {
                                    user = new AdminUser();
                                }
                                else
                                {
                                    user = new StudentUser();
                                }

                                user.UserID = Convert.ToInt32(reader["UserID"]);
                                user.FullName = reader["FullName"].ToString();
                                user.Email = reader["Email"].ToString();
                                user.PasswordHash = storedHash;
                                user.UserRole = role;
                                user.University = reader["University"] != DBNull.Value ? reader["University"].ToString() : null;
                                user.Course = reader["Course"] != DBNull.Value ? reader["Course"].ToString() : null;
                                user.CreatedAt = Convert.ToDateTime(reader["CreatedAt"]);

                                return user;
                            }
                        }
                    }
                }
            }
            return null;
        }

        public bool EmailExists(string email)
        {
            string query = "SELECT COUNT(*) FROM Users WHERE Email = @Email;";
            using (SqlConnection conn = DbConnection.GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Email", email.Trim().ToLower());
                    conn.Open();
                    int count = Convert.ToInt32(cmd.ExecuteScalar());
                    return count > 0;
                }
            }
        }

        public bool ResetPassword(string email, string newPlainPassword)
        {
            string passwordHash = PasswordHasher.HashPassword(newPlainPassword);
            string query = "UPDATE Users SET PasswordHash = @PasswordHash WHERE Email = @Email;";

            using (SqlConnection conn = DbConnection.GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@PasswordHash", passwordHash);
                    cmd.Parameters.AddWithValue("@Email", email.Trim().ToLower());
                    conn.Open();
                    int rows = cmd.ExecuteNonQuery();
                    return rows > 0;
                }
            }
        }

        public BaseUser GetUserById(int userId)
        {
            string query = "SELECT UserID, FullName, Email, UserRole, University, Course, CreatedAt FROM Users WHERE UserID = @UserID;";
            using (SqlConnection conn = DbConnection.GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@UserID", userId);
                    conn.Open();

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            string role = reader["UserRole"].ToString();
                            BaseUser user = role.Equals("Admin", StringComparison.OrdinalIgnoreCase) ? (BaseUser)new AdminUser() : new StudentUser();
                            user.UserID = Convert.ToInt32(reader["UserID"]);
                            user.FullName = reader["FullName"].ToString();
                            user.Email = reader["Email"].ToString();
                            user.UserRole = role;
                            user.University = reader["University"] != DBNull.Value ? reader["University"].ToString() : null;
                            user.Course = reader["Course"] != DBNull.Value ? reader["Course"].ToString() : null;
                            user.CreatedAt = Convert.ToDateTime(reader["CreatedAt"]);
                            return user;
                        }
                    }
                }
            }
            return null;
        }

        public int GetTotalStudentCount()
        {
            string query = "SELECT COUNT(*) FROM Users WHERE UserRole = 'Student';";
            using (SqlConnection conn = DbConnection.GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    conn.Open();
                    return Convert.ToInt32(cmd.ExecuteScalar());
                }
            }
        }
    }
}
