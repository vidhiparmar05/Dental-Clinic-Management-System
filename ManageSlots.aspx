<%@ Page Title="" Language="C#" MasterPageFile="~/AdminPages/Dashboard.master" AutoEventWireup="true" CodeFile="ManageSlots.aspx.cs" Inherits="ManageSlots" %>

<script runat="server">

   
</script>
<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .style31
        {
            width: 100%;
        }
        .style32
        {
            height: 195px;
        }
        .style33
        {
            height: 175px;
        }
        .style34
        {
            width: 114px;
        }
        .style36
        {
            width: 164px;
            height: 56px;
        }
        .style38
        {
            height: 56px;
        }
        .style39
        {
            height: 246px;
        }
        .Slot-form
         {
            border-radius: 15px;
            overflow: hidden; 
            padding: 10px 50px;
        }
        .Insert-button {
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
         .rounded-input {
            border-radius: 8px; 
        }
        .style40
        {}
        .style41
        {
            height: 23px;
            width: 164px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table class="style31">
        <tr>
            <td>
            <center>
                <asp:Label ID="lblmsg" runat="server" Text="Label" Visible="False" 
                    Font-Bold="True" Font-Size="30px" ForeColor="Red"></asp:Label>
            </center>
                
            </td>
        </tr>
         <tr>
            <td>
            <center>
                <asp:Label ID="Label2" runat="server" Text="Manage Slots" Visible="True" 
                    Font-Bold="True" Font-Size="40px" Font-Names="elephent" ForeColor="#FF69B4"></asp:Label>
            </center>
                
            </td>
        </tr>
        <tr>
            <td class="style33">
               <div>
                <table class="style31" align="center" class="Slot-form" bgcolor="#336699">
                    <tr>
                        <td class="style41">
                            <asp:Label ID="Label1" runat="server" Text="Slot Id" Visible="False" 
                                ForeColor="White" Font-Size="Large"></asp:Label>
                        </td>
                        <td>
                            <asp:TextBox ID="txt" runat="server" ReadOnly="true" Visible="false" CssClass="rounded-input"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td class="style41">
                             &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<asp:Label ID="Label3" runat="server" Text="Start Time:" 
                                ForeColor="White" Font-Size="Large"></asp:Label></td>
                        <td>
                            <asp:TextBox ID="txtStart" runat="server" CssClass="rounded-input" 
                                Height="35px" Width="187px"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                                ControlToValidate="txtStart" Display="Dynamic" 
                                ErrorMessage="RequiredFieldValidator" ValidationGroup="a" 
                                ForeColor="Red">*</asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator 
    ID="RegularExpressionValidatorTime" 
    runat="server" 
    ControlToValidate="txtStart" 
    Display="Dynamic" 
    ErrorMessage="Please enter a valid time in the format HH:MM:SS." 
    ValidationExpression="^(0[0-9]|1[0-9]|2[0-3]):[0-5][0-9]:[0-5][0-9]$" 
    ValidationGroup="a" ForeColor="Red"></asp:RegularExpressionValidator>

                        </td>
                    </tr>
                    <tr>
                        <td class="style41">
                              &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<asp:Label ID="Label5" runat="server" Text="End Time:" 
                                ForeColor="White" Font-Size="Large" ></asp:Label></td>
                        <td>
                            <asp:TextBox ID="txtEnd" runat="server" CssClass="rounded-input" Height="35px" 
                                Width="187px"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
                                ControlToValidate="txtEnd" Display="Dynamic" 
                                ErrorMessage="RequiredFieldValidator" ValidationGroup="a" 
                                ForeColor="Red">*</asp:RequiredFieldValidator>
                            <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" 
                                ControlToValidate="txtEnd" Display="Dynamic" 
                                ErrorMessage="Please enter a valid time in the format HH:MM:SS." 
                                ValidationExpression="^(0[0-9]|1[0-9]|2[0-3]):[0-5][0-9]:[0-5][0-9]$" 
                                ValidationGroup="a" ForeColor="Red"></asp:RegularExpressionValidator><br />
                        </td>
                    </tr>
                    <tr>
                        <td class="style36">
                            &nbsp;&nbsp;<asp:Button ID="Button1" runat="server" Text="Insert" align="Right" 
                                onclick="Button1_Click" ValidationGroup="a" 
                                CssClass="Insert-button"/>
                        </td>
                        <td class="style38">
                            <asp:Button ID="Button2" runat="server" Text="Cancel" onclick="Button2_Click" 
                                CssClass="Insert-button" />
                        </td><br /><br />
                    </tr>
                </table>
                <br /><br />
               </div>
            </td>
        </tr>
        <tr>
            <td class="style39">
            <center>
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
                    BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" BorderWidth="1px" 
                    CellPadding="3" DataKeyNames="SlotId" DataSourceID="SqlDataSource1" 
                    OnRowDeleted="GridView1_RowDeleted" OnRowUpdated="GridView1_RowUpdated" 
                    CssClass="style40" Height="242px" Width="884px">
                    <Columns>
                        <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
                        <asp:BoundField DataField="SlotId" HeaderText="Slot Number" ReadOnly="True" 
                            SortExpression="SlotId" />
                        <asp:BoundField DataField="StartTime" HeaderText="Start Time" 
                            SortExpression="StartTime" />
                        <asp:BoundField DataField="EndTime" HeaderText="End Time" 
                            SortExpression="EndTime" />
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
                <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                    ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
                    DeleteCommand="DELETE FROM [Slots] WHERE [SlotId] = @SlotId" 
                    InsertCommand="INSERT INTO [Slots] ([SlotId], [StartTime], [EndTime]) VALUES (@SlotId, @StartTime, @EndTime)" 
                    SelectCommand="SELECT * FROM [Slots]" 
                    UpdateCommand="UPDATE [Slots] SET [StartTime] = @StartTime, [EndTime] = @EndTime WHERE [SlotId] = @SlotId">
                    <DeleteParameters>
                        <asp:Parameter Name="SlotId" Type="Int32" />
                    </DeleteParameters>
                    <InsertParameters>
                        <asp:Parameter Name="SlotId" Type="Int32" />
                        <asp:Parameter DbType="Time" Name="StartTime" />
                        <asp:Parameter DbType="Time" Name="EndTime" />
                    </InsertParameters>
                    <UpdateParameters>
                        <asp:Parameter DbType="Time" Name="StartTime" />
                        <asp:Parameter DbType="Time" Name="EndTime" />
                        <asp:Parameter Name="SlotId" Type="Int32" />
                    </UpdateParameters>
                </asp:SqlDataSource>
               </center>
            </td>
        </tr>
        <tr>
            <td>
                &nbsp;</td>
        </tr>
        <tr>
            <td class="style32">
            </td>
        </tr>
    </table>
</asp:Content>

