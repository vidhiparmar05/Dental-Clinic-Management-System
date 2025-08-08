using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class ForgotPassword : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void PasswordRecovery1_SendingMail(object sender, MailMessageEventArgs e)
    {

        string userEmail = e.Message.To[0].Address;


        string resetPasswordLink = Request.Url.GetLeftPart(UriPartial.Authority) + "/ResetPassword.aspx?email=" + userEmail;


        e.Message.Body = "Please click the following link to reset your password: " + resetPasswordLink;
    }

}