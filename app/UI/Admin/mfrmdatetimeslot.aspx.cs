using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
public partial class UI_Admin_mfrmdatetimeavailability : System.Web.UI.Page
{
    string cs = ConfigurationManager.ConnectionStrings["BillingConnection"].ConnectionString;
    static string str1 = string.Empty;
 
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            FillBlankDataTable();
            oInvoiceNo = string.Empty;
        }

    }
    public void GetDetail()
    {
        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand("select * from DoctorMaster where MobileNo='"+txtmobile.Text+"'",con);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        if (dt.Rows.Count > 0)
        {
            txtName.Text = dt.Rows[0]["DoctorName"].ToString();
            txtExpertise.Text = dt.Rows[0]["Expertise"].ToString();

        }

    }
    public string oInvoiceNo
    {
        set { ViewState["oInvoiceNo"] = value; }
        get { return (string)ViewState["oInvoiceNo"]; }
    }
    public void FillBlankDataTable()
    {
        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand();
        cmd.Connection = con;
        cmd.CommandText = "BlankPurchaseTable";
        cmd.CommandType = CommandType.StoredProcedure;
        SqlDataAdapter da = new SqlDataAdapter(cmd);

        DataTable BlankDataTable = new DataTable();
        da.Fill(BlankDataTable);
        oDataTable = BlankDataTable;
        gvPaymentReceive.DataSource = oDataTable.DefaultView;
        gvPaymentReceive.DataBind();
      
    }
    public DataTable oDataTable
    {
        get
        {
            return (DataTable)ViewState["oDataTable"];
        }
        set
        {
            ViewState["oDataTable"] = value;
        }
    }
    protected void btnAdd_Click(object sender, EventArgs e)
    {
        DataRow newPaymentRow = oDataTable.NewRow();
        newPaymentRow["Days"] = dayddl.SelectedItem.Text;

        newPaymentRow["FromTimeHour"] = hourddl.SelectedItem.Text;

        newPaymentRow["FromTimeMinute"] = minuteddl.SelectedItem.Text;
        newPaymentRow["DurationFrom"] = apddl.SelectedItem.Text;
        newPaymentRow["ToTimeHour"] = DropDownList1.SelectedItem.Text;
        newPaymentRow["ToTimeMinute"] = DropDownList2.SelectedItem.Text;

        newPaymentRow["DurationTo"] = DropDownList3.SelectedItem.Text;
     
        //foreach (DataRow dRow in oDataTable.Rows)
        //{
        //    if (Convert.ToString(dRow["GroupName"]).Equals(ddlGroup.SelectedItem.Text) && Convert.ToString(dRow["ModelNo"]).Equals(ddlModel.SelectedItem.Text) && Convert.ToString(dRow["BrandName"]).Equals(ddlBrand.SelectedItem.Text) && Convert.ToString(dRow["UnitName"]).Equals(ddlUnit.SelectedItem.Text) && Convert.ToDecimal(dRow["Specification"]).Equals(Convert.ToDecimal(txtSpe.Text)))
        //    {
        //        ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "javascript:alert('Item Already Added !');", true);
        //        return;
        //    }

        //}
        if (oDataTable.Rows.Count > 0)
        {
            if (oDataTable.Rows[0][2].ToString() == "")
            {
                oDataTable.Rows[0].Delete();
                oDataTable.AcceptChanges();
            }
        }

        oDataTable.Rows.Add(newPaymentRow);
        gvPaymentReceive.DataSource = oDataTable;
        gvPaymentReceive.DataBind();
    }
    protected void edit_Click(object sender, EventArgs e)
    {

        Button Selectbtn = sender as Button;
        GridViewRow row = (GridViewRow)Selectbtn.NamingContainer;

        Button btn = (Button)row.Cells[0].FindControl("edit");
        Label lblDays = (Label)row.Cells[2].FindControl("lblDays");

        Label lblFromTimeHour = (Label)row.Cells[3].FindControl("lblFromTimeHour");
        Label lblFromTimeMinute = (Label)row.Cells[4].FindControl("lblFromTimeMinute");
        Label lblDurationFrom = (Label)row.Cells[5].FindControl("lblDurationFrom");

        Label lblToTimeHour = (Label)row.Cells[6].FindControl("lblToTimeHour");
        Label lblToTimeMinute = (Label)row.Cells[7].FindControl("lblToTimeMinute");

        Label lblDurationTo = (Label)row.Cells[8].FindControl("lblDurationTo");
       



      
        if (lblDays != null)
        {
           dayddl.SelectedItem.Text=lblDays.Text;
           hourddl.SelectedItem.Text = lblFromTimeHour.Text;
           minuteddl.SelectedItem.Text = lblFromTimeMinute.Text;
           apddl.SelectedItem.Text = lblDurationFrom.Text;
           DropDownList1.SelectedItem.Text = lblToTimeHour.Text;
           DropDownList2.SelectedItem.Text = lblToTimeMinute.Text;
           DropDownList3.SelectedItem.Text = lblDurationTo.Text;
          
        }


        Label lblID = (Label)row.Cells[2].FindControl("lblDays");

          string id = string.Empty;
          if (lblID != null)
          {
              id = Convert.ToString(lblID.Text);

              oDataTable.Rows[Convert.ToInt32(row.RowIndex)].Delete();
              oDataTable.AcceptChanges();

              gvPaymentReceive.DataSource = oDataTable;
              gvPaymentReceive.DataBind();
          }
        }
    
    protected void btnDelete_Click(object sender, EventArgs e)
    {
        Button btn = sender as Button;
        GridViewRow row = (GridViewRow)btn.NamingContainer;
        Label lblID = (Label)row.Cells[2].FindControl("lblDays");
     
        string id = string.Empty;
        if (lblID != null)
        {
            id = Convert.ToString(lblID.Text);

            oDataTable.Rows[Convert.ToInt32(row.RowIndex)].Delete();
            oDataTable.AcceptChanges();
            //decimal glValue = 0;
          



            gvPaymentReceive.DataSource = oDataTable;
            gvPaymentReceive.DataBind();

        }
    }
    protected void btnsave_Click(object sender, EventArgs e)
    {


        string Days = string.Empty;

        string FromTimeHour = string.Empty;
        string FromTimeMinute = string.Empty;
        string DurationFrom = string.Empty;
        string ToTimeHour = string.Empty;
        string ToTimeMinute = string.Empty;
        string DurationTo = string.Empty;

        //SqlTransaction MyTransaction;
        //MyTransaction = connection.BeginTransaction();
        //cmd.Connection = connection;
        //cmd.Transaction = MyTransaction;

        if(string.IsNullOrEmpty(txtmobile.Text))
        {
            Response.Write("<script>alert('Please Enter Doctor ID')</script>");
            return;
        }
        if (string.IsNullOrEmpty(oInvoiceNo.ToString()))
        {
            SqlConnection con = new SqlConnection(cs);
            SqlCommand cmd = new SqlCommand();
            cmd.Parameters.Clear();
            cmd.CommandText = "";
            cmd.Connection = con;
            //  connection.Open();
            cmd.CommandText = "Get_InvoiceNo";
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


        try
        {

            SqlConnection con = new SqlConnection(cs);
            SqlCommand cmd = new SqlCommand();
            cmd.Connection = con;
            cmd.CommandText = "sp_insertDoctorTimingMaster";
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@UserName",txtmobile.Text);
            con.Open();
            string Str =Convert.ToString(cmd.ExecuteScalar());
            con.Close();
            int PChallanId = 0;
            if (Str == " invoice no. already exist !!" || Str == "Failled !! Try again.")
            {
                return;
            }
            else
            {
                PChallanId = Convert.ToInt32(Str);
            }





            for (int i = 0; i < oDataTable.Rows.Count; i++)
            {

                if (oDataTable.Rows[i][2].ToString().Trim() == "&nbsp;" || oDataTable.Rows[i][2].ToString().Trim() == "")
                {
                    Days = "";
                }
                else
                {
                    Days = Convert.ToString(oDataTable.Rows[i][2].ToString().Trim());
                }
                if (oDataTable.Rows[i][3].ToString().Trim() == "&nbsp;" || oDataTable.Rows[i][3].ToString().Trim() == "")
                {
                    FromTimeHour = "";
                }
                else
                {
                    FromTimeHour = Convert.ToString(oDataTable.Rows[i][3].ToString().Trim());
                }

                if (oDataTable.Rows[i][4].ToString().Trim() == "&nbsp;" || oDataTable.Rows[i][4].ToString().Trim() == "")
                {
                    FromTimeMinute = "";
                }
                else
                {
                    FromTimeMinute = Convert.ToString(oDataTable.Rows[i][4].ToString().Trim());
                }

                if (oDataTable.Rows[i][5].ToString().Trim() == "&nbsp;" || oDataTable.Rows[i][5].ToString().Trim() == "")
                {
                    DurationFrom = "";
                }
                else
                {
                    DurationFrom = Convert.ToString(oDataTable.Rows[i][5].ToString().Trim());
                }

                if (oDataTable.Rows[i][6].ToString().Trim() == "&nbsp;" || oDataTable.Rows[i][6].ToString().Trim() == "")
                {
                    ToTimeHour = "";
                }
                else
                {
                    ToTimeHour = Convert.ToString(oDataTable.Rows[i][6].ToString().Trim());
                }

         
                if (oDataTable.Rows[i][7].ToString().Trim() == "&nbsp;" || oDataTable.Rows[i][7].ToString().Trim() == "")
                {
                    ToTimeMinute = "";
                }
                else
                {
                    ToTimeMinute = Convert.ToString(oDataTable.Rows[i][7].ToString().Trim());
                }

                if (oDataTable.Rows[i][8].ToString().Trim() == "&nbsp;" || oDataTable.Rows[i][8].ToString().Trim() == "")
                {
                    DurationTo = "";
                }
                else
                {
                    DurationTo = Convert.ToString(oDataTable.Rows[i][8].ToString().Trim());
                }
                SqlConnection cons = new SqlConnection(cs);
                SqlCommand cmds = new SqlCommand();
                cmds.Connection = cons;
                cmds.CommandText = "sp_insertDoctorTimingDetail";
                cmds.CommandType = CommandType.StoredProcedure;
                cmds.Parameters.AddWithValue("@PurchaseId", PChallanId);
                cmds.Parameters.AddWithValue("@Days", Days);
                cmds.Parameters.AddWithValue("@FromTimeHour", FromTimeHour);
                cmds.Parameters.AddWithValue("@FromTimeMinute", FromTimeMinute);
                cmds.Parameters.AddWithValue("@DurationFrom", DurationFrom);
                cmds.Parameters.AddWithValue("@ToTimeHour", ToTimeHour);
                cmds.Parameters.AddWithValue("@ToTimeMinute", ToTimeMinute);
                cmds.Parameters.AddWithValue("@DurationTo", DurationTo);
                cmds.Parameters.AddWithValue("@InvoiceNo", oInvoiceNo);
                cons.Open();
                str1 = Convert.ToString(cmds.ExecuteScalar());
                cons.Close();
            }
            ClearAll();
            //MyTransaction.Commit();


            Response.Write("<script>alert('" + str1.ToString() + "');window.location.href='mfrmdatetimeslot.aspx';</script>");




        }

        catch (Exception ex)
        {
            //MyTransaction.Rollback();

            Label ctr2 = (Label)Page.Master.FindControl("lblMsg");
            ctr2.Visible = true;
            ctr2.Text = ex.ToString();
            ctr2.ForeColor = System.Drawing.Color.Red;
        }

    }


    //  MyTransaction.Commit();


    //Label ctr11 = (Label)Page.Master.FindControl("lblMsg");
    //ctr11.Visible = true;
    //ctr11.Attributes.Add("style", "text-decoration:blink");
    //ctr11.Text = "Save Successfully";
    //ctr11.ForeColor = System.Drawing.Color.Green;
















    public void Clear()
    {
    }
    public void ClearAll()
    {
        //  ddlwhtype.SelectedIndex = 0;
        FillBlankDataTable();
        txtmobile.Text = string.Empty;
        txtName.Text = string.Empty;
        txtExpertise.Text = string.Empty;
    }


    protected void txtmobile_TextChanged(object sender, EventArgs e)
    {
        if (txtmobile.Text != "")
        {
            GetDetail();
        }
    }
}