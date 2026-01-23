using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class updateApplication : System.Web.UI.Page
{
    string con_string = "Data Source=(localdb)\\MSSQLLocalDB;Initial Catalog=HDFC-Loans;Integrated Security=True;Connect Timeout=30;Trusted_Connection=True";

    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void Button2_Click(object sender, EventArgs e)
    {
        SqlConnection con = new SqlConnection(con_string);
        con.Open();
        //string query = "INSERT INTO Loan(AccountNo,LoanCategory,LoanType,IssueDate,Amount," +
        //  "CurrentAddress,LoanRemarks) Values(@AccountNo,@LoanCategory,@LoanType,@IssueDate,@Amount,@CurrentAddress,@LoanRemarks)";
        string query = "UPDATE Loan SET   LoanCategory=@LoanCategory , LoanType=@LoanType , IssueDate=@IssueDate , Amount= @Amount ," +
            "CurrentAddress=@CurrentAddress , LoanRemarks=@LoanRemarks WHERE  AccountNo =@AccountNo";
        SqlCommand cmd = new SqlCommand(query, con);
        cmd.Parameters.AddWithValue("@AccountNo", txtAccountNo.Text);
        cmd.Parameters.AddWithValue("@LoanCategory", ddlLoanCategory.SelectedValue);
        cmd.Parameters.AddWithValue("@LoanType", ddlLoanType.SelectedValue);
        cmd.Parameters.AddWithValue("@IssueDate", txtIssueDate.Text);
        cmd.Parameters.AddWithValue("@Amount", txtLoanAmount.Text);
        cmd.Parameters.AddWithValue("@CurrentAddress", txtAddress.Text);
        cmd.Parameters.AddWithValue("@LoanRemarks", txtRemarks.Text);

        cmd.ExecuteNonQuery();
        con.Close();
        lblMsg.Text = "Record Updated !!!";
        // lblMsg.Text = "Record Added !!!";

    }
    //get data
    protected void Button1_Click(object sender, EventArgs e)
    {
        string loanNo= txtLoanNo.Text.Trim().ToString();
        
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
            ddlLoanCategory.SelectedValue = dr.GetValue(2).ToString().Trim();
            ddlLoanType.SelectedValue = dr.GetValue(3).ToString().Trim();
            txtIssueDate.Text = dr.GetValue(4).ToString();
            txtLoanAmount.Text = dr.GetValue(5).ToString();
            txtAddress.Text = dr.GetValue(6).ToString();
            txtRemarks.Text= dr.GetValue(7).ToString();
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
            txtAccountHolder.Text = dr.GetValue(1).ToString();

        }
    }

    protected void txtLoanNo_TextChanged(object sender, EventArgs e)
    {

    }
}