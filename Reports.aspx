<%@ Page Title="" Language="C#" MasterPageFile="~/AdminPages/Dashboard.master" AutoEventWireup="true" CodeFile="Reports.aspx.cs" Inherits="AdminPages_Reports" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .style36
        {
            width: 100%;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

    <table class="style36">
        <tr>
            <td>
            <center>
                <asp:Label ID="Label1" runat="server" Font-Bold="True" Font-Size="40pt" 
                    ForeColor="#FF6699" Text="Click on the Links to download the reports"></asp:Label>
                    </center>
            </td>
        </tr>
        <tr>
            <td align="center">
                <a href="TreatmentReport.aspx">TreatmentReport.aspx</a></td>
        </tr>
        <tr>
            <td align="center">
                <a href="UserReport.aspx">User Report</a></td>
        </tr>
        <tr>
            <td align="center">
                <a href="DateReport.aspx">Date Report</a></td>
        </tr>
        <tr>
            <td align="center">
                <a href="PSReport.aspx">Patient Service Report</a></td>
        </tr>
        <tr>
            <td align="center">
                <a href="AppointmentReport.aspx">Appointment Report</a></td>
        </tr>
        <tr>
            <td>
                &nbsp;</td>
        </tr>
    </table>

</asp:Content>

