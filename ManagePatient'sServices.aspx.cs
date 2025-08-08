using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;


public partial class ManagePatient_sServices : System.Web.UI.Page
{
    SqlConnection connection = new SqlConnection();
    SqlCommand cmd = new SqlCommand();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindData();
            BindGridView();

        }
    }

    private void BindData()
    {
        try
        {
            using (SqlConnection connection = new SqlConnection("Data Source=.\\SQLEXPRESS;AttachDbFilename=|DataDirectory|\\ASPNETDB.MDF;Integrated Security=True;User Instance=True"))
            {
                connection.Open();

                SqlDataAdapter da = new SqlDataAdapter("SELECT Date, DateId FROM Dates WHERE Date >= CAST(GETDATE() AS DATE) AND DateId IN (SELECT DateId FROM Appointment)", connection);
                System.Data.DataTable dt = new System.Data.DataTable();
                da.Fill(dt);
                DropDownList1.DataTextField = "Date";
                DropDownList1.DataValueField = "DateId";
                DropDownList1.DataSource = dt;
                DropDownList1.DataBind();
            }
        }
        catch (Exception ex)
        {
            TextBox1.Text = "Error: " + ex.Message;
        }

        DropDownList1.AutoPostBack = true;
        DropDownList3.AutoPostBack = true;
    }


    protected void DropDownList1_SelectedIndexChanged(object sender, EventArgs e)
    {
        try
        {
            int dateId = Convert.ToInt32(DropDownList1.SelectedValue);
            TextBox1.Text = dateId.ToString();
            int appointmentId = GetAppointmentId(dateId);
            TextBox2.Text = appointmentId.ToString();
        }
        catch (Exception ex)
        {
            DisplayError("Error in DropDownList1_SelectedIndexChanged: " + ex.Message);
        }
    }


    private int GetAppointmentId(int dateId)
    {
        int appointmentId = 0;

        try
        {
            using (SqlConnection newConnection = new SqlConnection("Data Source=.\\SQLEXPRESS;AttachDbFilename=|DataDirectory|\\ASPNETDB.MDF;Integrated Security=True;User Instance=True"))
            {
                string query = "SELECT AppointmentID FROM Appointment WHERE DateId = @DateId";

                using (SqlCommand cmd = new SqlCommand(query, newConnection))
                {
                    cmd.Parameters.AddWithValue("@DateId", dateId);

                    newConnection.Open();
                    object result = cmd.ExecuteScalar();

                    if (result != null && result != DBNull.Value)
                    {
                        appointmentId = Convert.ToInt32(result);
                    }
                }
            }
        }
        catch (Exception ex)
        {
            TextBox2.Text = "Error: " + ex.Message;
        }
        TextBox2.Text = appointmentId.ToString();

        return appointmentId;
    }

    private int GetDateIdFromDatabase(string selectedDate)
    {
        int dateId = 0;

        try
        {
            using (SqlConnection newConnection = new SqlConnection("Data Source=.\\SQLEXPRESS;AttachDbFilename=|DataDirectory|\\ASPNETDB.MDF;Integrated Security=True;User Instance=True"))
            {
                string query = "SELECT DateId FROM Dates WHERE Date = @SelectedDate";

                using (SqlCommand cmd = new SqlCommand(query, newConnection))
                {
                    cmd.Parameters.AddWithValue("@SelectedDate", selectedDate);
                    newConnection.Open();
                    object result = cmd.ExecuteScalar();

                    if (result != null && result != DBNull.Value)
                    {
                        dateId = Convert.ToInt32(result);
                    }
                }

            }
        }
        catch (Exception ex)
        {
            DisplayError(ex.Message);
        }
        TextBox1.Text = dateId.ToString();

        return dateId;
    }

    protected void DropDownList3_SelectedIndexChanged(object sender, EventArgs e)
    {
        try
        {
            string selectedTreatmentName = DropDownList3.SelectedValue;
            int treatmentId = GetTreatmentId(selectedTreatmentName);
            TextBox3.Text = treatmentId.ToString();

            // Fetch treatment price from the database
            decimal treatmentPrice = GetTreatmentPrice(selectedTreatmentName);
            TextBox4.Text = treatmentPrice.ToString(); // Set treatment price to TextBox4
        }
        catch (Exception ex)
        {
            DisplayError("Error in DropDownList3_SelectedIndexChanged: " + ex.Message);
        }
    }
    private decimal GetTreatmentPrice(string treatmentName)
    {
        decimal treatmentPrice = 0;

        try
        {
            using (SqlConnection newConnection = new SqlConnection("Data Source=.\\SQLEXPRESS;AttachDbFilename=|DataDirectory|\\ASPNETDB.MDF;Integrated Security=True;User Instance=True"))
            {
                string query = "SELECT TreatmentPrice FROM Treatment WHERE TreatmentName = @TreatmentName";

                using (SqlCommand cmd = new SqlCommand(query, newConnection))
                {
                    cmd.Parameters.AddWithValue("@TreatmentName", treatmentName);

                    newConnection.Open();
                    object result = cmd.ExecuteScalar();

                    if (result != null && result != DBNull.Value)
                    {
                        treatmentPrice = Convert.ToDecimal(result);
                    }
                }
            }
        }
        catch (Exception ex)
        {
            DisplayError("Error fetching treatment price: " + ex.Message);
        }

        return treatmentPrice;
    }

    private int GetTreatmentId(string treatmentName)
    {
        int treatmentId = 0;

        try
        {
            using (SqlConnection newConnection = new SqlConnection("Data Source=.\\SQLEXPRESS;AttachDbFilename=|DataDirectory|\\ASPNETDB.MDF;Integrated Security=True;User Instance=True"))
            {
                string query = "SELECT TreatmentID FROM Treatment WHERE TreatmentName = @TreatmentName";

                using (SqlCommand cmd = new SqlCommand(query, newConnection))
                {
                    cmd.Parameters.AddWithValue("@TreatmentName", treatmentName);

                    newConnection.Open();
                    object result = cmd.ExecuteScalar();

                    if (result != null && result != DBNull.Value)
                    {
                        treatmentId = Convert.ToInt32(result);
                    }
                }
            }
        }
        catch (Exception ex)
        {
        }
        TextBox3.Text = treatmentId.ToString();

        return treatmentId;
    }

    protected void InsertButton_Click(object sender, EventArgs e)
    {
        try
        {
            int appointmentId = Convert.ToInt32(TextBox2.Text);
            int treatmentId = Convert.ToInt32(TextBox3.Text);
            string status = DropDownList5.SelectedValue; // Get the selected payment status from the dropdown list
            string invoiceDate = DateTime.Today.ToString("yyyy-MM-dd");
            // Get the selected date from DropDownList1
            string selectedDate = DropDownList1.SelectedItem.Text;
            // Get the selected treatment name from DropDownList3
            string selectedTreatmentName = DropDownList3.SelectedItem.Text;
            // Get the selected slot time from DropDownList2
            string selectedSlotTime = GetSelectedSlotTime(selectedDate); // Get the slot time for the selected date
            // Get the selected username from DropDownList2
            string username = DropDownList2.SelectedItem.Text;

            // Get the treatment price from TextBox4
            decimal treatmentPrice = Convert.ToDecimal(TextBox4.Text);

            // Construct the string variables with the required information
            string selectedDateTime = selectedDate; // You can add time here if it's needed
            string treatment = selectedTreatmentName;
            string price = treatmentPrice.ToString();
            string statusString = status;

            // Now you can use these string variables as needed
            // For example, you can pass them to a method for further processing/storage

            // Insert the data into the database table
            InsertIntoPSTable(appointmentId, treatmentId, status);

            // Display success message
            DisplaySuccessMessage("Data successfully inserted.");

            // Refresh the GridView with the latest items
            BindGridView();
        }
        catch (Exception ex)
        {
            DisplayError(ex.Message);
        }
    }
    // Method to get the slot time for the selected date
    private string GetSelectedSlotTime(string selectedDate)
    {
        // You need to fetch the slot time for the selected date from your database
        // For demonstration purposes, let's assume you have a method to fetch the slot time based on the selected date
        // Replace this with your actual implementation to fetch the slot time from the database
        string slotTime = DropDownList4.SelectedItem.Text; // Replace this with the actual slot time fetched from the database
        return slotTime;
    }

    private void BindGridView()
    {
        GridView1.DataBind();
    }



    private void DisplayError(string errorMessage)
    {
        lblError.Visible = true;
        lblError.Text = errorMessage;
    }



    private void InsertIntoPSTable(int appointmentId, int treatmentId, string Status)
    {
        try
        {
            if (!IsCombinationExists(appointmentId, treatmentId))
            {
                int maxPSId = GetMaxPSId();

                using (SqlConnection newConnection = new SqlConnection("Data Source=.\\SQLEXPRESS;AttachDbFilename=|DataDirectory|\\ASPNETDB.MDF;Integrated Security=True;User Instance=True"))
                {
                    newConnection.Open();
                    using (SqlCommand insertCmd = new SqlCommand("INSERT INTO PS (PSId, AppointmentId, TreatmentId, Status) VALUES (@PSId, @AppointmentId, @TreatmentId, @Status)", newConnection))
                    {
                        insertCmd.Parameters.AddWithValue("@PSId", maxPSId + 1);
                        insertCmd.Parameters.AddWithValue("@AppointmentId", appointmentId);
                        insertCmd.Parameters.AddWithValue("@TreatmentId", treatmentId);
                        insertCmd.Parameters.AddWithValue("@Status", Status);

                        insertCmd.ExecuteNonQuery();
                        DisplayError("Successfully stored in the PS table.");
                    }
                }
            }
            else
            {
                DisplayError("Entry already exists in the PS table.");
            }
        }
        catch (Exception ex)
        {
            DisplayError(ex.Message);
        }
    }
    private bool IsCombinationExists(int appointmentId, int treatmentId)
    {
        using (SqlConnection newConnection = new SqlConnection("Data Source=.\\SQLEXPRESS;AttachDbFilename=|DataDirectory|\\ASPNETDB.MDF;Integrated Security=True;User Instance=True"))
        {
            newConnection.Open();

            string query = "SELECT COUNT(*) FROM PS WHERE AppointmentId = @AppointmentId AND TreatmentId = @TreatmentId";

            using (SqlCommand cmd = new SqlCommand(query, newConnection))
            {
                cmd.Parameters.AddWithValue("@AppointmentId", appointmentId);
                cmd.Parameters.AddWithValue("@TreatmentId", treatmentId);

                int count = Convert.ToInt32(cmd.ExecuteScalar());
                return count > 0;
            }
        }
    }

    protected void GridView1_RowDeleted(object sender, GridViewDeletedEventArgs e)
    {
        if (e.Exception == null)
        {
            // Check if any rows were affected by the deletion
            if (e.AffectedRows > 0)
            {
                // Display success message
                DisplaySuccessMessage("Record deleted successfully.");
            }
            else
            {
                // Display a message indicating that no rows were deleted
                DisplayErrorMessage("No rows were deleted.");
            }
        }
        else
        {
            // Display error message if an exception occurred during deletion
            DisplayErrorMessage("Error deleting row: " + e.Exception.Message);

            // Set the ExceptionHandled property to true to indicate that the exception has been handled
            e.ExceptionHandled = true;
        }
    }

    private int GetMaxPSId()
    {
        int maxPSId = 0;

        using (SqlConnection newConnection = new SqlConnection("Data Source=.\\SQLEXPRESS;AttachDbFilename=|DataDirectory|\\ASPNETDB.MDF;Integrated Security=True;User Instance=True"))
        {
            using (SqlCommand maxPSIdCmd = new SqlCommand("SELECT MAX(PSId) FROM PS", newConnection))
            {
                newConnection.Open();
                object result = maxPSIdCmd.ExecuteScalar();

                if (result != DBNull.Value)
                {
                    maxPSId = Convert.ToInt32(result);
                }
            }
        }

        return maxPSId;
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

            // Format the appointment date
            DateTime formattedAppointmentDate = DateTime.Parse(appointmentDate);
            string formattedDate = formattedAppointmentDate.ToString("dd/MM/yyyy");

            // Redirect to Default2.aspx with the row details
            Response.Redirect(String.Format("Default2.aspx?date={0}&treatment={1}&slot={2}&username={3}&price={4}&status={5}",
                                              formattedDate, treatmentName, slotTime, userName, treatmentPrice, status));
        }
    }


    private void DisplaySuccessMessage(string message)
    {
        // Implement your logic to display success message
        // For example, set a label text to display the message
        lblError.Text = message;
        lblError.ForeColor = System.Drawing.Color.Red;
    }

    private void DisplayErrorMessage(string message)
    {
        // Implement your logic to display error message
        // For example, set a label text to display the message
        lblError.Text = message;
        lblError.ForeColor = System.Drawing.Color.Red;
    }


}