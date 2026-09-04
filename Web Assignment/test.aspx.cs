using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;


namespace Web_Assignment
{
    public partial class tey_and_test : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lblGreeting.Text = "Page just loaded fresh.";

            }

            System.Diagnostics.Debug.WriteLine("try again");
        }
        protected void this_is_my_btn_name(object sender, EventArgs e)
        {
            lblGreeting.Text = "Hi Sam! Button was clicked at " + DateTime.Now.ToLongTimeString();
        }

    }
}