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
public partial class UI_Reception_patientadmissionform : System.Web.UI.Page
{
    string cs = ConfigurationManager.ConnectionStrings["BillingConnection"].ConnectionString;
 
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            oInvoiceNo = string.Empty;
            print.Visible = false;
            roomtype();
        }
    }
    public void roomtype()
    {

        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand("select * from tblroomno", con);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        if (dt.Rows.Count > 0)
        {
            roomnoddl.DataSource = dt;
            roomnoddl.DataTextField = "roomnum";
            roomnoddl.DataValueField = "roomnum";
            roomnoddl.DataBind();
            roomnoddl.Items.Insert(0, "Choose RoomNo");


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
            Response.Write("<script>alert('Please Enter OPD No')</script>");
            return;
        }

        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand();
        cmd.Connection = con;
        cmd.CommandText = "GetDetail";
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@id", Convert.ToInt32(opdnotxt.Text));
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
            //lblweight.Text = dt.Rows[0]["Weight"].ToString();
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
            cmd.CommandText = "Get_InvoiceNoIPddetail";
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
        
        if (string.IsNullOrEmpty(opdnotxt.Text))
        {
            Response.Write("<script>alert('Please Enter OPD No')</script>");
            return;
        }

        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand();
        cmd.Connection = con;
        cmd.CommandText = "sp_insertIpdRegisteration";
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@InvoiceNo", Convert.ToInt32(opdnotxt.Text));
        cmd.Parameters.AddWithValue("@MobileNo", lblmobile.Text);
        cmd.Parameters.AddWithValue("@BloodGroup", bloodbrouptxt.Text);
        cmd.Parameters.AddWithValue("@Alergy", allergytxt.Text);
        cmd.Parameters.AddWithValue("@relegion", religiontxt.Text);
        cmd.Parameters.AddWithValue("@Nationality", nationalitytxt.Text);
        cmd.Parameters.AddWithValue("@Weight", txtWeight.Text);
        cmd.Parameters.AddWithValue("@Roomnum", roomnoddl.SelectedItem.Text);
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
            cmd.CommandText = "GetDetailIpd";
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@IPDCode", oInvoiceNo);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            if (dt.Rows.Count > 0)
            {
                lblinvno.Text = dt.Rows[0]["IPDCode"].ToString();
                lblinvd.Text = dt.Rows[0]["RegisterationDate"].ToString();
                lblopd.Text = dt.Rows[0]["InvoiceNo"].ToString();
                lblcustomers.Text = dt.Rows[0]["PatientName"].ToString();
                lblbgroup.Text = dt.Rows[0]["BloodGroup"].ToString();
               
                lblGender.Text = dt.Rows[0]["Gender"].ToString();
                lblWeight.Text = dt.Rows[0]["Weight"].ToString();
                lblallergy.Text = dt.Rows[0]["Alergy"].ToString();
                lblNationality.Text = dt.Rows[0]["Nationality"].ToString();
                lblmobileno.Text = dt.Rows[0]["MobileNo"].ToString();
                lblAge.Text = dt.Rows[0]["Age"].ToString();
                addresslbl.Text = dt.Rows[0]["Address"].ToString();
                lbldoctor.Text = dt.Rows[0]["DoctorName"].ToString();
                lblDepartment.Text = dt.Rows[0]["DepartmentName"].ToString();
                lblroomnum.Text = dt.Rows[0]["Roomnum"].ToString();
              
               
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