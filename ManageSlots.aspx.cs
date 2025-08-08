using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
public partial class ManageSlots : System.Web.UI.Page
{
    SqlConnection connection = new SqlConnection();
    SqlCommand cmd = new SqlCommand();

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
    protected void GridView1_RowDeleted(object sender, GridViewDeletedEventArgs e)
    {
        if (e.Exception == null)
        {
            lblmsg.Visible = true;
            lblmsg.Text = "Slot deleted successfully!";
        }
        else
        {
            lblmsg.Visible = true;
            lblmsg.Text = "An error occurred while deleting the Slot.";
            e.ExceptionHandled = true;
        }
    }
    protected void GridView1_RowUpdated(object sender, GridViewUpdatedEventArgs e)
    {
        if (e.Exception == null)
        {
            lblmsg.Visible = true;
            lblmsg.Text = "Slot Updated successfully!";
        }
        else
        {
            lblmsg.Visible = true;
            lblmsg.Text = "An error occurred while updating the Slot.";
            e.ExceptionHandled = true;
        }
    }

    private void BindData()
    {
        SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM Slots", connection);
        System.Data.DataTable dt = new System.Data.DataTable();
        da.Fill(dt);

    }

    protected void Button1_Click(object sender, EventArgs e)
    {
        try
        {
            int maxSlotId = GetMaxSlotId();
            string Start = txtStart.Text.Trim();
            string End = txtEnd.Text.Trim();

            if (SlotsExists(Start, End))
            {
                lblmsg.Visible = true;
                lblmsg.Text = "Slot already exists!";
                return;
            }

            cmd.CommandText = "INSERT INTO Slots (SlotId,StartTime, EndTime) VALUES (@SlotId,@StartTime, @EndTime)";
            cmd.Parameters.Clear();
            cmd.Parameters.AddWithValue("@SlotId", maxSlotId + 1);
            cmd.Parameters.AddWithValue("@StartTime", Start);
            cmd.Parameters.AddWithValue("@EndTime", End);

            cmd.ExecuteNonQuery();

            lblmsg.Visible = true;
            lblmsg.Text = "Slot Inserted successfully!!";
            BindData();
            ClearSlotsTextboxes();
            GridView1.DataBind();
        }
        catch (Exception ex)
        {
            lblmsg.Text = "Error: " + ex.Message;
        }
        finally
        {
            connection.Close();
        }
    }

    private bool SlotsExists(string StartTime, string EndTime)
    {
        cmd.CommandText = "SELECT COUNT(*) FROM Slots WHERE StartTime = @StartTime AND EndTime = @EndTime";
        cmd.Parameters.AddWithValue("@StartTime", StartTime);
        cmd.Parameters.AddWithValue("@EndTime", EndTime);
        int count = Convert.ToInt32(cmd.ExecuteScalar());
        return count > 0;
    }

    protected void Button2_Click(object sender, EventArgs e)
    {
        ClearSlotsTextboxes();
    }

    private void ClearSlotsTextboxes()
    {
        txtStart.Text = string.Empty;
        txtEnd.Text = string.Empty;
    }

    private int GetMaxSlotId()
    {
        int maxSlotId = 0;
        cmd.CommandText = "SELECT MAX(SlotId) FROM Slots";
        object result = cmd.ExecuteScalar();
        if (result != DBNull.Value)
        {
            maxSlotId = Convert.ToInt32(result);
        }
        return maxSlotId;
    }
}