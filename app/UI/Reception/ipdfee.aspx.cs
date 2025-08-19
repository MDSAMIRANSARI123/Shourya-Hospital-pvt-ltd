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
using ControlFreak;
public partial class UI_Reception_ipdfee : System.Web.UI.Page
{
    string cs = ConfigurationManager.ConnectionStrings["BillingConnection"].ConnectionString;
    static string str1 = string.Empty;

    protected void Page_Load(object sender, EventArgs e)
    {

        if (!IsPostBack)
        {
            FillBlankDataTable();
            BindService();
            oGrossTotal = 0;
            oVatTotal = 0;
            oNetTotal = 0;
            oVatTotals = 0;
            print.Visible = false;
            oInvoiceNo = string.Empty;
        }

        getReport();
    }
    protected void opdnotxt_TextChanged(object sender, EventArgs e)
    {
        if (opdnotxt.Text != "")
        {
            GetDetails();
            AdvancedAmount();

        }

    }
    public string oInvoiceNo
    {
        set { ViewState["oInvoiceNo"] = value; }
        get { return (string)ViewState["oInvoiceNo"]; }
    }
    public decimal oGrossTotal
    {
        get
        {
            return (decimal)ViewState["oGrossTotal"];
        }
        set
        {
            ViewState["oGrossTotal"] = value;
        }
    }
    public decimal oVatTotal
    {
        get
        {
            return (decimal)ViewState["oVatTotal"];
        }
        set
        {
            ViewState["oVatTotal"] = value;
        }
    }
    public decimal oVatTotals
    {
        get
        {
            return (decimal)ViewState["oVatTotals"];
        }
        set
        {
            ViewState["oVatTotals"] = value;
        }
    }

    public decimal oNetTotal
    {
        get
        {
            return (decimal)ViewState["oNetTotal"];
        }
        set
        {
            ViewState["oNetTotal"] = value;
        }
    }
    public void FillBlankDataTable()
    {
        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand();
        cmd.Connection = con;
        cmd.CommandText = "BlankPurchaseTables";
        cmd.CommandType = CommandType.StoredProcedure;
        SqlDataAdapter da = new SqlDataAdapter(cmd);

        DataTable BlankDataTable = new DataTable();
        da.Fill(BlankDataTable);
        oDataTable = BlankDataTable;
        gvPaymentReceive.DataSource = oDataTable.DefaultView;
        gvPaymentReceive.DataBind();

    }
    public void AdvancedAmount()
    {

        if (string.IsNullOrEmpty(opdnotxt.Text))
        {
            Response.Write("<script>alert('Please Enter IPD No')</script>");
            return;
        }
        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand("select isnull(Sum(AdvancedAmount),0)AdvancedAmount from IpdAdvancedAmount where IpdNo='" + opdnotxt.Text + "'", con);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        if (dt.Rows.Count > 0)
        {
            txtAdvancedAmount.Text = dt.Rows[0]["AdvancedAmount"].ToString();
        }
    }
    public void GetDetails()
    {
        if (string.IsNullOrEmpty(opdnotxt.Text))
        {
            Response.Write("<script>alert('Please Enter IPD No')</script>");
            return;
        }

        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand();
        cmd.Connection = con;
        cmd.CommandText = "GetDetailIpd";
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@IPDCode", opdnotxt.Text);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        if (dt.Rows.Count > 0)
        {
            pnamelbl.Text = dt.Rows[0]["PatientName"].ToString();
            lblopdtime.Text = dt.Rows[0]["RegisterationDate"].ToString();
            lblmobile.Text = dt.Rows[0]["MobileNo"].ToString();
            genderlbl.Text = dt.Rows[0]["Gender"].ToString();
            agelbl.Text = dt.Rows[0]["Age"].ToString();
            aadharnolbl.Text = dt.Rows[0]["AdharNo"].ToString();
            departmentlbl.Text = dt.Rows[0]["DepartmentName"].ToString();
            doctorlbl.Text = dt.Rows[0]["DoctorName"].ToString();
            roomnumlbl.Text = dt.Rows[0]["Roomnum"].ToString();
        }

    }
    public void BindService()
    {
        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand("select * from ServicePrice", con);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        if (dt.Rows.Count > 0)
        {
            serviceddl.DataSource = dt;
            serviceddl.DataTextField = "ServiceName";
            serviceddl.DataValueField = "ServiceCode";
            serviceddl.DataBind();
            serviceddl.Items.Insert(0, "Choose Service");


        }
    }
    protected void edit_Click(object sender, EventArgs e)
    {
        Button Selectbtn = sender as Button;
        GridViewRow row = (GridViewRow)Selectbtn.NamingContainer;

        Button btn = (Button)row.Cells[0].FindControl("edit");


        Label ModelNo = (Label)row.Cells[2].FindControl("lblModel");
        Label Qty = (Label)row.Cells[3].FindControl("lblQuantity");
        Label Rate = (Label)row.Cells[4].FindControl("lblRate");
        Label Amount = (Label)row.Cells[5].FindControl("lblTotalAmount");

        Label Discountper = (Label)row.Cells[6].FindControl("lbldiscountper");
        Label Gst = (Label)row.Cells[9].FindControl("lblGst");
        Label IGst = (Label)row.Cells[11].FindControl("lbliGst");





        decimal discper = 0;
        decimal Qtys = 0;
        decimal igstper = 0;
        string ModelNos = String.Empty;
        decimal GstPer = 0;

        if (ModelNo != null)
        {
            ModelNos = Convert.ToString(ModelNo.Text);
            serviceddl.SelectedItem.Text = ModelNos.ToString();
            discper = Convert.ToDecimal(Discountper.Text);
            txtdiscountPer.Text = discper.ToString();

            Qtys = Convert.ToDecimal(Qty.Text);
            txtQty.Text = Qtys.ToString();
            txtRate.Text = Rate.Text.ToString();
            GstPer = Convert.ToDecimal(Gst.Text);
            TxtGst.Text = GstPer.ToString();
            igstper = Convert.ToDecimal(IGst.Text);
            txtigst.Text = igstper.ToString();
            //iCSTID = Convert.ToInt32(CSTID.Text);
            //ccdCST.SelectedValue = iCSTID.ToString();
        }

        Label lblID = (Label)row.Cells[2].FindControl("lblModel");
        decimal val = 0;
        decimal GrossA = 0;
        decimal GstA = 0;
        decimal igst = 0;
        Label GstAmountD = (Label)row.Cells[10].FindControl("lblGstAmount");

        Label NetAmntD = (Label)row.Cells[13].FindControl("lblNetDiscount");
        Label GrossAmount = (Label)row.Cells[8].FindControl("lblgrossAmount");
        Label IgstAmount = (Label)row.Cells[12].FindControl("lbliGstAmount");


        if (GrossAmount != null)
        {
            GrossA = Convert.ToDecimal(GrossAmount.Text);
        }
        if (IgstAmount != null)
        {
            igst = Convert.ToDecimal(IgstAmount.Text);
        }
        if (NetAmntD != null)
        {
            val = Convert.ToDecimal(NetAmntD.Text);
        }
        if (GstAmountD != null)
        {
            GstA = Convert.ToDecimal(GstAmountD.Text);
        }
        string id = string.Empty;
        if (lblID != null)
        {
            id = Convert.ToString(lblID.Text);

            oDataTable.Rows[Convert.ToInt32(row.RowIndex)].Delete();
            oDataTable.AcceptChanges();
            //decimal glValue = 0;
            oGrossTotal = Convert.ToDecimal(lblGrossAmount.Text);
            oGrossTotal -= GrossA;

            lblGrossAmount.Text = oGrossTotal.ToString();
            lblGrossAmount.Text = Convert.ToString(oGrossTotal.ToString());
            oVatTotal = Convert.ToDecimal(lblVatAmount.Text);
            oVatTotal -= GstA;
            lblVatAmount.Text = oVatTotal.ToString();
            lblVatAmount.Text = Convert.ToString(oVatTotal.ToString());

            oVatTotals = Convert.ToDecimal(lbligst.Text);
            oVatTotals -= igst;
            lbligst.Text = oVatTotals.ToString();
            lbligst.Text = Convert.ToString(oVatTotals.ToString());

            oNetTotal = Convert.ToDecimal(lblNetAmount.Text);
            oNetTotal -= val;
            lblNetAmount.Text = oNetTotal.ToString();
            lblNetAmount.Text = Convert.ToString(oNetTotal.ToString());







            gvPaymentReceive.DataSource = oDataTable;
            gvPaymentReceive.DataBind();

        }

    }

