using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class UI_Admin_mfrmservicetype : System.Web.UI.Page
{
    string cs = ConfigurationManager.ConnectionStrings["BillingConnection"].ConnectionString;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            btnupdate.CssClass = "btn-success";
            submitbtn.CssClass = "btn-success";
            bindGrid();
            oModelId = 0;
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
    protected void submitbtn_Click(object sender, EventArgs e)
    {
        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand();
        cmd.Connection = con;
        cmd.CommandText = "Insert_Servicetype";
        cmd.CommandType = CommandType.StoredProcedure;

        cmd.Parameters.AddWithValue("@servicetype", servicenametxt.Text);
        con.Open();
        var msg = Convert.ToString(cmd.ExecuteScalar());
        con.Close();
        Response.Write("<script>alert('" + msg.ToString() +"');window.location.href='mfrmservicetype.aspx';</script>");
        bindGrid();
    }
    public void bindGrid()
    {
        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand("select * from ServiceTypeMaster", con);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        gvList.DataSource = dt;
        gvList.DataBind();

    }



    protected void btnupdate_Click(object sender, EventArgs e)
    {

        if (string.IsNullOrEmpty(servicenametxt.Text))
        {
            Response.Write("<script>alert('Please Enter Service')</script>");
            return;
        }
        
        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand();
        cmd.Connection = con;
        cmd.CommandText = "Update_Service";
        cmd.CommandType = CommandType.StoredProcedure;
        
        cmd.Parameters.AddWithValue("@ServiceType", servicenametxt.Text);
        cmd.Parameters.AddWithValue("@id", oModelId);
        con.Open();
        var msg = Convert.ToString(cmd.ExecuteScalar());
        con.Close();
        Response.Write("<script>alert('" + msg.ToString() + "');window.location.href='mfrmservicetype.aspx';</script>");
        bindGrid();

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

        Label lbModelNo = (Label)row.Cells[3].FindControl("lblServiceCode");
        if (lbModelNo != null)
        {
            servicenametxt.Text = lbModelNo.Text;
        }


        if (ModelId > 0)
        {

            submitbtn.Enabled = false;
            btnupdate.Enabled = true;
            btnupdate.CssClass = "normal-button";
            submitbtn.CssClass = "grey-button";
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
            cmd.CommandText = "deleteservice";
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@id", oModelId);
            cmd.Parameters.AddWithValue("@ServiceType", GroupId);
           
            con.Open();
            var msg = Convert.ToString(cmd.ExecuteScalar());
            con.Close();

            bindGrid();
        }
    }
   
 
}