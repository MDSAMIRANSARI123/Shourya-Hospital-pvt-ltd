using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class loginreception : System.Web.UI.Page
{
    string cs = ConfigurationManager.ConnectionStrings["BillingConnection"].ConnectionString;
    static string str1 = string.Empty;
    protected void Page_Load(object sender, EventArgs e)
    {
        String MemberID = String.Empty;
        String MemberName = String.Empty;
        String MemberRole = String.Empty;
        MemberID = Convert.ToString(Request.QueryString["userid"]);
        MemberName = Convert.ToString(Request.QueryString["logtype"]);
        MemberRole = Convert.ToString(Request.QueryString["status"]);
        Session["userid"] = MemberID;
        Session["logtype"] = MemberName;
        Session["status"] = MemberRole;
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
            Session["userid"] = UDT.Rows[0]["userid"].ToString();
            Session["logtype"] = UDT.Rows[0]["logtype"].ToString();
            Session["status"] = UDT.Rows[0]["status"].ToString();
            Response.Redirect("UI/Reception/dashboard.aspx");
        }
        else
        {
            lblmsg.Text = "Invalid username or password";
        }
    }
}