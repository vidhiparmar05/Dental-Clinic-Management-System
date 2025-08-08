using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
public partial class GalleryM : System.Web.UI.Page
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
        SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM Gallery", connection);
        System.Data.DataTable dt = new System.Data.DataTable();
        da.Fill(dt);
        rptGallery.DataSource = dt;
        rptGallery.DataBind();
    }


    protected void rptGallery_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        int ImgId = Convert.ToInt32(e.CommandArgument);

        if (e.CommandName == "DeleteRecord")
        {
            DeleteImg(ImgId);
            BindData();
        }
    }

    private void DeleteImg(int ImgId)
    {
        cmd.CommandText = "DELETE FROM Gallery WHERE ImgId = @ImgId";
        cmd.Parameters.AddWithValue("@ImgId", ImgId);
        cmd.ExecuteNonQuery();
        lblImgMessage.Visible = true;
        lblImgMessage.Text = "Image Deleted!";
    }

    protected void btnInsertImg_Click(object sender, EventArgs e)
    {
        if (btnInsertImg.Text == "Insert")
        {
            int maxImgId = GetMaxImgId();

            cmd.CommandText = "INSERT INTO Gallery (ImgId, Imgurl) VALUES (@ImgId, @Imgurl)";
            cmd.Parameters.Clear();
            cmd.Parameters.AddWithValue("@ImgId", maxImgId + 1);
            cmd.Parameters.AddWithValue("@Imgurl", FileUpload1.FileName);

            cmd.ExecuteNonQuery();
            FileUpload1.SaveAs(Server.MapPath("~/AdminPages/img my web/" + FileUpload1.FileName));

            lblImgMessage.Text = "New Image Inserted!";
        }
        else if (btnInsertImg.Text == "Update")
        {
            int ImgId = Convert.ToInt32(txtImgId.Text);

            cmd.CommandText = "UPDATE Gallery SET Imgurl = @Imgurl WHERE ImgId = @ImgId";
            cmd.Parameters.Clear();
            cmd.Parameters.AddWithValue("@ImgId", ImgId);
            cmd.Parameters.AddWithValue("@Imgurl", FileUpload1.FileName);

            cmd.ExecuteNonQuery();
            btnInsertImg.Text = "Insert";
            lblImgMessage.Visible = true;
            lblImgMessage.Text = "Image Updated!";
            btnCancelImg.Visible = false;
        }
        ClearImgTextboxes();

        BindData();
    }

    protected void btnCancelImg_Click(object sender, EventArgs e)
    {
        ClearImgTextboxes();

        btnInsertImg.Text = "Insert";
        btnCancelImg.Visible = false;
    }

    private void ClearImgTextboxes()
    {
        txtImgId.Text = string.Empty;
    }

    private int GetMaxImgId()
    {
        int maxImgId = 0;
        cmd.CommandText = "SELECT MAX(ImgId) FROM Gallery";
        object result = cmd.ExecuteScalar();
        if (result != DBNull.Value)
        {
            maxImgId = Convert.ToInt32(result);
        }
        return maxImgId;
    }
}