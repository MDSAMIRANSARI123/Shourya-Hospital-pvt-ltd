using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.IO;
//using CrystalDecisions.CrystalReports.Engine;
//using System.ComponentModel;
//using CrystalDecisions.Shared;
//using CrystalDecisions.ReportSource;
using ControlFreak;
using System.Configuration;
public partial class UI_Reception_ListOfOpdInvoice : System.Web.UI.Page
{
    string cs = ConfigurationManager.ConnectionStrings["BillingConnection"].ConnectionString;
 
  
    String MemID = string.Empty;
    String MemName = string.Empty;


   
    //  ReportDocument report = new ReportDocument();
    decimal total = 0;
    protected void Page_Load(object sender, EventArgs e)
    {
       

        if (!IsPostBack)
        {

            GetAllRequestDetails();
            GetTotalRequest();
            oPO = string.Empty;
            oCountity = 0;
            oPP = 0;
            oInvoiceNo = string.Empty;
            divprint.Visible = false;
            divshowdetail.Visible = true;
        }
        else
        {
            get_Print(oPO);
        }

    }

    public DataTable oContentViewAllReqDetails
    {
        set
        {
            ViewState["oContentViewAllReqDetails"] = value;
        }
        get
        {
            return (DataTable)ViewState["oContentViewAllReqDetails"];
        }
    }
    public DataTable oSale
    {
        set
        {
            ViewState["oSale"] = value;
        }
        get
        {
            return (DataTable)ViewState["oSale"];
        }
    }

    public DataTable oContentViewTotalReq
    {
        set
        {
            ViewState["oContentViewTotalReq"] = value;
        }
        get
        {
            return (DataTable)ViewState["oContentViewTotalReq"];
        }
    }
    public String oPO
    {
        set { ViewState["oPO"] = value; }
        get { return (String)ViewState["oPO"]; }
    }
    public int oPP
    {
        set { ViewState["oPP"] = value; }
        get { return (int)ViewState["oPP"]; }
    }
    public int oCountity
    {
        set { ViewState["oCountity"] = value; }
        get { return (int)ViewState["oCountity"]; }
    }
    public string oInvoiceNo
    {
        set { ViewState["oInvoiceNo"] = value; }
        get { return (string)ViewState["oInvoiceNo"]; }
    }

    protected void GetAllRequestDetails()
    {
        SqlConnection connection = new SqlConnection(cs);
        DataTable dt_RD = new DataTable();
        oContentViewAllReqDetails = null;
        SqlCommand cmd = new SqlCommand();
        cmd.Connection = connection;
      
        cmd.CommandText = "Get_PurchaseinvoiceList";
         cmd.CommandType = CommandType.StoredProcedure;
        SqlDataAdapter da_RD = new SqlDataAdapter(cmd);
        da_RD.Fill(dt_RD);

        oContentViewAllReqDetails = dt_RD;

    }

    protected void GetTotalRequest()
    {
        SqlConnection connection = new SqlConnection(cs);
        DataTable dt_TR = new DataTable();
        oContentViewTotalReq = null;
        SqlCommand cmd = new SqlCommand();
        cmd.Connection = connection;
        cmd.Parameters.Clear();
        cmd.CommandText = "";

        cmd.CommandText = "Get_TotalPurchaseinvoiceList";
      
        cmd.CommandType = CommandType.StoredProcedure;
        SqlDataAdapter da_TR = new SqlDataAdapter(cmd);
        da_TR.Fill(dt_TR);

        oContentViewTotalReq = dt_TR;

        if (dt_TR.Rows.Count > 0)
        {
            gridReqDetails.DataSource = oContentViewTotalReq;
            gridReqDetails.DataBind();
        }
        else
        {
            DataTable DT = new DataTable();
            gridReqDetails.DataSource = DT.DefaultView;
            gridReqDetails.DataBind();
        }
    }

    protected void gridReqDetails_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        String OrderNo = String.Empty;
        String PackageName = String.Empty;
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            GridView gv = (GridView)e.Row.FindControl("gvChildGrid");

            Label lb = (Label)e.Row.FindControl("lblPOrderNo");
            if (lb != null)
            {
                OrderNo = lb.Text;
            }
            //Label lbP = (Label)e.Row.FindControl("lblProductName");
            //if (lbP != null)
            //{
            //    PackageName = lbP.Text;
            //}


