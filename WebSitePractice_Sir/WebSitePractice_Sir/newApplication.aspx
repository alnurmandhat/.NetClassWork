<%@ Page Title="" Language="C#" MasterPageFile="~/LoanMaster.master" AutoEventWireup="true" CodeFile="newApplication.aspx.cs" Inherits="newApplication" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <table width="100%" cellpadding="6">

        <!-- Title -->
        <tr>
            <td colspan="3" align="center">
                <b style="font-size: 22px;">NEW LOAN APPLICATION</b>
            </td>
        </tr>

        <!-- Saving Account No -->
        <tr>
            <td width="25%">Saving Account No :</td>
            <td width="35%">
                <asp:TextBox ID="txtAccountNo" runat="server" OnTextChanged="txtAccountNo_TextChanged" AutoPostBack="True"></asp:TextBox>
            </td>
            <td width="40%">
                <asp:RequiredFieldValidator ID="rfvAccNo" runat="server"
                    ControlToValidate="txtAccountNo"
                    ErrorMessage="Account No is required"
                    ForeColor="Red" />
            </td>
        </tr>

        <!-- Account Holder Name -->
        <tr>
            <td>Account Holder Name :</td>
            <td>
                <asp:TextBox ID="txtHolderName" runat="server" ReadOnly ="true" OnTextChanged="txtHolderName_TextChanged"></asp:TextBox>
            </td>
            <td>
                <asp:RequiredFieldValidator ID="rfvHolder" runat="server"
                    ControlToValidate="txtHolderName"
                    ErrorMessage="Holder name is required"
                    ForeColor="Red" />
            </td>
        </tr>

        <!-- Loan Category -->
        <tr>
            <td>Loan Category :</td>
            <td>
                <asp:DropDownList ID="ddlCategory" runat="server">
                    <asp:ListItem>Select</asp:ListItem>
                    <asp:ListItem>Property Loan</asp:ListItem>
                    <asp:ListItem>Vehicle Loan</asp:ListItem>
                    <asp:ListItem>Personal Loan</asp:ListItem>
                </asp:DropDownList>
            </td>
            <td>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                    ControlToValidate="ddlCategory"
                    ErrorMessage="Select Category" InitialValue="Select" ForeColor="Red" ></asp:RequiredFieldValidator>
            </td>
        </tr>

        <!-- Loan Type -->
        <tr>
            <td>Loan Type :</td>
            <td>
                <asp:DropDownList ID="ddlType" runat="server">
                    <asp:ListItem>Select</asp:ListItem>
                    
                    <asp:ListItem>Education Loan</asp:ListItem>
                    <asp:ListItem>Home Loan</asp:ListItem>
                    <asp:ListItem>Business Loan</asp:ListItem>
                </asp:DropDownList>
            </td>
            <td>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server"
                    ErrorMessage="Select Loan type" InitialValue="Select" ControlToValidate="ddlType" ForeColor="Red" >
                </asp:RequiredFieldValidator>
            </td>
        </tr>

        <!-- Loan Issue Date -->
        <tr>
            <td>Loan Issue Date :</td>
            <td>
                <asp:TextBox ID="txtIssueDate" runat="server"></asp:TextBox>
            </td>
            <td>
                <asp:RequiredFieldValidator ID="rfvDate" runat="server"
                    ControlToValidate="txtIssueDate"
                    ErrorMessage="Issue Date is required"
                    ForeColor="Red" />
            </td>
        </tr>

        <!-- Loan Amount -->
        <tr>
            <td>Loan Amount :</td>
            <td>
                <asp:TextBox ID="txtAmount" runat="server"></asp:TextBox>
            </td>
            <td>
                <asp:RequiredFieldValidator ID="rfvAmount" runat="server"
                    ControlToValidate="txtAmount"
                    ErrorMessage="Amount is required"
                    ForeColor="Red" />
                <br />
                <asp:RangeValidator ID="rvAmount" runat="server"
                    ControlToValidate="txtAmount"
                    MinimumValue="50000"
                    MaximumValue="2000000"
                    Type="Integer"
                    ErrorMessage="Amount must be within 50000 to 2000000"
                    ForeColor="Red" />
            </td>
        </tr>

        <!-- Address -->
        <tr>
            <td>Current Address :</td>
            <td>
                <asp:TextBox ID="txtAddress" runat="server"
                    TextMode="MultiLine" Rows="3"></asp:TextBox>
            </td>
            <td>
                <asp:RequiredFieldValidator ID="rfvAddress" runat="server"
                    ControlToValidate="txtAddress"
                    ErrorMessage="Address is required"
                    ForeColor="Red" />
            </td>
        </tr>

        <!-- Remarks -->
        <tr>
            <td>Loan Remarks :</td>
            <td>
                <asp:TextBox ID="txtRemarks" runat="server"
                    TextMode="MultiLine" Rows="2"></asp:TextBox>
            </td>
            <td>
                <asp:RequiredFieldValidator ID="rfvRemarks" runat="server"
                    ControlToValidate="txtRemarks"
                    ErrorMessage="Remarks is required"
                    ForeColor="Red" />
            </td>
        </tr>

        <!-- Submit Button -->
        <tr>
            <td colspan="3" align="center">

                <asp:Button ID="Button1" runat="server" Text="Apply" OnClick="Button1_Click" />
            </td>
        </tr>

        <!-- Success Message -->
        <tr>
            <td colspan="3" align="center">
                <asp:Label ID="lblMsg" runat="server"
                    ForeColor="Green" Font-Bold="true"></asp:Label>
            </td>
        </tr>

    </table>

    </td>
</tr>

</asp:Content>



