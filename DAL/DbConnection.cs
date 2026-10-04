using System;
using System.Configuration;
using System.Data.SqlClient;

namespace NoteVerse.DAL
{
    public static class DbConnection
    {
        public static string ConnectionString
        {
            get
            {
                if (ConfigurationManager.ConnectionStrings["NoteVerseConnectionString"] != null)
                {
                    return ConfigurationManager.ConnectionStrings["NoteVerseConnectionString"].ConnectionString;
                }
                return @"Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=NoteVerseDB;Integrated Security=True;";
            }
        }

        public static SqlConnection GetConnection()
        {
            return new SqlConnection(ConnectionString);
        }
    }
}
