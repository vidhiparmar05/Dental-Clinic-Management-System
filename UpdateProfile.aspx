<%@ Page Title="" Language="C#" MasterPageFile="~/PatientPages/MasterPage.master" AutoEventWireup="true" CodeFile="UpdateProfile.aspx.cs" Inherits="PatientPages_UpdateProfile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">

    <style type="text/css">
        .update-table
        {
            height: 1029px;
        }
        .update-button {
                border-style: none;
            border-color: inherit;
            border-width: medium;
            font-size: 18px; 
                padding: 10px 50px; 
                border-radius: 10px; 
                background-color: #CCFFFF; 
                color: #336699; 
                cursor: pointer; 
                
                }
             .update-table {
            border-collapse: collapse;
            width: 100%; 
            max-width: 400px; 
            border-radius: 12px;
            overflow: hidden; 
            box-shadow: 0 0 8px rgba(0, 0, 0, 0.2); 
            background-color: #336699;
            height: 408px;
        }
         .update-table input[type="text"] {
    color: black;
        }
        .update-table label {
            color: white; 
            display: block; 
        }
        .style75
        {
            width: 50%;
            height: 512px;
        }
        .style80
        {
            height: 42px;
            width: 337px;
        }
        .style81
        {
            height: 44px;
            width: 337px;
        }
        .style88
        {
            height: 51px;
            width: 331px;
        }
        .style92
        {
            height: 42px;
            width: 331px;
        }
        .style93
        {
            height: 44px;
            width: 331px;
        }
        .style95
        {
            width: 331px;
        }
        .style96
        {
            width: 331px;
            height: 19px;
        }
        .style97
        {
            height: 19px;
            width: 337px;
        }
        .style98
        {
            width: 331px;
            height: 15px;
        }
        .style99
        {
            height: 15px;
            width: 337px;
        }
        .style100
        {
            height: 38px;
            width: 331px;
        }
        .style101
        {
            height: 38px;
            width: 337px;
        }
        .style102
        {
            height: 32px;
            width: 331px;
        }
        .style103
        {
            height: 32px;
            width: 337px;
        }
        .circular-img {
            border-radius: 50%; 
        }
        .style104
        {
            height: 832px;
        }
    </style>

    </asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <br /><br /><br /> <br /> <br /> <br /> 
     <div align="center" class="style104">
    <table class="style75 update-table">
        <tr>
            <td class="style88" >
             &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
             <asp:Image ID="Image1" runat="server" Height="101px" Width="135px" 
                        ViewStateMode="Enabled" CssClass="circular-img" />
            </td>
           
        </tr>
        <tr>
            <td class="style96">
             &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
                    <label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; First Name:</label>&nbsp;</td>
            </td>
            <td class="style97">
             <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                    ControlToValidate="TextBox1" Display="Dynamic" 
                    ErrorMessage="RequiredFieldValidator" ValidationGroup="v" ForeColor="Red">*</asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator 
    ID="RegularExpressionValidatorName1" 
    runat="server" 
    ControlToValidate="TextBox1" 
    Display="Dynamic" 
    ErrorMessage="Please enter a valid name." 
    ValidationExpression="^[A-Za-z]+(?:[\s.'-][A-Za-z]+)*$" 
    ValidationGroup="v" ForeColor="Red"></asp:RegularExpressionValidator>
<asp:RegularExpressionValidator 
    ID="RegularExpressionValidator" 
    runat="server" 
    ControlToValidate="TextBox1" 
    Display="Dynamic" 
    ErrorMessage="Please enter a valid name between 2 and 50 characters." 
    ValidationExpression="^(?=.{2,50}$)[A-Za-z]+(?:[\s.'-][A-Za-z]+)*$" 
    ValidationGroup="v" ForeColor="Red"></asp:RegularExpressionValidator>


            </td>
        </tr>
        <tr>
            <td class="style98">
              &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
                    <label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Last Name:</label>&nbsp;
            </td>
            <td class="style99">
            <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
                    ControlToValidate="TextBox2" Display="Dynamic" 
                    ErrorMessage="RequiredFieldValidator" ValidationGroup="v" ForeColor="Red">*</asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator 
    ID="RegularExpressionValidator2" 
    runat="server" 
    ControlToValidate="TextBox2" 
    Display="Dynamic" 
    ErrorMessage="Please enter a valid name between 2 and 50 characters." 
    ValidationExpression="^(?=.{2,50}$)[A-Za-z]+(?:[\s.'-][A-Za-z]+)*$" 
    ValidationGroup="v" ForeColor="Red"></asp:RegularExpressionValidator>
