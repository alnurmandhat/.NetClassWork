<%@ Page Title="" Language="C#" MasterPageFile="~/LoanMaster.master" AutoEventWireup="true" CodeFile="updateApplication.aspx.cs" Inherits="updateApplication" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .auto-style1 {
            height: 29px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

    <h2 style="text-align:center;">UPDATE LOAN APPLICATION</h2>

<table style="width:70%; margin:auto;">
    <tr>
        <td>Loan No :</td>
        <td>
            <asp:TextBox ID="txtLoanNo" runat="server" AutoPostBack="True" OnTextChanged="txtLoanNo_TextChanged"></asp:TextBox>
            <asp:Button ID="Button1" runat="server" Text="Get Loan Details" OnClick="Button1_Click" />
        </td>
    </tr>

    <tr>
        <td class="auto-style1">Saving Account No :</td>
        <td class="auto-style1">
            <asp:TextBox ID="txtAccountNo" runat="server"></asp:TextBox>
        </td>
        <td class="auto-style1">
      <asp:RequiredFieldValidator ID="rfvAccNo" runat="server"
     ControlToValidate="txtAccountNo"
     ErrorMessage="Account No is required"
     ForeColor="Red" />
        </td>
    </tr>

    <tr>
        <td>Account Holder Name :</td>
        <td>
            <asp:TextBox ID="txtAccountHolder" runat="server"></asp:TextBox>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="rfvHolder" runat="server"
    ControlToValidate="txtAccountHolder"
    ErrorMessage="Holder name is required"
    ForeColor="Red" />
        </td>
    </tr>

    <tr>
        <td>Loan Category :</td>
        <td>
            <asp:DropDownList ID="ddlLoanCategory" runat="server">
                <asp:ListItem>Select</asp:ListItem>
                <asp:ListItem>Property Loan</asp:ListItem>
                <asp:ListItem>Personal Loan</asp:ListItem>
                <asp:ListItem>Vehicle Loan</asp:ListItem>
            </asp:DropDownList>
        </td>
        <td>
             <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
     ControlToValidate="ddlLoanCategory"
     ErrorMessage="Select Category" InitialValue="Select" ForeColor="Red" ></asp:RequiredFieldValidator>
          
        </td>
    </tr>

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
            <asp:RequiredFieldValidator ID="loanId" runat="server"
    ErrorMessage="Select Loan type" InitialValue="Select" ControlToValidate="ddlLoanType" ForeColor="Red" >
</asp:RequiredFieldValidator>
           
        </td>
    </tr>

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

    <tr>
        <td>Loan Amount :</td>
        <td>
            <asp:TextBox ID="txtLoanAmount" runat="server"></asp:TextBox>
        </td>
        <td>
             <asp:RequiredFieldValidator ID="amountId" runat="server"
     ControlToValidate="txtLoanAmount"
     ErrorMessage="Amount is required"
     ForeColor="Red" />
 <br />
 <asp:RangeValidator ID="rvAmount" runat="server"
     ControlToValidate="txtLoanAmount"
     MinimumValue="50000"
     MaximumValue="2000000"
     Type="Integer"
     ErrorMessage="Amount must be within 50000 to 2000000"
     ForeColor="Red" />
            
        </td>
    </tr>

    <tr>
        <td>Current Address :</td>
        <td>
            <asp:TextBox ID="txtAddress" runat="server"
                TextMode="MultiLine" Rows="3" Columns="30"></asp:TextBox>
        </td>
        <td>
             <asp:RequiredFieldValidator ID="rfvAddress" runat="server"
     ControlToValidate="txtAddress"
     ErrorMessage="Address is required"
     ForeColor="Red" />
        </td>
    </tr>

    <tr>
        <td>Loan Remarks :</td>
        <td>
            <asp:TextBox ID="txtRemarks" runat="server"
                TextMode="MultiLine" Rows="3" Columns="30"></asp:TextBox>
        </td>
        <td>
             <asp:RequiredFieldValidator ID="rfvRemarks" runat="server"
     ControlToValidate="txtRemarks"
     ErrorMessage="Remarks is required"
     ForeColor="Red" />
        </td>
    </tr>

    <tr>
        <td colspan="2" style="text-align:center;">
            <asp:Button ID="Button2" runat="server"  Text="Update Application" OnClick="Button2_Click" />
        </td>
    </tr>

    <tr>
        <td colspan="2" style="text-align:center;">
            <asp:Label ID="lblMessage" runat="server"
                ForeColor="Green"></asp:Label>
        </td>
    </tr>
</table>

</asp:Content>

