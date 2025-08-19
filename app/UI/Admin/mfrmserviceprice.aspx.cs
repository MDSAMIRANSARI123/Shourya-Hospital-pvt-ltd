using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;


public partial class UI_Admin_mfrmserviceprice : System.Web.UI.Page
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
            ServiceDetail();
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
        SqlCommand cmd = new SqlCommand("select distinct(ServiceType) from Service", con);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        if (dt.Rows.Count > 0)
        {
            servicetypeddl.DataSource = dt;
            servicetypeddl.DataTextField = "ServiceType";
            servicetypeddl.DataValueField = "ServiceType";
            servicetypeddl.DataBind();
            servicetypeddl.Items.Insert(0, "Select Service Type");
        }

    }
    public void ServiceDetail()
    {
        SqlConnection con1 = new SqlConnection(cs);
        SqlCommand cmd1 = new SqlCommand("select distinct(ServiceName) from Service ", con1);
        SqlDataAdapter da1 = new SqlDataAdapter(cmd1);
        DataTable dt1 = new DataTable();
        da1.Fill(dt1);
        if (dt1.Rows.Count > 0)
        {
            serviceddl.DataSource = dt1;
            serviceddl.DataTextField = "ServiceName";
            serviceddl.DataValueField = "ServiceName";
            serviceddl.DataBind();
            serviceddl.Items.Insert(0, "Select Service");
        }

    }
   
    protected void serviceddl_SelectedIndexChanged(object sender, EventArgs e)
    {
        GetDetail();
    }
    public void GetDetail()
    {
        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand("select * from Service where ServiceCode ='" + serviceddl.SelectedValue.ToString() + "'", con);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        if (dt.Rows.Count > 0)
        {
            serviucelbl.Text = dt.Rows[0]["ServiceCode"].ToString();
        }
    }
    protected void btnsave_Click(object sender, EventArgs e)
    {
        string Service = serviceddl.SelectedItem.Text;
        if (Service.Equals("Select Service"))
        {
            Response.Write("<script>alert('Please Enter Service Name')</script>");
            return;
        }
        string ServiceType = servicetypeddl.SelectedItem.Text;
        if (ServiceType.Equals("SelectServiceType"))
        {
            Response.Write("<script>alert('Please Enter Service Type')</script>");
            return;
        }
        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand();
        cmd.Connection = con;
        cmd.CommandText = "Insert_ServicePrice";
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@ServiceCode", serviceddl.SelectedValue.ToString());
        cmd.Parameters.AddWithValue("@ServiceName", serviceddl.SelectedItem.Text);
        cmd.Parameters.AddWithValue("@Price", Convert.ToDecimal(pricetxt.Text));
        cmd.Parameters.AddWithValue("@ServiceType", servicetypeddl.SelectedItem.Text);
      
    
        con.Open();
        var msg = Convert.ToString(cmd.ExecuteScalar());
        con.Close();
        Response.Write("<script>alert('" + msg.ToString() + "');window.location.href='mfrmserviceprice.aspx';</script>");
        bindGrid();
    }
    public void bindGrid()
    {
        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand("select * from ServicePrice", con);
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
        Label lblServiceCode = (Label)row.Cells[3].FindControl("lblServiceCode");
        if (lblServiceCode != null)
        {
            serviucelbl.Text = lblServiceCode.Text;
           
        }


        Label lblServiceName = (Label)row.Cells[4].FindControl("lblServiceName");
        if (lblServiceName != null)
        {
            serviceddl.SelectedItem.Text = lblServiceName.Text;
        }
        Label lblPrice = (Label)row.Cells[5].FindControl("lblPrice");
        if (lblPrice != null)
        {
            pricetxt.Text = lblPrice.Text;
        }
        Label lblServiceType = (Label)row.Cells[6].FindControl("lblServiceType");
        if (lblPrice != null)
        {
             servicetypeddl.SelectedItem.Text = lblServiceType.Text;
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

        Label ID = (Label)row.Cells[3].FindControl("lblServiceCode");

        Button btn = (Button)row.Cells[1].FindControl("delete");


        string GroupId = string.Empty;
        if (ID != null)
        {
            GroupId = Convert.ToString(ID.Text);

           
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

        string Service = serviceddl.SelectedItem.Text;
        if (Service.Equals("Select Service"))
        {
            Response.Write("<script>alert('Please Enter Service Name')</script>");
            return;
        }
       
        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand();
        cmd.Connection = con;
        cmd.CommandText = "Update_ServicePrice";
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@ServiceCode", serviucelbl.Text);
        cmd.Parameters.AddWithValue("@ServiceName", serviceddl.SelectedItem.Text);
        cmd.Parameters.AddWithValue("@Price", Convert.ToDecimal(pricetxt.Text));
        cmd.Parameters.AddWithValue("@ServiceType", servicetypeddl.SelectedItem.Text);
      
        cmd.Parameters.AddWithValue("@id", oModelId);
        con.Open();
        var msg = Convert.ToString(cmd.ExecuteScalar());
        con.Close();
        Response.Write("<script>alert('" + msg.ToString() + "');window.location.href='mfrmserviceprice.aspx';</script>");
        bindGrid();

    }
    protected void servicetypeddl_SelectedIndexChanged(object sender, EventArgs e)
    {
        ServiceDetail();
    }
   
}