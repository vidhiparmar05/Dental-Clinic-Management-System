using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
public partial class Services : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            GridView1.RowDataBound += GridView1_RowDataBound;
        }
    }

    protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            if (e.Row.RowIndex % 2 == 0)
            {
                e.Row.BackColor = System.Drawing.ColorTranslator.FromHtml("#CCFFFF");  // Set the background color for even rows
                foreach (TableCell cell in e.Row.Cells)
                {
                    cell.ForeColor = System.Drawing.ColorTranslator.FromHtml("#336699");  // Set the text color for even rows
                }
            }
            else
            {
                e.Row.BackColor = System.Drawing.ColorTranslator.FromHtml("#336699");  // Set the background color for odd rows
                foreach (TableCell cell in e.Row.Cells)
                {
                    cell.ForeColor = System.Drawing.ColorTranslator.FromHtml("#CCFFFF");  // Set the text color for odd rows
                }
            }
        }
    }

}