using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

public partial class ManageDate : System.Web.UI.Page
{
    SqlConnection connection = new SqlConnection();
    SqlCommand cmd = new SqlCommand();

    protected void Page_Load(object sender, EventArgs e)
    {
        connection.ConnectionString = "Data Source=.\\SQLEXPRESS;AttachDbFilename=|DataDirectory|\\ASPNETDB.MDF;Integrated Security=True;User Instance=True";
        connection.Open();
        cmd.Connection = connection;

        if (!string.IsNullOrEmpty(Session["SuccessMessage"] as string))
        {
            datelbl.Visible = true;
            datelbl.Text = Session["SuccessMessage"].ToString();
            Session.Remove("SuccessMessage");
        }

        if (!IsPostBack)
        {
            BindData();
        }
    }

    private void BindData()
    {
        SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM Dates", connection);
        System.Data.DataTable dt = new System.Data.DataTable();
        da.Fill(dt);
        
    }

    protected void GridView1_RowDeleted(object sender, GridViewDeletedEventArgs e)
    {
        if (e.Exception == null)
        {
            datelbl.Visible = true;
            datelbl.Text = "Date deleted successfully!";
        }
        else
        {
            datelbl.Visible = true;
            datelbl.Text = "An error occurred while deleting the date.";
            e.ExceptionHandled = true;
        }
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        if (Calendar1.SelectedDates.Count == 0)
        {
            datelbl.Visible = true;
            datelbl.Text = "Please select date!!!!";
            return;
        }

        List<DateTime> selectedDates = new List<DateTime>();
        foreach (DateTime selectedDate in Calendar1.SelectedDates)
        {
            selectedDates.Add(selectedDate);
        }
        if (selectedDates.Any(date => IsDateAlreadyExists(date)))
        {
            datelbl.Visible = true;
            datelbl.Text = "Dates already exist!";
            return; 
        }
        foreach (DateTime date in selectedDates)
        {
            InsertDateIntoDatabase(date);
        }
        GridView1.DataBind();
    }
    private bool IsDateAlreadyExists(DateTime date)
    {
        cmd.CommandText = "SELECT COUNT(*) FROM Dates WHERE Date = @Date";
        cmd.Parameters.Clear();
        cmd.Parameters.AddWithValue("@Date", date);
        int count = Convert.ToInt32(cmd.ExecuteScalar());
        return count > 0;
    }

    private void InsertDateIntoDatabase(DateTime date)
    {
        Session["SuccessMessage"] = "Date(s) inserted successfully!";
        int maxDateId = GetMaxDateId();

        cmd.CommandText = "INSERT INTO Dates (DateId, Date) " +
                          "VALUES (@DateId, @Date)";
        cmd.Parameters.Clear();
        cmd.Parameters.AddWithValue("@DateId", maxDateId + 1);
        cmd.Parameters.AddWithValue("@Date", date);
        cmd.ExecuteNonQuery();
        datelbl.Visible = true;
        datelbl.Text = "Date(s) Inserted successfully!!";
       
      

    }
    protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            Button deleteButton = e.Row.Cells[0].Controls[0] as Button;
            if (deleteButton != null)
            {
                deleteButton.CssClass = "Insert-button";
            }
        }
    }
    protected void GridView1_RowCreated(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            Button deleteButton = e.Row.Cells[0].Controls[0] as Button; 
            if (deleteButton != null)
            {
                deleteButton.CssClass = "Insert-button";
            }
        }
    }


    private int GetMaxDateId()
    {
        int maxDateId = 0;
        cmd.CommandText = "SELECT MAX(DateId) FROM Dates";
        object result = cmd.ExecuteScalar();
        if (result != DBNull.Value)
        {
            maxDateId = Convert.ToInt32(result);
        }
        return maxDateId;
    }
}