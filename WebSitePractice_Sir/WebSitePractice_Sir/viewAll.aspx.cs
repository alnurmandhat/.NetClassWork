using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class viewAll : System.Web.UI.Page
{
    string con_string = "Data Source=(localdb)\\MSSQLLocalDB;Initial Catalog=HDFC-Loans;Integrated Security=True";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadLoanData();
        }
    }

    void LoadLoanData()
    {
        using (SqlConnection con = new SqlConnection(con_string))
        {
            // Join Loan table with Account table to get ActholderName and other account info
            string query = @"
                SELECT 
                    l.LoanNo, 
                    l.AccountNo, 
                    a.ActholderName, 
                    a.Profession, 
                    a.Email, 
                    a.ContactNo,
                    l.LoanCategory, 
                    l.LoanType, 
                    l.IssueDate, 
                    l.Amount, 
                    l.CurrentAddress, 
                    l.LoanRemarks
                FROM Loan l
                INNER JOIN Account a ON l.AccountNo = a.SavingActNo";

            SqlDataAdapter da = new SqlDataAdapter(query, con);
            DataTable dt = new DataTable();
            da.Fill(dt);

            GridView1.DataSource = dt;
            GridView1.DataBind();

            lblTotal.Text = dt.Rows.Count.ToString();
        }
    }

    protected void btnTotal_Click(object sender, EventArgs e)
    {
        LoadLoanData(); // refresh + count
    }
}