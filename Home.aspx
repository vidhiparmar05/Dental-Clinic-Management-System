<%@ Page Title="" Language="C#" MasterPageFile="~/VisitorPages/VisitorHome.master" AutoEventWireup="true" CodeFile="Home.aspx.cs" Inherits="Home" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        
       .style41 {
    margin-left: 40px;
    color: #336699;
    font-size: 60px;
    font-family: 'Algerian', sans-serif;
    transition: color 0.3s;
    text-align: center;
    animation:slideInStyle41 5s ease-out;
}

.style41:hover {
    color: #FF69B4;
}


@keyframes slideInStyle41 {
    from {
        transform: translateX(100%);
        opacity: 0;
    }
    to {
        transform: translateX(0);
        opacity: 1;
    }
}
       .down-button {
    font-size: 18px;
    padding: 12px 20px;
    border-radius: 10px;
    background-color: #FFFFFF;
    color: #FF69B4;
    border: none;
    cursor: pointer;
     animation: buttonAnimation 1s infinite alternate;
    transition: color 0.3s, background-color 0.3s, box-shadow 0.3s;
}

.down-button:hover {
    color: #336699;
    background-color: #FFFFFF;
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
}
@keyframes buttonAnimation {
    0% {
        transform: scale(1);
    }
    100% {
        transform: scale(1.1);
    }
}
        .welcome
        {
            text-align:center;
            font-size:45px;
            font-family:'Algerian', sans-serif;
            color:#FF69B4;
        }
        .service
        {
            font-size:40px;
            font-family:'Elephant';
            color:#336699;
            text-align:left;
        }
        .ss
        {
            color:#336699;
            font-size:21px;
        }
        #Image3
        {
              animation: fadeIn 1.5s ease-in-out forwards;
        }
        
         @keyframes fadeIn {
            from {
                opacity: 0;
            }
            to {
                opacity: 1;
            }
        }
        
        .style47
        {
            width: 100%;
            height: 273px;
            border:4px Pink;
            border-style:groove;
        }
        .style49
        {
            height: 281px;
        }
        
        .v
        {
            font-size:20px;
            text-align:center;
            color:#336699;
            font-family:'Sans-Serif';
        }
        .style54
        {
            height: 139px;
        }
        .style60
        {
            font-size:22px;
            text-align:center;
            height: 38px;
            color: #FF69B4;
            font-family: 'Elephant';
        }
        .style62
        {
            height: 140px;
        }
        .style63
        {
            height: 142px;
        }
       
        .style64
        {
            width: 100%;
            height: 135px;
        }
        .style66
        {
            width: 115px;
        }
        .style69
        {
            width: 100%;
            height: 139px;
        }
        .style70
        {
            height: 134px;
        }
        .style73
        {
            width: 100%;
            height: 137px;
        }
        .style75
        {
            width: 100%;
            height: 140px;
        }
        .style79
        {
            height: 134px;
            width: 3px;
        }
        .style80
        {
            width: 112px;
        }
        .s
        {
           text-align:center;
            font-size:45px;
            font-family:'Algerian', sans-serif;
            color:#336699;
        }
       .style45
       {
          font-family:'Algerian', sans-serif;
          color:#FF69B4;
          font-size:45px;
            height: 91px;
        }
        .style81
        {}
        .style82
        {
            width: 100%;
            height: 448px;
        }
      .style83 {
    font-family: 'Sans-Serif';
    font-size: 24px;
    color: #336699;
    animation-duration: 2s; 
    animation-name: slidein;
    animation-timing-function: ease-in-out; 
}

@keyframes slidein {
  from {
    margin-left: 100%;
    width: 300%;
  }

  25% {
    font-size: 200%;
    margin-left: 25%;
    width: 150%;
  }

  to {
    margin-left: 0%;
    width: 100%;
  }
}
         
        .style84
        {
            width: 561px;
        }
        .style85
        {
            margin-left: 107px;
        }
        .style86
    {
        height: 203px;
    }
        </style>
    <script language="javascript" type="text/javascript">
        function handleIntersection(entries, observer) {
            entries.forEach(entry => {
                if (entry.isIntersecting) {
                    entry.target.classList.add("slide-in");
                    observer.unobserve(entry.target);
                }
            });
        }

        const observer = new IntersectionObserver(handleIntersection, { threshold: 0.25 });

        document.addEventListener("DOMContentLoaded", function () {
            const animatedElement = document.getElementById("animatedElement");
            if (animatedElement) {
                observer.observe(animatedElement);
            }
        });
    </script>
