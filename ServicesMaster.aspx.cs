using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
public partial class _Default : System.Web.UI.Page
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

    private void BindData()
    {
        SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM Treatment", connection);
        System.Data.DataTable dt = new System.Data.DataTable();
        da.Fill(dt);
        rptTreatments.DataSource = dt;
        rptTreatments.DataBind();
    }

    protected void rptTreatments_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        int treatmentId = Convert.ToInt32(e.CommandArgument);
        if (e.CommandName == "EditRecord")
        {
            cmd.CommandText = "SELECT * FROM Treatment WHERE TreatmentID = @TreatmentID";
            cmd.Parameters.AddWithValue("@TreatmentID", treatmentId);
            SqlDataReader reader = cmd.ExecuteReader();
            if (reader.Read())
            {
                txtTreatmentId.Text = reader["TreatmentID"].ToString();
                txtTreatmentName.Text = reader["TreatmentName"].ToString();
               
                txtTreatmentDescription.Text = reader["TreatmentDescription"].ToString();
                txtTreatmentPrice.Text = reader["TreatmentPrice"].ToString();
            }
            reader.Close();
            btnInsertTreatment.Text = "Update";
            btnCancelTreatment.Visible = true;
        }
        else if (e.CommandName == "DeleteRecord")
        {
            DeleteTreatment(treatmentId);
            BindData();
        }
    }

    private void DeleteTreatment(int treatmentId)
    {
        cmd.CommandText = "DELETE FROM Treatment WHERE TreatmentID = @TreatmentID";
        cmd.Parameters.AddWithValue("@TreatmentID", treatmentId);
        cmd.ExecuteNonQuery();
        lblTreatmentMessage.Visible = true;
        lblTreatmentMessage.Text = "Treatment Deleted!";
    }

    protected void btnInsertTreatment_Click(object sender, EventArgs e)
    {
        string treatmentName = txtTreatmentName.Text.Trim();
        string treatmentDescription = txtTreatmentDescription.Text.Trim();

        string treatmentPrice = txtTreatmentPrice.Text.Trim();

        if (btnInsertTreatment.Text == "Insert")
        {
            if (TreatmentNameExists(treatmentName))
            {
                lblTreatmentMessage.Visible = true;
                lblTreatmentMessage.Text = "Treatment already exists!";
                return;
            }
            int maxTreatmentId = GetMaxTreatmentId();

            cmd.CommandText = "INSERT INTO Treatment (TreatmentID, TreatmentName, TreatmentDescription, TreatmentPrice, TreatmentURL) " +
                  "VALUES (@TreatmentID, @TreatmentName, @TreatmentDescription, @TreatmentPrice, @TreatmentURL)";
            cmd.Parameters.Clear();
            cmd.Parameters.AddWithValue("@TreatmentID", maxTreatmentId + 1);
            cmd.Parameters.AddWithValue("@TreatmentName", treatmentName);
            cmd.Parameters.AddWithValue("@TreatmentDescription", treatmentDescription);
            cmd.Parameters.AddWithValue("@TreatmentPrice", treatmentPrice);
            cmd.Parameters.AddWithValue("@TreatmentURL", FileUpload1.FileName);

            cmd.ExecuteNonQuery();
            FileUpload1.SaveAs(Server.MapPath("~/AdminPages/img my web/" + FileUpload1.FileName));

            lblTreatmentMessage.Text = "New Treatment Inserted!";
        }
        else if (btnInsertTreatment.Text == "Update")
        {
            int treatmentId = Convert.ToInt32(txtTreatmentId.Text);

            cmd.CommandText = "UPDATE Treatment SET TreatmentName = @TreatmentName, " +
                              "TreatmentDescription = @TreatmentDescription,TreatmentPrice = @TreatmentPrice, TreatmentURL = @TreatmentURL " +
                              "WHERE TreatmentID = @TreatmentID";
            cmd.Parameters.Clear();
            cmd.Parameters.AddWithValue("@TreatmentID", treatmentId);
            cmd.Parameters.AddWithValue("@TreatmentName", treatmentName);
            cmd.Parameters.AddWithValue("@TreatmentDescription", treatmentDescription);
            cmd.Parameters.AddWithValue("@TreatmentPrice", treatmentPrice);
            cmd.Parameters.AddWithValue("@TreatmentURL", FileUpload1.FileName);

            cmd.ExecuteNonQuery();
            btnInsertTreatment.Text = "Insert";
            lblTreatmentMessage.Visible = true;
            lblTreatmentMessage.Text = "Treatment Updated!";
            btnCancelTreatment.Visible = false;
        }
        ClearTreatmentTextboxes();

        BindData();
    }

    private bool TreatmentNameExists(string treatmentName)
    {
        cmd.CommandText = "SELECT COUNT(*) FROM Treatment WHERE TreatmentName = @TreatmentName";
        cmd.Parameters.AddWithValue("@TreatmentName", treatmentName);
        int count = Convert.ToInt32(cmd.ExecuteScalar());
        return count > 0;
    }

    protected void btnCancelTreatment_Click(object sender, EventArgs e)
    {
        ClearTreatmentTextboxes();
        btnInsertTreatment.Text = "Insert";
        btnCancelTreatment.Visible = false;
    }

    private void ClearTreatmentTextboxes()
    {
        txtTreatmentId.Text = string.Empty;
        txtTreatmentName.Text = string.Empty;
        txtTreatmentDescription.Text = string.Empty;
    }

    private int GetMaxTreatmentId()
    {
        int maxTreatmentId = 0;
        cmd.CommandText = "SELECT MAX(TreatmentID) FROM Treatment";
        object result = cmd.ExecuteScalar();
        if (result != DBNull.Value)
        {
            maxTreatmentId = Convert.ToInt32(result);
        }
        return maxTreatmentId;
    }

}