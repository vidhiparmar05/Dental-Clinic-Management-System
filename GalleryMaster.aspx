<%@ Page Title="" Language="C#" MasterPageFile="~/AdminPages/Dashboard.master" AutoEventWireup="true" CodeFile="GalleryMaster.aspx.cs" Inherits="GalleryM" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .style28
        {
            width: 100%;
        }
        .style29
        {
            height: 32px;
        }
        .rounded-input {
            border-radius: 8px; 
        }
        .login-button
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
       
        .style31
        {
            width: 622px;
        }
       
        .style36
        {
            width: 472px;
        }
       
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table class="style28" style="margin-left: 1px;">
        <tr>
            <td class="style31">
                <table class="style28">
                    <tr>
                        <td colspan="2" class="style29">
                            <h3>
        <asp:Label ID="lblImgMessage" runat="server" Text="" Visible="False" style="color: red; font-family: 'Times New Roman', Times, serif;"></asp:Label>
    </h3>&nbsp;</td>
                    </tr>
                    <tr>
                        <td class="style36">
                               <asp:Label ID="lblImgId" runat="server" Text="Image ID:" Visible="false"></asp:Label>&nbsp;</td>
                        <td>
                           <asp:TextBox ID="txtImgId" runat="server" Visible="false" ReadOnly="true"></asp:TextBox> &nbsp;</td>
                    </tr>
                    <tr>
                        <td class="style36">
                           &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <asp:Label ID="Label1" runat="server" Text="Image:" Visible="True" 
                                ForeColor="#336699" Font-Size="Large"></asp:Label></td>
                        <td>
                            <asp:FileUpload ID="FileUpload1" runat="server" />
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                                ControlToValidate="FileUpload1" ErrorMessage="RequiredFieldValidator" 
                                ForeColor="Red">*</asp:RequiredFieldValidator>
                        </td>
                    </tr>
                    <tr>
                        <td class="style36">
                           &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                            <asp:Button ID="btnInsertImg" runat="server" OnClick="btnInsertImg_Click" 
                                Text="Insert" align="Right" CssClass="login-button" />
                        </td>
                        <td>
                            <asp:Button ID="btnCancelImg" runat="server" OnClick="btnCancelImg_Click" 
                                Text="Cancel" CssClass="login-button" />
                        </td>
                    </tr>
                </table>
            </td>
        </tr>
        <tr>
            <td class="style31">
                <table border="1" 
                    style="width: 526px; border-collapse: collapse; margin: 20px auto; height: 1988px;">
                    <tr>
                        <th style="padding: 2px; border: 1px solid black; color: #FFFFFF; font-size: 24px;" 
                            bgcolor="#336699">
                            Image</th>
                        <th style="display: none; padding: 2px; text-align: center; border: 1px solid black; font-size: 24px; color: #FFFFFF;" 
                            bgcolor="#336699">
                            Image ID</th>
                    </tr>
                    <asp:Repeater ID="rptGallery" runat="server" 
                        OnItemCommand="rptGallery_ItemCommand">
                        <ItemTemplate>
                        <center>
                            <tr>
                                <td style="padding: 2px; border: 1px solid black;">
                                    <center>
                                        <img src="img my web/<%# Eval("Imgurl")%>" height="300px" width="350px" />
                                    </center>
                     <br />
<center>
    <asp:Button ID="btnDeleteImg" runat="server" 
        CommandArgument='<%# Eval("ImgId") %>' CommandName="DeleteRecord" 
        OnClientClick="return confirm('Are you sure you want to delete this record?');" 
        Text="Delete" CssClass="login-button">
    </asp:Button>
</center>

                                </td>
                                <td style="padding: 2px; display: none; text-align: center; border: 1px solid black;">
                                    <%# Eval("ImgId") %>
                                </td>
                                
                            </tr>
                            </center>
                        </ItemTemplate>
                    </asp:Repeater>
                </table>
            </td>
        </tr>
    </table>
</asp:Content>