    protected void btnDelete_Click(object sender, EventArgs e)
    {

        Button btn = sender as Button;
        GridViewRow row = (GridViewRow)btn.NamingContainer;
        Label lblID = (Label)row.Cells[2].FindControl("lblModel");
        decimal val = 0;
        decimal GrossA = 0;
        decimal GstA = 0;
        decimal igst = 0;
        Label GstAmountD = (Label)row.Cells[10].FindControl("lblGstAmount");

        Label NetAmntD = (Label)row.Cells[13].FindControl("lblNetDiscount");
        Label GrossAmount = (Label)row.Cells[8].FindControl("lblgrossAmount");
        Label IgstAmount = (Label)row.Cells[12].FindControl("lbliGstAmount");

        if (GrossAmount != null)
        {
            GrossA = Convert.ToDecimal(GrossAmount.Text);
        }
        if (IgstAmount != null)
        {
            igst = Convert.ToDecimal(IgstAmount.Text);
        }
        if (NetAmntD != null)
        {
            val = Convert.ToDecimal(NetAmntD.Text);
        }
        if (GstAmountD != null)
        {
            GstA = Convert.ToDecimal(GstAmountD.Text);
        }
        string id = string.Empty;
        if (lblID != null)
        {
            id = Convert.ToString(lblID.Text);

            oDataTable.Rows[Convert.ToInt32(row.RowIndex)].Delete();
            oDataTable.AcceptChanges();
            //decimal glValue = 0;
            oGrossTotal = Convert.ToDecimal(lblGrossAmount.Text);
            oGrossTotal -= GrossA;

            lblGrossAmount.Text = oGrossTotal.ToString();
            lblGrossAmount.Text = Convert.ToString(oGrossTotal.ToString());
            oVatTotal = Convert.ToDecimal(lblVatAmount.Text);
            oVatTotal -= GstA;
            lblVatAmount.Text = oVatTotal.ToString();
            lblVatAmount.Text = Convert.ToString(oVatTotal.ToString());
            oVatTotals = Convert.ToDecimal(lbligst.Text);
            oVatTotals -= igst;
            lbligst.Text = oVatTotals.ToString();
            lbligst.Text = Convert.ToString(oVatTotals.ToString());


            oNetTotal = Convert.ToDecimal(lblNetAmount.Text);
            oNetTotal -= val;
            lblNetAmount.Text = oNetTotal.ToString();
            lblNetAmount.Text = Convert.ToString(oNetTotal.ToString());




            gvPaymentReceive.DataSource = oDataTable;
            gvPaymentReceive.DataBind();

        }
    }
    protected void txtRateses_TextChanged(object sender, EventArgs e)
    {



        if (txtRateses.Text != "")
        {
            decimal SalesPrice = Convert.ToDecimal(txtRate.Text);
            decimal total = 100 + Convert.ToDecimal(txtRateses.Text);
            decimal final = (SalesPrice * 100) / total;
            txtRate.Text = final.ToString();
        }
    }
    public void ServiceDetail()
    {
        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand("select * from ServicePrice where ServiceCode='" + serviceddl.SelectedValue.ToString() + "'", con);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        if (dt.Rows.Count > 0)
        {
            txtRate.Text = dt.Rows[0]["Price"].ToString();
        }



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


    protected void addbtn_Click(object sender, EventArgs e)
    {
        string service = serviceddl.SelectedItem.Text;
        if (service.Equals("Choose Service"))
        {
            Response.Write("<script>alert('Please Enter Service Name')</script>");
            return;

        }


        decimal Quantity = Convert.ToDecimal(txtQty.Text);

        decimal Rate = Convert.ToDecimal(txtRate.Text);

        decimal discountper = Convert.ToDecimal(txtdiscountPer.Text);

        decimal Gstpercent = Convert.ToDecimal(TxtGst.Text);

        decimal igstpercent = Convert.ToDecimal(txtigst.Text);
        DataRow newPaymentRow = oDataTable.NewRow();

        decimal Qty = Convert.ToDecimal(txtQty.Text.Trim());


        decimal Amount = 0;
        Amount = Qty * Rate;
        //lblTotal.Text = Amount.ToString();
        newPaymentRow["Service"] = service;


        newPaymentRow["Qty"] = Qty;
        newPaymentRow["ItemRate"] = Rate;
        newPaymentRow["TotalAmount"] = Amount;
        newPaymentRow["DiscountPercent"] = discountper;


        newPaymentRow["DiscountAmount"] = Amount * Convert.ToDecimal(discountper) / 100;
        newPaymentRow["GrossAmounts"] = (Amount - ((Amount * Convert.ToDecimal(discountper) / 100)));

        if (TxtGst.Text != "0.00")
        {
            newPaymentRow["Gst"] = Gstpercent;
        }
        else if (txtigst.Text != "0.00")
        {
            newPaymentRow["Gst"] = igstpercent;
        }
        else
        {
            newPaymentRow["Gst"] = Gstpercent;
        }
        newPaymentRow["GstAmount"] = (Amount - ((Amount * Convert.ToDecimal(discountper) / 100))) * (Convert.ToDecimal(Gstpercent) / 100);
        newPaymentRow["igstpercent"] = igstpercent;
        newPaymentRow["igstAmount"] = (Amount - ((Amount * Convert.ToDecimal(discountper) / 100))) * (Convert.ToDecimal(igstpercent) / 100);
        if (TxtGst.Text != "0.00")
        {
            newPaymentRow["NetDiscountTotal"] = (Amount - ((Amount * Convert.ToDecimal(discountper) / 100))) + (Amount - ((Amount * Convert.ToDecimal(discountper) / 100))) * (Convert.ToDecimal(Gstpercent) / 100);
        }
        if (txtigst.Text != "0.00")
        {
            newPaymentRow["NetDiscountTotal"] = (Amount - ((Amount * Convert.ToDecimal(discountper) / 100))) + (Amount - ((Amount * Convert.ToDecimal(discountper) / 100))) * (Convert.ToDecimal(Gstpercent) / 100);

        }
        if (TxtGst.Text == "0.00")
        {
            newPaymentRow["NetDiscountTotal"] = (Amount - ((Amount * Convert.ToDecimal(discountper) / 100))) + (Amount - ((Amount * Convert.ToDecimal(discountper) / 100))) * (Convert.ToDecimal(Gstpercent) / 100);


        }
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

        if (TxtGst.Text != "0.00")
        {
            oGrossTotal = oGrossTotal + (Amount - ((Amount * Convert.ToDecimal(discountper) / 100)));

            oVatTotal = oVatTotal + (Amount - ((Amount * Convert.ToDecimal(discountper) / 100))) * (Convert.ToDecimal(Gstpercent) / 100);
            //    
            oNetTotal = oNetTotal + (Amount - ((Amount * Convert.ToDecimal(discountper) / 100))) + (Amount - ((Amount * Convert.ToDecimal(discountper) / 100))) * (Convert.ToDecimal(Gstpercent) / 100);

            lblGrossAmount.Text = oGrossTotal.ToString();
            lblNetAmount.Text = oNetTotal.ToString();
            lblVatAmount.Text = oVatTotal.ToString();
            lbligst.Text = oVatTotals.ToString();
            decimal billAmount=oNetTotal-Convert.ToDecimal(txtAdvancedAmount.Text);
            txtCashAmount.Text = billAmount.ToString();
            // Calculate();
            Clear();
        }
        else if (txtigst.Text != "0.00")
        {
            oGrossTotal = oGrossTotal + (Amount - ((Amount * Convert.ToDecimal(discountper) / 100)));

            oVatTotal = oVatTotal + (Amount - ((Amount * Convert.ToDecimal(discountper) / 100))) * (Convert.ToDecimal(Gstpercent) / 100);
            oVatTotals = oVatTotals + (Amount - ((Amount * Convert.ToDecimal(discountper) / 100))) * (Convert.ToDecimal(igstpercent) / 100);
            oNetTotal = oNetTotal + (Amount - ((Amount * Convert.ToDecimal(discountper) / 100))) + (Amount - ((Amount * Convert.ToDecimal(discountper) / 100))) * (Convert.ToDecimal(igstpercent) / 100);

            lblGrossAmount.Text = oGrossTotal.ToString();
            lblNetAmount.Text = oNetTotal.ToString();
            lblVatAmount.Text = oVatTotal.ToString();
            lbligst.Text = oVatTotals.ToString();
            decimal billAmount = oNetTotal - Convert.ToDecimal(txtAdvancedAmount.Text);
            txtCashAmount.Text = billAmount.ToString();
            // Calculate();
            Clear();
        }
        else if (TxtGst.Text == "0.00")
        {
            oGrossTotal = oGrossTotal + (Amount - ((Amount * Convert.ToDecimal(discountper) / 100)));

            oVatTotal = oVatTotal + (Amount - ((Amount * Convert.ToDecimal(discountper) / 100))) * (Convert.ToDecimal(Gstpercent) / 100);
            //    
            oNetTotal = oNetTotal + (Amount - ((Amount * Convert.ToDecimal(discountper) / 100))) + (Amount - ((Amount * Convert.ToDecimal(discountper) / 100))) * (Convert.ToDecimal(Gstpercent) / 100);

            lblGrossAmount.Text = oGrossTotal.ToString();
            lblNetAmount.Text = oNetTotal.ToString();
            lblVatAmount.Text = oVatTotal.ToString();
            lbligst.Text = oVatTotals.ToString();
            decimal billAmount = oNetTotal - Convert.ToDecimal(txtAdvancedAmount.Text);
            txtCashAmount.Text = billAmount.ToString();
            // Calculate();
            Clear();
        }
    }
    public void Clear()
    {

     
        txtRate.Text = "0.00";
        txtRateses.Text = "0.00";
        //  txtdiscountPer.Text = string.Empty;

        serviceddl.SelectedIndex = 0;

    }
    public void ClearAll()
    {
        FillBlankDataTable();
        opdnotxt.Text = string.Empty;
        pnamelbl.Text = string.Empty;
        lblopdtime.Text = "";
        lblmobile.Text = "";
        genderlbl.Text = "";
        agelbl.Text = "";
        aadharnolbl.Text = "";
        departmentlbl.Text = "";
        doctorlbl.Text = "";

       // PaymentPart.Visible = false;
        txtDiscount.Text = "0.00";
        txtExtraCharges.Text = "0.00";
        lblGrossAmount.Text = "0.00";
        lblNetAmount.Text = "0.00";
        lblVatAmount.Text = "0.00";
        txtCashAmount.Text = "0.00";
        txtChequeAmount.Text = "0.00";
        oGrossTotal = 0;
        oVatTotal = 0;
        oNetTotal = 0;
        //loadvendorname();
        oVatTotals = 0;
    }
    protected void serviceddl_SelectedIndexChanged(object sender, EventArgs e)
    {
        ServiceDetail();
    }
    protected void txtDiscount_TextChanged(object sender, EventArgs e)
    {

        if (!string.IsNullOrEmpty(txtDiscount.Text))
        {
            lblNetAmount.Text = (oNetTotal - Convert.ToDecimal(txtDiscount.Text)).ToString();
            decimal CashAmount= Convert.ToDecimal(lblNetAmount.Text) - Convert.ToDecimal(txtAdvancedAmount.Text);
            txtCashAmount.Text = CashAmount.ToString();
        }
    }

    protected void txtExtraCharges_TextChanged(object sender, EventArgs e)
    {
        if (!string.IsNullOrEmpty(txtExtraCharges.Text))
        {
            lblNetAmount.Text = (oNetTotal + Convert.ToDecimal(txtExtraCharges.Text)).ToString();

        }

    }
    protected void btnSave_Click(object sender, EventArgs e)
    {
        decimal Qty = 0;
        decimal ItemRate = 0;
        decimal GrossAmount = 0;
        decimal TAXAmount = 0;
        decimal Discount = 0;
        decimal NetAmount = 0;
        //int TAXId = 0;
        decimal Extracharge = 0;
        //int CSTId = 0;
        string ModelNo = string.Empty;
        decimal GrossAmounts = 0;
        decimal discper = 0;
        decimal igstpercent = 0;
        decimal igstAmount = 0;

        decimal discamnt = 0;
        decimal NetAmountDis = 0;
        decimal GstPercent = 0;
        decimal GstAmount = 0;


        string oD = txtpurdate.Text.Trim();
        if (oD.Equals(""))
        {
            Response.Write("<script>alert('Please Enter Bill Date')</script>");
            return;
        }
        DateTime oDate = Convert.ToDateTime("01-01-1900");
        if (oD != "")
        {

            oDate = DateTime.ParseExact(txtpurdate.Text, "dd/MM/yyyy", CultureInfo.InvariantCulture);

        }


        if (string.IsNullOrEmpty(lblGrossAmount.Text))
        {
            Response.Write("<script>alert('Please Enter Service Detail')</script>");
            return;
        }

        string TAXType = string.Empty;

        decimal igst = Convert.ToDecimal(lbligst.Text);
        //////string POderNo = txtOrderNo.Text.ToString();
        string POderNo = string.Empty;

        GrossAmount = Convert.ToDecimal(lblGrossAmount.Text);
        TAXAmount = Convert.ToDecimal(lblVatAmount.Text);
        NetAmount = Convert.ToDecimal(lblNetAmount.Text);
        Discount = Convert.ToDecimal(txtDiscount.Text);
        Extracharge = Convert.ToDecimal(txtExtraCharges.Text);

        DateTime TODay = DateTime.Today;



        string ChallanNo = string.Empty;
        //if (ddlChallanType.SelectedItem.Text == "With Order")
        //{
        //    if (OrderNo.Equals(""))
        //    {
        //        Label ctr = (Label)Page.Master.FindControl("lblMsg");
        //        ctr.Visible = true;
        //        ctr.Text = "Please Select Order No  !";
        //        ctr.ForeColor = System.Drawing.Color.Red;
        //        return;
        //    }

        //}
        //else
        //{
        //    OrderNo = "";


        //}

        string customerid = opdnotxt.Text;
        if (customerid.Equals(""))
        {
            Response.Write("<script>alert('Please Enter OPd No')</script>");
            return;
        }
        if (string.IsNullOrEmpty(lblmobile.Text))
        {
            Response.Write("<script>alert('Please Enter OPd No')</script>");
            return;
        }
        //string Shippingid = DropDownList1.SelectedValue;
        //if (customerid.Equals("..Select Customer..") || (customerid.Equals("")))
        //{
        //    Label ctr = (Label)Page.Master.FindControl("lblMsg");
        //    ctr.Visible = true;
        //    ctr.Text = "Please Select Customer  !";
        //    ctr.ForeColor = System.Drawing.Color.Red;
        //    return;
        //}




        int CashId = 0;
        decimal CashAmount = 0;
        if (Convert.ToDecimal(txtCashAmount.Text) > 0)
        {
            CashId = 3;
            CashAmount = Convert.ToDecimal(txtCashAmount.Text);
        }
        string BankId = ddlbank.Text;
        string ChequeNo = string.Empty;
        string cD = txtChequeDate.Text.Trim();
        DateTime cDate = Convert.ToDateTime("01-01-1900");
        decimal BankAmount = 0;
        decimal TotalAmount = 0;
        if (!BankId.Equals(""))
        {
            ChequeNo = txtChequeNo.Text;
            if (cD != "")
            {

                //IFormatProvider provider2 = new System.Globalization.CultureInfo("en-CA", true);
                //cDate = DateTime.Parse(cD, provider2, System.Globalization.DateTimeStyles.NoCurrentDateDefault);
                cDate = DateTime.ParseExact(txtChequeDate.Text, "dd/MM/yyyy", CultureInfo.InvariantCulture);
            }
            BankId = ddlbank.Text;
            BankAmount = Convert.ToDecimal(txtChequeAmount.Text);


        }
        else
        {
            BankId = "0";
        }
        TotalAmount = CashAmount + BankAmount;


        //SqlTransaction MyTransaction;
        //MyTransaction = connection.BeginTransaction();
        //cmd.Connection = connection;
        //cmd.Transaction = MyTransaction;


        if (string.IsNullOrEmpty(oInvoiceNo.ToString()))
        {
            SqlConnection con = new SqlConnection(cs);
            SqlCommand cmd = new SqlCommand();
            cmd.Connection = con;
            cmd.Parameters.Clear();
            cmd.CommandText = "";
            //  connection.Open();
            cmd.CommandText = "Get_InvoiceNoIpd";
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

            Object Obj = new object();

            SqlConnection con = new SqlConnection(cs);
            SqlCommand cmd = new SqlCommand();
            cmd.Connection = con;
            cmd.CommandText = "sp_insertSalesInvoiceMasterIpd";
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@VendorId", opdnotxt.Text);
            cmd.Parameters.AddWithValue("@vendorMobile", lblmobile.Text);
            cmd.Parameters.AddWithValue("@SaleUplineUserId", "Admin");
            cmd.Parameters.AddWithValue("@PurchaseDate", oDate);
            cmd.Parameters.AddWithValue("@GrossAmount", GrossAmount);
            cmd.Parameters.AddWithValue("@Discount", Discount);
            cmd.Parameters.AddWithValue("@ExtraCharges", Extracharge);

            cmd.Parameters.AddWithValue("@IgstAmount", Convert.ToDecimal(lbligst.Text));
            cmd.Parameters.AddWithValue("@NetAmount", NetAmount);
            cmd.Parameters.AddWithValue("@RPCashId", CashId);
            cmd.Parameters.AddWithValue("@ChequeNo", ChequeNo);
            cmd.Parameters.AddWithValue("@ChequeDate", cDate);
            cmd.Parameters.AddWithValue("@TotalAmount", TotalAmount);
            cmd.Parameters.AddWithValue("@RPCashAmount", CashAmount);
            cmd.Parameters.AddWithValue("@RPBankId", BankId);
            cmd.Parameters.AddWithValue("@RPBankAmount", BankAmount);
            cmd.Parameters.AddWithValue("@VatValue", TAXAmount);
            cmd.Parameters.AddWithValue("@AdvancedAmount", Convert.ToDecimal(txtAdvancedAmount.Text));
            int PChallanId = 0;
            con.Open();
            string Str = Convert.ToString(cmd.ExecuteScalar());
            con.Close();
            if (Str == "Order no. already exist!!" || Str == "Failled !! Try again.")
            {
                return;
            }
            else
            {
                PChallanId = Convert.ToInt32(Str);
            }





            for (int i = 0; i < oDataTable.Rows.Count; i++)
            {


                if (oDataTable.Rows[i][3].ToString().Trim() == "&nbsp;" || oDataTable.Rows[i][3].ToString().Trim() == "")
                {
                    Qty = 0;
                }
                else
                {
                    Qty = Convert.ToDecimal(oDataTable.Rows[i][3].ToString().Trim());
                }
                if (oDataTable.Rows[i][4].ToString().Trim() == "&nbsp;" || oDataTable.Rows[i][4].ToString().Trim() == "")
                {
                    ItemRate = 0;
                }
                else
                {
                    ItemRate = Convert.ToDecimal(oDataTable.Rows[i][4].ToString().Trim());
                }

                if (oDataTable.Rows[i][6].ToString().Trim() == "&nbsp;" || oDataTable.Rows[i][6].ToString().Trim() == "")
                {
                    discper = 0;
                }
                else
                {
                    discper = Convert.ToDecimal(oDataTable.Rows[i][6].ToString().Trim());
                }
                if (oDataTable.Rows[i][7].ToString().Trim() == "&nbsp;" || oDataTable.Rows[i][7].ToString().Trim() == "")
                {
                    discamnt = 0;
                }
                else
                {
                    discamnt = Convert.ToDecimal(oDataTable.Rows[i][7].ToString().Trim());
                }
                if (oDataTable.Rows[i][8].ToString().Trim() == "&nbsp;" || oDataTable.Rows[i][8].ToString().Trim() == "")
                {
                    GrossAmounts = 0;
                }
                else
                {
                    GrossAmounts = Convert.ToDecimal(oDataTable.Rows[i][8].ToString().Trim());
                }
                if (oDataTable.Rows[i][9].ToString().Trim() == "&nbsp;" || oDataTable.Rows[i][9].ToString().Trim() == "")
                {
                    GstPercent = 0;
                }
                else
                {
                    GstPercent = Convert.ToDecimal(oDataTable.Rows[i][9].ToString().Trim());
                }
                if (oDataTable.Rows[i][10].ToString().Trim() == "&nbsp;" || oDataTable.Rows[i][10].ToString().Trim() == "")
                {
                    GstAmount = 0;
                }
                else
                {
                    GstAmount = Convert.ToDecimal(oDataTable.Rows[i][10].ToString().Trim());
                }


                if (oDataTable.Rows[i][11].ToString().Trim() == "&nbsp;" || oDataTable.Rows[i][11].ToString().Trim() == "")
                {
                    igstpercent = 0;
                }
                else
                {
                    igstpercent = Convert.ToDecimal(oDataTable.Rows[i][11].ToString().Trim());
                }
                if (oDataTable.Rows[i][12].ToString().Trim() == "&nbsp;" || oDataTable.Rows[i][12].ToString().Trim() == "")
                {
                    igstAmount = 0;
                }
                else
                {
                    igstAmount = Convert.ToDecimal(oDataTable.Rows[i][12].ToString().Trim());
                }


                if (oDataTable.Rows[i][13].ToString().Trim() == "&nbsp;" || oDataTable.Rows[i][13].ToString().Trim() == "")
                {
                    NetAmountDis = 0;
                }
                else
                {
                    NetAmountDis = Convert.ToDecimal(oDataTable.Rows[i][13].ToString().Trim());
                }


                if (oDataTable.Rows[i][2].ToString().Trim() == "&nbsp;" || oDataTable.Rows[i][2].ToString().Trim() == "")
                {
                    ModelNo = "";
                }
                else
                {
                    ModelNo = Convert.ToString(oDataTable.Rows[i][2].ToString().Trim());
                }


                SqlConnection cons = new SqlConnection(cs);
                SqlCommand cmds = new SqlCommand();
                cmds.Connection = cons;
                cmds.CommandText = "sp_insertSalesDetailsIpd";
                cmds.CommandType = CommandType.StoredProcedure;
                cmds.Parameters.AddWithValue("@SalesId", PChallanId);
                cmds.Parameters.AddWithValue("@Qty", Qty);
                cmds.Parameters.AddWithValue("@CustId", opdnotxt.Text);
                cmds.Parameters.AddWithValue("@ItemRate", ItemRate);
                cmds.Parameters.AddWithValue("@InvoiceNo", oInvoiceNo);
                cmds.Parameters.AddWithValue("@DiscountPer", discper);
                cmds.Parameters.AddWithValue("@DiscountAmount", discamnt);
                cmds.Parameters.AddWithValue("@GrossAmounts", GrossAmounts);
                cmds.Parameters.AddWithValue("@GstPercent", GstPercent);
                cmds.Parameters.AddWithValue("@GstAmount", GstAmount);
                cmds.Parameters.AddWithValue("@Igstpercent", igstpercent);
                cmds.Parameters.AddWithValue("@IgstAmount", igstAmount);
                cmds.Parameters.AddWithValue("@NetDiscountTotal", NetAmountDis);
                cmds.Parameters.AddWithValue("@ModelNo", ModelNo);
                cons.Open();
                str1 = Convert.ToString(cmds.ExecuteScalar());
                cons.Close();

            }
            ClearAll();

            Response.Write("<script>alert('" + str1.ToString() + "')</script>");


            //MyTransaction.Commit();

            // connection.Close();







        }

        catch (Exception ex)
        {
            //MyTransaction.Rollback();

            //Label ctr2 = (Label)Page.Master.FindControl("lblMsg");
            //ctr2.Visible = true;
            //ctr2.Text = ex.ToString();
            //ctr2.ForeColor = System.Drawing.Color.Red;
        }

    }


    //  MyTransaction.Commit();


    //Label ctr11 = (Label)Page.Master.FindControl("lblMsg");
    //ctr11.Visible = true;
    //ctr11.Attributes.Add("style", "text-decoration:blink");
    //ctr11.Text = "Save Successfully";
    //ctr11.ForeColor = System.Drawing.Color.Green;










    protected void btnPrint_Click(object sender, EventArgs e)
    {
        ipddivform.Visible = false;
        print.Visible = true;
        getReport();

    }

    private void getReport()
    {
        SqlConnection connection = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand();
        cmd.CommandText = "";
        cmd.Parameters.Clear();
        cmd.Connection = connection;
        cmd.CommandText = "Get_SalesPrintIpd";
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@InvoiceNo", oInvoiceNo);

        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        if (dt.Rows.Count > 0)
        {
            //lblshopName.Text = dt.Rows[0]["name"].ToString();
            //lblshopAddrs.Text = dt.Rows[0]["Address"].ToString();
            //lblcontact.Text = dt.Rows[0]["mobile"].ToString();
            //lblemail.Text = dt.Rows[0]["email"].ToString();
            //lblvatno.Text = dt.Rows[0]["sQuestion"].ToString();
            //lblcstno.Text = dt.Rows[0]["sAnswer"].ToString();
            lblcustomers.Text = dt.Rows[0]["PatientName"].ToString();
            lblopd.Text = dt.Rows[0]["Vendorid"].ToString();
            lblGender.Text = dt.Rows[0]["Gender"].ToString();
            lblAge.Text = dt.Rows[0]["Age"].ToString();
            lblmobileno.Text = dt.Rows[0]["MobileNo"].ToString();
            lblAddress.Text = dt.Rows[0]["Address"].ToString();
            lblinvd.Text = dt.Rows[0]["POrderDate"].ToString();
            lblinvno.Text = dt.Rows[0]["InvoiceNo"].ToString();
            lblGrosamt.Text = dt.Rows[0]["TGrossAmount"].ToString();
            lbldiscount.Text = dt.Rows[0]["Discount"].ToString();
            lblExtrachrg.Text = dt.Rows[0]["ExtraCharge"].ToString();
            lblNetTotal.Text = dt.Rows[0]["TNetAmount"].ToString();
            lbldoctor.Text = dt.Rows[0]["DoctorName"].ToString();
            lblDepartment.Text = dt.Rows[0]["Department"].ToString();
            lblroomno.Text = dt.Rows[0]["Roomnum"].ToString();
            lblpayamount.Text = dt.Rows[0]["payamount"].ToString();
            lblduesamount.Text = dt.Rows[0]["DuesAmount"].ToString();
            lblAdvancedAmount.Text = dt.Rows[0]["AdvancedAmount"].ToString();
            gvList.DataSource = dt;
            gvList.DataBind();
            connection.Close();
            string number = lblNetTotal.Text;
            string isNegative = "";
            number = Convert.ToDouble(number).ToString();

            if (number.Contains("-"))
            {
                isNegative = "Minus ";
                number = number.Substring(1, number.Length - 1);
            }
            if (number == "0")
            {
                //  Console.WriteLine("The number in currency fomat is \nZero Only");
            }
            else
            {
                lblWords.Text = isNegative + ConvertToWords(number);
            }
        }

    }
    protected void gvList_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        gvList.PageIndex = e.NewPageIndex;
        getReport();
    }
    int totalUnitPrice = 0;
    //int totalQuanitySold = 0;


