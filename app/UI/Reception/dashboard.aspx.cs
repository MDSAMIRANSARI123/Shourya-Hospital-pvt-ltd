using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class UI_Reception_dashboard : System.Web.UI.Page
{
    string cs = ConfigurationManager.ConnectionStrings["BillingConnection"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
       
        if (!IsPostBack)
        {
           
            TotalPatient();
            Todaypatient();
            TotalOpdPatient();
            TotdayOpdPatient();
            TodayIpdPatient();
            TotalIpdPatient();
            TotalIpdCollection();
            TotalOpdCollection();
            TodayOpdCollection();
            TodayipdCollection();
            TotalAdvanced();
            TodayAdvanced();
        }
    }
    public void TotalPatient()
    {
        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand("select count(*) as Total from PatientRegisteration",con);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        if(dt.Rows.Count>0)
        {
            lbltotalpatient.Text=dt.Rows[0]["Total"].ToString();
        }

       
   }
    public void Todaypatient()
    {
        DateTime timeUtc = System.DateTime.UtcNow;
        TimeZoneInfo cstZone = TimeZoneInfo.FindSystemTimeZoneById("India Standard Time");
        DateTime cstTime = TimeZoneInfo.ConvertTimeFromUtc(timeUtc, cstZone);
        string Date = cstTime.ToString("dd/MM/yyyy");
        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand("select count(*) as Total from PatientRegisteration where convert(nvarchar(10),RegisterationDate,103)='"+Date+"'", con);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        if (dt.Rows.Count > 0)
        {
            lbltodaypatient.Text = dt.Rows[0]["Total"].ToString();
        }


    }

    public void TotalOpdPatient()
    {
        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand("select count(*) as Total from SaleInvoice", con);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        if (dt.Rows.Count > 0)
        {
            lbltotalopdpatient.Text = dt.Rows[0]["Total"].ToString();
        }

    }
    public void TotdayOpdPatient()
    {
        DateTime timeUtc = System.DateTime.UtcNow;
        TimeZoneInfo cstZone = TimeZoneInfo.FindSystemTimeZoneById("India Standard Time");
        DateTime cstTime = TimeZoneInfo.ConvertTimeFromUtc(timeUtc, cstZone);
        string Date = cstTime.ToString("dd/MM/yyyy");
        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand("select count(*) as Total from SaleInvoice where convert(nvarchar(10),PurchaseDate,103)='"+Date+"' ", con);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        if (dt.Rows.Count > 0)
        {
            lbltodayopdpatient.Text = dt.Rows[0]["Total"].ToString();
        }

    }

    public void TodayIpdPatient()
    {
        DateTime timeUtc = System.DateTime.UtcNow;
        TimeZoneInfo cstZone = TimeZoneInfo.FindSystemTimeZoneById("India Standard Time");
        DateTime cstTime = TimeZoneInfo.ConvertTimeFromUtc(timeUtc, cstZone);
        string Date = cstTime.ToString("dd/MM/yyyy");
        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand("select count(*) as Total from SaleinvoiceIpd where convert(nvarchar(10),PurchaseDate,103)='" + Date + "' ", con);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        if (dt.Rows.Count > 0)
        {
            lbltodayipd.Text = dt.Rows[0]["Total"].ToString();
        }

    }
    public void TotalIpdPatient()
    {
        DateTime timeUtc = System.DateTime.UtcNow;
        TimeZoneInfo cstZone = TimeZoneInfo.FindSystemTimeZoneById("India Standard Time");
        DateTime cstTime = TimeZoneInfo.ConvertTimeFromUtc(timeUtc, cstZone);
        string Date = cstTime.ToString("dd/MM/yyyy");
        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand("select count(*) as Total from SaleinvoiceIpd  ", con);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        if (dt.Rows.Count > 0)
        {
            lblipdPatient.Text = dt.Rows[0]["Total"].ToString();
        }

    }

    public void TotalIpdCollection()
    {
        DateTime timeUtc = System.DateTime.UtcNow;
        TimeZoneInfo cstZone = TimeZoneInfo.FindSystemTimeZoneById("India Standard Time");
        DateTime cstTime = TimeZoneInfo.ConvertTimeFromUtc(timeUtc, cstZone);
        string Date = cstTime.ToString("dd/MM/yyyy");
        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand("select isnull(sum(NetAmount),0) as Total from SaleinvoiceIpd  ", con);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        if (dt.Rows.Count > 0)
        {
            lblipdcollection.Text = dt.Rows[0]["Total"].ToString();
        }

    }
    public void TotalOpdCollection()
    {
        DateTime timeUtc = System.DateTime.UtcNow;
        TimeZoneInfo cstZone = TimeZoneInfo.FindSystemTimeZoneById("India Standard Time");
        DateTime cstTime = TimeZoneInfo.ConvertTimeFromUtc(timeUtc, cstZone);
        string Date = cstTime.ToString("dd/MM/yyyy");
        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand("select isnull(sum(NetAmount),0) as Total from Saleinvoice  ", con);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        if (dt.Rows.Count > 0)
        {
            lblopdcollection.Text = dt.Rows[0]["Total"].ToString();
        }

    }
    public void TodayOpdCollection()
    {
        DateTime timeUtc = System.DateTime.UtcNow;
        TimeZoneInfo cstZone = TimeZoneInfo.FindSystemTimeZoneById("India Standard Time");
        DateTime cstTime = TimeZoneInfo.ConvertTimeFromUtc(timeUtc, cstZone);

        string Date = cstTime.ToString("dd/MM/yyyy");
        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand("select isnull(sum(NetAmount),0) as Total from Saleinvoice where convert(nvarchar(10),PurchaseDate,103)='" + Date + "' ", con);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        if (dt.Rows.Count > 0)
        {
            lbltodayopdcollection.Text = dt.Rows[0]["Total"].ToString();
        }

    }

    public void TodayipdCollection()
    {
        DateTime timeUtc = System.DateTime.UtcNow;
        TimeZoneInfo cstZone = TimeZoneInfo.FindSystemTimeZoneById("India Standard Time");
        DateTime cstTime = TimeZoneInfo.ConvertTimeFromUtc(timeUtc, cstZone);

        string Date = cstTime.ToString("dd/MM/yyyy");
        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand("select isnull(sum(TotalAmount),0) as Total from Saleinvoiceipd where convert(nvarchar(10),PurchaseDate,103)='" + Date + "' ", con);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        if (dt.Rows.Count > 0)
        {
            lbltodayipdcollection.Text = dt.Rows[0]["Total"].ToString();
        }


    }
    public void TotalAdvanced()
    {
        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand(" select isnull( sum(AdvancedAmount),0) as Total from IpdAdvancedAmount", con);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        if (dt.Rows.Count > 0)
        {
            lblTotalAdvanced.Text = dt.Rows[0]["Total"].ToString();
        }

    }


    public void TodayAdvanced()
    {  DateTime timeUtc = System.DateTime.UtcNow;
        TimeZoneInfo cstZone = TimeZoneInfo.FindSystemTimeZoneById("India Standard Time");
        DateTime cstTime = TimeZoneInfo.ConvertTimeFromUtc(timeUtc, cstZone);
        string Date = cstTime.ToString("dd/MM/yyyy");
        SqlConnection con = new SqlConnection(cs);
        SqlCommand cmd = new SqlCommand(" select isnull( sum(AdvancedAmount),0) as Total from IpdAdvancedAmount where Convert(nvarchar(10),EnteryDate,103)='"+Date+"'", con);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        if (dt.Rows.Count > 0)
        {
            lblTodayAdvanced.Text = dt.Rows[0]["Total"].ToString();

        }


    }





            
             


    
}