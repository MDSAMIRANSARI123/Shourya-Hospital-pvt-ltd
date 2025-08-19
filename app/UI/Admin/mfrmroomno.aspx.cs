using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class app_UI_Admin_mfrmroomno : System.Web.UI.Page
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
    protected void btnsave_Click(object sender, EventArgs e)
    {
        //if (string.IsNullOrEmpty(roomtypenoddl.SelectedItem.Text))
        //{
        //    Response.Write("<script>alert('Please Enter Department Code')</script>");
        //    return;
        //}
        //if (string.IsNullOrEmpty(txtroomno.Text))
        //{
        //    Response.Write("<script>alert('Please Enter Department Name')</script>");
        //    return;
        //}
        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand();
        cmd.Connection = con;
        cmd.CommandText = "Insert_roomno";
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@roomtype", roomtypenoddl.SelectedItem.Text);
        cmd.Parameters.AddWithValue("@roomnum", txtroomno.Text);
        con.Open();
        var msg = Convert.ToString(cmd.ExecuteScalar());
        con.Close();
        Response.Write("<script>alert('" + msg.ToString() + "');window.location.href='mfrmroomno.aspx';</script>");
        bindGrid();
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
  
    public void bindGrid()
    {
        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand("select * from tblroomno", con);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        gvList.DataSource = dt;
        gvList.DataBind();

    }
  
    protected void gvList_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        gvList.PageIndex = e.NewPageIndex;
        bindGrid();
    }


    protected void edit_Click(object sender, EventArgs e)
    {
        int ModelId = 0;
        Button Selectbtn = sender as Button;
        GridViewRow row = (GridViewRow)Selectbtn.NamingContainer;

       
        Button btn = (Button)row.Cells[0].FindControl("edit");


        Label lbModelId = (Label)row.Cells[1].FindControl("lblModelId");
        if (lbModelId != null)
        {
            ModelId = Convert.ToInt32(lbModelId.Text);
            oModelId = Convert.ToInt32(lbModelId.Text);
        }

        Label lblRoomType = (Label)row.Cells[2].FindControl("lblRoomType");
        if (lblRoomType != null)
        {
            roomtypenoddl.SelectedItem.Text = lblRoomType.Text;
        }

        Label lblRoomNo = (Label)row.Cells[3].FindControl("lblRoomNo");
        if (lblRoomNo != null)
        {
            txtroomno.Text = lblRoomNo.Text;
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
        Label ID = (Label)row.Cells[2].FindControl("lblRoomNo");
        Button btn = (Button)row.Cells[1].FindControl("delete");


        string GroupId = string.Empty;
        if (ID != null)
        {
            GroupId = Convert.ToString(ID.Text);

            SqlConnection con = new SqlConnection(cs);
            SqlCommand cmd = new SqlCommand();
            cmd.Connection = con;
            cmd.CommandText = "deleteroom";
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@id", oModelId);
            cmd.Parameters.AddWithValue("@roomnum", GroupId);
          
            con.Open();
            var msg = Convert.ToString(cmd.ExecuteScalar());
            con.Close();

            bindGrid();
        }
    }
    protected void btnupdate_Click(object sender, EventArgs e)
    {


        if (string.IsNullOrEmpty(txtroomno.Text))
        {
            Response.Write("<script>alert('Please Enter Room No')</script>");
            return;
        }
       
        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand();
        cmd.Connection = con;
        cmd.CommandText = "Update_Room";
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@id", oModelId);
        cmd.Parameters.AddWithValue("@roomtype", roomtypenoddl.SelectedItem.Text);
        cmd.Parameters.AddWithValue("@roomnum", txtroomno.Text);

        con.Open();
        var msg = Convert.ToString(cmd.ExecuteScalar());
        con.Close();
        Response.Write("<script>alert('" + msg.ToString() + "');window.location.href='mfrmroomno.aspx';</script>");
        bindGrid();


    }
}