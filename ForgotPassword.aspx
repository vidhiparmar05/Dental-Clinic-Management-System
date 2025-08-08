<%@ Page Title="" Language="C#" MasterPageFile="~/VisitorPages/MasterPageeee.master" AutoEventWireup="true" CodeFile="ForgotPassword.aspx.cs" Inherits="ForgotPassword" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<style type="text/css">
         .button1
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
            text-align: center;
             display: block; 
            margin: 0 auto;
      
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
</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server"><center>
    <asp:PasswordRecovery ID="PasswordRecovery1" runat="server" Height="348px" 
        Width="416px" CssClass="login-form" BackColor="#336699" ForeColor="White">
        <SubmitButtonStyle CssClass="button1" />
        <InstructionTextStyle Font-Size="20px" />
        <LabelStyle Font-Size="20px" />
        <TextBoxStyle CssClass="rounded-input
" Height="30px" Width="200px" />
        <TitleTextStyle Font-Bold="True" Font-Size="36px" />
    </asp:PasswordRecovery></center>
    </asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder2" Runat="Server">
   
</asp:Content>

