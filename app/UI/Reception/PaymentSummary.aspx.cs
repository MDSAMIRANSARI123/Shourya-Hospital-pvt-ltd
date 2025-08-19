using System;
using System.Collections;

using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using ControlFreak;
using System.Configuration;
public partial class UI_Reception_PaymentSummary : System.Web.UI.Page
{

    String query = string.Empty;
    SqlCommand cmd = new SqlCommand();
    string cs = ConfigurationManager.ConnectionStrings["BillingConnection"].ConnectionString;
    string BranchCode = string.Empty;
    //  int FyearId = 0;
    decimal m = 0;
    decimal n = 0;
    decimal o = 0;

    protected void Page_Load(object sender, EventArgs e)
    {
        //BranchCode = Convert.ToString(Session["login"]);



        if (!IsPostBack)
        {
            ShowAll();
        }
    }
    //protected void btnView_Click(object sender, EventArgs e)
    //{
    //    ShowAll();
    //}


    private void ShowAll()
    {
        SqlConnection con = new SqlConnection(cs);
        cmd.Connection = con;
        cmd.CommandText = "getCustomerMaxDueDetails";
        cmd.CommandType = CommandType.StoredProcedure;

        //cmd.Parameters.AddWithValue("@SaleUplineUserId", BranchCode);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);



        gvList.DataSource = dt;
        gvList.DataBind();


    }
    private void invoieDetail()
    {
        SqlConnection connection = new SqlConnection(cs);
        DataTable dt = new DataTable();
        try
        {
            cmd.Parameters.Clear();
            cmd.Connection = connection;
            cmd.CommandText = "";
            string name = txtinvoice.Text;
            cmd.CommandText = "getCustomerMaxDueDetailsName";
            cmd.CommandType = CommandType.StoredProcedure;
            //  cmd.Parameters.AddWithValue("@SaleUplineUserId", BranchCode);
            cmd.Parameters.AddWithValue("@invoiceno", name);
            SqlDataAdapter da = new SqlDataAdapter(cmd);

            da.Fill(dt);

            gvList.DataSource = dt;
            gvList.DataBind();
        }
        catch (Exception EX)
        {
            throw EX;
        }
    }
    private void Customerdetail()
    {
        SqlConnection connection = new SqlConnection(cs);

        DataTable dt = new DataTable();
        try
        {
            cmd.Parameters.Clear();
            cmd.Connection = connection;
            cmd.CommandText = "";
            string name = txtType.Text;
            cmd.CommandText = "getCustomerMaxDueDetailsNameD";
            cmd.CommandType = CommandType.StoredProcedure;
            //    cmd.Parameters.AddWithValue("@SaleUplineUserId", BranchCode);
            cmd.Parameters.AddWithValue("@ledgerName", name);

            SqlDataAdapter da = new SqlDataAdapter(cmd);

            da.Fill(dt);

            gvList.DataSource = dt;
            gvList.DataBind();
        }
        catch (Exception EX)
        {
            throw EX;
        }
    }
    protected void gvList_RowDataBound(object sender, GridViewRowEventArgs e)
    {

        if (e.Row.RowType == DataControlRowType.DataRow)
        {

            Label Salary = (Label)e.Row.FindControl("lblNetAmount");

            //Label lblUnitsInStock = (Label)e.Row.FindControl("lblUnitsInStock");

            m = m + decimal.Parse(Salary.Text);

            Label SalaryP = (Label)e.Row.FindControl("lblPaymentAmount");

            //Label lblUnitsInStock = (Label)e.Row.FindControl("lblUnitsInStock");

            n = n + decimal.Parse(SalaryP.Text);


            Label Salaryd = (Label)e.Row.FindControl("lblDueAmount");

            //Label lblUnitsInStock = (Label)e.Row.FindControl("lblUnitsInStock");

            o = o + decimal.Parse(Salaryd.Text);

            //Label lblTotalPrice = (Label)e.Row.FindControl("Salary");

            //lblTotalPrice.Text = m.ToString();

            //Table tb = new Table();
            txtnetbillamount.Text = m.ToString();
            txtpaidamount.Text = n.ToString();
            txtdueamount.Text = o.ToString();

            // Session["Level10"] = m.ToString();
        }






    }

    protected void ImgBtnPrint_Click(object sender, ImageClickEventArgs e)
    {
        Session["ctrl"] = Panel1;
        ClientScript.RegisterStartupScript(this.GetType(), "onclick", "<script language=javascript>window.open('Print.aspx','PrintMe','height=900px,width=500px,scrollbars=1');</script>");
    }

    protected void ImgBtnExcel_Click(object sender, ImageClickEventArgs e)
    {
        ExportPanel1.ExportType = ExportPanel.AppType.Excel;
    }

    protected void txtinvoice_TextChanged(object sender, EventArgs e)
    {
        if (txtinvoice.Text != "")
        {
            invoieDetail();
        }
    }
    protected void txtType_TextChanged(object sender, EventArgs e)
    {
        if (txtType.Text != "")
        {
            Customerdetail();
        }
    }
}