using System;
using System.Data.SqlClient;
using System.Web;

namespace Web_Assignment
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e) { }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            string email = txtEmail.Text.Trim();
            string hash = Db.HashPassword(txtPassword.Text);

            try
            {
                using (SqlConnection conn = Db.Open())
                {
                    SqlCommand cmd = new SqlCommand(
                        "SELECT Name FROM Users WHERE Email = @Email AND PasswordHash = @Hash", conn);
                    cmd.Parameters.AddWithValue("@Email", email);
                    cmd.Parameters.AddWithValue("@Hash", hash);
                    object name = cmd.ExecuteScalar();

                    if (name == null)
                    {
                        lblMessage.Text = "⚠️ Incorrect email or password.";
                        lblMessage.ForeColor = System.Drawing.Color.Red;
                        return;
                    }

                    Session["UserName"] = (string)name;
                    lblMessage.Text = "✅ Welcome back, " + HttpUtility.HtmlEncode((string)name) +
                        "! <a href=\"Default.aspx\">Start learning →</a>";
                    lblMessage.ForeColor = System.Drawing.Color.Green;
                }
            }
            catch (SqlException)
            {
                lblMessage.Text = "⚠️ Could not reach the database. Make sure SQL Server LocalDB is installed.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
            }
        }

        protected void lnkForgot_Click(object sender, EventArgs e)
        {
            lblMessage.Text = "Please contact the PyLearn admin to reset your password.";
            lblMessage.ForeColor = System.Drawing.Color.DimGray;
        }
    }
}
