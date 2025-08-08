using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
public partial class PatientPages_CancelAppointment : System.Web.UI.Page
{
    SqlConnection connection = new SqlConnection();

    protected void Page_Load(object sender, EventArgs e)
    {
        connection.ConnectionString = "Data Source=.\\SQLEXPRESS;AttachDbFilename=|DataDirectory|\\ASPNETDB.MDF;Integrated Security=True;User Instance=True";

        if (!IsPostBack)
        {
            BindData();
        }
    }

    private void BindData()
    {
        string username = User.Identity.Name;
        TextBox1.Text = username;

        // Check if the user has appointments
        bool hasAppointments = CheckAppointments(username);

        if (hasAppointments)
        {
            lblError.Text = "Choose Appointment To Cancel";
        }
        else
        {
            lblError.Text = "You have no appointment. Please book an appointment.";
        }
    }

    private bool CheckAppointments(string username)
    {
        // Check if the user has appointments in the database
        // You may need to modify the SQL query based on your database schema
        string query = "SELECT COUNT(*) FROM Appointment WHERE UserName = @UserName";

        using (SqlCommand command = new SqlCommand(query, connection))
        {
            command.Parameters.AddWithValue("@UserName", username);
            connection.Open();
            int appointmentCount = (int)command.ExecuteScalar();
            connection.Close();

            return appointmentCount > 0;
        }
    }
}