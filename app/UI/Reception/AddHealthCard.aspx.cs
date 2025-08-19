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

public partial class UI_Reception_AddHealthCard : System.Web.UI.Page
{
    string cs = ConfigurationManager.ConnectionStrings["BillingConnection"].ConnectionString;
 

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            oInvoiceNo = string.Empty;
            print.Visible = false;
        }
    }
    public string oInvoiceNo
    {
        set { ViewState["oInvoiceNo"] = value; }
        get { return (string)ViewState["oInvoiceNo"]; }
    }
    public void GetInvoice()
    {
        if (string.IsNullOrEmpty(oInvoiceNo.ToString()))
        {
            SqlConnection con = new SqlConnection(cs);
            SqlCommand cmd = new SqlCommand();
            cmd.Connection = con;
            cmd.Parameters.Clear();
            cmd.CommandText = "";
            //  connection.Open();
            cmd.CommandText = "Get_InvoiceNoHealthcard";
            cmd.CommandType = CommandType.StoredProcedure;


            SqlParameter Inv = new SqlParameter("@InvoiceNo", SqlDbType.NVarChar);
            Inv.Size = 50;
            Inv.Direction = ParameterDirection.Output; // This is important!   Output Parameters
            cmd.Parameters.Add(Inv);
            con.Open();
            Object Obj2 = cmd.ExecuteScalar();
            con.Close();
            oInvoiceNo = Convert.ToString(cmd.Parameters["@InvoiceNo"].Value);
            if (string.IsNullOrEmpty(oInvoiceNo.ToString()))
            {
                // MyTransaction.Rollback();
                return;

            }
            //connection.Close();


        }
    }
    protected void btnsave_Click(object sender, EventArgs e)
    {
        if (string.IsNullOrEmpty(nametxt.Text))
        {
            Response.Write("<script>alert('Please Enter Patient Name')</script>");
            return;
        }


        if (string.IsNullOrEmpty(mobiletxt.Text))
        {
            Response.Write("<script>alert('Please Enter Patient Mobile')</script>");
            return;
        }

        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand();
        cmd.Connection = con;
        cmd.CommandText = "sp_insertHeaLthCard";
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@PatientName",nametxt.Text);
        cmd.Parameters.AddWithValue("@MobileNo", mobiletxt.Text);
        cmd.Parameters.AddWithValue("@PatientAddress",txtAddress.Text);
        cmd.Parameters.AddWithValue("@DiscountPercent", Convert.ToDecimal(txtcommission.Text));
        con.Open();
        var msg = Convert.ToString(cmd.ExecuteScalar());
        con.Close();
        Response.Write("<script>alert('" + msg.ToString() + "')</script>");
    }
    public void GetDetail()
    {
        if (!string.IsNullOrEmpty(oInvoiceNo.ToString()))
        {
            SqlConnection con = new SqlConnection(cs);
            SqlCommand cmd = new SqlCommand();
            cmd.Connection = con;
            cmd.CommandText = "GetDetailhealthcard";
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@IPDCode", oInvoiceNo);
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
    }
    protected void btnprint_Click(object sender, EventArgs e)
    {

        GetInvoice();
        if (!string.IsNullOrEmpty(oInvoiceNo.ToString()))
        {

            print.Visible = true;
            GetDetail();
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