</asp:Content>

<asp:Content ID="Content2" runat="server" contentplaceholderid="ContentPlaceHolder1">
    <h2>&nbsp;</h2>
    <p>&nbsp;</p>
    <h2 class="welcome">&nbsp;&nbsp;&nbsp;&nbsp;<u>WELCOME TO</u></h2>
    <h1 class="style41">Aagam DENTAL CLINIC</h1>
    <h1 class="style41">AND&nbsp; </h1>
    <h1 class="style41">IMPLANT CENTER</h1>
  <center>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
      <asp:Button ID="BookAppointment" runat="server" Text="Book Appointment" 
          CssClass="down-button" PostBackUrl="~/VisitorPages/Login.aspx" 
         
          /></center> 
    <p class="service">&nbsp;</p>
    
        <table class="style82">
            <tr>
                <td class="style84">
                    <asp:Image ID="Image10" runat="server" CssClass="style83" Height="450px" 
                        ImageUrl="~/VisitorPages/img my web/sweta.jpg" Width="500px" />
                </td>
                <td>
                    <table class="style82">
                        <tr>
                            <td class="style45">
                                <u>Choose us to get best service</u></td>
                        </tr>
                        <tr>
                           <td id="animatedElement" class="style83">
                                The Aagam Dental Clinic &amp; Implant Center is located at Memnagar,Ahmedabad. It is 
                                dedicated to providing the high quality and affordable care. We have a modern 
                                tools and technologies for comprenhensive and painless treatment of all dental 
                                conditions.&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                <br />
                                <br />
                                We are the first in Ahmedabad who is using NOX machine (for painless treatment 
                                it releases gas) for the adults. So now you can take any dental service for best results.</td>
                        </tr>
                    </table>
                </td>
            </tr>
    </table>
    <p class="s"><u>Our Services</u>&nbsp;</p>
    <table class="style47">
        <tr>
            <td class="style49">
                <table class="style47">
                    <tr class="border">
                        <td class="style62">
                            <table class="style64">
                                <tr>
                                    <td class="style80">
                                        &nbsp;</td>
                                    <td class="style66">
                                        <asp:ImageButton ID="ImageButton1" runat="server" Height="139px" Width="169px" 
                                            ImageUrl="~/VisitorPages/img my web/implant.jpg" 
                                            PostBackUrl="~/VisitorPages/Services.aspx" />
                                    </td>
                                    <td>
                                        &nbsp;</td>
                                </tr>
                            </table>
                        </td>
                    </tr>
                    <tr>
                        <td class="style60">
                            &nbsp;Dental Implant </td>
                    </tr>
                    <tr>
                        <td class="v">
                            A dental implant is a structure 
                            <br />
                            that replaces a missing tooth. &nbsp;</td>
                    </tr>
                </table>
            </td>
            <td class="style49">
                <table class="style47">
                    <tr class="border">
                        <td class="style54">
                            <table class="style64">
                                <tr>
                                    <td class="style66">
                                        &nbsp;</td>
                                    <td> <asp:ImageButton ID="ImageButton2" runat="server" Height="139px" Width="169px" 
                                            ImageUrl="~/VisitorPages/img my web/rct.jpg"
                                            PostBackUrl="~/VisitorPages/Services.aspx" />  
                                            </td>
                                    <td>
                                        &nbsp;</td>
                                </tr>
                            </table>
                        </td>
                    </tr>
                    <tr>
                        <td class="style60">Root Canal Treatment
                        </td>
                    </tr>
                    <tr>
                        <td class="v">RCT is the treatment procedure to
                            <br />
                            save an infected or injured tooth.</td>
                    </tr>
                </table>
            </td>
            <td class="style49">
                <table class="style47">
                    <tr class="border">
                        <td class="style63">
                            <table class="style69">
                                <tr>
                                    <td class="style79">
                                    </td>
                                    <td class="style70">
                                    <asp:ImageButton ID="ImageButton3" runat="server" Height="139px" Width="171px" 
                                            ImageUrl="~/VisitorPages/img my web/wisdom tooth.jpeg" 
                                            PostBackUrl="~/VisitorPages/Services.aspx" CssClass="style85" />  
                                        
                                    </td>
                                    <td class="style70">
                                    </td>
                                </tr>
                            </table>
                        </td>
                    </tr>
                    <tr>
                        <td class="style60">
                        Wisdom tooth surgery
                        </td>
                    </tr>
                    <tr>
                        <td class="v">
                           Wisdom tooth surgery is a dental<br />
                            procedure used to remove a tooth<br />
                            from the third set of molars. &nbsp;</td>
                    </tr>
                </table>
            </td>
        </tr>
        <tr>
            <td class="style86">
                <table class="style47">
                    <tr>
                        <td class="style62">
                            <table class="style69">
                                <tr>
                                    <td>
                                        &nbsp;</td>
                                    <td>

                                      <asp:ImageButton ID="ImageButton4" runat="server" Height="139px" Width="171px" 
                                            ImageUrl="~/VisitorPages/img my web/pediatric.jpg" 
                                            PostBackUrl="~/VisitorPages/Services.aspx" CssClass="style85" />  
                                        
                                    </td>
                                    <td>
                                        &nbsp;</td>
                                </tr>
                            </table>
                        </td>
                    </tr>
                    <tr>
                        <td class="style60">
                            Pediatric Treatment</td>
                    </tr>
                    <tr>
                        <td class="v">
                            
                            &nbsp;It is a dentistry that focuses 
                            <br />
                            on the oral health of 
                            children<br />
                            from infancy through adolescence.</td>
                    </tr>
                </table>
            </td>
            <td class="style86">
                <table class="style47">
                    <tr>
                        <td class="style62">
                            <table class="style73">
                                <tr>
                                    <td>
                                        &nbsp;</td>
                                    <td>
                                       <asp:ImageButton ID="ImageButton5" runat="server" Height="139px" Width="171px" 
                                            ImageUrl="~/VisitorPages/img my web/gum.jpeg" 
                                            PostBackUrl="~/VisitorPages/Services.aspx" CssClass="style85" />  
                                        
                                    </td>
                                    <td>
                                        &nbsp;</td>
                                </tr>
                            </table>
                        </td>
                    </tr>
                    <tr>
                        <td class="style60">
                            Gum Treatment</td>
                    </tr>
                    <tr>
                        <td class="v">
                            Gum disease is an infection of the<br />
                            tissues that hold your teeth in place.&nbsp;</td>
                    </tr>
                </table>
            </td>
            <td class="style86">
                <table class="style47">
                    <tr>
                        <td class="style62">
                            <table class="style75">
                                <tr>
                                    <td>
                                        &nbsp;</td>
                                    <td>
                                      <asp:ImageButton ID="ImageButton6" runat="server" Height="139px" Width="171px" 
                                            ImageUrl="~/VisitorPages/img my web/orthodontics.jpg" 
                                            PostBackUrl="~/VisitorPages/Services.aspx" CssClass="style85" />  
                                        
                                    </td>
                                    <td>
                                        &nbsp;</td>
                                </tr>
                            </table>
                        </td>
                    </tr>
                    <tr>
                        <td class="style60">
                            Orthodontic Treatment</td>
                    </tr>
                    <tr>
                        <td class="v">
                            Orthodontic treatment is a dental
                            <br />
                            speciality that corrects irregularities<br />
                            of the teeth.</td>
                    </tr>
                </table>
            </td>
        </tr>
    </table>
</asp:Content>
<asp:Content ID="Content3" runat="server" 
    contentplaceholderid="ContentPlaceHolder2">
                                <p>
                                   <center><asp:Button ID="bu" runat="server" Text="More.." 
                                           OnClientClick="return bu_onclick();" OnClick="bu_onclick" BackColor="#336699" 
                                           BorderColor="#FF66CC" CssClass="style81" Height="35px" Width="151px" 
                                           Color="#CCFFFF" BorderStyle="Ridge" ForeColor="#CCFFFF"/></center>&nbsp;</p>
                            </asp:Content>

