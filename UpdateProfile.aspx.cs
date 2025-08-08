using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.Security;

public partial class PatientPages_UpdateProfile : System.Web.UI.Page
{
    protected void Page_PreInit(object sender, EventArgs e)
    {

    }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            TextBox1.Text = Profile.fn;
            TextBox2.Text = Profile.ln;
            TextBox3.Text = Profile.contactNo;
            TextBox4.Text = Profile.gender;
            TextBox5.Text = Profile.dob;
            Image1.ImageUrl = "~/PatientPages/img my web/" + Profile.photo;

            RangeValidatorDOB.MaximumValue = DateTime.Now.ToShortDateString();
        }
    }

    protected void Button1_Click1(object sender, EventArgs e)
    {
        Profile.fn = TextBox1.Text;
        Profile.ln = TextBox2.Text;
        Profile.contactNo = TextBox3.Text;
        Profile.gender = TextBox4.Text;
        Profile.dob = TextBox5.Text;

        if (FileUpload1.HasFile)
        {
            Profile.photo = FileUpload1.FileName;
            FileUpload1.SaveAs(Server.MapPath("~/PatientPages/img my web/" + FileUpload1.FileName));
        }

        Profile.Save();
        Response.Redirect("UserProfile.aspx");
    }

   }