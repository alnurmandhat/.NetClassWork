using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class LoanMaster : System.Web.UI.MasterPage
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["user"] == null)
        {
            Response.Redirect("login.aspx");
        }
        userId.Text = "Welcome " + Session["user"];
    }

    protected void btnLogout_Click(object sender, EventArgs e)
    {
        Session["user"] = null;
        Response.Redirect("login.aspx");
    }

    protected void LinkButton2_Click(object sender, EventArgs e)
    {
        Response.Redirect("newApplication.aspx");
    }

    protected void LinkButton3_Click(object sender, EventArgs e)
    {
        Response.Redirect("updateApplication.aspx");


    }

    protected void LinkButton4_Click(object sender, EventArgs e)
    {
        Response.Redirect("Discard.aspx");

    }

    protected void LinkButton5_Click(object sender, EventArgs e)
    {
        Response.Redirect("viewAll.aspx");

    }

    protected void LinkButton1_Click(object sender, EventArgs e)
    {
        Response.Redirect("homePage.aspx");

    }
}
