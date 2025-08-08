using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System;
using System.IO;
using System;
using System.IO;
using System.Web;

using PdfSharp.Drawing;
using PdfSharp.Pdf;

public partial class Default2 : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            // Retrieve values from query string parameters
            string date = Request.QueryString["date"];
            string slot = Request.QueryString["slot"];
            string username = Request.QueryString["username"];
            string price = Request.QueryString["price"];
            string treatment = Request.QueryString["treatment"];
            string status = Request.QueryString["status"];
           // Corrected parameter name

            // Set values to labels
            Date.Text = date;
            Time.Text = slot;
            TreatmentName.Text = treatment;
            Price.Text = price;
            Status.Text = status;
            Name.Text = username;
            

            // Generate PDF
        }
        }
    }