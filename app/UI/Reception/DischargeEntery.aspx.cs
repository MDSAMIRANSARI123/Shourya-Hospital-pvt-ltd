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

public partial class UI_Reception_DischargeEntery : System.Web.UI.Page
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
    public void GetDetails()
    {
        if (string.IsNullOrEmpty(opdnotxt.Text))
        {
            Response.Write("<script>alert('Please Enter IPD No')</script>");
            return;
        }

        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand();
        cmd.Connection = con;
        cmd.CommandText = "GetDetailIpd";
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@IPDCode", opdnotxt.Text);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        if (dt.Rows.Count > 0)
        {
            pnamelbl.Text = dt.Rows[0]["PatientName"].ToString();
            dateandtimelbl.Text = dt.Rows[0]["RegisterationDate"].ToString();
            lblmobile.Text = dt.Rows[0]["MobileNo"].ToString();
            genderlbl.Text = dt.Rows[0]["Gender"].ToString();
            agelbl.Text = dt.Rows[0]["Age"].ToString();
            aadharnolbl.Text = dt.Rows[0]["AdharNo"].ToString();
            departmentlbl.Text = dt.Rows[0]["DepartmentName"].ToString();
            doctorlbl.Text = dt.Rows[0]["DoctorName"].ToString();
            lblAddress.Text = dt.Rows[0]["Address"].ToString();
            bloodbrouptxt.Text = dt.Rows[0]["BloodGroup"].ToString();
            allergytxt.Text = dt.Rows[0]["Alergy"].ToString();
            religiontxt.Text = dt.Rows[0]["Relegion"].ToString();
            nationalitytxt.Text = dt.Rows[0]["Nationality"].ToString();
            txtWeight.Text = dt.Rows[0]["Weight"].ToString();
            roomnolbl.Text = dt.Rows[0]["Roomnum"].ToString();
           
           
        }

    }
    protected void btnsearch_Click(object sender, EventArgs e)
    {
        if (opdnotxt.Text != "")
        {
            GetDetails();
        }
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
            cmd.CommandText = "Get_DisInvoiceNo";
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
        GetInvoice();

        if (string.IsNullOrEmpty(opdnotxt.Text))
        {
            Response.Write("<script>alert('Please Enter OPD No')</script>");
            return;
        }

        string oD = txtpurdate.Text.Trim();
        if (oD.Equals(""))
        {
            Response.Write("<script>alert('Please Enter Discharge Date')</script>");
            return;
        }
        DateTime oDate = Convert.ToDateTime("01-01-1900");
        if (oD != "")
        {

            oDate = DateTime.ParseExact(txtpurdate.Text, "dd/MM/yyyy", CultureInfo.InvariantCulture);

        }

        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand();
        cmd.Connection = con;
        cmd.CommandText = "sp_insertDischargeEntery";
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@IpdNo", opdnotxt.Text);
        cmd.Parameters.AddWithValue("@MobileNo", lblmobile.Text);
        cmd.Parameters.AddWithValue("@EnteryDate", oDate);
        cmd.Parameters.AddWithValue("@Diagnosis", txtDiagnosis.Text);
        cmd.Parameters.AddWithValue("@History", txtHistory.Text);
        cmd.Parameters.AddWithValue("@Investigation", txtInvestigation.Text);
        cmd.Parameters.AddWithValue("@Drug", txtDrug.Text);
        cmd.Parameters.AddWithValue("@Advise", txtAdvise.Text);

       con.Open();
        var msg = Convert.ToString(cmd.ExecuteScalar());
        con.Close();
        Response.Write("<script>alert('Save Successfully')</script>");

    }
    public void GetDetail()
    {
        if (!string.IsNullOrEmpty(oInvoiceNo.ToString()))
        {
            SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand();
        cmd.Connection = con;
        cmd.CommandText = "GetDetailDischarge";
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@IPDCode", oInvoiceNo);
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
    }
    protected void btnprint_Click(object sender, EventArgs e)
    {
      
        if (!string.IsNullOrEmpty(oInvoiceNo.ToString()))
        {
            pdformdiv.Visible = false;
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