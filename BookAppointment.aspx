<%@ Page Title="" Language="C#" MasterPageFile="~/PatientPages/MasterPage.master" AutoEventWireup="true" CodeFile="BookAppointment.aspx.cs" Inherits="BookAppointment" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
         .label1
        {
          
            font-size:45px;
            font-family:'Algerian', sans-serif;
            color:#FF69B4;
        }
     
        .style49
        {
            width: 99%;
            height: 237px;
        }
        .style56
        {}
        .style62
        {}
        .style63
        {
            width: 437px;
            height: 50px;
        }
         .update-table {
            border-collapse: collapse;
            width: 73%;
            max-width: 400px;
            border-radius: 12px;
            overflow: hidden; 
            box-shadow: 0 0 8px rgba(0, 0, 0, 0.2); 
            background-color: #336699;
            height: 383px;
        }
        .update-table-font{
            color: white; 
            display: block; 
            font-size:20px;
        }
        .update-table input[type="text"] {
    color: black;
        }
        .update-button1
        {
                border-style: none;
                border-color: inherit;
                border-width: medium;
                height:39px;
                font-size: 18px; 
                padding: 8px 20px; 
                border-radius: 10px; 
                background-color: #CCFFFF; 
                color: #336699; 
                cursor: pointer;
            }
        .update-button2 
        {
                border-style: none;
                border-color: inherit;
                border-width: medium;
                font-size: 18px; 
                padding: 10px 50px; 
                border-radius: 10px; 
                background-color: #CCFFFF; 
                color: #336699; 
                cursor: pointer;
                align-items: center;
                display: flex;
                 justify-content: center;
        }
         .rounded-input {
            border-radius: 8px; 
            width: 193px;
        }
        .leftalign
        {
          text-align: left;  
        }
                
        .style65
        {
            height: 10px;
        }
        
        .style66
        {
            height: 12px;
            width: 437px;
        }
        .style67
        {
            height: 16px;
        }
        .style68
        {
            height: 12px;
        }
        .style73
        {
            height: 24px;
            }
        .style74
        {
            height: 24px;
        }
        .style78
        {
            height: 54px;
        }
        .style79
        {
            width: 437px;
            height: 54px;
        }
        .style80
        {
            width: 437px;
            height: 57px;
        }
        .style81
        {
            height: 57px;
        }
        
        .style82
        {}
        
        .style83
        {}
        
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
   
    <table class="style49" BackColor="#336699" style="margin-top: -100px;">
        <tr>
            <td>
                &nbsp;</td>
        </tr>
        <tr>
            <td>
            <center>
                <table class="style49 update-table" BackColor="#336699">
                    <tr>
                        <td colspan="2" class="style65" style="vertical-align: top;">
                        <center>
                            <asp:Label ID="Label1" class="label1" runat="server" Font-Bold="True" Font-Size="50px" 
                    Text="Book Appointment" ></asp:Label>
                       </center>
                     &nbsp;</td>
                    </tr>
                    <tr>
                        <td colspan="2" class="style67">
                <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                    ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
                    DeleteCommand="DELETE FROM [Appointment] WHERE [AppointmentId] = @AppointmentId" 
                    InsertCommand="INSERT INTO [Appointment] ([AppointmentId], [UserName], [DateId], [SlotId]) VALUES (@AppointmentId, @UserName, @DateId, @SlotId)" 
                    SelectCommand="SELECT * FROM [Appointment]" 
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
                    <UpdateParameters>
                        <asp:Parameter Name="UserName" Type="String" />
                        <asp:Parameter Name="DateId" Type="Int32" />
                        <asp:Parameter Name="SlotId" Type="Int32" />
                        <asp:Parameter Name="AppointmentId" Type="Int32" />
                    </UpdateParameters>
                </asp:SqlDataSource>
                <center>
                            <asp:Label ID="lbl" runat="server" Text="Label" Visible="False" 
                       Font-Bold="True" Font-Size="30px" ForeColor="#CCFFFF" CssClass="txt"></asp:Label></td>
                </center>
                    </tr>
                    <tr>
                        <td class="style66">
                       &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
                            <asp:Label ID="Label2" runat="server" Text="Appointment ID:" Visible="False" 
                                CssClass="update-table-font"></asp:Label>
                
                        </td>
                        <td class="style68">
                        
                <asp:TextBox ID="txtAppID" runat="server" Visible="False" CssClass="rounded-input" 
                                Width="207px"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td class="style80" style="font-size: 20px; color: #FFFFFF">
                            &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
                            Select Date: 
               
                        </td>
                        <td class="style81">
             <asp:DropDownList ID="DropDownList1" runat="server" 
    DataSourceID="SqlDataSource2" 
    DataTextField="FormattedDate" 
    DataValueField="FormattedDate" CssClass="style82" Height="27px" Width="207px">
</asp:DropDownList>

                <asp:SqlDataSource ID="SqlDataSource2" runat="server" 
    ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
    SelectCommand="SELECT CONVERT(VARCHAR, Date, 105) AS FormattedDate FROM Dates WHERE Date >= CAST(GETDATE() AS DATE) ;">
</asp:SqlDataSource>

                        </td>
                    </tr>
                    <tr>
                        <td class="style79" style="font-size: 20px; color: #FFFFFF">
                            &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
                     Select Slot: 
                            </td>
                        <td class="style78">
               <asp:DropDownList ID="DropDownList2" runat="server" DataSourceID="SqlDataSource3" 
                                DataTextField="TimeRange" DataValueField="TimeRange" Height="29px" 
                                Width="208px" CssClass="style83">
</asp:DropDownList>
<asp:SqlDataSource ID="SqlDataSource3" runat="server" 
    ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
    SelectCommand="SELECT CONVERT(VARCHAR, s.StartTime, 108) + '-' + CONVERT(VARCHAR, s.EndTime, 108) AS TimeRange
                   FROM Slots s
;">
</asp:SqlDataSource>
                        </td>
                    </tr>
                    <tr>
                        <td class="style73">
                         <div style="text-align: right;">
                          &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                </div>
                        </td>
                        <td class="style74">
                         &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                            </td>
                    </tr>
                    <tr>
                        <td>
                         &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
                     &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
                     
                            <asp:Label ID="Label3" runat="server" Text="Remark:" style="font-size: 20px; color: #FFFFFF"></asp:Label>
                        </td>
                        <td class="style73">
                        
                            <asp:TextBox ID="TextBox1" runat="server" CssClass="rounded-input" 
                                Height="110px" placeholder="What is the problem in your teeth?" 
                                Width="206px"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                                ControlToValidate="TextBox1" Display="Dynamic" Text="*" ForeColor="Red"></asp:RequiredFieldValidator>
                        
                        </td>
                    </tr>
                    <tr>
                        <td class="style73" colspan="2">
                            &nbsp;</td>
                    </tr>
                    <tr>
                        <td class="style63">
                         &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                         &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                         &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                         &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                          &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                          <asp:Button ID="Button1" runat="server" onclick="Button1_Click" Text="Insert" 
                                CssClass="style56 update-button1" Width="119px" Height="39px" />

                                </td>
                        <td>
                <asp:Button ID="Button2" runat="server" Text="Cancel" CssClass="style62 update-button2" Width="119px" ValidationGroup="v"
                                Height="39px" />
                            </td>
                    </tr>
                </table>
                </center>
            </td>
        </tr>
    </table>
   
</asp:Content>