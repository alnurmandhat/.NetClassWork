<%@ Page Title="" Language="C#" MasterPageFile="~/LoanMaster.master"
    AutoEventWireup="true" CodeFile="updateApplication.aspx.cs"
    Inherits="updateApplication" %>

<%--<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        table { border-collapse: collapse; width:70%; margin:auto; }
        td { padding:5px; }
    </style>
</asp:Content>--%>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<h2 style="text-align:center;">UPDATE LOAN APPLICATION</h2>

<table>

    <!-- GET LOAN -->
    <tr>
        <td>Loan No :</td>
        <td>
            <asp:TextBox ID="txtLoanNo" runat="server"></asp:TextBox>
            <asp:Button ID="Button1" runat="server"
                Text="Get Loan"
                OnClick="Button1_Click"
                CausesValidation="false"
                CssClass="btn btn-info" />
        </td>
    </tr>

    <!-- ACCOUNT NO -->
    <tr>
        <td>Account No :</td>
        <td>
            <asp:TextBox ID="txtAccountNo" runat="server"></asp:TextBox>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="rfvAccNo" runat="server"
                ControlToValidate="txtAccountNo"
                ErrorMessage="Account No required"
                ValidationGroup="UpdateGroup"
                ForeColor="Red" />
        </td>
    </tr>

    <!-- ACCOUNT HOLDER -->
    <tr>
        <td>Account Holder :</td>
        <td>
            <asp:TextBox ID="txtAccountHolder" runat="server" ReadOnly="True"></asp:TextBox>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="rfvHolder" runat="server"
                ControlToValidate="txtAccountHolder"
                ErrorMessage="Holder name required"
                ValidationGroup="UpdateGroup"
                ForeColor="Red" />
        </td>
    </tr>

    <!-- LOAN CATEGORY -->
    <tr>
        <td>Loan Category :</td>
        <td>
            <asp:DropDownList ID="ddlLoanCategory" runat="server">
                  <asp:ListItem>Select</asp:ListItem>
                <asp:ListItem>Property Loan</asp:ListItem>
                <asp:ListItem>Vehicle Loan</asp:ListItem>
                <asp:ListItem>Personal Loan</asp:ListItem>
            </asp:DropDownList>
        </td>
        <td>
            <%--<asp:RequiredFieldValidator ID="rfvCategory" runat="server"
                ControlToValidate="ddlLoanCategory"
                InitialValue="--Select--"
                ErrorMessage="Select Category"
                ValidationGroup="UpdateGroup"
                ForeColor="Red" />--%>
             
        </td>
    </tr>

    <!-- LOAN TYPE -->
    <tr>
        <td>Loan Type :</td>
        <td>
            <asp:DropDownList ID="ddlLoanType" runat="server">
                 <asp:ListItem>Select</asp:ListItem>
                 <asp:ListItem>Education Loan</asp:ListItem>
                 <asp:ListItem>Home Loan</asp:ListItem>
                 <asp:ListItem>Business Loan</asp:ListItem>
            </asp:DropDownList>
        </td>
        <td>
            <%--<asp:RequiredFieldValidator ID="rfvType" runat="server"
                ControlToValidate="ddlLoanType"
                InitialValue="--Select--"
                ErrorMessage="Select Type"
                ValidationGroup="UpdateGroup"
                ForeColor="Red" />--%>
              
        </td>
    </tr>

    <!-- ISSUE DATE -->
    <tr>
        <td>Issue Date :</td>
        <td>
            <asp:TextBox ID="txtIssueDate" runat="server"></asp:TextBox>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="rfvDate" runat="server"
                ControlToValidate="txtIssueDate"
                ErrorMessage="Issue Date required"
                ValidationGroup="UpdateGroup"
                ForeColor="Red" />
        </td>
    </tr>

    <!-- AMOUNT -->
    <tr>
        <td>Amount :</td>
        <td>
            <asp:TextBox ID="txtLoanAmount" runat="server"></asp:TextBox>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="rfvAmount" runat="server"
                ControlToValidate="txtLoanAmount"
                ErrorMessage="Amount required"
                ValidationGroup="UpdateGroup"
                ForeColor="Red" />
            <asp:RangeValidator ID="rvAmount" runat="server"
                ControlToValidate="txtLoanAmount"
                MinimumValue="50000"
                MaximumValue="2000000"
                Type="Integer"
                ErrorMessage="Amount 50k-20L"
                ValidationGroup="UpdateGroup"
                ForeColor="Red" />
        </td>
    </tr>

    <!-- ADDRESS -->
    <tr>
        <td>Address :</td>
        <td>
            <asp:TextBox ID="txtAddress" runat="server" TextMode="MultiLine" Rows="3"></asp:TextBox>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="rfvAddress" runat="server"
                ControlToValidate="txtAddress"
                ErrorMessage="Address required"
                ValidationGroup="UpdateGroup"
                ForeColor="Red" />
        </td>
    </tr>

    <!-- REMARKS -->
    <tr>
        <td>Remarks :</td>
        <td>
            <asp:TextBox ID="txtRemarks" runat="server" TextMode="MultiLine" Rows="3"></asp:TextBox>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="rfvRemarks" runat="server"
                ControlToValidate="txtRemarks"
                ErrorMessage="Remarks required"
                ValidationGroup="UpdateGroup"
                ForeColor="Red" />
        </td>
    </tr>

    <!-- UPDATE BUTTON -->
    <tr>
        <td colspan="3" style="text-align:center;">
            <asp:Button ID="Button2" runat="server"
                Text="Update Loan"
                ValidationGroup="UpdateGroup"
                OnClick="Button2_Click"
                CssClass="btn btn-success" />
        </td>
    </tr>

    <!-- MESSAGE LABEL -->
    <tr>
        <td colspan="3" style="text-align:center;">
            <asp:Label ID="lblMsg" runat="server" ForeColor="Green"></asp:Label>
        </td>
    </tr>
    <%--<tr>
        <td>
            <asp:Label ID="lblMsg" runat="server"></asp:Label>
        </td>
    </tr>--%>

</table>

</asp:Content>
