using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class LogHome : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            
            string username = User.Identity.Name;

            
            UsernameLiteral.Text = username;
        }
    }
    protected void bu_onclick(object sender, EventArgs e)
    {
        Response.Redirect("Services.aspx");
    }
}