            if (oContentViewAllReqDetails != null)
            {
                string strExp;
                DataView view = new DataView(oContentViewAllReqDetails);
                strExp = "InvoiceNo='" + OrderNo + "' ";
                view.RowFilter = strExp;
                DataTable DT = new DataTable();
                DT = view.ToTable();

                if (DT.Rows.Count > 0)
                {
                    gv.DataSource = DT;
                    gv.DataBind();
                }
                else
                {
                    gv.DataSource = DT.DefaultView;
                    gv.DataBind();
                }
            }
        }
    }

    protected void btnSearch_Click(object sender, EventArgs e)
    {
        if (oContentViewTotalReq != null && txtMemberID.Text != "")
        {
            string strExp;
            DataView view = new DataView(oContentViewTotalReq);
            strExp = "InvoiceNo='" + txtMemberID.Text.Trim() + "' ";
            view.RowFilter = strExp;
            DataTable DT = new DataTable();
            DT = view.ToTable();

            if (DT.Rows.Count > 0)
            {
                gridReqDetails.DataSource = DT;
                gridReqDetails.DataBind();
            }
            else
            {
                gridReqDetails.DataSource = DT.DefaultView;
                gridReqDetails.DataBind();
            }
        }
        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "ScriptRegistration", "HideShowDiv('second');", true);
    }

    protected void btnViewAll_Click(object sender, EventArgs e)
    {
        GetTotalRequest();
        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "ScriptRegistration", "HideShowDiv('second');", true);
    }



    protected void btnPrint_Click(object sender, EventArgs e)
    {
        oPP = 1;
        String POrderNo = String.Empty;

        Button buttonDelete = sender as Button;
        GridViewRow row = (GridViewRow)buttonDelete.NamingContainer;

        Label lb = (Label)row.FindControl("lblPOrderNo");
        if (lb != null)
        {
            POrderNo = lb.Text;
            oPO = POrderNo;
        }
        get_Print(POrderNo);
        divshowdetail.Visible = false;
        divprint.Visible = true;
        //oPP = 2;
        //Label lb1 = (Label)row.FindControl("lblPOrderNo");
        //if (lb1 != null)
        //{
        //    POrderNo = lb.Text;
        //    oPO = POrderNo;
        //}
        //get_Print(POrderNo);
        //oPP = 3;
        //Label lb11 = (Label)row.FindControl("lblPOrderNo");
        //if (lb11 != null)
        //{
        //    POrderNo = lb.Text;
        //    oPO = POrderNo;
        //}
        //get_Print(POrderNo);
    }
    protected void get_Print(string POrderNo)
    {
        SqlConnection connection = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand();
        try
        {
            cmd.CommandText = "";
            cmd.Parameters.Clear();
            cmd.Connection = connection;
            cmd.CommandText = "Get_SalesPrint";
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@InvoiceNo", POrderNo);
          
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            if (dt.Rows.Count > 0)
            {
                //lblshopName.Text = dt.Rows[0]["WHName"].ToString();
                //lblshopAddrs.Text = dt.Rows[0]["WHAddress"].ToString();
                ////lblcontact.Text = dt.Rows[0]["mobile"].ToString();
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

                lblpayamount.Text = dt.Rows[0]["payamount"].ToString();
                lblduesamount.Text = dt.Rows[0]["DuesAmount"].ToString();
 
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
            //Session["PageHit"] = 1;
            if (oPP == 1)
            {
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "ScriptRegistration", "HideShowDiv('first');", true);
            }

        }
        catch (Exception ex)
        {
            connection.Close();
            Response.Redirect("Error.aspx?exp=" + ex.Message.ToString());
        }

    }

    protected void gvList_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        gvList.PageIndex = e.NewPageIndex;
        // get_Print(POrderNo);
    }


    protected void gvList_RowDataBound(object sender, GridViewRowEventArgs e)
    {

        //if (e.Row.RowType == DataControlRowType.DataRow)
        //{
        //    Label lblqy = (Label)e.Row.FindControl("lblquantity");
        //    decimal qty = Convert.ToDecimal(lblqy.Text);
        //    total = total + qty;
        //}
        //if (e.Row.RowType == DataControlRowType.DataRow)
        //{
        //    Label lblTotalqty = (Label)e.Row.FindControl("lblTotalqtyS");
        //    lblTotalqty.Text = total.ToString();
        //}

    }



    protected void txtMemberID_TextChanged(object sender, EventArgs e)
    {
        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "ScriptRegistration", "HideShowDiv('second');", true);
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

}