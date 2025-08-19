using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class UI_Admin_mfrmdepartment : System.Web.UI.Page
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
    protected void btnsave_Click(object sender, EventArgs e)
    {
        if (string.IsNullOrEmpty(txtCode.Text))
        {
            Response.Write("<script>alert('Please Enter Department Code')</script>");
            return;
        }
        if (string.IsNullOrEmpty(txtDepartment.Text))
        {
            Response.Write("<script>alert('Please Enter Department Name')</script>");
            return;
        }
        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand();
        cmd.Connection = con;
        cmd.CommandText = "Insert_Department";
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@DepartmentCode", txtCode.Text);
        cmd.Parameters.AddWithValue("@DepartmentName",   txtDepartment.Text);
        con.Open();
        var msg = Convert.ToString(cmd.ExecuteScalar());
        con.Close();
        Response.Write("<script>alert('" + msg.ToString() + "');window.location.href='mfrmdepartment.aspx';</script>");
        bindGrid();
    }
    public void bindGrid()
    {
        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand("select * from Department", con);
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

        //Label ID = (Label)row.Cells[2].FindControl("lblItemGroupId");
        Button btn = (Button)row.Cells[0].FindControl("edit");


        Label lbModelId = (Label)row.Cells[2].FindControl("lblModelId");
        if (lbModelId != null)
        {
            ModelId = Convert.ToInt32(lbModelId.Text);
            oModelId = Convert.ToInt32(lbModelId.Text);
        }

        Label lbModelNo = (Label)row.Cells[3].FindControl("lblDepartmentCode");
        if (lbModelNo != null)
        {
            txtCode.Text = lbModelNo.Text;
        }

        Label lblDepartmentName = (Label)row.Cells[4].FindControl("lblDepartmentName");
        if (lblDepartmentName != null)
        {
               txtDepartment.Text = lblDepartmentName.Text;
        }



        //   3 ItemId,4 ItemCode,5 ItemGroupName,6 ItemGroupId,7 BrandName,8 BrandId,9 Specification,10 UnitId,(Convert(nvarchar(50),Specification) + ' ' + UnitName)11 Speci,
        //12 SerialNo,13 ModelNo,14 ManufactureName,15 BlockName,16 BlockId,17 PurchasePrice,18 SalesPrice,19 Date,20 WarrantyPeriodText,21 WarrantyPeriod,
        //ItemTypeName,CatName,Warehouse,Status,ItemImagePath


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

        Label ID = (Label)row.Cells[3].FindControl("lblDepartmentCode");

        Button btn = (Button)row.Cells[1].FindControl("delete");


        string GroupId = string.Empty;
        if (ID != null)
        {
            GroupId = Convert.ToString(ID.Text);

            SqlConnection con = new SqlConnection(cs);
            SqlCommand cmd = new SqlCommand();
            cmd.Connection = con;
            cmd.CommandText = "deletedepartment";
            cmd.CommandType = CommandType.StoredProcedure;

            cmd.Parameters.AddWithValue("@DepartmentCode", GroupId);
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

        if (string.IsNullOrEmpty(txtCode.Text))
        {
            Response.Write("<script>alert('Please Enter Department Code')</script>");
            return;
        }
        if (string.IsNullOrEmpty(txtDepartment.Text))
        {
            Response.Write("<script>alert('Please Enter Department Name')</script>");
            return;
        }
        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand();
        cmd.Connection = con;
        cmd.CommandText = "Update_department";
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@DepartmentCode", txtCode.Text);
        cmd.Parameters.AddWithValue("@DepartmentName", txtDepartment.Text);
        cmd.Parameters.AddWithValue("@id", oModelId);
        con.Open();
        var msg = Convert.ToString(cmd.ExecuteScalar());
        con.Close();
        Response.Write("<script>alert('" + msg.ToString() + "');window.location.href='mfrmdepartment.aspx';</script>");
        bindGrid();

    }
}