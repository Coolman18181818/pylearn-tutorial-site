using System;

namespace Web_Assignment
{
    public partial class Default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Runs every time page loads
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            string name = txtName.Text;
            string email = txtEmail.Text;

            if (name == "" || email == "")
            {
                lblMessage.Text = "⚠️ Please fill in all fields!";
                lblMessage.ForeColor = System.Drawing.Color.Red;
            }
            else
            {
                lblMessage.Text = "✅ Hello " + name + "! We will contact you at " + email;
                lblMessage.ForeColor = System.Drawing.Color.Green;
            }
        }
    }
}