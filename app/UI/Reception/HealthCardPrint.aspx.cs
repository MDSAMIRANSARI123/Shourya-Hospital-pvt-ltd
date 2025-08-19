using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Globalization;
using ControlFreak;

public partial class UI_Reception_HealthCardPrint_ : System.Web.UI.Page
{
    string cs = ConfigurationManager.ConnectionStrings["BillingConnection"].ConnectionString;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            GetDetail();
        }
    }
    public void GetDetail()
    {
       
            SqlConnection con = new SqlConnection(cs);
            SqlCommand cmd = new SqlCommand();
            cmd.Connection = con;
            cmd.CommandText = "GetDetailhealthcardMobile";
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@IPDCode", Request.QueryString["rstid"].ToString());
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            if (dt.Rows.Count > 0)
            {
                lblcustomers.Text = dt.Rows[0]["PatientName"].ToString();
                lblinvd.Text = dt.Rows[0]["EnteryDate"].ToString();
                lblmobileno.Text = dt.Rows[0]["PatientMobile"].ToString();
                addresslbl.Text = dt.Rows[0]["PatientAddress"].ToString();

                lblinvno.Text = dt.Rows[0]["HealthCode"].ToString();
            }
        
    }
    protected void ImgBtnExcel_Click(object sender, ImageClickEventArgs e)
    {
        ExportPanel1.ExportType = ExportPanel.AppType.Excel;

    }
    protected void ImgBtnPrint_Click(object sender, ImageClickEventArgs e)
    {
        Session["ctrl"] = Panel2;
        ClientScript.RegisterStartupScript(this.GetType(), "onclick", "<script language=javascript>window.open('Print.aspx','PrintMe','height=900px,width=500px,scrollbars=1');</script>");
    }
}