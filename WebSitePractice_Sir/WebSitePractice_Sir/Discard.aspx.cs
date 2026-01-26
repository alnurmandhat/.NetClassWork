using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Discard : System.Web.UI.Page
{
    string con_string = "Data Source=(localdb)\\MSSQLLocalDB;Initial Catalog=HDFC-Loans;Integrated Security=True;Connect Timeout=30;Trusted_Connection=True";

    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btnGetLoan_Click(object sender, EventArgs e)
    {
        string loanNo = txtLoanNo.Text.Trim().ToString();

        SqlConnection con = new SqlConnection(con_string);
        con.Open();
        string query = "SELECT * FROM [Loan] WHERE LoanNo = @LoanNo";
        SqlCommand cmd = new SqlCommand(query, con);
        cmd.Parameters.AddWithValue("@LoanNo", loanNo);
        SqlDataReader dr = cmd.ExecuteReader();
        if (dr.Read())
        {
            txtAccountNo.Text = dr.GetValue(1).ToString();
            string AcctNo = txtAccountNo.Text;
            //txtAccountHolder.Text = dr.GetValue(2).ToString();
            ddlCategory.SelectedValue = dr.GetValue(2).ToString().Trim();
           ddlType.SelectedValue = dr.GetValue(3).ToString().Trim();
            txtIssueDate.Text = dr.GetValue(4).ToString();
            txtAmount.Text = dr.GetValue(5).ToString();
            txtAddress.Text = dr.GetValue(6).ToString();
            txtRemarks.Text = dr.GetValue(7).ToString();
            FetchAccountHolderName(AcctNo);
            // txtAccountHolder.Text = dr["AccountNo"].ToString();
        }
    }
    protected void FetchAccountHolderName(String AcctNo)
    {

        string acc = AcctNo.ToString();
        SqlConnection con = new SqlConnection(con_string);
        con.Open();
        string query = "SELECT  * FROM Account WHERE  SavingActNo =@acc  ";
        SqlCommand cmd = new SqlCommand(query, con);
        cmd.Parameters.AddWithValue("@acc", acc);
        SqlDataReader dr = cmd.ExecuteReader();
        if (dr.Read())
        {
            txtName.Text = dr.GetValue(1).ToString();

        }
    }


    protected void btnDiscard_Click(object sender, EventArgs e)
    {
        SqlConnection con = new SqlConnection(con_string);
        con.Open();

        string query = "DELETE FROM Loan WHERE AccountNo = @AccountNo";

        SqlCommand cmd = new SqlCommand(query, con);
        cmd.Parameters.AddWithValue("@AccountNo", txtAccountNo.Text);

        int rows = cmd.ExecuteNonQuery();
        con.Close();

        if (rows > 0)
        {
            lblMsg.Text = "Record Deleted Successfully !!!";

            // Optional: clear fields after delete
            txtAccountNo.Text = "";
            ddlCategory.SelectedIndex = 0;
            ddlType.SelectedIndex = 0;
            txtIssueDate.Text = "";
            txtAmount.Text = "";
            txtAddress.Text = "";
            txtRemarks.Text = "";
        }
        else
        {
            lblMsg.Text = "Record Not Found !!!";
        }
    }
}