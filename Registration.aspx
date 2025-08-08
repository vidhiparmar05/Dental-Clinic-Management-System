<%@ Page Title="" Language="C#" MasterPageFile="~/VisitorPages/MasterPageeee.master" AutoEventWireup="true" CodeFile="Registration.aspx.cs" Inherits="Registration" %>

<%@ Register assembly="AjaxControlToolkit" namespace="AjaxControlToolkit" tagprefix="cc1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
         .Registration-button {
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
                 .Registration-form {
            border-radius: 15px; 
            overflow: hidden; 
            padding: 10px 50px;
        margin-top: 0px;
    }
        .style49
        {
            width: 108%;
            height: 405px;
        }
        .style56
        {
            height: 60px;
            }
        .style58
        {
            height: 62px;
            }
        .style64
        {
            height: 60px;
            width: 182px;
        }
        .style66
        {
            height: 62px;
            width: 182px;
        }
     
} 
}
        .style86
        {
            height: 60px;
            width: 1359px;
        }
        .style88
        {
            height: 62px;
            width: 1359px;
        }
        .style93
        {
            height: 61px;
            width: 1303px;
        }
        .style94
        {
            height: 64px;
            width: 1303px;
        }
         .rounded-input {
            border-radius: 8px; 
        }
        .createUser-button {
                border-style: none;
            border-color: inherit;
            border-width: medium;
            font-size: 18px; 
                padding: 10px 50px; 
                border-radius: 10px; 
                background-color: #CCFFFF;
                color: #336699; 
                cursor: pointer;
                vertical-align: middle;
                 text-align:center;
                 justify-content: center;
                }
        .style97
        {
            height: 61px;
            width: 182px;
        }
        .style98
        {
            height: 64px;
            width: 182px;
        }
        .style99
        {
            height: 61px;
        }
        .style100
        {
            height: 64px;
        }
        .style101
        {
            height: 61px;
            width: 1359px;
        }
        .style102
        {
            height: 64px;
            width: 1359px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    </br>
</br>
</br>
</br></br>
<cc1:ToolkitScriptManager runat="Server" EnableScriptGlobalization="true"
        EnableScriptLocalization="true" ID="ScriptManager1" />
<div style="display: flex;  justify-content: center; height: 100vh;">
    <asp:CreateUserWizard ID="CreateUserWizard1" runat="server" CssClass="Registration-form" 
        Height="488px" Width="397px" BackColor="#336699" ForeColor="White" 
        onfinishbuttonclick="CreateUserWizard1_FinishButtonClick" 
        ContinueDestinationPageUrl="~/VisitorPages/Login.aspx" 
        oncreateduser="CreateUserWizard1_CreatedUser" 
        OnPreviousButtonClick="CreateUserWizard1_PreviousButtonClick" 
        CompleteSuccessText="Your account has been successfully created...." > 
        <CompleteSuccessTextStyle CssClass="complete-text" />
        <ContinueButtonStyle CssClass="Registration-button " />
        <CreateUserButtonStyle CssClass="Registration-button " />
        <WizardSteps>
            <asp:CreateUserWizardStep ID="CreateUserWizardStep1" runat="server" >
                <ContentTemplate>
                    <table style="color:White;background-color:#336699;font-size:100%;height:498px;width:418px;">
                        <tr>
                            <td align="center" colspan="2" style="font-size: 28px; font-weight: bold">
                                Registration Form</td>
                        </tr>
                        <tr>
                            <td align="right">
                                <asp:Label ID="UserNameLabel" runat="server" AssociatedControlID="UserName" 
                                    BorderStyle="None" Font-Size="Large">User Name:</asp:Label>
                            </td>
                            <td>
                                <asp:TextBox ID="UserName" runat="server" Height="37px" Width="193px" CssClass="rounded-input"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="UserNameRequired" runat="server" 
                                    ControlToValidate="UserName" ErrorMessage="User Name is required." 
                                    ToolTip="User Name is required." ValidationGroup="CreateUserWizard1" 
                                    ForeColor="Red">*</asp:RequiredFieldValidator>
                            </td>
                        </tr>
                        <tr>
                            <td align="right">
                                <asp:Label ID="PasswordLabel" runat="server" AssociatedControlID="Password" 
                                    Font-Size="Large">Password:</asp:Label>
                            </td>
                            <td>
                                <asp:TextBox ID="Password" runat="server" Height="37px" Width="193px" CssClass="rounded-input" TextMode="Password"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="PasswordRequired" runat="server" 
                                    ControlToValidate="Password" ErrorMessage="Password is required." 
                                    ToolTip="Password is required." ValidationGroup="CreateUserWizard1" 
                                    ForeColor="Red">*</asp:RequiredFieldValidator>
                            </td>
                        </tr>
                        <tr>
                            <td align="right">
                                <asp:Label ID="ConfirmPasswordLabel" runat="server" 
                                    AssociatedControlID="ConfirmPassword" Font-Size="Large">Confirm Password:</asp:Label>
                            </td>
                            <td>
                                <asp:TextBox ID="ConfirmPassword" runat="server" Height="37px" Width="193px" CssClass="rounded-input" TextMode="Password"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="ConfirmPasswordRequired" runat="server" 
                                    ControlToValidate="ConfirmPassword" 
                                    ErrorMessage="Confirm Password is required." 
                                    ToolTip="Confirm Password is required." 
                                    ValidationGroup="CreateUserWizard1" ForeColor="Red">*</asp:RequiredFieldValidator>
                            </td>
                        </tr>
                        <tr>
                            <td align="right">
                                <asp:Label ID="EmailLabel" runat="server" AssociatedControlID="Email" 
                                    Font-Size="Large">E-mail:</asp:Label>
                            </td>
                            <td>
                                <asp:TextBox ID="Email" CssClass="rounded-input" Height="37px" Width="193px" runat="server"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="EmailRequired" runat="server" 
                                    ControlToValidate="Email" ErrorMessage="E-mail is required." 
                                    ToolTip="E-mail is required." ValidationGroup="CreateUserWizard1" 
                                    ForeColor="Red">*</asp:RequiredFieldValidator>
                            </td>
                        </tr>
                        <tr>
                            <td align="right">
                                <asp:Label ID="QuestionLabel" runat="server" AssociatedControlID="Question" 
                                    Font-Size="Large">Security Question:</asp:Label>
                            </td>
                            <td>
                                <asp:TextBox ID="Question" CssClass="rounded-input" Height="37px" Width="193px" runat="server"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="QuestionRequired" runat="server" 
                                    ControlToValidate="Question" ErrorMessage="Security question is required." 
                                    ToolTip="Security question is required." 
                                    ValidationGroup="CreateUserWizard1" ForeColor="Red">*</asp:RequiredFieldValidator>
                            </td>
                        </tr>
                        <tr>
                            <td align="right">
                                <asp:Label ID="AnswerLabel" runat="server" AssociatedControlID="Answer" 
                                    Font-Size="Large">Security Answer:</asp:Label>
                            </td>
                            <td>
                                <asp:TextBox ID="Answer" CssClass="rounded-input" Height="37px" Width="193px" runat="server"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="AnswerRequired" runat="server" 
                                    ControlToValidate="Answer" ErrorMessage="Security answer is required." 
                                    ToolTip="Security answer is required." ValidationGroup="CreateUserWizard1" 
                                    ForeColor="Red">*</asp:RequiredFieldValidator>
                            </td>
                        </tr>
                        <tr>
                            <td align="center" colspan="2">
                                <asp:CompareValidator ID="PasswordCompare" runat="server" 
                                    ControlToCompare="Password" ControlToValidate="ConfirmPassword" 
                                    Display="Dynamic" 
                                    ErrorMessage="The Password and Confirmation Password must match." 
                                    ValidationGroup="CreateUserWizard1"></asp:CompareValidator>
                            </td>
                        </tr>
                        <tr>
                            <td align="center" colspan="2" style="color:Red;">
                                <asp:Literal ID="ErrorMessage" runat="server" EnableViewState="False"></asp:Literal>
                            </td>
                        </tr>
                    </table>
                </ContentTemplate>
            </asp:CreateUserWizardStep>
            <asp:WizardStep ID="WizardStep1" runat="server" Title="Personal Details">
                
                <table class="style49">
                    <tr>
                        <td class="style101" style="font-size: 21px">
                            &nbsp;&nbsp; First Name :</td>
                        <td class="style97">
                            <asp:TextBox ID="TextBox1" CssClass="rounded-input" runat="server" Height="37px" Width="193px"></asp:TextBox> 
                             <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                    ControlToValidate="TextBox1" Display="Dynamic" 
                    ErrorMessage="RequiredFieldValidator" ForeColor="Red">*</asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator 
    ID="RegularExpressionValidatorName1" 
    runat="server" 
    ControlToValidate="TextBox1" 
    Display="Dynamic" 
    ErrorMessage="Please enter a valid name." 
    ValidationExpression="^[A-Za-z]+(?:[\s.'-][A-Za-z]+)*$" ForeColor="Red"></asp:RegularExpressionValidator>
<asp:RegularExpressionValidator 
    ID="RegularExpressionValidator" 
    runat="server" 
    ControlToValidate="TextBox1" 
    Display="Dynamic" 
    ErrorMessage="Please enter a valid name between 2 and 50 characters." 
    ValidationExpression="^(?=.{2,50}$)[A-Za-z]+(?:[\s.'-][A-Za-z]+)*$" ForeColor="Red"></asp:RegularExpressionValidator>         
                        </td>
                        <td class="style99">
                            
                           
                            
                        </td>
                    </tr>
                    <tr>
                        <td class="style101" style="font-size: 21px">
                            &nbsp;&nbsp;&nbsp; Last Name :</td>
                        <td class="style97">
                            <asp:TextBox ID="TextBox2" CssClass="rounded-input" runat="server" Height="37px" Width="193px"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
                    ControlToValidate="TextBox2" Display="Dynamic" 
                    ErrorMessage="RequiredFieldValidator" ForeColor="Red">*</asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator 
    ID="RegularExpressionValidator2" 
    runat="server" 
    ControlToValidate="TextBox2" 
    Display="Dynamic" 
    ErrorMessage="Please enter a valid name between 2 and 50 characters." 
    ValidationExpression="^(?=.{2,50}$)[A-Za-z]+(?:[\s.'-][A-Za-z]+)*$" ForeColor="Red"></asp:RegularExpressionValidator>
<asp:RegularExpressionValidator 
    ID="RegularExpressionValidator12" 
    runat="server" 
    ControlToValidate="TextBox2" 
    Display="Dynamic" 
    ErrorMessage="Please enter a valid name." 
    ValidationExpression="^[A-Za-z ]{2,50}$" ForeColor="Red"></asp:RegularExpressionValidator>

 
                        </td>
                        <td class="style99">
                                                   </td>
                    </tr>
                    <tr>
                        <td class="style86" style="font-size: 21px">
                            &nbsp;&nbsp; Contact No :</td>
                        <td class="style64">
                            <asp:TextBox ID="TextBox3" CssClass="rounded-input" runat="server" Height="37px" Width="193px"></asp:TextBox>
                            <br />
                            <asp:RegularExpressionValidator ID="RegularExpressionValidator13" 
                    runat="server" ControlToValidate="TextBox3" Display="Dynamic" 
                    ErrorMessage="Please enter a valid contact number." 
                    ValidationExpression="^(?:\+91)?[0-9]{10}$" 
                    ForeColor="Red"></asp:RegularExpressionValidator>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" 
                    ControlToValidate="TextBox3" Display="Dynamic" 
                    ErrorMessage="RequiredFieldValidator" ForeColor="Red">*</asp:RequiredFieldValidator>
                        </td>
                        <td class="style56">
                            &nbsp;
                            
                        </td>
                    </tr>
                    <tr>
                        <td class="style102" style="font-size: 21px">
                            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Gender :</td>
                        <td class="style98">
                            &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;
                            <asp:RadioButtonList ID="RadioButtonList1" runat="server" AutoPostBack="True">
                                <asp:ListItem>Male</asp:ListItem>
                                <asp:ListItem>Female</asp:ListItem>
                                <asp:ListItem>Other</asp:ListItem>
                            </asp:RadioButtonList>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" 
                                ControlToValidate="RadioButtonList1" Display="Dynamic" 
                                ErrorMessage="RequiredFieldValidator" ForeColor="Red">*</asp:RequiredFieldValidator>
                        </td>
                        <td class="style100">
                            &nbsp;&nbsp;&nbsp;
                            </td>
                    </tr>
                    <tr>
                        <td class="style88" style="font-size: 20px">
                            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; DOB:</td>
                        <td class="style66">
                           
                            <asp:TextBox ID="TextBox4" runat="server" CssClass="rounded-input" 
                                autocomplete="off" Height="36px" Width="200px" />
                                 <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" 
                    ControlToValidate="TextBox4" Display="Dynamic" 
                    ErrorMessage="RequiredFieldValidator" ForeColor="Red">*</asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator 
    ID="RegularExpressionValidator1" 
    runat="server" 
    ControlToValidate="TextBox4" 
    Display="Dynamic" 
    ErrorMessage="Please enter a valid date of birth in the format DD/MM/YYYY." 
    ValidationExpression="^((0[1-9]|[12][0-9]|3[01])-0[1-9]|1[0-2])-(19|20)\d{2}$" ForeColor="Red"></asp:RegularExpressionValidator>
           <asp:RangeValidator 
    ID="RangeValidatorDOB" 
    runat="server" 
    ControlToValidate="TextBox4" 
    Display="Dynamic" 
    ErrorMessage="Invalid DateOfBirth" 
    Type="Date" 
    MinimumValue="01/01/1900" ForeColor="Red"></asp:RangeValidator>
                            <cc1:CalendarExtender ID="TextBox4_CalendarExtender" runat="server" TargetControlID="TextBox4" />
                        </td>
                        <td class="style58">
               

                        </td>
                    </tr>
                    <tr>
                        <td class="style102" style="font-size: 21px">
                            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                            <br />
                            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Photo:</td>
                        <td class="style98">
                            <br />
                            <asp:FileUpload ID="FileUpload1" runat="server" />
                            
                        </td>

                        <td class="style100">
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" 
                                ControlToValidate="FileUpload1" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                        </td>
                    </tr>
                </table>
            </asp:WizardStep>
            <asp:CompleteWizardStep ID="CompleteWizardStep1" runat="server" >
                <ContentTemplate>
                    <table style="color:White;background-color:#336699;font-size:100%;height:498px;width:418px;">
                        <tr>
                            <td align="center" style="font-size: 40px; font-weight: bold; color: #CCFFFF;">
                                Your account has been successfully created</td>
                        </tr>
                        <tr>
                            <td align="center">
                                <asp:Button ID="ContinueButton" runat="server" CausesValidation="False" 
                                    CommandName="Continue" CssClass="Registration-button " Text="Continue" 
                                    ValidationGroup="CreateUserWizard1" />
                            </td>
                        </tr>
                    </table>
                </ContentTemplate>
            </asp:CompleteWizardStep>
        </WizardSteps>
        <FinishCompleteButtonStyle CssClass="Registration-button "  />
        <FinishPreviousButtonStyle CssClass="Registration-button" />
    </asp:CreateUserWizard>
    </div>
</asp:Content>