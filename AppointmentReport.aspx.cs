using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Web.Security;
using System.Net.Mail;
using System.Net;
using CrystalDecisions.Shared;
using System.Configuration;
using CrystalDecisions.CrystalReports.Engine;
public partial class _Default : System.Web.UI.Page
{
    SqlConnection connection = new SqlConnection();
    SqlCommand cmd = new SqlCommand();
    ReportDocument crystalReport = new ReportDocument();
    protected void Page_Load(object sender, EventArgs e)
    {

        connection.ConnectionString = "Data Source=.\\SQLEXPRESS;AttachDbFilename=|DataDirectory|\\ASPNETDB.MDF;Integrated Security=True;User Instance=True";

        if (!IsPostBack)
        { 
            
            BindData();
        }

        connection.Open();
        cmd.Connection = connection;
    }
    private void BindData()
    {
        SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM Appointment", connection);
        System.Data.DataTable dt = new System.Data.DataTable();
        da.Fill(dt);
        crystalReport.Load(Server.MapPath("~/AdminPages/CrystalReport.rpt"));
        crystalReport.SetDataSource(dt);
        crystalReport.ExportToHttpResponse(ExportFormatType.PortableDocFormat, Response, true, "myReport");
        crystalReport.Close();
        crystalReport.Dispose();
        Response.End();
    }
}