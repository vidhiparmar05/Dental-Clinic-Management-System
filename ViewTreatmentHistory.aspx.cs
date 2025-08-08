using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

public partial class ViewTreatmentHistory : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindData();
        }
    }

    private void BindData()
    {
        // Get the username of the currently logged-in user
        string username = User.Identity.Name;
        TextBox1.Text = username;

        // Check if there are any records for the specified username
        SqlDataSource1.DataBind(); // Make sure the data is bound before checking
        GridView1.DataBind();

        if (GridView1.Rows.Count == 0)
        {
            Label1.Visible = true;
            Label1.Text = "You have no treatment.";
        }
        else
        {
            Label1.Visible = false;
        }
    }

    protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "ViewDetails")
        {
            string[] arguments = e.CommandArgument.ToString().Split(';');
            string appointmentId = arguments[0];
            string appointmentDate = arguments[1];
            string userName = arguments[2];
            string treatmentName = arguments[3];
            string treatmentPrice = arguments[4];
            string status = arguments[5];
            string slotTime = arguments[6];
            

            // Parse appointmentDate string to DateTime object
            DateTime parsedAppointmentDate;
            if (DateTime.TryParse(appointmentDate, out parsedAppointmentDate))
            {
                // Format the appointmentDate as desired (e.g., "MM/dd/yyyy")
                string formattedAppointmentDate = parsedAppointmentDate.ToString("dd/MM/yyyy");

                // Redirect to Default2.aspx with the row details
                Response.Redirect(String.Format("Default2.aspx?date={0}&treatment={1}&slot={2}&username={3}&price={4}&status={5}",
                                                  formattedAppointmentDate, treatmentName, slotTime, userName, treatmentPrice, status ));
            }
            else
            {
                // Handle the case where the appointmentDate string is not in a valid date format
                // You can display an error message or perform other actions as needed
            }
        }
    }

}