    protected void gvList_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            if (e.Row.RowIndex == 0)
                e.Row.Style.Add("height", "20px");
        }
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            totalUnitPrice += Convert.ToInt32(DataBinder.Eval(e.Row.DataItem, "Qty"));
            //totalQuanitySold += Convert.ToInt32(DataBinder.Eval(e.Row.DataItem, "QuantitySold"));
        }
        // Display totals in the gridview footer
        else if (e.Row.RowType == DataControlRowType.Footer)
        {
            //e.Row.Cells[3].Text = "Grand Total";
            //e.Row.Cells[3].Font.Bold = true;

            e.Row.Cells[3].Text = totalUnitPrice.ToString();
            e.Row.Cells[3].Font.Bold = true;


        }

    }
    protected void ImgBtnExcel_Click(object sender, ImageClickEventArgs e)
    {
        ExportPanel1.ExportType = ExportPanel.AppType.Excel;

    }
    protected void ImgBtnPrint_Click(object sender, ImageClickEventArgs e)
    {
        Session["ctrl"] = Panel2;
        ClientScript.RegisterStartupScript(this.GetType(), "onclick", "<script language=javascript>window.open('Print.aspx','PrintMe','height=900px,width=500px,scrollbars=1');</script>");
    }
    private static String ConvertToWords(String numb)
    {
        String val = "", wholeNo = numb, points = "", andStr = "", pointStr = "";
        String endStr = "Only";
        try
        {
            int decimalPlace = numb.IndexOf(".");
            if (decimalPlace > 0)
            {
                wholeNo = numb.Substring(0, decimalPlace);
                points = numb.Substring(decimalPlace + 1);
                if (Convert.ToInt32(points) > 0)
                {
                    andStr = "and";// just to separate whole numbers from points/cents  
                    endStr = "Paisa " + endStr;//Cents  
                    pointStr = ConvertDecimals(points);
                }
            }
            val = String.Format("{0} {1}{2} {3}", ConvertWholeNumber(wholeNo).Trim(), andStr, pointStr, endStr);
        }
        catch { }
        return val;
    }
    private static String ConvertWholeNumber(String Number)
    {
        string word = "";
        try
        {
            bool beginsZero = false;//tests for 0XX
            bool isDone = false;//test if already translated
            double dblAmt = (Convert.ToDouble(Number));
            //if ((dblAmt > 0) && number.StartsWith("0"))
            if (dblAmt > 0)
            {//test for zero or digit zero in a nuemric
                beginsZero = Number.StartsWith("0");

                int numDigits = Number.Length;
                int pos = 0;//store digit grouping
                String place = "";//digit grouping name:hundres,thousand,etc...
                switch (numDigits)
                {
                    case 1://ones' range

                        word = ones(Number);
                        isDone = true;
                        break;
                    case 2://tens' range
                        word = tens(Number);
                        isDone = true;
                        break;
                    case 3://hundreds' range
                        pos = (numDigits % 3) + 1;
                        place = " Hundred ";
                        break;
                    case 4://thousands' range
                    case 5:
                    case 6:
                        pos = (numDigits % 4) + 1;
                        place = " Thousand ";
                        break;
                    case 7://millions' range
                    case 8:
                    case 9:
                        pos = (numDigits % 7) + 1;
                        place = " Million ";
                        break;
                    case 10://Billions's range
                    case 11:
                    case 12:

                        pos = (numDigits % 10) + 1;
                        place = " Billion ";
                        break;
                    //add extra case options for anything above Billion...
                    default:
                        isDone = true;
                        break;
                }
                if (!isDone)
                {//if transalation is not done, continue...(Recursion comes in now!!)
                    if (Number.Substring(0, pos) != "0" && Number.Substring(pos) != "0")
                    {
                        try
                        {
                            word = ConvertWholeNumber(Number.Substring(0, pos)) + place + ConvertWholeNumber(Number.Substring(pos));
                        }
                        catch { }
                    }
                    else
                    {
                        word = ConvertWholeNumber(Number.Substring(0, pos)) + ConvertWholeNumber(Number.Substring(pos));
                    }

                    //check for trailing zeros
                    //if (beginsZero) word = " and " + word.Trim();
                }
                //ignore digit grouping names
                if (word.Trim().Equals(place.Trim())) word = "";
            }
        }
        catch { }
        return word.Trim();
    }

    private static String tens(String Number)
    {
        int _Number = Convert.ToInt32(Number);
        String name = null;
        switch (_Number)
        {
            case 10:
                name = "Ten";
                break;
            case 11:
                name = "Eleven";
                break;
            case 12:
                name = "Twelve";
                break;
            case 13:
                name = "Thirteen";
                break;
            case 14:
                name = "Fourteen";
                break;
            case 15:
                name = "Fifteen";
                break;
            case 16:
                name = "Sixteen";
                break;
            case 17:
                name = "Seventeen";
                break;
            case 18:
                name = "Eighteen";
                break;
            case 19:
                name = "Nineteen";
                break;
            case 20:
                name = "Twenty";
                break;
            case 30:
                name = "Thirty";
                break;
            case 40:
                name = "Fourty";
                break;
            case 50:
                name = "Fifty";
                break;
            case 60:
                name = "Sixty";
                break;
            case 70:
                name = "Seventy";
                break;
            case 80:
                name = "Eighty";
                break;
            case 90:
                name = "Ninety";
                break;
            default:
                if (_Number > 0)
                {
                    name = tens(Number.Substring(0, 1) + "0") + " " + ones(Number.Substring(1));
                }
                break;
        }
        return name;
    }
    private static String ones(String Number)
    {
        int _Number = Convert.ToInt32(Number);
        String name = "";
        switch (_Number)
        {

            case 1:
                name = "One";
                break;
            case 2:
                name = "Two";
                break;
            case 3:
                name = "Three";
                break;
            case 4:
                name = "Four";
                break;
            case 5:
                name = "Five";
                break;
            case 6:
                name = "Six";
                break;
            case 7:
                name = "Seven";
                break;
            case 8:
                name = "Eight";
                break;
            case 9:
                name = "Nine";
                break;
        }
        return name;
    }

    private static String ConvertDecimals(String number)
    {
        String cd = "", digit = "", engOne = "";
        for (int i = 0; i < number.Length; i++)
        {
            digit = number[i].ToString();
            if (digit.Equals("0"))
            {
                engOne = "Zero";
            }
            else
            {
                engOne = ones(digit);
            }
            cd += " " + engOne;
        }
        return cd;
    }


    public static string ConvertNumbertoWords(int number)
    {
        if (number == 0)
            return "ZERO";
        if (number < 0)
            return "minus " + ConvertNumbertoWords(Math.Abs(number));
        string words = "";

        if ((number / 1000000000) > 0)
        {
            words += ConvertNumbertoWords(number / 1000000000) + " Billion ";
            number %= 1000000000;
        }

        if ((number / 10000000) > 0)
        {
            words += ConvertNumbertoWords(number / 10000000) + " Crore ";
            number %= 10000000;
        }

        if ((number / 1000000) > 0)
        {
            words += ConvertNumbertoWords(number / 1000000) + " MILLION ";
            number %= 1000000;
        }
        if ((number / 1000) > 0)
        {
            words += ConvertNumbertoWords(number / 1000) + " THOUSAND ";
            number %= 1000;
        }
        if ((number / 100) > 0)
        {
            words += ConvertNumbertoWords(number / 100) + " HUNDRED ";
            number %= 100;
        }
        if (number > 0)
        {
            if (words != "")
                words += "AND ";
            var unitsMap = new[] { "ZERO", "ONE", "TWO", "THREE", "FOUR", "FIVE", "SIX", "SEVEN", "EIGHT", "NINE", "TEN", "ELEVEN", "TWELVE", "THIRTEEN", "FOURTEEN", "FIFTEEN", "SIXTEEN", "SEVENTEEN", "EIGHTEEN", "NINETEEN" };
            var tensMap = new[] { "ZERO", "TEN", "TWENTY", "THIRTY", "FORTY", "FIFTY", "SIXTY", "SEVENTY", "EIGHTY", "NINETY" };

            if (number < 20)
                words += unitsMap[number];
            else
            {
                words += tensMap[number / 10];
                if ((number % 10) > 0)
                    words += " " + unitsMap[number % 10];
            }
        }
        return words;
    }


    protected void txthealthcard_TextChanged(object sender, EventArgs e)
    {
        if (txthealthcard.Text != "")
        {
            SqlConnection con = new SqlConnection(cs);
            SqlCommand cmd = new SqlCommand("select * from HeaLthCard  where HealthCode='" + txthealthcard.Text + "'", con);

            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            if (dt.Rows.Count > 0)
            {
                txtdiscountPer.Text = dt.Rows[0]["DiscountPercent"].ToString();
            }
            else
            {
                txtdiscountPer.Text = "0.00";
            }
        }
    }
}