using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace firstproject
{
    public partial class clientSide : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            HiddenField1.Value = "hideenvalue123";
            Label2.Text= "Hidden Field value"+HiddenField1.Value;
        }

        protected void Button1_Click(object sender, EventArgs e)
        {

            if (TextBox1_view.Text == "")
            {
                Label1.Text = "enter value";
            }
            else {
                ViewState["name"] = TextBox1_view.Text;
                Label1.Text = ViewState["name"].ToString();
            }

        }

        protected void Button3_Click(object sender, EventArgs e)
        {
            if (TextBox2_cookie.Text == "")
            {
                Label3.Text = "enter cookie value";
            }
            else
            {
                Response.Cookies["mycookie"].Value = TextBox2_cookie.Text;
                Response.Cookies["mycookie"].Expires = DateTime.Now.AddSeconds(3);
                Label3.Text = "cookie set";
                //Label3.Text = "hello";
            }
        }

        protected void Button4_Click(object sender, EventArgs e)
        {
            
                if (Request.Cookies["mycookie"] != null)
                {
                    Label3.Text = "Cookie value  " + Request.Cookies["mycookie"].Value;
                }
                else
                {
                    Label3.Text = "cookie Not Found";
                }
        }

        protected void Button5_Click(object sender, EventArgs e)
        {
            if (TextBox3.Text == "")
            {
                Label4.Text = "enter Data";
            }
            else
            {
                Response.Redirect("clientSide.aspx?data=" + TextBox3.Text);
            }
        }
    }
}