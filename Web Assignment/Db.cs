using System.Configuration;
using System.Data.SqlClient;
using System.Security.Cryptography;
using System.Text;

namespace Web_Assignment
{
    // Shared database helper for the Register and Login pages.
    // On first use it creates the PyLearnSite database and Users table in SQL Server LocalDB,
    // so the site runs on any PC with Visual Studio installed - no .mdf file or setup script needed.
    public static class Db
    {
        private static bool ready;
        private static readonly object gate = new object();

        public static string ConnectionString
        {
            get { return ConfigurationManager.ConnectionStrings["PyLearnDB"].ConnectionString; }
        }

        public static SqlConnection Open()
        {
            EnsureCreated();
            SqlConnection conn = new SqlConnection(ConnectionString);
            conn.Open();
            return conn;
        }

        // Hashes the password using SHA256 - never store plain text passwords
        public static string HashPassword(string password)
        {
            using (SHA256 sha256 = SHA256.Create())
            {
                byte[] bytes = sha256.ComputeHash(Encoding.UTF8.GetBytes(password));
                StringBuilder sb = new StringBuilder();
                foreach (byte b in bytes)
                    sb.Append(b.ToString("x2"));
                return sb.ToString();
            }
        }

        private static void EnsureCreated()
        {
            if (ready) return;
            lock (gate)
            {
                if (ready) return;
                SqlConnectionStringBuilder csb = new SqlConnectionStringBuilder(ConnectionString);
                string dbName = csb.InitialCatalog;
                csb.InitialCatalog = "master";

                using (SqlConnection master = new SqlConnection(csb.ConnectionString))
                {
                    master.Open();
                    SqlCommand create = new SqlCommand(
                        "IF DB_ID(@name) IS NULL EXEC('CREATE DATABASE [' + @name + ']')", master);
                    create.Parameters.AddWithValue("@name", dbName);
                    create.ExecuteNonQuery();
                }

                using (SqlConnection conn = new SqlConnection(ConnectionString))
                {
                    conn.Open();
                    new SqlCommand(@"
                        IF OBJECT_ID('dbo.Users') IS NULL
                        CREATE TABLE dbo.Users (
                            UserID       INT IDENTITY(1,1) PRIMARY KEY,
                            Name         NVARCHAR(100) NOT NULL,
                            Email        NVARCHAR(200) NOT NULL UNIQUE,
                            PasswordHash CHAR(64)      NOT NULL,
                            Role         NVARCHAR(20)  NOT NULL DEFAULT 'Member',
                            CreatedAt    DATETIME      NOT NULL DEFAULT GETDATE()
                        )", conn).ExecuteNonQuery();
                }
                ready = true;
            }
        }
    }
}
