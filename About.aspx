<%@ Page Title="" Language="C#" MasterPageFile="~/VisitorPages/MasterPageeee.master" AutoEventWireup="true" CodeFile="About.aspx.cs" Inherits="About" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    
    <style type="text/css">
        .silly
        {
            font-family:'Elephant' 'Sans-Serif';
            font-size:24px;
            color:#336699;
         }
        .style46
        {
            height: 7px;
        }
        .style47
        {
            width: 389px;
            height: 402px;
        }
         .circular-img1 {
            border-radius: 50%; 
        }
         .circular-img2 {
            border-radius: 50%; 
            margin-top:100px;
        }
        .style48
        {
            font-family: 'Elephant' 'Sans-Serif';
            font-size: 24px;
            color: #336699;
            height: 402px;
        }
        .hading-font
         {
             color:#FF69B4;
              font-family: 'Elephant';
         }
        .style49
        {
            height: 35px;
        }
    </style>
    
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
   
    <table class="style41" style="height: 981px">
               <tr class="style46">
                <td>&nbsp;</br>&nbsp;</br></td>
                </tr>
        <tr>
            <td class="style46">
            &nbsp;</br>&nbsp;</br>
            </td>
        </tr>
         <tr>
            <td class="style49">
            &nbsp;</br>&nbsp;</br>
            </td>
        </tr>
         <tr>
            <td class="style46">
            &nbsp;</br>&nbsp;</br>
            </td>
        </tr>
        <tr>
            <td class="silly">
                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Aagam Dental Clinic & Implant Center is dedicated to provide best dental care with hight quality and affortable price.  We have all modern technologies to achive painless dental treatment.<br />
                <br />
                <br />
                <table class="style41" style="height: 318px">
                
                    <tr>
                        <td class="style47">
                            <asp:Image ID="Image4" runat="server" CssClass="circular-img1" Height="400px" 
                                ImageUrl="~/PatientPages/img my web/sweta.jpg" Width="387px" />
                        </td>
                        <td class="style48">
                            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<h3 class="hading-font">&nbsp;&nbsp; My Experience:</h3>
                            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;" I'm Dr. Sweta Shah BDS Implotologist.  I did my bds from Government dental college and hospital, ahmedabad, civil with distinction and rank in gujrat university. I have been
                              practicing since 2007, accumulating 15 years of experience. I completed an implant fellowship in UK . I perform over 300 implant placements. I am the first NOX Pioneer, conducting painless                           treatments under NOX in ahmedabad."</td>
                    </tr>
                   
                    
                </table>

                <table class="style41" style="height: 204px">
                    <tr>
                        <td>
                            &nbsp;<h3 class="hading-font">&nbsp;&nbsp;NOX ( Nitrous oxide):</h3>
                            <p>Nitrous oxide is a safe and effective sedative agent that is mixed with oxygen and inhaled through a small mask that fits over your nose to help you relax.

Nitrous oxide, sometimes called “laughing gas,” is one option your dentist may offer to help make you more comfortable during certain procedures. It is not intended to put you to sleep. You will be able to hear and respond to any requests or directions the dentist may have. Your dentist will ask you to breathe normally through your nose, and within a few short minutes you should start to feel the effects of the nitrous oxide. You may feel light-headed or a tingling in your arms and legs. Some people say their arms and legs feel heavy. Ultimately, you should feel calm and comfortable. The effects of nitrous oxide wear off soon after the mask is removed.&nbsp;</p></td>
                        <td>
                            <asp:Image ID="Image5" runat="server" CssClass="circular-img2" Height="400px" 
                                ImageUrl="~/PatientPages/img my web/18.jpg" Width="386px" />
                           &nbsp;</td>
                    </tr>
                </table>

            </td>
        </tr>
    </table>
   
</asp:Content>
