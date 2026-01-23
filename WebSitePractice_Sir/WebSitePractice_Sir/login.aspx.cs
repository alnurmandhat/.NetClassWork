using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using static System.Net.Mime.MediaTypeNames;

public partial class login : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void Button1_Click(object sender, EventArgs e)
    {
        string username = TextEmail.Text;
        string password = TextBox2.Text;


        string con_string = "Data Source=(localdb)\\MSSQLLocalDB;Initial Catalog=HDFC-Loans;Integrated Security=True;Connect Timeout=30;Trusted_Connection=True"; 
        SqlConnection con = new SqlConnection(con_string);
        con.Open();
        string query = "SELECT * FROM Users WHERE UserEmail=@Email AND Password=@Password";
        SqlCommand cmd = new SqlCommand(query, con);
        cmd.Parameters.AddWithValue("@Email", username);
        cmd.Parameters.AddWithValue("@Password", password);
        SqlDataReader dr = cmd.ExecuteReader();
        if (dr.Read())
        {
            //Session["user"] = TextEmail.Text;
            //Session["user"] = dr["Email"].ToString();
            Session["user"] = username;
            Response.Redirect("homePage.aspx");
        }
        else
        {
            Label1.Text = "Invalid Credentials";
        }
    }
}