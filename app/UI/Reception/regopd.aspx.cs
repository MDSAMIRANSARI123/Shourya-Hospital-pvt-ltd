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
public partial class UI_Reception_regopd : System.Web.UI.Page
{
    string cs = ConfigurationManager.ConnectionStrings["BillingConnection"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        DateTime timeUtc = System.DateTime.UtcNow;
        TimeZoneInfo cstZone = TimeZoneInfo.FindSystemTimeZoneById("India Standard Time");
        DateTime cstTime = TimeZoneInfo.ConvertTimeFromUtc(timeUtc, cstZone);
        DateTime cstTime1 = TimeZoneInfo.ConvertTimeFromUtc(timeUtc, cstZone);

        datetimelbl.Text = cstTime.ToString("dd/MM/yyyy hh:mm:ss");
        // 

       
        if (!IsPostBack)
        {
            BindDepartment();
            oInvoiceNo = string.Empty;      
            formdiv.Visible = true;
            printdiv.Visible = false;
            regdatetxt.Text = cstTime1.ToString("dd/MM/yyyy");

            //private static TimeZoneInfo INDIAN_ZONE=TimeZoneInfo.FindSystemTimeZoneById("IndiaStandardTime");
            //Time indianTime=TimeZoneInfo.ConvertTimeFromUtc(DateTime.UtcNow,INDIAN_ZONE);
        }

    }
    public string oInvoiceNo
    {
        set { ViewState["oInvoiceNo"] = value; }
        get { return (string)ViewState["oInvoiceNo"]; }
    }
    public void BindDepartment()
    {
        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand("select * from Department",con);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        if (dt.Rows.Count > 0)
        {
            departmentddl.DataSource = dt;
            departmentddl.DataValueField = "DepartmentCode";
            departmentddl.DataTextField = "DepartmentName";
            departmentddl.DataBind();
            departmentddl.Items.Insert(0, "Choose Department");

        }

        
    }
    public void BindDoctor()
    {
        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand("select * from DoctorMaster where DepartmentCode='"+departmentddl.SelectedValue.ToString()+"'", con);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        if (dt.Rows.Count > 0)
        {
            doctorddl.DataSource = dt;
            doctorddl.DataValueField = "MobileNo";
            doctorddl.DataTextField = "DoctorName";
            doctorddl.DataBind();
            doctorddl.Items.Insert(0, "Choose Doctor");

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
            cmd.CommandText = "Get_InvoiceNoPatient";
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
    protected void submitbtn_Click(object sender, EventArgs e)
    {

        GetInvoice();

        string oD = regdatetxt.Text.Trim();
        if (oD.Equals(""))
        {
              Response.Write("<script>alert('Please Enter Registeration Date')</script>");
            return;
        }
        DateTime oDate = Convert.ToDateTime("01-01-1900");
        if (oD != "")
        {

            oDate = DateTime.ParseExact(regdatetxt.Text, "dd/MM/yyyy", CultureInfo.InvariantCulture);

        }

        if (string.IsNullOrEmpty(nametxt.Text))
        {
            Response.Write("<script>alert('Please Enter Patient  Name')</script>");
            return;
        }
        if (string.IsNullOrEmpty(agetxt.Text))
        {
            Response.Write("<script>alert('Please Enter Patient Age')</script>");
            return;
        }

        string Gender = genderddl.SelectedItem.Text;
        if(Gender.Equals("Select Gender"))
        {
             Response.Write("<script>alert('Please select Gender')</script>");
            return;
        }
        if(string.IsNullOrEmpty(mobilenotxt.Text))
        {  Response.Write("<script>alert('Please Enter MobileNo')</script>");
            return;
        }

        string Department = departmentddl.SelectedItem.Text;
        if(Department.Equals("Choose Department"))
        { Response.Write("<script>alert('Please Select Department')</script>");
            return;
        }
        string Doctor =doctorddl.SelectedItem.Text;
        if(Doctor.Equals("Choose Doctor"))
        {Response.Write("<script>alert('Please Select Doctor')</script>");
            return;
        }
        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand();
        cmd.Connection = con;
        cmd.CommandText = "Insert_PatientRegisteration";
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@RegDate", oDate);
        cmd.Parameters.AddWithValue("@NumberOfvisit", Convert.ToInt32(visittxt.Text));
        cmd.Parameters.AddWithValue("@PatientName",nametxt.Text);
        cmd.Parameters.AddWithValue("@Age", agetxt.Text);
        cmd.Parameters.AddWithValue("@Gender", genderddl.SelectedItem.Text);
        cmd.Parameters.AddWithValue("@MobileNo", mobilenotxt.Text);
        cmd.Parameters.AddWithValue("@Department",departmentddl.SelectedValue.ToString());
        cmd.Parameters.AddWithValue("@DoctorName", doctorddl.SelectedValue.ToString());
        cmd.Parameters.AddWithValue("@Address", addresstxt.Text);
        cmd.Parameters.AddWithValue("@AdharNo",paadharcardnotxt.Text);
        cmd.Parameters.AddWithValue("@Weight", weighttxt.Text);
        con.Open();
        var msg = Convert.ToString(cmd.ExecuteScalar());
        con.Close();
        Response.Write("<script>alert('" + msg.ToString() + "')</script>");
     
    }
    protected void departmentddl_SelectedIndexChanged(object sender, EventArgs e)
    {
        BindDoctor();
    }
    protected void btnprint_Click(object sender, EventArgs e)
    {
        if (!string.IsNullOrEmpty(oInvoiceNo.ToString()))
        {
            formdiv.Visible = false;
            printdiv.Visible = true;
            GetDetails();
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
    public void GetDetails()
    {
        if (!string.IsNullOrEmpty(oInvoiceNo.ToString()))
        {
            SqlConnection con = new SqlConnection(cs);
            SqlCommand cmd = new SqlCommand();
            cmd.Connection = con;
            cmd.CommandText = "GetDetail";
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@id", Convert.ToInt32(oInvoiceNo));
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
                lblAddress.Text = dt.Rows[0]["Address"].ToString();
                lblDepartment.Text = dt.Rows[0]["DepartmentName"].ToString();
                lbldoctor.Text = dt.Rows[0]["DoctorName"].ToString();
                lblinvno.Text = dt.Rows[0]["id"].ToString();
               // lbladhar.Text = dt.Rows[0]["AdharNo"].ToString();
                weihjtlbl.Text = dt.Rows[0]["Weight"].ToString();
            }
        }
    }
}