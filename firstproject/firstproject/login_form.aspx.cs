using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace firstproject
{
    public partial class login_form : System.Web.UI.Page
    {
        string con_String = "Data Source=(localdb)\\MSSQLLocalDB;Initial Catalog=student;Integrated Security=True;Connect Timeout=30;Encrypt=False;Trusted_Connection = True ";
       
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void submit_Click(object sender, EventArgs e)
        {
            SqlConnection con = new SqlConnection(con_String);
            con.Open();
            string query = "SELECT * FROM student WHERE username =@username  AND password = @password";
                SqlCommand  cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@username", TextEmail.Text);
            cmd.Parameters.AddWithValue("@password", TextBox2.Text);
           SqlDataReader reader = cmd.ExecuteReader();
            if (reader.Read()) {
                Session["username"] = TextEmail.Text;
                Response.Redirect("afterlogin.aspx");
            }
            else {
                LinkButton1.Text = "Check credential";
            }
                con.Close();
        }
    }
}