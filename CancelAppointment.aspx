<%@ Page Title="" Language="C#" MasterPageFile="~/PatientPages/MasterPage.master" AutoEventWireup="true" CodeFile="CancelAppointment.aspx.cs" Inherits="PatientPages_CancelAppointment" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .style48
        {
            width: 1162px;
        }
        .style49
        {}
        .ViewButton {
    border-style: none;
    border-color: inherit;
    border-width: medium;
    font-size: 18px; 
    padding: 10px 50px; 
    border-radius: 10px; 
    background-color: #336699;
    color: #CCFFFF;
    cursor: pointer;
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<table>
<tr>
<td class="style48">   
    <center> <asp:Label ID="lblError" runat="server" Font-Bold="True" Font-Size="50px" 
                                ForeColor="#FF69B4" Text="Choose Appointment To Cancel" Visible="True"></asp:Label> </center>
                                <br />
        <br />
        <br />
        <br />
        <br />
        <br />
        <br />
        <br />
        <br />
        <br />
        <br />
        <br />
                               
                                </td>
                                </tr>
                                </table>
 <center>
    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
        BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" BorderWidth="1px" 
        CellPadding="3" DataKeyNames="AppointmentId" DataSourceID="SqlDataSource1" 
         CssClass="style49" Height="187px" Width="468px" >
        <Columns>
            <asp:TemplateField>
            <ItemTemplate>
                <asp:Button ID="CancelButton" runat="server" Text="Cancel" CommandName="Delete" CssClass="ViewButton" />
            </ItemTemplate>
        </asp:TemplateField>
           <asp:BoundField DataField="AppointmentDate" HeaderText="Appointment Date" 
    SortExpression="AppointmentDate" DataFormatString="{0:dd-MM-yyyy}" />

            <asp:BoundField DataField="TimeRange" HeaderText="Slot" ReadOnly="True" 
                SortExpression="TimeRange" />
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
        DeleteCommand="DELETE FROM [Appointment] WHERE [AppointmentId] = @AppointmentId" 
        InsertCommand="INSERT INTO [Appointment] ([AppointmentId], [UserName], [DateId], [SlotId]) VALUES (@AppointmentId, @UserName, @DateId, @SlotId)" SelectCommand="SELECT Appointment.AppointmentId, Appointment.UserName, 
                   Dates.Date AS AppointmentDate, 
                   CONVERT(VARCHAR, Slots.StartTime, 108) + '-' + CONVERT(VARCHAR, Slots.EndTime, 108) AS TimeRange
                   FROM Appointment 
                   JOIN Dates ON Appointment.DateId = Dates.DateId
                   JOIN Slots ON Appointment.SlotId = Slots.SlotId
                   WHERE (Appointment.UserName = @UserName)" 
        UpdateCommand="UPDATE [Appointment] SET [UserName] = @UserName, [DateId] = @DateId, [SlotId] = @SlotId WHERE [AppointmentId] = @AppointmentId">
        <DeleteParameters>
            <asp:Parameter Name="AppointmentId" Type="Int32" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="AppointmentId" Type="Int32" />
            <asp:Parameter Name="UserName" Type="String" />
            <asp:Parameter Name="DateId" Type="Int32" />
            <asp:Parameter Name="SlotId" Type="Int32" />
        </InsertParameters>
        <SelectParameters>
            <asp:ControlParameter ControlID="TextBox1" Name="UserName" PropertyName="Text" 
                Type="String" />
        </SelectParameters>
        <UpdateParameters>
            <asp:Parameter Name="UserName" Type="String" />
            <asp:Parameter Name="DateId" Type="Int32" />
            <asp:Parameter Name="SlotId" Type="Int32" />
            <asp:Parameter Name="AppointmentId" Type="Int32" />
        </UpdateParameters>
    </asp:SqlDataSource>

    <asp:TextBox ID="TextBox1" runat="server" Visible="False"></asp:TextBox>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder2" Runat="Server">
</asp:Content>