<asp:RegularExpressionValidator 
    ID="RegularExpressionValidator12" 
    runat="server" 
    ControlToValidate="TextBox2" 
    Display="Dynamic" 
    ErrorMessage="Please enter a valid name." 
    ValidationExpression="^[A-Za-z ]{2,50}$" 
    ValidationGroup="v" ForeColor="Red"></asp:RegularExpressionValidator>
            </td>
        </tr>
        <tr>
            <td class="style100">
                <label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Contact No:</label>
            </td>
            <td class="style101">
            <asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
                <asp:RegularExpressionValidator ID="RegularExpressionValidator13" 
                    runat="server" ControlToValidate="TextBox3" Display="Dynamic" 
                    ErrorMessage="Please enter a valid contact number." 
                    ValidationExpression="^(?:\+91)?[0-9]{10}$" ValidationGroup="v" 
                    ForeColor="Red"></asp:RegularExpressionValidator>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" 
                    ControlToValidate="TextBox3" Display="Dynamic" 
                    ErrorMessage="RequiredFieldValidator" ValidationGroup="v" ForeColor="Red">*</asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td class="style92">
              &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
                    <label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Gender:</label>&nbsp;</td>
            </td>
            <td class="style80">
             <asp:TextBox ID="TextBox4" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" 
                    ControlToValidate="TextBox4" Display="Dynamic" 
                    ErrorMessage="RequiredFieldValidator" ValidationGroup="v" ForeColor="Red">*</asp:RequiredFieldValidator>



            </td>
        </tr>
        <tr>
            <td class="style93">
              <label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
              &nbsp;&nbsp;DOB:</label>
            </td>
            <td class="style81">
             <asp:TextBox ID="TextBox5" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" 
                    ControlToValidate="TextBox5" Display="Dynamic" 
                    ErrorMessage="RequiredFieldValidator" ValidationGroup="v" ForeColor="Red">*</asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator 
    ID="RegularExpressionValidator1" 
    runat="server" 
    ControlToValidate="TextBox5" 
    Display="Dynamic" 
    ErrorMessage="Please enter a valid date of birth in the format DD/MM/YYYY." 
    ValidationExpression="^((0[1-9]|[12][0-9]|3[01])-0[1-9]|1[0-2])-(19|20)\d{2}$" 
    ValidationGroup="v" ForeColor="Red"></asp:RegularExpressionValidator>
           <asp:RangeValidator 
    ID="RangeValidatorDOB" 
    runat="server" 
    ControlToValidate="TextBox5" 
    Display="Dynamic" 
    ErrorMessage="Invalid DateOfBirth" 
    Type="Date" 
    MinimumValue="01/01/1900" 
    ValidationGroup="v" ForeColor="Red"></asp:RangeValidator>

            </td>
        </tr>
        <tr>
            <td class="style102">
             <label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Change Picture:</label></td>
            </td>
            <td class="style103"><br />
             <asp:FileUpload ID="FileUpload1" runat="server" ViewStateMode="Enabled" />
                <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" 
                    ErrorMessage="*" ForeColor="Red" ControlToValidate="FileUpload1" 
                    ValidationGroup="v"></asp:RequiredFieldValidator>
            </td>
        </tr>
         <td align="center" class="style95" colspan="2">
              <asp:Button ID="Button1" runat="server" onclick="Button1_Click1" 
               Text="Update" CssClass="update-button" ValidationGroup="v" />
              <br />
              <br />
              </table>
    </div>
     
    </asp:Content>

