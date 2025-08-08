<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ContactLog.aspx.cs" Inherits="_Default" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    
    <style type="text/css">
           .style1
        {
            width: 100%;
            height: 1194px;
        }
        .style7
        {
            height: 1141px;
        }
        .style8
        {
            
            width: 100%;
            height: 110px;
        }
        .style9
        {
            width: 3670px;
        }
        .style10
        {}
       
        
        table
        { 
            border-collapse:collapse;
            border:none;
        }
       
        .style21
        {
            width: 187px;
        }
        .style28
        {
            width: 154px;
        }
        .style29
        {
            width: 176px;
        }
        .style30
        {
            width: 128px;
        }
        .style31
        {
            width: 167px;
        }
        .style32
        {
            width: 173px;
        }
        
        .blur-overlay
        {
            height: 549px;
        }
        .foot
        {
            font-size:16px;
            color:#CCFFFF;
        }
        .fixed-table {
            position: fixed;
            top: 0;
            left: 0;
            z-index: 1000; 
            background-color: #336699;
            width: 100%;
        }
                 
         @keyframes fadeIn {
            from {
                opacity: 0;
            }
            to {
                opacity: 1;
            }
        }
          .style46
          {
              height: 96px;
          }
          .style47
          {
              width: 100%;
              height: 1083px;
          }
          .style48
          {
              height: 152px;
          }
          .style49
          {
              font-size:30px;
              height: 125px;
              color:#336699;
              font-family:'Elephant';
             
          }
          .l
          {
              color:#336699;
          }
          .style50
          {
              font-size: 30px;
              height: 5px;
              color: #336699;
              font-family: 'Elephant';
          }
          .style51
          {
              height: 444px;
          }
          .style52
          {
              font-size: 30px;
              height: 133px;
              color: #336699;
              font-family: 'Elephant';
          }
          .style1
        {
            width: 100%;
            height: 1194px;
        }
        .style4
        {            height: 198px;
        }
        .style6
        {
            height: 3px;
        }
        .style7
        {
            height: 600px;
        }
                       
        
        table
        { 
            border-collapse:collapse;
            border:none;
        }
    
        .style21
        {
            width: 187px;
        }
                
        
        .style33
        {
            width: 100%;
            height: 676px;
        }
        .style35
        {
            height: 147px;
        }
        .style36
        {
            height: 45px;
        }
        .style37
        {
            height: 56px;
        }
        
        
        .blur-overlay
        {
            height: 549px;
        }
        .foot
        {
            font-size:16px;
            color:#CCFFFF;
        }
        .fixed-table {
            position: fixed;
            top: 0;
            left: 0;
            z-index: 1000; 
            background-color: #336699;
            width: 100%; 
        }
         
        
        }
        .style39
        {
            width: 100%;
            height: 155px;
        }
        .style40
        {
            width: 1332px;
        }
        .style41
        {
            width: 96%;
        }
        .style1
        {
            width: 100%;
            height: 776px;
        }
        .style2
        {
            height: 56px;
        }
       
        .style1
        {
            width: 100%;
            height: 903px;
        }
                               
        
        table
        { 
            border-collapse:collapse;
            border:none;
        }
        .blur-overlay
        {
            height: 549px;
        }
        .foot
        {
            font-size:16px;
            color:#CCFFFF;
        }
        .fixed-table {
            position: fixed;
            top: 0;
            left: 0;
            z-index: 1000; 
            background-color: #336699;
            width: 100%; 
        }
         
        
        }
          body { margin: 0; }
        ul.topnav {
        list-style-type: none;
        margin: 15px 0;
        padding: 0;
        overflow: hidden;
        background-color: #336699;
        display: flex;
        justify-content: flex-end;
    }

    ul.topnav li 
    {
        list-style-type: none;
        display: inline-block;
        z-index:0;
    }

    ul.topnav li a 
    {
         list-style-type: none;
        display: inline-block;
        color: #CCFFFF;
        text-align: center;
        padding: 14px 16px;
        margin: 0;
        text-decoration: none;
        transition: 0.3s;
        font-size: 16px;
    }
     ul.topnav li a:hover {
          
            
            color:#FF69B4;
        }

       
         ul.topnav li ul 
         {
             
            list-style-type: none;
            display: none;
            position: absolute;
           
            min-width: 160px;
            z-index:3;
        }
        ul.topnav li:hover ul 
        {
            list-style-type: none;
            display: block;
        }

       ul.topnav li ul li 
       {
     float: none;
    display: list-item;
    position: relative;
    color: #CCFFFF;
    padding: 14px 16px;
    text-align: center;
    margin: 0;
    text-decoration: none;
    transition: 0.3s;
    font-size: 20px;
}

        ul.topnav li.icon {
            display: inline-block; 
        }

        @media screen and (max-width: 680px) {
            ul.topnav {
                flex-direction: column; 
                align-items:flex-center;
            }

            ul.topnav li {
                display: block;
                text-align: right;
            }

            ul.topnav li:not(:first-child) {
                display: none;
            }

            ul.topnav.responsive {
                position: relative;
            }

            ul.topnav.responsive li.icon {
                display: inline-block;
                position: absolute;
                right: 0;
                top: 0;
            }

            ul.topnav.responsive li {
                display: block;
            }

            ul.topnav.responsive li a 
            {
               
                display: block;
                text-align: left;
            }
        .style47
        {}
        .style47
        {}
        </style>
        <script>
            function myFunction() {
                var x = document.getElementById("myTopnav");
                x.classList.toggle("responsive");
            }
            function I1_onclick() {

            }

        </script>
    
    
</head>
<body>
    <form id="form1" runat="server">
    <div>
    
        <table class="style1">
            <tr>
                <td class="style2">
                <div class="fixed-table">
                        <asp:Image ID="Image1" runat="server" CssClass="style47" Height="75px" 
                            Width="123px" align="Left" AlternateText="logo" 
                            ImageUrl="~/PatientPages/img my web/logo.jpg" />
                        <ul class="topnav" id="myTopnav">
                            <li class="icon">
                                <a href="javascript:void(0);" style="font-size:px;" onclick="myFunction()" ><u>Menu</u></a>
                            </li>
                            <li><a href="LogHome.aspx" ><u>Home</u></a></li>
                           <li>
                                <a href="Services.aspx"><u>Services</u></a>
                              
                             </li>
                             <li><a href="ViewTreatmentHistory.aspx"><u>Your Services</u></a></li>
                            <li><a href="BookAppointment.aspx" ><u>Appointment</u></a>
                            
                            </li>
                            <li><a href="CancelAppointment.aspx" ><u>Cancel Appointment</u></a></li>
                            <li><a href="Gallery.aspx" ><u>Gallery</u></a></li>
                            <li><a href="Blog.aspx" ><u>Blog</u></a></li>
                             <li><a href="About.aspx" ><u>About</u></a></li>
                              <li><a href="Contact.aspx"><u>Contact</u></a></li>
                           
                        </ul>
                    </div>
                </td>
            </tr>
            <tr>
                <td bgcolor="#CCFFFF">
                    <table class="style47">
                    <tr>
                        <td class="style48">
                          <iframe src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3671.212312728868!2d72.53058997408684!3d23.05267657915268!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x395e83003f36c687%3A0xe73e117ba91b3f3b!2sAAGAM%20DENTAL%20CLINIC%20%26%20IMPLANT%20CENTER!5e0!3m2!1sen!2sin!4v1705760041771!5m2!1sen!2sin" 
                                            style="border-style: none; border-color: inherit; border-width: 0; width: 752px; height: 380px; margin-left: 276px; margin-right: 84px; margin-top: 38px;" 
                                            allowfullscreen="" loading="lazy" 
                                            referrerpolicy="no-referrer-when-downgrade" id="I1" name="I1" onclick="return I1_onclick()"></iframe>
                            <br />
                        </td></td>
                    </tr>
                    <tr>
                        <td class="style52">
                           <center><b>Address:</b> A-409 Sanskrit Galleria, Behind Hanuman Temple, Subhash Chowk, 
                            Memnagar, Ahmedabad-380052<br />
                            </center> </td>
                    </tr>
                    <tr>
                        <td class="style50">
                           <center><b>Contact us on:</b><br />
                           <br />
                            +91 98980 17330<br />
                               <br />
                            +91 83068 30171<br />
                               <br />
                            </center> </td>
                    </tr>
                    <tr>
                        <td class="style49">
                           
                                    <center class="style51"> <a class="l" href="mailto:shahswetaj@gmail.com"><asp:Image ID="Image3" 
                                            runat="server" AlternateText="mail logo" CssClass="style43" Height="16px" 
                                            ImageUrl="~/PatientPages/img my web/mail.png" Width="18px" /> shahswetaj@gmail.com</a>
                                        <br />
                                           
                                            <br />&nbsp;
                                     
                                     <b>Follow us on:</b><br />
                                        <asp:ImageButton ID="ImageButton1" runat="server" AlternateText="facebook" 
                                            CssClass="style44" Height="21px" ImageUrl="~/PatientPages/img my web/favebook logo.png" 
                                            PostBackUrl="https://www.facebook.com/Aagam Dental Clinic and Implant centre" 
                                            Width="27px" />
&nbsp;&nbsp;&nbsp;&nbsp;
                                        <asp:ImageButton ID="ImageButton2" runat="server" AlternateText="Instagram" 
                                            CssClass="style45" Height="21px" ImageUrl="~/PatientPages/img my web/insta logo.jpeg" 
                                            PostBackUrl="https://www.instagram.com/aagamdentalclinic" Width="27px" />
                                        <br />
                        </center>
                         </td>

                    </tr>
                </table>
            </td>
            </tr>
</table>
                    &nbsp;</td>
            </tr>
        </table>
    
    </div>
    </form>
</body>
</html>
