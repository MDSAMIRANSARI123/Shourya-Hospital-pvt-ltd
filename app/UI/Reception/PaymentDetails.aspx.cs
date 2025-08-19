using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using ControlFreak;
using System.Configuration;
public partial class UI_Reception_PaymentDetails : System.Web.UI.Page
{
    String query = string.Empty;
    string cs = ConfigurationManager.ConnectionStrings["BillingConnection"].ConnectionString;

      protected void Page_Load(object sender, EventArgs e)
    {

       
        if (!IsPostBack)
        {
           
        }
    }


  
    protected void btnView_Click(object sender, EventArgs e)
    {
        // FillGrid();
        FillGridName();
    }
    public void FillGrid()
    {
        if (txtinvoice.Text == "")
        {
            Response.Write("<script>alert('Please Enter InvoiceNo')</script>");
            return;
        }


        String InvoiceNo = Convert.ToString(txtinvoice.Text);

        DataTable dt = new DataTable();
        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand();
        cmd.Connection = con;
        cmd.CommandText = "GetPaymentDetails";
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@InvoiceNo", InvoiceNo);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        da.Fill(dt);
        gvShow.DataSource = dt;
        gvShow.DataBind();


    }

    public void FillGridName()
    {

        if (txtType.Text == "")
        {
            Response.Write("<script>alert('Please Enter MobileNo')</script>");
            return;
        }



        String Userid = Convert.ToString(txtType.Text);

        DataTable dt = new DataTable();
        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand();
        cmd.Connection = con;
        cmd.CommandText = "GetPaymentDetailsName";
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@ledgerName", Userid);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        da.Fill(dt);
        gvShow.DataSource = dt;
        gvShow.DataBind();


    }
    protected void gvShow_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        gvShow.PageIndex = e.NewPageIndex;
        FillGrid();
        FillGridName();
    }
    protected void ImgBtnPrint_Click(object sender, ImageClickEventArgs e)
    {
        Session["ctrl"] = Panel1;
        ClientScript.RegisterStartupScript(this.GetType(), "onclick", "<script language=javascript>window.open('Print.aspx','PrintMe','height=900px,width=500px,scrollbars=1');</script>");
    }

    protected void ImgBtnExcel_Click(object sender, ImageClickEventArgs e)
    {
        ExportPanel1.ExportType = ExportPanel.AppType.Excel;
    }


    protected void txtinvoice_TextChanged(object sender, EventArgs e)
    {
        FillGrid();

    }
    protected void txtType_TextChanged(object sender, EventArgs e)
    {
        FillGridName();
    }
}

