using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace firstproject
{
    public partial class T2Q2 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                currentDate.Text = "Current Date: " + DateTime.Now.ToString("dddd, dd MMMM yyyy");
            }
        }

        protected void selectedCalendar(object sender, EventArgs e)
        {
            selectedDate.Text = "Selected Date: " +
              Calendar1.SelectedDate.ToString("dddd, dd MMMM yyyy");

        }
    }
}