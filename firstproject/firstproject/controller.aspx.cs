using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace firstproject
{
    public partial class controller : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Calendar1_SelectionChanged(object sender, EventArgs e)
        {
            Label3.Text ="Selected date is :" +Calendar1.SelectedDate.ToString() +" " +
                "Selected Day is"+Calendar1.SelectedDate.DayOfWeek.ToString();
        }

        protected void upload_btn_Click(object sender, EventArgs e)
        {
            string files = FileUpload1.FileName;
            string path = Server.MapPath("~/images/") + files;
            FileUpload1.SaveAs(path);
            //Response.Redirect("Uploaded!!");
            Label5.Text = "Uploaded";
        }

        protected void nextbtn1(object sender, EventArgs e)
        {
            MultiView1.ActiveViewIndex = 1;

        }

        protected void previewbtn2(object sender, EventArgs e)
        {
            MultiView1.ActiveViewIndex = 0;

        }

        protected void nextbtn2(object sender, EventArgs e)
        {
            MultiView1.ActiveViewIndex = 2;
        }

        protected void previewbtn3(object sender, EventArgs e)
        {
            MultiView1.ActiveViewIndex = 1;

        }

        protected void nextbtn3(object sender, EventArgs e)
        {
            MultiView1.ActiveViewIndex = 3;

        }

        protected void previewbtn4(object sender, EventArgs e)
        {
            MultiView1.ActiveViewIndex = 2;

        }

        protected void Wizard1_FinishButtonClick(object sender, WizardNavigationEventArgs e)
        {

        }
    }
}