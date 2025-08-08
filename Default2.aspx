<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default2.aspx.cs" Inherits="Default2" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .style1
        {
            width: 100%;
        }
        .style2
        {
            height: 110px;
        }
        .aa
        {
            text-align:center;
        }
        .style3
        {
            height: 111px;
            text-align:left;
        }
        .style4
        {
            height: 111px;
            width: 20px;
        }
        .a
        {
            color:Red;
            font-size:46px;
        }
        .b
        {
           color:#1F497D;
           font-size:40px;
        }
        .c
        {
           color:#1F497D;
           font-size:20px;
           
        }
        .style5
        {
            ImageAlign:"Right";
            margin-left: 0px;
        }
        .style6
        {
            height: 111px;
            width: 118px;
        }
    p.MsoNormal
	{margin-top:0cm;
	margin-right:0cm;
	margin-bottom:10.0pt;
	margin-left:0cm;
	line-height:115%;
	font-size:11.0pt;
	font-family:"Calibri",sans-serif;
	}
        .style7
        {
            height: 56px;
        }
        .style8
        {
            text-align: center;
            text-indent: -18.0pt;
            line-height: 115%;
            font-size: 11.0pt;
            font-family: Calibri, sans-serif;
            margin-left: 36.0pt;
            margin-right: 0cm;
            margin-top: 0cm;
            margin-bottom: 10.0pt;
        }
        .style9
        {
            height: 62px;
        }
        .style10
        {
            height: 25px;
        }
        .style12
        {
            height: 117px;
        }
        .style13
        {
            color: #1F497D;
            font-size: 20px;
            width: 579px;
        }
        .style14
        {
            margin-left: 300px;
        }
        .style15
        {
            color: #1F497D;
            font-size: 20px;
            width: 579px;
            height: 50px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
    <table class="style1">
        <tr>
            <td class="style2">
                <table class="style1">
                    <tr>
                        <td class="style4">
                            &nbsp;</td>
                        <td class="style6">
                            <asp:Image ID="Image1" runat="server" AlternateText="logo" CssClass="style5" 
                                Height="132px" ImageUrl="~/PatientPages/img my web/logo.jpg" 
                                Width="234px"  />
                        </td>
                        <td class="style3">
                       
                        
                            <table class="style1">
                                <tr>
                                    <td class="aa">
                                       <b><u><span class="a"> AAGAM</span> <span class="b">&nbsp;Dental Clinic &amp; Implant 
                                        Center</span> </b></u>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="style7">
                                        <p align="center" class="MsoNormal" style="text-align:center">
                                            <b style="mso-bidi-font-weight:
normal"><span lang="EN-GB" style="font-size:14.0pt;line-height:97%;font-family:
&quot;Times New Roman&quot;,serif;color:#1F497D;mso-themecolor:text2;mso-ansi-language:
EN-GB"><span style="mso-spacerun:yes">&nbsp;&nbsp; </span>A-409 Sanskrut Galleria, Beside Hanuman Temple, Near Subhash Chowk 
                                            Road, Memnagar, Ahmedabad<o:p></o:p></span></b></p>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <p align="center" class="style8" 
                                            style="mso-add-space: auto; mso-list: l0 level1 lfo1; tab-stops: list 25.1pt">
                                            <b style="mso-bidi-font-weight:normal">
                                            <span lang="EN-GB" style="font-size:14.0pt;
line-height:97%;font-family:&quot;Times New Roman&quot;,serif;color:#1F497D;mso-themecolor:
text2;mso-ansi-language:EN-GB">Contact No. : +91 98980 17330<o:p></o:p></span></b></p>
                                    </td>
                                </tr>
                            </table>
                       
                        
                        </td>
                    </tr>
                    <tr>
                    </tr>
                </table>
            </td>
        </tr>
        <tr>
            <td class="style9">
            <span class="c">
            <br />
            <b>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Bill To,</b>
                <br />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <asp:Label ID="Name" runat="server" Text="Label" CssClass="c"></asp:Label>
            
            <br />
            <br /></span>
            </td>
        </tr>
        <tr>
            <td>
            <table class="style1" border="2" style="border-color: #1F497D; border-style:groove;">
   

                <tr>
                <br />
                </tr>
                    <tr>
                        <th>
                            Appointment Date &nbsp;</th>
                        <th>
                           Slot Timing &nbsp;</th>
                        <th>
                            Treatment Name&nbsp;</th>
                        <th>
                            Treatment Price&nbsp;</th>
                        <th>
                            Payment Status&nbsp;</th>
                      
                    </tr>
                    <tr>
                        <td class="style10">
                        <center>
                            <asp:Label ID="Date" runat="server" Text="Label"></asp:Label> 
                            </center></td>
                        <td class="style10">
                        <center>
                            <asp:Label ID="Time" runat="server" Text="Label"></asp:Label></center></td>
                        <td class="style10">
                        <center>
                            <asp:Label ID="TreatmentName" runat="server" Text="Label"></asp:Label></center></td>
                        <td class="style10">
                        <center>
                            <asp:Label ID="Price" runat="server" Text="Label"></asp:Label></center></td>
                        <td class="style10">
                        <center>
                            <asp:Label ID="Status" runat="server" Text="Label"></center></asp:Label>
                        </td>
                        
                    </tr>
                </table>
            </td>
        </tr>
        <tr>
        <td>
            <table class="style1">
                <tr>
                    <td class="style12" colspan="2">
                    </td>
                </tr>
                
                <tr>
                    <td class="style13">
                       <b>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</b></td>
                    <td rowspan="3">
                        <asp:Image ID="Image2" runat="server" AlternateText="stamp" CssClass="style14" 
                            Height="147px" ImageUrl="~/PatientPages/img my web/stamp.jpg" Width="245px" />
                    </td>
                </tr>
                <tr>
                    <td class="style15">
                       &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
                       <b>&nbsp;&nbsp; Thank You for choosing us..</b></td>
                </tr>
                
                <tr>
                    <td class="style13">
                     &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                      
                        <asp:Label ID="Invoice" runat="server" Text="Dr. Sweta Shah "></asp:Label>
                   
                    </td>
                </tr>
                
            </table>
            </td>
            <tr>
                 &nbsp;</td>
                    <td rowspan="3">
                        &nbsp;</td>
                </tr>
        </tr>
    </table>
   
    </form>
</body>
</html>
