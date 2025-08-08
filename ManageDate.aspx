<%@ Page Title="" Language="C#" MasterPageFile="~/AdminPages/Dashboard.master" AutoEventWireup="true" CodeFile="ManageDate.aspx.cs" Inherits="ManageDate" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .style31
        {
            width: 100%;
            height: 458px;
        }
        protected void GridView1_RowDeleted(object sender, GridViewDeletedEventArgs e)
{
    if (e.Exception == null)
    {
        datelbl.Visible = true;
        datelbl.Text = "Date deleted successfully!";
    }
    else
    {
        datelbl.Visible = true;
        datelbl.Text = "An error occurred while deleting the date.";
        e.ExceptionHandled = true;
    }
}
        .style32
        {
            height: 49px;
        }
        .style33
        {
            height: 255px;
        }
        .style34
        {
        }
        .style35
        {
            height: 130px;
            border-radius: 8px; 
        }
        .style36
        {}
        .Insert-button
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
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    

    <table class="style31">
        <tr>
            <td class="style32">
            <center>
                <asp:Label ID="datelbl" runat="server" Font-Bold="True" Font-Size="30px" 
                    ForeColor="Red" Text="Label" Visible="False"></asp:Label></center>
            </td>
        </tr>
        <tr>
            <td class="style33" align="center">
            <asp:Calendar ID="Calendar1" runat="server" BackColor="#336699" 
                    BorderColor="Black" BorderStyle="Solid" CellSpacing="1" CssClass="style34" 
                    Font-Names="Verdana" Font-Size="12pt" ForeColor="#FFCCFF" Height="352px" 
                    NextPrevFormat="ShortMonth" SelectionMode="DayWeekMonth" Width="885px">
                    <DayHeaderStyle Font-Bold="True" Font-Size="12pt" ForeColor="#333333" 
                        Height="8pt" />
                    <DayStyle BackColor="#336699" />
                    <NextPrevStyle Font-Bold="True" Font-Size="12pt" ForeColor="Black" />
                    <OtherMonthDayStyle ForeColor="#CCFFFF" />
                    <SelectedDayStyle BackColor="#CCFFFF" ForeColor="Black" />
                    <TitleStyle BackColor="#FFCCFF" BorderStyle="Solid" Font-Bold="True" 
                        Font-Size="18pt" ForeColor="Black" Height="12pt" />
                    <TodayDayStyle BackColor="#999999" ForeColor="White" />
            </asp:Calendar>
            </td>
        </tr>
        <br />
        <tr>
            <td >
            <center>
                <asp:Button ID="Button1" runat="server" Text="Insert Date" CssClass="style35" 
                    Width="293px" BackColor="#336699" ForeColor="#CCFFFF" Height="50px" 
                    Font-Size="Large" Font-Strikeout="False" onclick="Button1_Click" />&nbsp;</td>
            </center>
        </tr>
        <tr>
            <td class="style35">
            <center>
              <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
    BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" BorderWidth="1px" 
    CellPadding="3" DataKeyNames="DateId" DataSourceID="SqlDataSource1" 
    Height="263px" Width="875px" OnRowDeleted="GridView1_RowDeleted" 
    OnRowDataBound="GridView1_RowDataBound" OnRowCreated="GridView1_RowCreated" CssClass="style36">
    <Columns>
        <asp:CommandField ShowDeleteButton="True" HeaderText="Delete" ButtonType="Button" />

        <asp:BoundField DataField="DateId" HeaderText="Date Number" ReadOnly="True" 
            SortExpression="DateId" />
        <asp:TemplateField HeaderText="Date" SortExpression="Date">
            <ItemTemplate>
                <%# Eval("Date", "{0:yyyy-MM-dd}") %>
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

                </center>
                <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                    ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
                    DeleteCommand="DELETE FROM [Dates] WHERE [DateId] = @DateId" 
                    InsertCommand="INSERT INTO [Dates] ([DateId], [Date]) VALUES (@DateId, @Date)" 
                    SelectCommand="SELECT * FROM [Dates]" 
                    UpdateCommand="UPDATE [Dates] SET [Date] = @Date WHERE [DateId] = @DateId">
                    <DeleteParameters>
                        <asp:Parameter Name="DateId" Type="Int32" />
                    </DeleteParameters>
                    <InsertParameters>
                        <asp:Parameter Name="DateId" Type="Int32" />
                        <asp:Parameter DbType="Date" Name="Date" />
                    </InsertParameters>
                    <UpdateParameters>
                        <asp:Parameter DbType="Date" Name="Date" />
                        <asp:Parameter Name="DateId" Type="Int32" />
                    </UpdateParameters>
                </asp:SqlDataSource>
            </td>
        </tr>
        <tr>
            <td class="style34">
            </td>
        </tr>
    </table>
    

</asp:Content>