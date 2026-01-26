using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class newApplication : System.Web.UI.Page
{
    string con_string = "Data Source=(localdb)\\MSSQLLocalDB;Initial Catalog=HDFC-Loans;Integrated Security=True;Connect Timeout=30;Trusted_Connection=True";
   
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void Button1_Click(object sender, EventArgs e)
    {
        SqlConnection con = new SqlConnection(con_string);
        con.Open();
        string query = "INSERT INTO Loan(AccountNo,LoanCategory,LoanType,IssueDate,Amount," +
            "CurrentAddress,LoanRemarks) Values(@AccountNo,@LoanCategory,@LoanType,@IssueDate,@Amount,@CurrentAddress,@LoanRemarks)";
        SqlCommand cmd = new SqlCommand(query, con);
        cmd.Parameters.AddWithValue("@AccountNo",txtAccountNo.Text );
        cmd.Parameters.AddWithValue("@LoanCategory",ddlCategory.SelectedValue );
        cmd.Parameters.AddWithValue("@LoanType",ddlType.SelectedValue );
        cmd.Parameters.AddWithValue("@IssueDate",txtIssueDate.Text );
        cmd.Parameters.AddWithValue("@Amount",txtAmount.Text );
        cmd.Parameters.AddWithValue("@CurrentAddress",txtAddress.Text );
        cmd.Parameters.AddWithValue("@LoanRemarks",txtRemarks.Text );

        cmd.ExecuteNonQuery();
        con.Close();
        lblMsg.Text = "Record Added !!!";



    }

    protected void txtAccountNo_TextChanged(object sender, EventArgs e)
    {
        string actno = txtAccountNo.Text.ToString();
        SqlConnection con = new SqlConnection(con_string);
        con.Open();
        string query = "SELECT  * FROM Account WHERE  SavingActNo =@SavingActNo  ";
        SqlCommand cmd = new SqlCommand(query, con);
        cmd.Parameters.AddWithValue("@SavingActNo", actno);
        SqlDataReader dr = cmd.ExecuteReader();
        if (dr.Read())
        {
            txtHolderName.Text = dr.GetValue(1).ToString();

        }
    }

    protected void txtHolderName_TextChanged(object sender, EventArgs e)
    {

    }
}