using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Data;
using System.Data.SqlClient; 
using System.Configuration;
using  AjaxControlToolkit;
using System.Collections.Specialized;
using System.Web.Script.Services;                   
using System.Web.UI;
using System.Web.UI.WebControls;



/// <summary>
/// Summary description for NBFCWebService
/// </summary>
[WebService(Namespace = "http://tempuri.org/")]
[System.Web.Script.Services.ScriptService] 
[WebServiceBinding(ConformsTo = WsiProfiles.BasicProfile1_1)]
// To allow this Web Service to be called from script, using ASP.NET AJAX, uncomment the following line. 
//[System.Web.Script.Services.ScriptService]
public class NBFCWebService : System.Web.Services.WebService
{
    //Database connection string
    private static string strconnection = ConfigurationManager.ConnectionStrings["BillingConnection"].ToString();
    //database connection
    SqlConnection conn = new SqlConnection(strconnection);
    public NBFCWebService () {

        //Uncomment the following line if using designed components 
        //InitializeComponent(); 
    }


   

    [WebMethod(EnableSession = true)]
    public string[] GetName(string prefixText, int count)
    {
        // SqlConnection connection = new SqlConnection(ConfigurationManager.AppSettings["ConnectionStrings"]);

        count = 10;
        List<string> items = new List<string>(count);
        try
        {
            conn.Open();
            SqlCommand command = new SqlCommand();
            //command.CommandText = @"SELECT DISTINCT top " + count + " FullName_ FROM  members_ WHERE (FullName_  like '" + prefixText + "%')";

            command.CommandText = @"SELECT DISTINCT top " + count + " MobileNo FROM  PatientRegisteration WHERE (MobileNo  like '" + prefixText + "%') ";

            command.Connection = conn; ;
            SqlDataReader reader = command.ExecuteReader();
            while (reader.Read())
            {
                items.Add(reader[0].ToString());
            }
        }
        catch (Exception ex)
        {
        }
        finally
        {

        }
        return items.ToArray();
    }

    [WebMethod(EnableSession = true)]
    public string[] GetInvoice(string prefixText, int count)
    {
        // SqlConnection connection = new SqlConnection(ConfigurationManager.AppSettings["ConnectionStrings"]);

        count = 10;
        List<string> items = new List<string>(count);
        try
        {
            conn.Open();
            SqlCommand command = new SqlCommand();
            //command.CommandText = @"SELECT DISTINCT top " + count + " FullName_ FROM  members_ WHERE (FullName_  like '" + prefixText + "%')";

            command.CommandText = @"SELECT DISTINCT top " + count + " InvoiceNo FROM  SaleinvoiceIpd WHERE (InvoiceNo  like '" + prefixText + "%') ";

            command.Connection = conn; ;
            SqlDataReader reader = command.ExecuteReader();
            while (reader.Read())
            {
                items.Add(reader[0].ToString());
            }
        }
        catch (Exception ex)
        {
        }
        finally
        {

        }
        return items.ToArray();
    }
    

}

