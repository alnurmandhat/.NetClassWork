using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace firstproject
{
    public partial class T1Q2 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnConvert_Click(object sender, EventArgs e)
        {
            double temp = Convert.ToDouble(txtTemp.Text);
            double result;

            if (rbCtoF.Checked)
            {
                // Celsius to Fahrenheit
                result = (temp * 9 / 5) + 32;
                lblResult.Text = "Temperature in Fahrenheit: " + result;
            }
            else
            {
                // Fahrenheit to Celsius
                result = (temp - 32) * 5 / 9;
                lblResult.Text = "Temperature in Celsius: " + result;
            }
        }
    }
}