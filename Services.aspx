<%@ Page Title="" Language="C#" MasterPageFile="~/VisitorPages/MasterPageeee.master" AutoEventWireup="true" CodeFile="Services.aspx.cs" Inherits="Services" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .style46
        {
            height: 200px;
        }
        .style47
        {
            height: 370px;
        }
        .style48
        {}
         .darkRowBorder .gridRow {
        border-bottom: 3px solid #333333; 
         }
    .columnBorder {
            border-right: 3px solid #333333; 
        }
        .style49
        {
            height: 29px;
        }
        .style50
        {
            height: 718px;
        }
        .darkRowBorder
        {
            margin-top: 0px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    
    <table class="style41 style50">
        <tr>
            <td class="style46">
                <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
    ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
    SelectCommand="SELECT TreatmentID, TreatmentName, TreatmentDescription, TreatmentURL FROM [Treatment]">
</asp:SqlDataSource>

            </td>
        </tr>
        <tr>
            <td class="style47">
           <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
                    DataKeyNames="TreatmentID" DataSourceID="SqlDataSource1" 
                    BackColor="#CCFFFF" BorderColor="#333333" BorderStyle="Solid" BorderWidth="3px" 
                    CellPadding="3" CellSpacing="2"  CssClass="darkRowBorder" Width="1213px">
    <RowStyle CssClass="gridRow" />
                   <Columns>
        <asp:BoundField DataField="TreatmentID" HeaderText="Treatment No." 
            ReadOnly="True" SortExpression="TreatmentID" >
                       <HeaderStyle BorderColor="Black" BorderWidth="3px" Font-Bold="True" 
                           Font-Size="24px" />
            <ItemStyle ForeColor="#FF69B4" Font-Size="21px" CssClass="columnBorder"/> 
        </asp:BoundField>
        <asp:BoundField DataField="TreatmentName" HeaderText="Treatment Name" 
            SortExpression="TreatmentName">
                       <ControlStyle Font-Bold="True" Font-Size="24px" />
                       <FooterStyle Font-Bold="True" Font-Size="24px" />
                       <HeaderStyle BorderColor="Black" BorderWidth="3px" Font-Bold="True" 
                           Font-Size="24px" />
            <ItemStyle ForeColor="#FF69B4" Font-Size="21px" CssClass="columnBorder"/> 
        </asp:BoundField>
        <asp:BoundField DataField="TreatmentDescription" 
            HeaderText="Treatment Description" SortExpression="TreatmentDescription">
                       <ControlStyle Font-Bold="True" Font-Size="24px" />
                       <FooterStyle Font-Bold="True" Font-Size="24px" />
                       <HeaderStyle BorderColor="Black" BorderWidth="3px" Font-Bold="True" 
                           Font-Size="24px" />
            <ItemStyle ForeColor="#FF69B4" Font-Size="21px" CssClass="columnBorder"/> 
        </asp:BoundField>
        <asp:TemplateField HeaderText="Treatment Image" SortExpression="TreatmentURL">
            <ItemTemplate>
                     <img src="img my web/<%# Eval("TreatmentURL")%>" height="100px" width="180px"  />
                </ItemTemplate>
            <ControlStyle Font-Bold="True" Font-Size="24px" />
            <HeaderStyle BorderColor="Black" BorderWidth="3px" Font-Bold="True" 
                Font-Size="24px" />
        </asp:TemplateField>
    </Columns>
                    <FooterStyle BackColor="#CCFFFF" ForeColor="#8C4510" BorderColor="#333333" BorderStyle="Solid" BorderWidth="3px" />
                    <HeaderStyle BackColor="Pink" Font-Bold="True" ForeColor="#336699" BorderColor="#333333" BorderStyle="Solid" BorderWidth="3px"  />
                    <PagerStyle ForeColor="#336699" HorizontalAlign="Center" BorderColor="#333333" BorderStyle="Solid" BorderWidth="3px" />
                    <RowStyle BackColor="#336699" ForeColor="#8C4510" />
                    <SelectedRowStyle BackColor="#333333" Font-Bold="True" ForeColor="White" />
                    <SortedAscendingCellStyle BackColor="#FFF1D4" />
                    <SortedAscendingHeaderStyle BackColor="#B95C30" />
                    <SortedDescendingCellStyle BackColor="#F1E5CE" />
                    <SortedDescendingHeaderStyle BackColor="#93451F" />
                </asp:GridView>
            </td>
        </tr>
        
    </table>
    
</asp:Content>

