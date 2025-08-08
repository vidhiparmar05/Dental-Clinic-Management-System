<%@ Page Title="" Language="C#" MasterPageFile="~/PatientPages/MasterPage.master" AutoEventWireup="true" CodeFile="UserProfile.aspx.cs" Inherits="PatientPages_UserProfile" %>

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
            margin-bottom: 0px;
        }
        .update-table label {
            color: white;
            display: block;
        }
        .style75
        {
            width: 48%;
            height: 513px;
        }
        .style80
        {
            height: 42px;
        }
        .style81
        {
            height: 44px;
        }
        .style88
        {
            height: 51px;
            }
        .style97
        {
            height: 19px;
        }
        .style99
        {
            height: 15px;
        }
        .style101
        {
            height: 38px;
        }
        .circular-img {
            border-radius: 50%;
        }
        .style104
        {
            height: 832px;
        }
        .style105
        {}
        .style106
        {
            height: 19px;
            width: 240px;
        }
        .style107
        {
            height: 15px;
            width: 240px;
        }
        .style108
        {
            height: 38px;
            width: 240px;
        }
        .style109
        {
            height: 42px;
            width: 240px;
        }
        .style110
        {
            height: 44px;
            width: 240px;
        }
        .style111
        {
            height: 14px;
        }
        .style112
        {
            height: 5px;
        }
        </style>

    </asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <br /> <br /> <br /> <br /><br /><br />
     <div align="center" class="style104">
    <table class="style75 update-table">
        <tr>
            <td class="style88" colspan="2">
             &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
             <asp:Image ID="Image1" runat="server" Height="159px" Width="343px" 
                        ViewStateMode="Enabled" CssClass="style105" />
            </td>
           
        </tr>
        <tr>
            <td class="style106">
           <label> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; First Name:</label>&nbsp;</td>
            </td>
            <td class="style97">
             <asp:TextBox ID="TextBox1" runat="server" Height="37px" Width="222px" 
                    ReadOnly="True"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="style107"> <label>
               &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
               Last Name:</label>&nbsp;
            </td>
            <td class="style99">
            <asp:TextBox ID="TextBox2" runat="server" Height="37px" Width="222px" 
                    ReadOnly="True"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="style108">
            <label> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Contact No:</label>
            </td>
            <td class="style101">
            <asp:TextBox ID="TextBox3" runat="server" Height="37px" Width="222px" 
                    ReadOnly="True"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="style109">
           <label>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
Gender:</label>&nbsp;</td>
            </td>
            <td class="style80">
             <asp:TextBox ID="TextBox4" runat="server" Height="37px" Width="222px" 
                    ReadOnly="True"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="style110">
          <label> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; DOB:<br />
                </label>
            &nbsp;</td>
            <td class="style81">
             <asp:TextBox ID="TextBox5" runat="server" Height="37px" Width="222px" 
                    ReadOnly="True"></asp:TextBox>
            </td>
        </tr>
        <tr>
    <td colspan="2" align="center" class="style111">
        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
        <asp:HyperLink ID="HyperLinkUpdateProfile" runat="server" 
            NavigateUrl="UpdateProfile.aspx" ForeColor="#CCFFFF">Edit Profile</asp:HyperLink>
    </td>
</tr>
<tr>
    <td colspan="2" align="center" class="style112">
        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
        <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="ChangePassword.aspx" 
            ForeColor="#CCFFFF">Change Password</asp:HyperLink>
    </td>
</tr>
<tr>
    <td colspan="2" align="center" class="style112">
        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
       <a href="../VisitorPages/Home.aspx" style="color: #CCFFFF">LogOut</a>
    </td>
</tr>
         </table>
    </div>
     
    </asp:Content>


