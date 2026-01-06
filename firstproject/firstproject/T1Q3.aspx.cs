using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace firstproject
{
    public partial class T1Q3 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnCalculate_Click(object sender, EventArgs e)
        {
            double n1 = Convert.ToDouble(txtNum1.Text);
            double n2 = Convert.ToDouble(txtNum2.Text);
            double result = 0;

            if (ddlOperation.SelectedValue == "add")
                result = n1 + n2;
            else if (ddlOperation.SelectedValue == "sub")
                result = n1 - n2;
            else if (ddlOperation.SelectedValue == "mul")
                result = n1 * n2;
            else if (ddlOperation.SelectedValue == "div")
                result = n1 / n2;

            lblResult.Text = result.ToString();

        }
    }
}