<%@ Page Title="" Language="C#" MasterPageFile="~/AdminPages/Dashboard.master" AutoEventWireup="true" CodeFile="ViewPatientsProfile.aspx.cs" Inherits="AdminPages_ViewPatientsProfile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        .aligncenter {
            text-align: center;
        }

        .style35 {}

        .style36 {}

        .style37 {
            width: 902px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table class="style37">
        <tr>
            <td>
                <center>
                    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                    <asp:Label ID="Label2" runat="server" Text="Patient's Profile Details" Visible="True" Font-Bold="True" Font-Size="40px" Font-Names="elephent" ForeColor="#FF69B4"></asp:Label>
                    <br />
                    <br />
                    <br />
                    <br />
                    <br />
                    <br />
                </center>
            </td>
        </tr>
    </table>

    <center>
    <asp:DataList ID="DataList1" runat="server" BackColor="White" BorderColor="#CCCCCC" 
            BorderStyle="None" BorderWidth="1px" CellPadding="3" GridLines="Both">
        <FooterStyle BackColor="White" ForeColor="#000066" />
        <HeaderStyle BackColor="#006699" Font-Bold="True" ForeColor="White" />
        <ItemStyle ForeColor="#000066" />
        <ItemTemplate>
            <div>
                <strong>Username:</strong> <%# Eval("UserName") %><br />
                <strong>First Name:</strong> <%# Eval("FirstName") %><br />
                <strong>Last Name:</strong> <%# Eval("LastName") %><br />
                <strong>Contact Number:</strong> <%# Eval("ContactNo") %><br />
                <strong>Gender:</strong> <%# Eval("Gender") %><br />
                <strong>Date of Birth:</strong> <%# Eval("DateOfBirth") %><br />
                <!-- Add Photo if needed -->
            </div>
            <hr />
        </ItemTemplate>
        <SelectedItemStyle BackColor="#669999" Font-Bold="True" ForeColor="White" />
    </asp:DataList>
    </center>
    <br />
    <br />
    <br />

    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" BorderWidth="1px" CellPadding="3" CssClass="style35" Width="921px" OnRowCommand="GridView1_RowCommand">
        <Columns>
            <asp:BoundField DataField="UserName" HeaderText="Username" SortExpression="UserName" />
            <asp:BoundField DataField="FirstName" HeaderText="First Name" SortExpression="FirstName" />
            <asp:BoundField DataField="LastName" HeaderText="Last Name" SortExpression="LastName" />
            <asp:BoundField DataField="ContactNo" HeaderText="Contact Number" SortExpression="ContactNo" />
            <asp:BoundField DataField="Gender" HeaderText="Gender" SortExpression="Gender" />
            <asp:BoundField DataField="DateOfBirth" HeaderText="Date of Birth" SortExpression="DateOfBirth" />
            <asp:TemplateField>
                <ItemTemplate>
                    <asp:Button ID="btnSelect" runat="server" Text="Select" CommandName="SelectUser" CommandArgument='<%# Eval("UserName") %>' />
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
        <FooterStyle BackColor="White" ForeColor="#000066" />
        <HeaderStyle BackColor="#006699" Font-Bold="True" ForeColor="White" />
        <PagerStyle BackColor="White" ForeColor="#000066" HorizontalAlign="Left" />
        <RowStyle ForeColor="#000066" />
        <SelectedRowStyle BackColor="#669999" Font-Bold="True" ForeColor="White" />
        <SortedAscendingCellStyle BackColor="#F1F1F1" />
        <SortedAscendingHeaderStyle BackColor="#007DBB" />
        <SortedDescendingCellStyle BackColor="#CAC9C9" />
        <SortedDescendingHeaderStyle BackColor="#00547E" />
    </asp:GridView>
</asp:Content>