using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace firstproject
{
    public partial class addition : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void addbtn_Click(object sender, EventArgs e)
        {
            int n1, n2;
            n1 = Convert.ToInt32(num1.Text);
            n2 = Convert.ToInt32(num2.Text);
            int r = n1 + n2;
            resultlabel.Text = r.ToString();

        }

        protected void resetbtn_Click(object sender, EventArgs e)
        {
            num1.Text = " ";
            num2.Text = " ";
            resultlabel.Text = " ";
        }

        protected void subbtn_Click(object sender, EventArgs e)
        {
            int n1, n2;
            n1 = Convert.ToInt32(num1.Text);
            n2 = Convert.ToInt32(num2.Text);
            int r = n1 - n2;
            resultlabel.Text = r.ToString();

        }

        protected void mulbtn_Click(object sender, EventArgs e)
        {
            int n1, n2;
            n1 = Convert.ToInt32(num1.Text);
            n2 = Convert.ToInt32(num2.Text);
            int r = n1 * n2;
            resultlabel.Text = r.ToString();
        }

        protected void divbtn_Click(object sender, EventArgs e)
        {
            int n1, n2;
            n1 = Convert.ToInt32(num1.Text);
            n2 = Convert.ToInt32(num2.Text);
            int r = n1 / n2;
            resultlabel.Text = r.ToString();
        }
    }
}