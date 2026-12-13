using System;
using System.Data.SqlClient;

namespace Web_Assignment
{
    public partial class Register : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e) { }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            string name = txtName.Text.Trim();
            string email = txtEmail.Text.Trim();
            string hash = Db.HashPassword(txtPassword.Text);

            try
            {
                using (SqlConnection conn = Db.Open())
                {
                    // Check if email already exists
                    string checkQuery = "SELECT COUNT(*) FROM Users WHERE Email = @Email";
                    SqlCommand checkCmd = new SqlCommand(checkQuery, conn);
                    checkCmd.Parameters.AddWithValue("@Email", email);
                    int count = (int)checkCmd.ExecuteScalar();

                    if (count > 0)
                    {
                        lblMessage.Text = "⚠️ Email already registered.";
                        lblMessage.ForeColor = System.Drawing.Color.Red;
                        return;
                    }

                    // Insert new user
                    string insertQuery = @"INSERT INTO Users
                        (Name, Email, PasswordHash, Role)
                        VALUES (@Name, @Email, @Hash, 'Member')";

                    SqlCommand insertCmd = new SqlCommand(insertQuery, conn);
                    insertCmd.Parameters.AddWithValue("@Name", name);
                    insertCmd.Parameters.AddWithValue("@Email", email);
                    insertCmd.Parameters.AddWithValue("@Hash", hash);
                    insertCmd.ExecuteNonQuery();

                    lblMessage.Text = "✅ Account created! You can now <a href=\"Login.aspx\">login</a>.";
                    lblMessage.ForeColor = System.Drawing.Color.Green;
                }
            }
            catch (SqlException)
            {
                lblMessage.Text = "⚠️ Could not reach the database. Make sure SQL Server LocalDB is installed.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
            }
        }
    }
}
