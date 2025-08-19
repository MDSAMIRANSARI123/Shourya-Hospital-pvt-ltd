using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class UI_Reception_reception : System.Web.UI.MasterPage
{
    public static String MemID = String.Empty;
    public static String MemName = String.Empty;
    public static String MemRole = String.Empty;

    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["BillingConnection"].ToString());

    protected void Page_Load(object sender, EventArgs e)
    {
        if ((Session["userid"] == null) || (Session["logtype"] == null) || (Session["status"] == null))
        {
           Response.Redirect("../../login.aspx");
        }
        else
        {
            MemID = Session["userid"].ToString();
            MemName = Session["logtype"].ToString();
            MemRole = Session["status"].ToString();
        }
    }
}
