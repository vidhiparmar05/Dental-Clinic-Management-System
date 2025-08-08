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
public partial class BookAppointment : System.Web.UI.Page
{
    SqlConnection connection = new SqlConnection();
    SqlCommand cmd = new SqlCommand();
    string username;
    protected void Page_Load(object sender, EventArgs e)
    {
        connection.ConnectionString = "Data Source=.\\SQLEXPRESS;AttachDbFilename=|DataDirectory|\\ASPNETDB.MDF;Integrated Security=True;User Instance=True";

        if (!IsPostBack)
        {
            if (User.Identity.IsAuthenticated)
            {
                // Get the username
                username = User.Identity.Name;

                // Set the text of Label3 to the username
              
            }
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

    }




    protected void Button1_Click(object sender, EventArgs e)
    {
        username = User.Identity.Name;
        string selectedDate = DropDownList1.SelectedValue;

        // Fetch DateId from selected date
        cmd.CommandText = "SELECT DateId FROM Dates WHERE CONVERT(DATE, Date) = @SelectedDate";
        cmd.Parameters.Clear();
        cmd.Parameters.AddWithValue("@SelectedDate", Convert.ToDateTime(selectedDate).Date);
        object dateidObj = cmd.ExecuteScalar();

        if (dateidObj == DBNull.Value || dateidObj == null)
        {
            lbl.Text = "Selected date is invalid.";
            lbl.Visible = true;
            return;
        }

        int dateid = Convert.ToInt32(dateidObj);

        // Fetch SlotId based on the selected slot time
        string selectedSlotTime = DropDownList2.SelectedValue;

        cmd.CommandText = "SELECT SlotId FROM Slots WHERE CONVERT(VARCHAR, StartTime, 108) + '-' + CONVERT(VARCHAR, EndTime, 108) = @SelectedSlotTime";
        cmd.Parameters.Clear();
        cmd.Parameters.AddWithValue("@SelectedSlotTime", selectedSlotTime);
        object slotidObj = cmd.ExecuteScalar();

        if (slotidObj == DBNull.Value || slotidObj == null)
        {
            lbl.Text = "Selected slot is invalid.";
            lbl.Visible = true;
            return;
        }

        int slotid = Convert.ToInt32(slotidObj);

        if (AppointmentExists(dateid, slotid))
        {
            lbl.Text = "An appointment for the selected date and slot already exists.";
            lbl.Visible = true;
            return;
        }
        int maxAppointmentId = GetMaxAppointmentId();

        // Fetch Remarks from TextBox1
        string remarks = TextBox1.Text.Trim();

        cmd.CommandText = "INSERT INTO Appointment (AppointmentId, UserName, DateId, SlotId, Remarks) " +
                          "VALUES (@AppointmentId, @UserName, @DateId, @SlotId, @Remarks)";
        cmd.Parameters.Clear();
        cmd.Parameters.AddWithValue("@AppointmentId", maxAppointmentId + 1);
        cmd.Parameters.AddWithValue("@UserName", username);
        cmd.Parameters.AddWithValue("@DateId", dateid);
        cmd.Parameters.AddWithValue("@SlotId", slotid);
        cmd.Parameters.AddWithValue("@Remarks", remarks); // Add Remarks parameter

        cmd.ExecuteNonQuery();

        SendConfirmationEmail(username, selectedDate, maxAppointmentId + 1);
        ClearAppointmentTextboxes();
        lbl.Text = "Appointment booked successfully!!";
        lbl.Visible = true;
    }

    private bool UsernameExists(string username)
    {
        cmd.CommandText = "SELECT COUNT(*) FROM aspnet_Users WHERE UserName = @UserName";
        cmd.Parameters.AddWithValue("@UserName", username);
        int count = Convert.ToInt32(cmd.ExecuteScalar());
        return count > 0;
    }
    protected void Button2_Click(object sender, EventArgs e)
    {
        ClearAppointmentTextboxes();
    }

    private void ClearAppointmentTextboxes()
    {
        txtAppID.Text = string.Empty;
      

    }

    private int GetMaxAppointmentId()
    {
        int maxAppointmentId = 0;
        cmd.CommandText = "SELECT MAX(AppointmentId) FROM Appointment";
        object result = cmd.ExecuteScalar();
        if (result != DBNull.Value)
        {
            maxAppointmentId = Convert.ToInt32(result);
        }
        return maxAppointmentId;
    }
    private bool AppointmentExists(int dateId, int slotId)
    {
        cmd.CommandText = "SELECT COUNT(*) FROM Appointment WHERE DateId = @DateId AND SlotId = @SlotId";
        cmd.Parameters.Clear();
        cmd.Parameters.AddWithValue("@DateId", dateId);
        cmd.Parameters.AddWithValue("@SlotId", slotId);
        int count = Convert.ToInt32(cmd.ExecuteScalar());
        return count > 0;
    }
    private void SendConfirmationEmail(string username, string selectedDate, int appointmentId)
    {
        try
        {
            MembershipUser user = Membership.GetUser(username);

            string toAddress = user.Email;
            string subject = "Appointment Confirmation";
            string slotTime = GetSlotTimeForAppointment(appointmentId);

            // Format the selectedDate without the time component
            DateTime dateWithoutTime = Convert.ToDateTime(selectedDate);
            string formattedDate = dateWithoutTime.ToString("dd-MM-yyyy");

            // Format slotTime without seconds
            slotTime = slotTime.Split(':')[0] + ":" + slotTime.Split(':')[1];

            string body = String.Format("Dear {0},\n\nYour appointment (ID: {1}) for {2} at Aagam dental clinic and implant center has been successfully booked.\nSlot Time: {3}\n\nThank you!", username, appointmentId, formattedDate, slotTime);

            MailMessage mail = new MailMessage("vidhiparmar2480@gmail.com", toAddress, subject, body);
            SmtpClient smtp = new SmtpClient("smtp.gmail.com", 587);
            smtp.Credentials = new NetworkCredential("kameshraval@somlalit.org", "#Samarth123$");
            smtp.EnableSsl = true;

            smtp.Send(mail);
        }
        catch (Exception ex)
        {
            lbl.Text = "Error sending confirmation email: " + ex.Message;
            lbl.Visible = true;
        }
    }

private string GetSlotTimeForAppointment(int appointmentId)
{
    string slotTime = "";
    slotTime = GetTimeForAppointmentId(appointmentId);

    return slotTime;
}

private string GetTimeForAppointmentId(int appointmentId)
{
    string slotTime = "";

    try
    {
        using (SqlConnection connection = new SqlConnection("Data Source=.\\SQLEXPRESS;AttachDbFilename=|DataDirectory|\\ASPNETDB.MDF;Integrated Security=True;User Instance=True"))
        {
            connection.Open();

            using (SqlCommand cmd = new SqlCommand("SELECT CONVERT(VARCHAR, s.StartTime, 108) + '-' + CONVERT(VARCHAR, s.EndTime, 108) AS TimeRange FROM Slots s INNER JOIN Appointment a ON s.SlotId = a.SlotId WHERE a.AppointmentId = @AppointmentId", connection))
            {
                cmd.Parameters.AddWithValue("@AppointmentId", appointmentId);

                object result = cmd.ExecuteScalar();
               if (result != null && result != DBNull.Value)
                {
                    slotTime = result.ToString();
                }
                else
                {
                    slotTime = "Not Available";
                }
            }
        }
    }
    catch (Exception ex)
    {
        slotTime = "Error retrieving slot time: " + ex.Message;
    }

    return slotTime;
}

}