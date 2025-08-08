using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class PatientPages_UserProfile : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        TextBox1.Text = Profile.fn;
        TextBox2.Text = Profile.ln;
        TextBox3.Text = Profile.contactNo;
        TextBox4.Text = Profile.gender;
        TextBox5.Text = Profile.dob;
        Image1.ImageUrl = "~/PatientPages/img my web/" + Profile.photo;
    }
}