using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;
using System.Data;
using ControlFreak;


public partial class UI_Reception_DischargeDetail : System.Web.UI.Page
{
    string cs = ConfigurationManager.ConnectionStrings["BillingConnection"].ConnectionString;


    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            GetDetails();
        }
    }
    public void GetDetails()
    {

        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand();
        cmd.Connection = con;
        cmd.CommandText = "GetDetailDischarge";
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@IPDCode", Request.QueryString["rstid"].ToString());
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        if (dt.Rows.Count > 0)
        {
            lblcustomers.Text = dt.Rows[0]["PatientName"].ToString();
            lblinvd.Text = dt.Rows[0]["RegisterationDate"].ToString();
            lblmobileno.Text = dt.Rows[0]["MobileNo"].ToString();
            lblGender.Text = dt.Rows[0]["Gender"].ToString();
            lblAge.Text = dt.Rows[0]["Age"].ToString();
            addresslbl.Text = dt.Rows[0]["Address"].ToString();
            lblDepartment.Text = dt.Rows[0]["DepartmentName"].ToString();
            lbldoctor.Text = dt.Rows[0]["DoctorName"].ToString();
            lblinvno.Text = dt.Rows[0]["IPDCode"].ToString();
            lblNationality.Text = dt.Rows[0]["Nationality"].ToString();
            lblbgroup.Text = dt.Rows[0]["BloodGroup"].ToString();
            lblallergy.Text = dt.Rows[0]["Alergy"].ToString();
            lblWeight.Text = dt.Rows[0]["Weight"].ToString();
            lbldischarge.Text = dt.Rows[0]["InvoiceNo"].ToString();
            lblDischargeDate.Text = dt.Rows[0]["DischargeDate"].ToString();
            lblDiagnosis.Text = dt.Rows[0]["Diagnosis"].ToString();
            lblHistory.Text = dt.Rows[0]["History"].ToString();
            lblInvestigation.Text = dt.Rows[0]["Investigation"].ToString();
            lblDrugs.Text = dt.Rows[0]["Drug"].ToString();
            lblAdvise.Text = dt.Rows[0]["Advise"].ToString();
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