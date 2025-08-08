<%@ Page Title="" Language="C#" MasterPageFile="~/VisitorPages/MasterPageeee.master" AutoEventWireup="true" CodeFile="Login.aspx.cs" Inherits="Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
         .login-button
          {
            border-style: none;
            border-color: inherit;
            border-width: medium;
            font-size: 18px; 
            padding: 10px 50px; 
            border-radius: 10px; 
            background-color: #CCFFFF; 
            color: #336699; 
            cursor: pointer; 
            justify-content: center;
          }
         .login-link-button
           {
            color: #CCFFFF;
            font-size: 18px;
           }
          .aaa
            {
              font-size:18px;
            }
        .login-form
         {
            border-radius: 15px;
            overflow: hidden; 
            padding: 10px 50px;
         }
        .rounded-input
         {
            border-radius: 8px; 
         }
      .style47
        {
            height: 2px;
        }
       .style48
        {
            width: 433px;
        }
 </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    </br>
</br>
</br>
</br></br></br></br></br></br>
<div style="display: flex;  justify-content: center; height: 100vh;" >
    <asp:Login ID="Login1" runat="server" BackColor="#336699" ForeColor="White" 
        Height="401px" Width="317px" CreateUserText="New User" 
        CreateUserUrl="~/Registration.aspx" CssClass="login-form">
        <LayoutTemplate>
            <table cellpadding="1" cellspacing="0" style="border-collapse: collapse;">
                <tr>
                    <td>
                        <table cellpadding="0" style="height:376px;width:304px;">
                            <tr>
                                <td align="center" colspan="2" style="font-size:42px; font-weight:bold;" 
                                    style="margin-bottom: 40px;">
                                    Log In</td>
                            </tr>
                            <tr>
                                <td align="right" style="margin-bottom: 30px;" class="style48">
                                    <asp:Label ID="UserNameLabel" runat="server" AssociatedControlID="UserName" 
                                        Font-Size="Large" Font-Bold="True">User Name:</asp:Label>
                                </td>
                                <td>
                                    
                                    <asp:TextBox ID="UserName" runat="server" Height="37px" Width="193px" CssClass="rounded-input"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="UserNameRequired" runat="server" 
                                        ControlToValidate="UserName" ErrorMessage="User Name is required." 
                                        ToolTip="User Name is required." ValidationGroup="Login1" ForeColor="Red">*</asp:RequiredFieldValidator>
                                </td>
                            </tr>
                            <tr>
                                <td align="right" style="margin-bottom: 30px;" class="style48">
                                    <asp:Label ID="PasswordLabel" runat="server" AssociatedControlID="Password" Font-Size="Large" Font-Bold="True">Password:</asp:Label>
                                </td>
                                <td>
                                   
                                    <asp:TextBox ID="Password" runat="server" TextMode="Password" Height="37px" Width="193px" CssClass="rounded-input"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="PasswordRequired" runat="server" 
                                        ControlToValidate="Password" ErrorMessage="Password is required." 
                                        ToolTip="Password is required." ValidationGroup="Login1" ForeColor="Red">*</asp:RequiredFieldValidator>
                                </td>
                            </tr>
                            <tr>
                                <td colspan="2">
                                    <center><asp:CheckBox ID="RememberMe" runat="server" Text="Remember me next time." /></center>
                                </td>
                            </tr>
                            <tr>
                                <td align="center" colspan="2" style="color:Red;">
                                    <asp:Literal ID="FailureText" runat="server" EnableViewState="False"></asp:Literal>
                                </td>
                            </tr>
                            <tr>
                                <td align="center" colspan="2" class="style47">
                                    <asp:Button ID="LoginButton"  runat="server" CommandName="Login" 
                                        CssClass="login-button" Text="Log In" ValidationGroup="Login1" 
                                        onclick="LoginButton_Click" />
                                </td>
                            </tr>
                    <tr>
    <td align="center" colspan="2">
        <center><a href="Registration.aspx" class="login-link-button">New User</a></center> 
    </td>
   <tr>
    <td align="center" colspan="2">
        <a href="ForgotPassword.aspx" class="login-link-button">Forgot Password</a>
    </td>
</tr>



                        </table>
                    </td>
                </tr>
            </table>
        </LayoutTemplate>
        <LoginButtonStyle CssClass="login-button" />
        <TitleTextStyle Font-Bold="True" Font-Size="X-Large" />
    </asp:Login>
    </div>
</asp:Content>

