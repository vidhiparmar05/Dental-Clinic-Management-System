<%@ Page Title="" Language="C#" MasterPageFile="~/PatientPages/MasterPage.master" AutoEventWireup="true" CodeFile="ChangePassword.aspx.cs" Inherits="AdminPages_ChangePassword" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .change-pass-button1 {
            border-style: none;
            border-color: inherit;
            border-width: medium;
            width: 180;
            font-size: 20px;
            padding: 8px 8px;
            border-radius: 10px;
            background-color: #CCFFFF;
            color: #336699;
            cursor: pointer;
             margin-left: 15px; 
        }
        .change-pass-button2 {
            border-style: none;
            border-color: inherit;
            border-width: medium;
            font-size: 20px;
            padding: 8px 50px;
            border-radius: 10px;
            background-color: #CCFFFF;
            color: #336699;
            cursor: pointer;
             margin-right: 30px; 
        }

         .change-pass-form {
            border-radius: 15px;
            overflow: hidden; 
            padding: 10px 50px;
             background-color: #336699; 
             margin: auto;
             }

        .rounded-input {
            border-radius: 8px;
            text-align: left;
            margin-left: 0px;
        }

        .style46 {
            width: 441px;
            height: 401px;
        }

       .change-pass-font {
            font-size: 28px; 
            font-weight: bold; 
            color: white; 
            text-align: center; 
           
       }  
       .textbox-align {
            text-align: center;
        } 
        
        .style47
        {
            font-size: 30px; 
            font-weight: bold; 
            color: white; 
            text-align: center;
            height: 86px;
        }
        .style49
        {
            width: 10px;
        }
        .style50
        {
            height: 93px;
        }
        
        .style51
        {
            width: 577px;
        }
       .textbox-margin {
    margin-right: 15px; 
} 
    </style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
 <div style="display: flex;">
        <asp:ChangePassword ID="ChangePassword1" runat="server" 
            ContinueDestinationPageUrl="~/Login.aspx" CssClass="change-pass-form" 
            Height="26px" Width="316px" SuccessTitleText="">
            <ChangePasswordTemplate>
                <table cellpadding="1" cellspacing="0" style="border-collapse:collapse;">
                    <tr>
                        <td bgcolor="#336699" class="style46" style="color: #FFFFFF">
                            <table cellpadding="0">
                                <tr>
                                    <td align="center" colspan="2" class="style47">
                                        Change Your Password
                                    </td>
                                </tr>
                                <tr>
                                    <td class="style49" align="center">
                                        <asp:Label ID="CurrentPasswordLabel" runat="server" AssociatedControlID="CurrentPassword" Font-Size="Large">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Old Password:</asp:Label>
                                    </td>
                                    <td class="style51">
                                        <asp:TextBox ID="CurrentPassword" runat="server" TextMode="Password" 
                                            CssClass="rounded-input textbox-margin" Height="37px" Width="193px"></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="CurrentPasswordRequired" runat="server" 
                                            ControlToValidate="CurrentPassword" ErrorMessage="Password is required." 
                                            ToolTip="Password is required." ValidationGroup="ChangePassword1" 
                                            ForeColor="Red">*</asp:RequiredFieldValidator>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="style49" align="center">
                                        <asp:Label ID="NewPasswordLabel" runat="server" AssociatedControlID="NewPassword" Font-Size="Large">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;New Password:</asp:Label>
                                    </td>
                                    <td class="style51">
                                        <asp:TextBox ID="NewPassword" runat="server" TextMode="Password" 
                                            CssClass="rounded-input textbox-margin" Height="37px" Width="193px"></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="NewPasswordRequired" runat="server" 
                                            ControlToValidate="NewPassword" ErrorMessage="New Password is required." 
                                            ToolTip="New Password is required." ValidationGroup="ChangePassword1" 
                                            ForeColor="Red">*</asp:RequiredFieldValidator>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="style49" align="center">
                                        <asp:Label ID="ConfirmNewPasswordLabel" runat="server" AssociatedControlID="ConfirmNewPassword" Font-Size="Large">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Confirm Password:</asp:Label>
                                    </td>
                                    <td class="style51">
                                        <asp:TextBox ID="ConfirmNewPassword" runat="server" TextMode="Password" 
                                            CssClass="rounded-input textbox-margin" Height="37px" Width="193px"></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="ConfirmNewPasswordRequired" runat="server" 
                                            ControlToValidate="ConfirmNewPassword" 
                                            ErrorMessage="Confirm New Password is required." 
                                            ToolTip="Confirm New Password is required." ValidationGroup="ChangePassword1" 
                                            ForeColor="Red">*</asp:RequiredFieldValidator>
                                    </td>
                                </tr>
                                <tr>
                                    <td align="center">
                                        <asp:CompareValidator ID="NewPasswordCompare" runat="server" 
                                            ControlToCompare="NewPassword" ControlToValidate="ConfirmNewPassword" 
                                            Display="Dynamic" 
                                            ErrorMessage="The Confirm New Password must match the New Password entry." 
                                            ValidationGroup="ChangePassword1" ForeColor="Red"></asp:CompareValidator>
                                    </td>
                                </tr>
                                <tr>
                                    <td align="center" colspan="2" style="color:Red;">
                                        <asp:Literal ID="FailureText" runat="server" EnableViewState="False"></asp:Literal>
                                    </td>
                                </tr>
                                <tr>
                                    <td align="center" class="style50">
                                       <asp:Button ID="ChangePasswordPushButton" runat="server" 
                                            CommandName="ChangePassword" Text="Change Password" 
                                            ValidationGroup="ChangePassword1" CssClass="change-pass-button1" />
                                    </td>
                                    <td align="right" Width="250px"> 
                                        <asp:Button ID="Button1" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" CssClass="change-pass-button2" />
                                    </td>

                             </tr>
                             
                            </table>
                        </td>
                    </tr>
                </table>
            </ChangePasswordTemplate>
            <ContinueButtonStyle CssClass="change-pass-button2" />
            <SuccessTextStyle Font-Bold="True" Font-Size="24px" ForeColor="White" />
        </asp:ChangePassword>
    </div>

</asp:Content>


