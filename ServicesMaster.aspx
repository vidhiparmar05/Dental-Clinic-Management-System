<%@ Page Title="" Language="C#" MasterPageFile="~/AdminPages/Dashboard.master" AutoEventWireup="true" CodeFile="ServicesMaster.aspx.cs" Inherits="_Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .style65
        {
            width: 100%;
        }
    .style66
    {
        width: 245px;
    }
    .rounded-input {
            border-radius: 8px; 
        }
    .Insert-button
         {
                border-style: none;
            border-color: inherit;
            border-width: medium;
            font-size: 18px; 
            padding: 10px 50px; 
            border-radius: 10px; 
            background-color:  #CCFFFF; 
            color:#336699; 
            cursor: pointer;
           justify-content: center;
       }
       .Edit-button
         {
                border-style: none;
            border-color: inherit;
            border-width: medium;
            font-size: 18px; 
            padding: 10px 50px; 
            border-radius: 10px; 
            background-color: #336699; 
            color: #CCFFFF; 
            cursor: pointer;
           justify-content: center;
       }
        .style69
        {
            width: 61px;
        }
        .style72
        {
            width: 125px;
        }
        .style73
        {
            width: 124px;
        }
        .style74
        {
            width: 952px;
        }
        .style75
        {
            width: 260px;
        }
        .style76
        {}
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <h3>
        <asp:Label ID="lblTreatmentMessage" runat="server" Text="" Visible="False" style="color: red; font-family: 'Times New Roman', Times, serif;"></asp:Label>
    </h3>
    <br />
    <h1><center><asp:Label ID="Label2" runat="server" Text="Manage Treatment" Visible="True" 
                    Font-Bold="True" Font-Size="40px" Font-Names="elephent" ForeColor="#FF69B4"></asp:Label></center></h1>
    <table class="style65" bgcolor="#336699">
        <tr>
            <td class="style66">
              <asp:Label ID="lblTreatmentId" runat="server" Text="Treatment ID:" 
                    Visible="False" Font-Size="Large" ForeColor="White"></asp:Label>  &nbsp;</td>
            <td>
               <asp:TextBox ID="txtTreatmentId" runat="server" Visible="false" ReadOnly="true"></asp:TextBox> &nbsp;</td>
        </tr>
        <tr>
            <td class="style66">
                 &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
                 &nbsp;&nbsp;&nbsp;<asp:Label ID="lblTreatmentName" runat="server" Text="Treatment Name:" 
                     Font-Size="Large" ForeColor="White"></asp:Label>&nbsp;<br />
                 <br />
            </td>
            <td>
               <asp:TextBox ID="txtTreatmentName" runat="server" Visible="true" Height="32px" 
                    Width="190px" CssClass="rounded-input"></asp:TextBox>

                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                        ControlToValidate="txtTreatmentName" Text="*" ValidationGroup="Insert" 
                    Display="Dynamic" ForeColor="Red"></asp:RequiredFieldValidator> &nbsp;<br />
                <br />
            </td>
        </tr>
        <tr>
            <td class="style66">
                 &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                 <asp:Label ID="lblTreatmentDescription" runat="server" 
                     Text="Treatment Description:" Font-Size="Large" ForeColor="White"></asp:Label> &nbsp;<br />
                 <br />
            </td>
            <td>
               <asp:TextBox ID="txtTreatmentDescription" runat="server" Visible="true" 
                        TextMode="MultiLine" ValidationGroup="Insert" Display="Dynamic" 
                    CssClass="rounded-input" Height="32px" Width="192px"></asp:TextBox> &nbsp;<asp:RequiredFieldValidator 
                    ID="RequiredFieldValidator2" runat="server" 
                    ControlToValidate="txtTreatmentDescription" Display="Dynamic" 
                    ErrorMessage="RequiredFieldValidator" ValidationGroup="Insert" 
                    ForeColor="Red">*</asp:RequiredFieldValidator>
                <br />
                <br />
            </td>
        </tr>
        <tr>
            <td class="style66">
                 
                 &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
                 &nbsp;&nbsp;&nbsp;
                 <asp:Label ID="lblTreatmentPrice" runat="server" Text="Treatment Price:" Font-Size="Large" ForeColor="White"></asp:Label>
                 <br />
                 <br />
            </td>
            <td>
                 
                 <asp:TextBox ID="txtTreatmentPrice" runat="server" CssClass="style76 rounded-input" 
                     Height="32px" Width="192px"></asp:TextBox>
                 <asp:RequiredFieldValidator 
                    ID="RequiredFieldValidator4" runat="server" 
                    ControlToValidate="txtTreatmentPrice" Display="Dynamic" 
                    ErrorMessage="RequiredFieldValidator" ValidationGroup="Insert" 
                     ForeColor="Red">*</asp:RequiredFieldValidator>
                 <br />
                 <br />
            </td>
        </tr>
        <tr>
            <td class="style66">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
                 &nbsp;&nbsp;&nbsp;
                <asp:Label ID="lblTreatmentURL" runat="server" Text="Treatment URL:" 
                     Font-Size="Large" ForeColor="White"></asp:Label><br /><br />
                
            </td>
            <td>
                 <asp:FileUpload ID="FileUpload1" runat="server" CssClass="rounded-input" />
                 <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" 
                     ErrorMessage="RequiredFieldValidator" ValidationGroup="v" 
                     ControlToValidate="FileUpload1" ForeColor="Red">*</asp:RequiredFieldValidator><br /><br />
                 </td>
        </tr>
        <tr>
            <td class="style66">
                &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<asp:Button ID="btnInsertTreatment" runat="server" Text="Insert" 
                        OnClick="btnInsertTreatment_Click" ValidationGroup="Insert" 
                    Align="Right" CssClass="Insert-button"/> 
            </td>
            <td>
                <asp:Button ID="btnCancelTreatment" runat="server" 
                    OnClick="btnCancelTreatment_Click" Text="Cancel" CssClass="Insert-button" /></td>
        </tr>
    </table>

    &nbsp;<table border="1" style="width: 100%; border-collapse: collapse; margin: 20px auto;">
        <tr>
            <th style="color: #FFFFFF;" bgcolor="#336699" class="style72">Edit</th>
            <th style="color: #FFFFFF;" bgcolor="#336699" class="style73">Delete</th>
             <th style="display: none;  color: #FFFFFF;" bgcolor="#336699" class="style69">Treatment ID</th>
            <th style="color: #FFFFFF;" bgcolor="#336699" class="style75">Name</th>
            <th style="color: #FFFFFF;" bgcolor="#336699" class="style74">Description</th>
            <th style="color: #FFFFFF;" bgcolor="#336699" class="style74">Price</th>
            <th style="color: #FFFFFF;" bgcolor="#336699">Treatment Image</th>
        </tr>
        <asp:Repeater ID="rptTreatments" runat="server" OnItemCommand="rptTreatments_ItemCommand">
            <ItemTemplate>
                <tr>
                    <td style="padding: 2px; border: 1px solid black;">
                        <asp:Button ID="btnEditTreatment" runat="server" Text="Edit" CommandArgument='<%# Eval("TreatmentID") %>' CommandName="EditRecord"  CssClass="Edit-button"  />
                    </td>
                    <td style="padding: 2px; border: 1px solid black;">
                        <asp:Button ID="btnDeleteTreatment" runat="server" Text="Delete" CommandArgument='<%# Eval("TreatmentID") %>' CommandName="DeleteRecord" OnClientClick="return confirm('Are you sure you want to delete this record?');"  CssClass="Edit-button"  />
                    </td>
                    <td style="padding: 2px; display: none; text-align: center; border: 1px solid black;"><%# Eval("TreatmentID") %></td>
                    <td style="padding: 2px; border: 1px solid black; color: #336699;"><%# Eval("TreatmentName") %></td>
                    <td style="padding: 2px; border: 1px solid black; color: #336699;"><%# Eval("TreatmentDescription") %></td>
                    <td style="padding: 2px; border: 1px solid black; color: #336699;"><%# Eval("TreatmentPrice") %></td>
                    <td style="padding: 2px; border: 1px solid black;">
                        <img src="img my web/<%# Eval("TreatmentURL")%>" height="150px" width="200px" style="margin-left: 20px;" />
                    </td>
                </tr>
            </ItemTemplate>
        </asp:Repeater>
    </table>

</asp:Content>

