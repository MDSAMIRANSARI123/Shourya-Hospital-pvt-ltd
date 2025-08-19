using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class UI_Admin_mfrmservice : System.Web.UI.Page
{
    string cs = ConfigurationManager.ConnectionStrings["BillingConnection"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {

        if (!IsPostBack)
        {

            btnupdate.CssClass = "btn-success";
            btnsave.CssClass = "btn-success";
            oModelId = 0;
            bindGrid();
            servicetype();
        }
    }
    public int oModelId
    {
        get
        {
            return (int)ViewState["oModelId"];
        }
        set
        {
            ViewState["oModelId"] = value;
        }
    }
    protected void servicetype()
    {
        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand("select * from ServiceTypeMaster", con);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        if (dt.Rows.Count > 0)
        {
            servicetpeddl.DataSource = dt;
            servicetpeddl.DataTextField = "ServiceType";
            servicetpeddl.DataValueField = "ServiceType";
            servicetpeddl.DataBind();
            servicetpeddl.Items.Insert(0, "Select Service Type");
        }

    }
    protected void btnsave_Click(object sender, EventArgs e)
    {
        if (string.IsNullOrEmpty(servicecodetxt.Text))
        {
            Response.Write("<script>alert('Please Enter Service  Code')</script>");
            return;
        }
        if (string.IsNullOrEmpty(servicetxt.Text))
        {
            Response.Write("<script>alert('Please Enter Service Name')</script>");
            return;
        }
        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand();
        cmd.Connection = con;
        cmd.CommandText = "Insert_Service";
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@ServiceType", servicetpeddl.SelectedItem.Text);
        cmd.Parameters.AddWithValue("@ServiceCode", servicecodetxt.Text);
        cmd.Parameters.AddWithValue("@ServiceName", servicetxt.Text);
        con.Open();
        var msg = Convert.ToString(cmd.ExecuteScalar());
        con.Close();
        Response.Write("<script>alert('" + msg.ToString() + "');window.location.href='mfrmservice.aspx';</script>");
        bindGrid();
    }
    public void bindGrid()
    {
        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand("select * from Service", con);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        gvList.DataSource = dt;
        gvList.DataBind();

    }
    protected void edit_Click(object sender, EventArgs e)
    {
        int ModelId = 0;
        Button Selectbtn = sender as Button;
        GridViewRow row = (GridViewRow)Selectbtn.NamingContainer;

       
        Button btn = (Button)row.Cells[0].FindControl("edit");


        Label lbModelId = (Label)row.Cells[2].FindControl("lblModelId");
        if (lbModelId != null)
        {
            ModelId = Convert.ToInt32(lbModelId.Text);
            oModelId = Convert.ToInt32(lbModelId.Text);
        }
      

        Label lbModelNo = (Label)row.Cells[3].FindControl("lblServiceCode");
        if (lbModelNo != null)
        {
            servicecodetxt.Text = lbModelNo.Text;
        }

        Label lblServiceName = (Label)row.Cells[4].FindControl("lblServiceName");
        if (lblServiceName != null)
        {
            servicetxt.Text = lblServiceName.Text;
        }
       



       


        if (ModelId > 0)
        {

            btnsave.Enabled = false;
            btnupdate.Enabled = true;
            btnupdate.CssClass = "normal-button";
            btnsave.CssClass = "grey-button";
        }
    }
    protected void delete_Click(object sender, EventArgs e)
    {
        Button Selectbtn = sender as Button;
        GridViewRow row = (GridViewRow)Selectbtn.NamingContainer;

        Label ID = (Label)row.Cells[3].FindControl("lblServiceCode");

        Button btn = (Button)row.Cells[1].FindControl("delete");


        string GroupId = string.Empty;
        if (ID != null)
        {
            GroupId = Convert.ToString(ID.Text);

            SqlConnection con = new SqlConnection(cs);
            SqlCommand cmd = new SqlCommand();
            cmd.Connection = con;
            cmd.CommandText = "deleteserviceNew";
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@id", oModelId);
            cmd.Parameters.AddWithValue("@ServiceCode", GroupId);
           
            con.Open();
            var msg = Convert.ToString(cmd.ExecuteScalar());
            con.Close();

            bindGrid();
        }
    }
    protected void gvList_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        gvList.PageIndex = e.NewPageIndex;
        bindGrid();
    }
    protected void btnupdate_Click(object sender, EventArgs e)
    {

        if (string.IsNullOrEmpty(servicecodetxt.Text))
        {
            Response.Write("<script>alert('Please Enter Service  Code')</script>");
            return;
        }
        if (string.IsNullOrEmpty(servicetxt.Text))
        {
            Response.Write("<script>alert('Please Enter Service Name')</script>");
            return;
        }
        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand();
        cmd.Connection = con;
        cmd.CommandText = "Edit_Service";
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@id", oModelId);
        cmd.Parameters.AddWithValue("@ServiceName", servicetxt.Text);      
       
        con.Open();
        var msg = Convert.ToString(cmd.ExecuteScalar());
        con.Close();
        Response.Write("<script>alert('" + msg.ToString() + "');window.location.href='mfrmservice.aspx';</script>");
        bindGrid();

    }
}