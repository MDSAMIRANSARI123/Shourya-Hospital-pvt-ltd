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

public partial class UI_Reception_Payment : System.Web.UI.Page
{
    String query = string.Empty;
     string cs = ConfigurationManager.ConnectionStrings["BillingConnection"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {

    if (!IsPostBack)
        {
            
        }
    }

    protected void btnSave_Click(object sender, EventArgs e)
    {
        int payId = 0;
        string BillNo = string.Empty;
        decimal BillValue = 0;
        string PurchaseOrSales = string.Empty;
        decimal CashAmount = Convert.ToDecimal(txtCash.Text);
        decimal BankAmount = Convert.ToDecimal(txtChequeAmount.Text);
        decimal TotalAmount = Convert.ToDecimal(txtTotalPaymentValue.Text);
        string PaymentReceive = "";
        string TrasactionType = "";
        String BankId = ddlbank.Text;

        if (BankAmount > 0)
        {
            if (string.IsNullOrEmpty(txtCDate.Text))
            {
                lblShow.Text = "Please enter cheque date";
                return;
            }

            if (string.IsNullOrEmpty(txtChequeNo.Text))
            {
                lblShow.Text = "Please enter cheque no.";
                return;
            }
            if (BankId.Equals(""))
            {
                lblShow.Text = "Please enter bank name";
                return;
            }
        }

        String CDate = DateTime.Now.ToString("dd/MM/yyyy");
        DateTime CurDate = Convert.ToDateTime("01-01-1900");
        if (CDate != "")
        {
            //IFormatProvider provider = new System.Globalization.CultureInfo("en-CA", true);
            //CurDate = DateTime.Parse(CDate, provider, System.Globalization.DateTimeStyles.NoCurrentDateDefault);
            CurDate = DateTime.ParseExact(CDate, "dd/MM/yyyy", CultureInfo.InvariantCulture);
        }

        // lblCurrentDate.Text = CurDate.ToString("dd/MM/yyyy");
        string cD = txtCDate.Text.Trim();
        DateTime cDate = Convert.ToDateTime("01-01-1900");
        string rmks = txtRemks.Text.Trim();

        if (Convert.ToDecimal(lblTotal.Text) != (Convert.ToDecimal(txtCash.Text) + Convert.ToDecimal(txtChequeAmount.Text)))
        {
            lblShow.Text = "Payment amount does't match with total bill amount";
            //String Str = "Payment amount does't match with total bill amount";
            //Label ctr2 = (Label)Page.Master.FindControl("lblMsg");
            //ctr2.Visible = true;
            //ctr2.Text = Str;
            //ctr2.ForeColor = System.Drawing.Color.Blue;
            //ctr2.Attributes.Add("style", "text-decoration:blink");
            return;
        }

        if (cD != "")
        {
        //    IFormatProvider provider1 = new System.Globalization.CultureInfo("en-CA", true);
        //    cDate = DateTime.Parse(cD, provider1, System.Globalization.DateTimeStyles.NoCurrentDateDefault);
            cDate = DateTime.ParseExact(cD, "dd/MM/yyyy", CultureInfo.InvariantCulture);
 
        }


        int CashId = 0;
        if (CashAmount > 0)
        {
            CashId = 3;
        }
        string ChequeNo = "";

        if (txtChequeNo.Text != "")
        {
            ChequeNo = txtChequeNo.Text;
        }


        if (BankId.Equals(""))
        {
            BankId = "";
        }

        else
        {
            BankId = ddlbank.Text;

        }

        string LedgerId = "";

        if (txtType.Text != "")
        {
            LedgerId = Convert.ToString(txtType.Text);
        }


        SqlConnection connection = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand();
      
        SqlTransaction myTrans;
        cmd.Connection = connection;
        connection.Open();
        myTrans = connection.BeginTransaction();
        cmd.Transaction = myTrans;
        try
        {
            if (btnSave.Text == "Save")
            {
                cmd.Parameters.Clear();
                cmd.CommandText = "InsertPartyPaymentMasters";
                cmd.CommandType = CommandType.StoredProcedure;

               
                cmd.Parameters.AddWithValue("@SalesUplineUserId", "Admin");
                cmd.Parameters.AddWithValue("@PurUserId", LedgerId);
                cmd.Parameters.AddWithValue("@RPPdate", CurDate);
                cmd.Parameters.AddWithValue("@RPCashId", CashId);

                cmd.Parameters.AddWithValue("@RPBankId", BankId);
                cmd.Parameters.AddWithValue("@ChequeNo", ChequeNo);
                cmd.Parameters.AddWithValue("@ChequeDate", cDate);
                cmd.Parameters.AddWithValue("@RPBankAmount", BankAmount);
                cmd.Parameters.AddWithValue("@RPCashAmount", CashAmount);
                cmd.Parameters.AddWithValue("@TotalAmount", TotalAmount);
                cmd.Parameters.AddWithValue("@invoiceno", BillNo);

                cmd.Parameters.AddWithValue("@remks", rmks);

                object o = cmd.ExecuteScalar();
                string msg = o.ToString();
                if (msg == "Unexpected Error occured !")
                {
                    myTrans.Rollback();
                    return;
                }
                else
                {
                    payId = Convert.ToInt32(msg);
                }

                foreach (GridViewRow rw in gvShow.Rows)
                {
                    bool chk = ((CheckBox)gvShow.Rows[Convert.ToInt32(rw.RowIndex)].Cells[0].FindControl("cbId")).Checked;
                    if (chk)
                    {
                        Label lblBillNo = (Label)gvShow.Rows[Convert.ToInt32(rw.RowIndex)].Cells[3].FindControl("lblBillNo");
                        TextBox lblBillValue = (TextBox)gvShow.Rows[Convert.ToInt32(rw.RowIndex)].Cells[2].FindControl("txtPayAmount");
                        if (lblBillValue != null && lblBillNo != null)
                        {
                            BillNo = Convert.ToString(lblBillNo.Text);
                            BillValue = Convert.ToDecimal(lblBillValue.Text);

                            cmd.Parameters.Clear();
                            cmd.CommandText = "InsertIntoPartyPaymentDetail";
                            cmd.CommandType = CommandType.StoredProcedure;
                            cmd.Parameters.AddWithValue("@PayId", payId);
                            cmd.Parameters.AddWithValue("@BillNo", BillNo);
                            cmd.Parameters.AddWithValue("@PayAmount", BillValue);
                         

                            object o1 = cmd.ExecuteScalar();
                            msg = o1.ToString();
                        }

                    }
                }

                myTrans.Commit();

                Clear();


                cmd.Parameters.Clear();
                ScriptManager.RegisterStartupScript(this, this.GetType(), "javascript", "javascript:alert('" + msg + "');", true);

            }

        }
        catch (Exception ex)
        {
            myTrans.Rollback();
            Response.Redirect("Error.aspx?exp=" + ex.Message.ToString());
        }


    }


    public void Display_Grid()
    {
        DataTable dt_pinDetails = new DataTable();
        if (txtType.Text != "")
        {
            string Party;
            string PartyId = string.Empty;
            string Cust = txtType.Text;
            PartyId = Convert.ToString(Cust);
            SqlConnection connection = new SqlConnection(cs);
            SqlCommand cmd = new SqlCommand();
            cmd.Connection = connection;
            cmd.CommandText = "Get_BillDetails";
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@PurUserId", PartyId);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            da.Fill(dt_pinDetails);
            gvShow.DataSource = dt_pinDetails;
            gvShow.DataBind();
        }
        else
        {
            gvShow.DataSource = dt_pinDetails;
            gvShow.DataBind();
        }


    }
 


    protected void txtCash_TextChanged(object sender, EventArgs e)
    {
        txtTotalPaymentValue.Text = (Convert.ToDecimal(txtCash.Text) + Convert.ToDecimal(txtChequeAmount.Text)).ToString();
    }
    protected void txtChequeAmount_TextChanged(object sender, EventArgs e)
    {
        txtCash.Text = (Convert.ToDecimal(lblTotal.Text) - Convert.ToDecimal(txtChequeAmount.Text)).ToString();
        txtTotalPaymentValue.Text = (Convert.ToDecimal(txtCash.Text) + Convert.ToDecimal(txtChequeAmount.Text)).ToString();
    }
    protected void ddlLedgerName_SelectedIndexChanged(object sender, EventArgs e)
    {

    }
    protected void cbId_CheckedChanged(object sender, EventArgs e)
    {
        decimal BillValue = 0;
        string str = string.Empty;
        string BillNo = string.Empty;

        foreach (GridViewRow rw in gvShow.Rows)
        {

            bool chk = ((CheckBox)gvShow.Rows[Convert.ToInt32(rw.RowIndex)].Cells[0].FindControl("cbId")).Checked;
            if (chk)
            {
                Label lblBillValue = (Label)gvShow.Rows[Convert.ToInt32(rw.RowIndex)].Cells[2].FindControl("lblBillValue");
                if (lblBillValue != null)
                {

                    TextBox txPayAmount = (TextBox)gvShow.Rows[Convert.ToInt32(rw.RowIndex)].Cells[1].FindControl("txtPayAmount");
                    if (string.IsNullOrEmpty(txPayAmount.Text))
                    {
                        txPayAmount.Text = lblBillValue.Text;

                    }
                    BillValue += Convert.ToDecimal(txPayAmount.Text);
                }
                lblTotal.Text = Convert.ToString(BillValue);


            }
            else
            {
                TextBox txPayAmount = (TextBox)gvShow.Rows[Convert.ToInt32(rw.RowIndex)].Cells[1].FindControl("txtPayAmount");
                if (txPayAmount != null)
                {
                    txPayAmount.Text = string.Empty;
                }
            }
        }


    }
    protected void txtPayAmount_TextChanged(object sender, EventArgs e)
    {
        decimal BillValue = 0;
        foreach (GridViewRow rw in gvShow.Rows)
        {
            TextBox txPayAmount = (TextBox)gvShow.Rows[Convert.ToInt32(rw.RowIndex)].Cells[1].FindControl("txtPayAmount");
            Label lbBillValue = (Label)gvShow.Rows[Convert.ToInt32(rw.RowIndex)].Cells[2].FindControl("lblBillValue");

            if (!string.IsNullOrEmpty(txPayAmount.Text))
            {
                if (Convert.ToDecimal(txPayAmount.Text) > Convert.ToDecimal(lbBillValue.Text))
                {
                    lblShow.Text = "Payment amount should'nt greater than bill amount";
                    lblTotal.Text = "0.00";
                    return;
                }
                else
                {

                    BillValue += Convert.ToDecimal(txPayAmount.Text);
                }
            }
        }
        lblTotal.Text = Convert.ToString(BillValue);
    }


  
    public void Clear()
    {
        //loadCustomerName();
        txtType.Text = string.Empty;
        lblTotal.Text = "0.00";
        ddlbank.Text = "";
        txtChequeAmount.Text = string.Empty;
        txtChequeNo.Text = string.Empty;
        txtCash.Text = string.Empty;
        txtCDate.Text = string.Empty;
        txtTotalPaymentValue.Text = string.Empty;
        txtRemks.Text = string.Empty;
        lblShow.Text = string.Empty;
        DataTable dt_pinDetails = new DataTable();
        gvShow.DataSource = null;
        gvShow.DataBind();
    }


    protected void txtType_TextChanged(object sender, EventArgs e)
    {
        Display_Grid();
    }
}



