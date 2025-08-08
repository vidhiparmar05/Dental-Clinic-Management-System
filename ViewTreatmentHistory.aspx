<%@ Page Title="" Language="C#" MasterPageFile="~/PatientPages/MasterPage.master" AutoEventWireup="true" CodeFile="ViewTreatmentHistory.aspx.cs" Inherits="ViewTreatmentHistory" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .style48 {
            height: 204px;
        }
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
}
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <center>
        <asp:Label ID="Label1" runat="server" Text="Label" Font-Bold="True" Font-Size="40px" ForeColor="Red" Visible="False"></asp:Label>
        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataSourceID="SqlDataSource1" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" BorderWidth="1px" CellPadding="3" CssClass="style48" OnRowCommand="GridView1_RowCommand">
            <Columns>
                <asp:BoundField DataField="AppointmentId" HeaderText="Appointment Id" SortExpression="AppointmentId" />
                <asp:BoundField DataField="AppointmentDate" HeaderText="Appointment Date" SortExpression="AppointmentDate" DataFormatString="{0:dd-MM-yyyy}" />
                <asp:TemplateField HeaderText="Slot Time">
                    <ItemTemplate>
                        <asp:Label ID="LabelSlotTime" runat="server" Text='<%# Eval("StartTime") + " - " + Eval("EndTime") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:BoundField DataField="UserName" HeaderText="Username" SortExpression="UserName" />
                <asp:BoundField DataField="TreatmentName" HeaderText="Treatment Name" SortExpression="TreatmentName" />
                <asp:BoundField DataField="TreatmentPrice" HeaderText="Price" SortExpression="TreatmentPrice" />
                <asp:BoundField DataField="Status" HeaderText="Status" SortExpression="Status" />
                <asp:TemplateField HeaderText="Actions">
                    <ItemTemplate>
                        <asp:Button ID="ButtonAction" runat="server" Text="View Invoice" CommandName="ViewDetails" CommandArgument='<%# Eval("AppointmentId") + ";" + Eval("AppointmentDate") + ";" + Eval("UserName") + ";" + Eval("TreatmentName") + ";" + Eval("TreatmentPrice") + ";" + Eval("Status") + ";" + Eval("StartTime") + "-" + Eval("EndTime") %>' CssClass="ViewButton"/>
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
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
        SelectCommand="SELECT PS.AppointmentId, Dates.Date AS AppointmentDate, Treatment.TreatmentName, Treatment.TreatmentPrice, PS.Status, Appointment.UserName, Slots.StartTime, Slots.EndTime
                       FROM PS 
                       JOIN Appointment ON PS.AppointmentId = Appointment.AppointmentId 
                       JOIN Treatment ON PS.TreatmentId = Treatment.TreatmentId 
                       JOIN Dates ON Appointment.DateID = Dates.DateID
                       JOIN Slots ON Appointment.SlotId = Slots.SlotId
                       WHERE Appointment.UserName = @Username">
        <SelectParameters>
            <asp:ControlParameter ControlID="TextBox1" Name="Username" PropertyName="Text" />
        </SelectParameters>
    </asp:SqlDataSource>
    <asp:TextBox ID="TextBox1" runat="server" Visible="false"></asp:TextBox>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder2" Runat="Server">
</asp:Content>
