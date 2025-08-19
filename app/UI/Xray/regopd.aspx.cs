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
public partial class UI_Reception_regopd : System.Web.UI.Page
{
    string cs = ConfigurationManager.ConnectionStrings["BillingConnection"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        datetimelbl.Text = DateTime.Now.ToString();
        if (!IsPostBack)
        {
            BindDepartment();
        }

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
    protected void submitbtn_Click(object sender, EventArgs e)
    {  
        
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
        con.Open();
        var msg = Convert.ToString(cmd.ExecuteScalar());
        con.Close();
        Response.Write("<script>alert('" + msg.ToString() + "');window.location.href='regopd.aspx';</script>");
     
    }
    protected void departmentddl_SelectedIndexChanged(object sender, EventArgs e)
    {
        BindDoctor();
    }
}