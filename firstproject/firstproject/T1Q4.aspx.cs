using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace firstproject
{
    public partial class T1Q4 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void ddlCourse_SelectedIndexChanged(object sender, EventArgs e)
        {
            lblResult.Text = "You selected: " + ddlCourse.SelectedItem.Text;
      
        }

        protected void TextBox1_TextChanged(object sender, EventArgs e)
        {
            lblResult0.Text = "Hello  " + TextBox1.Text;
        }
    }
}