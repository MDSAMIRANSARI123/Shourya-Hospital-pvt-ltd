using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class loginaccount : System.Web.UI.Page
{
    string cs = ConfigurationManager.ConnectionStrings["BillingConnection"].ConnectionString;
    static string str1 = string.Empty;
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void btnsubmit_Click(object sender, EventArgs e)
    {
        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand("select * from logincredentials where userid='" + useridtxt.Text + "' and password='" + passwordtxt.Text + "'", con);
        SqlDataAdapter da = new SqlDataAdapter(cmd);

        DataTable UDT = new DataTable();
        da.Fill(UDT);
        if (UDT.Rows.Count > 0)
        {
            Session["email"] = UDT.Rows[0]["email"].ToString();
            Session["name"] = UDT.Rows[0]["fname"].ToString() + " " + UDT.Rows[0]["lname"].ToString();
            Session["uid"] = UDT.Rows[0]["uid"].ToString();
            Response.Redirect("user/Default.aspx");

        }
        else
        {
            lblmsg.Text = "Invalid username or password";

        }
    }
}