<%@ Page Title="" Language="C#" MasterPageFile="~/AdminPages/Dashboard.master" AutoEventWireup="true" CodeFile="AdminHome.aspx.cs" Inherits="_Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .style46 {
            width: 100%;
            height: 1080px;
        }

        .style47 {
            height: 39px;
        }

        .style45 {
            font-family: 'Algerian', sans-serif;
            color: #FF69B4;
            font-size: 110px;
            height: 48px;
            display: inline-block;
            position: relative;
        }

        .wavy-text {
            position: absolute;
            animation: wave 1s infinite linear;
            transform-origin: 50% 50%;
            justify-align: right;
        }

        @keyframes wave {
            0% {
                transform: translateY(0);
            }
            50% {
                transform: translateY(-10px);
            }
            100% {
                transform: translateY(0);
            }
        }
        .style48
        {
            height: 375px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table class="style46">
        <tr>
            <td class="style47"></td>
        </tr>
        <br />
        <br />
        <br />
        <br />
        <br /><br /><br />
        <tr>
            <td class="style45">
               
                    <span class="wavy-text">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Welcome <br />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Admin!!!</span>
                
            </td>
        </tr>
        <tr>
            <td class="style48"></td>
        </tr>
    </table>
</asp:Content>
