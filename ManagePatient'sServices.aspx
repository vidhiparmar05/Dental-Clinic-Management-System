<%@ Page Title="" Language="C#" MasterPageFile="~/AdminPages/Dashboard.master" AutoEventWireup="true" CodeFile="ManagePatient'sServices.aspx.cs" Inherits="ManagePatient_sServices" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .style31
        {
            width: 100%;
            height: 596px;
        }
        .style32
        {
            height: 347px;
        }
        .style33
        {
            height: 139px;
        }
        .style34
        {
            width: 1097px;
            height: 343px;
        }
        .style39
        {
            width: 54%;
        }
        .style40
        {
            width: 561px;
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
              }
        .style41
        {}
        .style42
        {
            width: 534px;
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
    <table class="style31">
        <tr>
            <td class="style32">
                <table class="style34">
                    <tr>
                        <td colspan="2">
                        <center>
                            <asp:Label ID="lblError" runat="server" Font-Bold="True" Font-Size="50px" 
                                ForeColor="Red" Text="Label" Visible="False"></asp:Label>
                        </center>
                        </td>
                    </tr>
                    <tr >
            <td class="style42" colspan="2" >
            <center>
                <asp:Label ID="Label2" runat="server" Text="Manage Patient's Services" Visible="True" 
                    Font-Bold="True" Font-Size="40px" Font-Names="elephent" ForeColor="#FF69B4"></asp:Label>
          </center>
            </td>
        </tr>
                    <tr>
                        <td bgcolor="#336699" class="style42">
                            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <asp:Label ID="Label1" runat="server" Text="Select Date:" Font-Size="Large" 
                                ForeColor="White"></asp:Label>
                        </td>
                        <td bgcolor="#336699" class="style39">
                <asp:DropDownList ID="DropDownList1" runat="server" 
    OnSelectedIndexChanged="DropDownList1_SelectedIndexChanged" AutoPostBack="True" Height="35px" 
    DataTextField="FormattedDate" 
    DataValueField="FormattedDate"  Width="187px" 
    DataTextFormatString="{0:dd/MM/yyyy}">
</asp:DropDownList>



                            <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
    ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
    SelectCommand="SELECT CONVERT(VARCHAR, Date, 101) AS FormattedDate, DateId FROM Dates WHERE Date >= CAST(GETDATE() AS DATE) AND DateId IN (SELECT DateId FROM Appointment)
">
</asp:SqlDataSource>

                            <asp:TextBox ID="TextBox1" runat="server" Visible="False"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                          <td bgcolor="#336699" class="style42">
                            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <asp:Label ID="Label5" runat="server" Text="Select Time:" Font-Size="Large" 
                                ForeColor="White"></asp:Label>
                        <td bgcolor="#336699" class="style39">
                          <asp:DropDownList ID="DropDownList4" runat="server" DataSourceID="SqlDataSource5"
    DataTextField="SlotTime" DataValueField="SlotTime" Height="35px" 
                                Width="187px">
</asp:DropDownList>

<asp:SqlDataSource ID="SqlDataSource5" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
    SelectCommand="SELECT DISTINCT 
                        CONVERT(varchar(10), s.StartTime, 108) + ' - ' + CONVERT(varchar(10), s.EndTime, 108) AS SlotTime
                   FROM 
                        Appointment a
                   INNER JOIN 
                        Slots s ON a.SlotId = s.SlotId
                   WHERE 
                        a.DateId = @SelectedDate">
    <SelectParameters>
        <asp:ControlParameter ControlID="DropDownList1" Name="SelectedDate" PropertyName="SelectedValue" />
    </SelectParameters>
</asp:SqlDataSource>




                          </td>
                    </tr>
                    <tr>
                        <td bgcolor="#336699" class="style42">
                             &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                             &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <asp:Label ID="Label3" runat="server" Text="Select User Name:" Font-Size="Large" 
                                ForeColor="White"></asp:Label></td>
                        <td bgcolor="#336699" class="style39">
                           <asp:DropDownList ID="DropDownList2" runat="server" 
    DataSourceID="SqlDataSource2" DataTextField="UserName" DataValueField="UserName" Height="35px" 
                                Width="187px">
</asp:DropDownList>

<asp:SqlDataSource ID="SqlDataSource2" runat="server" 
    ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
    SelectCommand="SELECT DISTINCT [UserName] FROM [Appointment] WHERE ([DateId] = @DateId)">
    <SelectParameters>
        <asp:ControlParameter ControlID="TextBox1" Name="DateId" PropertyName="Text" 
            Type="Int32" />
    </SelectParameters>
</asp:SqlDataSource>

                            <asp:TextBox ID="TextBox2" runat="server" Visible="False"></asp:TextBox>

                        </td>
                    </tr>
                    <tr>
                        <td bgcolor="#336699" class="style42">
                            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp; 
                            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<asp:Label ID="Label4" runat="server" Text="Select Treatment:" Font-Size="Large" 
                                ForeColor="White"></asp:Label></td>
                        <td bgcolor="#336699" class="style39">
                           <asp:DropDownList ID="DropDownList3" runat="server" 
                  DataSourceID="SqlDataSource3" DataTextField="TreatmentName" 
                  DataValueField="TreatmentName" 
                  OnSelectedIndexChanged="DropDownList3_SelectedIndexChanged"
                  AutoPostBack="true"
                  ViewStateMode="Enabled"
                  EnableViewState="true" Height="35px" Width="187px">
</asp:DropDownList>

                            <asp:SqlDataSource ID="SqlDataSource3" runat="server" 
                                ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
                                SelectCommand="SELECT [TreatmentName] FROM [Treatment]"></asp:SqlDataSource>
                            <asp:TextBox ID="TextBox3" runat="server" Visible="False"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                      <td bgcolor="#336699" class="style42">
                           
                            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<asp:Label ID="Label7" runat="server" Text="Treatment Price:" Font-Size="Large" 
                                ForeColor="White"></asp:Label></td>
                        <td bgcolor="#336699" class="style39">

                            <asp:TextBox ID="TextBox4" runat="server" Height="35px" 
                                Width="180px"></asp:TextBox>
                            &nbsp;</td>
                    </tr>
                    <tr>
                        <td bgcolor="#336699" class="style42">
                            
                             &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <asp:Label ID="Label6" runat="server" Text="Payment Status:" Font-Size="Large" 
                                ForeColor="White"></asp:Label></td>
                        <td bgcolor="#336699" class="style39">

                            <asp:DropDownList ID="DropDownList5" runat="server" Height="35px" 
                                Width="187px">
                                <asp:ListItem>Paid</asp:ListItem>
                                <asp:ListItem>Unpaid</asp:ListItem>
                            </asp:DropDownList>
                        </td>
                    </tr>
                    <tr >
                        <td bgcolor="#336699" class="style40" align="center" colspan="2">
                            <asp:Button ID="InsertButton" runat="server" onclick="InsertButton_Click" 
                                Text="Insert" CssClass="Insert-button" />
                        </td>
                        
                    </tr>
                    <tr>
                        <td class="style42">
                            &nbsp;</td>
                        <td class="style39">
                            &nbsp;</td>
                    </tr>
                    <tr>
                        <td colspan="2" align="center">
                     <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataSourceID="SqlDataSource4" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" BorderWidth="1px" CellPadding="3" CssClass="style48" OnRowCommand="GridView1_RowCommand" OnRowDeleted="GridView1_RowDeleted" DataKeyNames="PSId" >
    <Columns>
        <asp:CommandField ShowDeleteButton="True" />
        <asp:BoundField DataField="PSId" HeaderText="PS Id" SortExpression="PSId" />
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
   <asp:TemplateField HeaderText="Invoice">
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
                  <asp:SqlDataSource ID="SqlDataSource4" runat="server" 
    ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
    DeleteCommand="DELETE FROM [PS] WHERE [PSId] = @PSId" 
    InsertCommand="INSERT INTO [PS] ([PSId], [AppointmentId], [TreatmentId]) VALUES (@PSId, @AppointmentId, @TreatmentId)"  
    SelectCommand="SELECT PS.PSId, PS.AppointmentId, Dates.Date AS AppointmentDate, Treatment.TreatmentName, Treatment.TreatmentPrice, PS.Status, Appointment.UserName, Slots.StartTime, Slots.EndTime 
FROM PS 
JOIN Appointment ON PS.AppointmentId = Appointment.AppointmentId 
JOIN Treatment ON PS.TreatmentId = Treatment.TreatmentId 
JOIN Dates ON Appointment.DateID = Dates.DateID 
JOIN Slots ON Appointment.SlotId = Slots.SlotId;
"
    UpdateCommand="UPDATE [PS] SET [AppointmentId] = @AppointmentId, [TreatmentId] = @TreatmentId WHERE [PSId] = @PSId">

    <DeleteParameters>
        <asp:Parameter Name="PSId" Type="Int32" />
    </DeleteParameters>
    <InsertParameters>
        <asp:Parameter Name="PSId" Type="Int32" />
        <asp:Parameter Name="AppointmentId" Type="Int32" />
        <asp:Parameter Name="TreatmentId" Type="Int32" />
    </InsertParameters>
    <UpdateParameters>
        <asp:Parameter Name="AppointmentId" Type="Int32" />
        <asp:Parameter Name="TreatmentId" Type="Int32" />
        <asp:Parameter Name="PSId" Type="Int32" />
    </UpdateParameters>
</asp:SqlDataSource>


                        </td>
                    </tr>
                </table>
            </td>
        </tr>
        <tr>
            <td>
                &nbsp;</td>
        </tr>
        <tr>
            <td class="style33">
            </td>
        </tr>
    </table>
</asp:Content>

