using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.Security;

public partial class Registration : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            RangeValidatorDOB.MaximumValue = DateTime.Now.ToShortDateString();
        }
    }
    protected void CreateUserWizard1_FinishButtonClick(object sender, WizardNavigationEventArgs e)
    {
        Profile.fn = TextBox1.Text;
        Profile.ln = TextBox2.Text;
        Profile.contactNo = TextBox3.Text;
        Profile.gender = RadioButtonList1.SelectedValue;
        Profile.dob = TextBox4.Text;
        Profile.photo = FileUpload1.FileName;

        String s = Server.MapPath("img my web");
        FileUpload1.SaveAs(s + "/" + FileUpload1.FileName);
    }
    protected void CreateUserWizard1_CreatedUser(object sender, EventArgs e)
    {
        
    }
    protected void CreateUserWizard1_PreviousButtonClick(object sender, WizardNavigationEventArgs e)
    {
        
        if (CreateUserWizard1.ActiveStepIndex == 1) 
        {
           
            CreateUserWizard1.ActiveStepIndex = 0; 
        }
    }
}