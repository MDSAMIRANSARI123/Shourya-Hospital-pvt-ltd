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
public partial class UI_Reception_Patienlistopd : System.Web.UI.Page
{
    string cs = ConfigurationManager.ConnectionStrings["BillingConnection"].ConnectionString;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
          
            bindGrid();
           
        }

    }
    public void bindGrid()
    {
        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand();
        cmd.Connection = con;
        cmd.CommandText = "GetDetailAllopd";
        cmd.CommandType = CommandType.StoredProcedure;

        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        if (dt.Rows.Count > 0)
        {
            gvList.DataSource = dt;
            gvList.DataBind();

        }
    }
   
    public void bindGrids()
    {
        string oD = txtpurdate.Text.Trim();
        if (oD.Equals(""))
        {
            Response.Write("<script>alert('Please Enter Date')</script>");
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
        cmd.CommandText = "GetDetailAllopdDate";
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@fromdate", oDate);
    

        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        if (dt.Rows.Count > 0)
        {
            gvList.DataSource = dt;
            gvList.DataBind();

        }
    }
    protected void gvList_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        gvList.PageIndex = e.NewPageIndex;
        bindGrid();
        bindGrids();
    }
    protected void btnsearch_Click(object sender, EventArgs e)
    {
        bindGrids();

    }
}