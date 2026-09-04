using System;

namespace Web_Assignment
{
    public partial class Tutorial : System.Web.UI.Page
    {
        // Tutorial metadata
        private string[] titles = {
            "Setup & Basics",
            "Pillow Image Basics",
            "OpenCV Camera",
            "Audio Recording",
            "Screen Recording",
            "Sprite Animation"
        };

        private string[] difficulties = {
            "Beginner", "Beginner", "Intermediate",
            "Intermediate", "Intermediate", "Advanced"
        };

        private string[] durations = {
            "⏱ 15 min", "⏱ 25 min", "⏱ 30 min",
            "⏱ 25 min", "⏱ 20 min", "⏱ 40 min"
        };

        protected void Page_Load(object sender, EventArgs e)
        {
            // Read ?id= from URL, default to 1
            int id = 1;
            int.TryParse(Request.QueryString["id"], out id);
            if (id < 1 || id > 6) id = 1;

            // Show only the matching tutorial panel
            tut1.Visible = (id == 1);
            tut2.Visible = (id == 2);
            tut3.Visible = (id == 3);
            tut4.Visible = (id == 4);
            tut5.Visible = (id == 5);
            tut6.Visible = (id == 6);

            // Set metadata
            int idx = id - 1;
            Page.Title = "Module " + id + ": " + titles[idx] + " — PyLearn";
            lblCrumb.InnerText = "Module " + id;
            lblTitle.InnerText = "Module " + id + ": " + titles[idx];
            lblDifficulty.InnerText = difficulties[idx];
            lblDifficulty.Attributes["class"] = "tag tag-" + difficulties[idx].ToLower();
            lblDuration.InnerText = durations[idx];

            // Color the tutorial header per module (matches card colors)
            tutHeader.Attributes["class"] = "tutorial-header tutorial-header-" + id;

            // Previous button
            if (id > 1)
            {
                lnkPrev.HRef = "Tutorial.aspx?id=" + (id - 1);
                lblPrev.InnerText = "Module " + (id - 1) + ": " + titles[idx - 1];
            }
            else
            {
                lnkPrev.Attributes["class"] = "nav-btn disabled";
                lblPrev.InnerText = "Start of Course";
            }

            // Next button
            if (id < 6)
            {
                lnkNext.HRef = "Tutorial.aspx?id=" + (id + 1);
                lblNext.InnerText = "Module " + (id + 1) + ": " + titles[idx + 1];
            }
            else
            {
                lnkNext.HRef = "Tutorials.aspx";
                lblNext.InnerText = "Back to All Tutorials";
            }
        }
    }
}
