<%@ Page Title="" Language="C#" MasterPageFile="~/LoanMaster.master" AutoEventWireup="true" CodeFile="Discard.aspx.cs" Inherits="Discard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <style type="text/css">
        .auto-style1 {
            width: 768px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <h2 style="text-align: center;">DISCARD LOAN APPLICATION</h2>

    <table>
        <tr>
            <td class="label">Loan No :</td>
            <td class="auto-style1">
                <asp:TextBox ID="txtLoanNo" runat="server"></asp:TextBox>
                <asp:Button ID="btnGetLoan" 
                    runat="server" 
                    Text="Get Loan Details" 
                    CssClass="btn" 
                    CausesValidation="false"
                    OnClick="btnGetLoan_Click" />
            </td>
        </tr>

        <tr>
            <td class="label">Saving Account No :</td>
            <td class="auto-style1">
                <asp:TextBox ID="txtAccountNo" runat="server"></asp:TextBox>
            </td>
            <td>
                <asp:RequiredFieldValidator ID="rfvAccNo" runat="server"
                    ControlToValidate="txtAccountNo"
                    ErrorMessage="Account No is required"
                    ForeColor="Red" />
            </td>
        </tr>

        <tr>
            <td class="label">Account Holder Name :</td>
            <td class="auto-style1">
                <asp:TextBox ID="txtName" runat="server"></asp:TextBox>
            </td>
            <td>
                <asp:RequiredFieldValidator ID="rfvHolder" runat="server"
                    ControlToValidate="txtName"
                    ErrorMessage="Holder name is required"
                    ForeColor="Red" />
            </td>
        </tr>

        <tr>
            <td class="label">Loan Category :</td>
            <td class="auto-style1">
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
                    ErrorMessage="Select Category" InitialValue="Select" ForeColor="Red"></asp:RequiredFieldValidator>

            </td>
        </tr>

        <tr>
            <td class="label">Loan Type :</td>
            <td class="auto-style1">
                <asp:DropDownList ID="ddlType" runat="server">
                    <asp:ListItem>Select</asp:ListItem>
                    <asp:ListItem>Education Loan</asp:ListItem>
                    <asp:ListItem>Home Loan</asp:ListItem>
                    <asp:ListItem>Business Loan</asp:ListItem>
                </asp:DropDownList>
            </td>
            <td>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server"
                    ErrorMessage="Select Loan type" InitialValue="Select" ControlToValidate="ddlType" ForeColor="Red">
                </asp:RequiredFieldValidator>
            </td>
        </tr>

        <tr>
            <td class="label">Loan Issue Date :</td>
            <td class="auto-style1">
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
            <td class="label">Loan Amount :</td>
            <td class="auto-style1">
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

        <tr>
            <td class="label">Current Address :</td>
            <td class="auto-style1">
                <asp:TextBox ID="txtAddress" runat="server" TextMode="MultiLine" Rows="3"></asp:TextBox>
            </td>
            <td>
                <asp:RequiredFieldValidator ID="rfvAddress" runat="server"
                    ControlToValidate="txtAddress"
                    ErrorMessage="Address is required"
                    ForeColor="Red" />
            </td>
        </tr>

        <tr>
            <td class="label">Loan Remarks :</td>
            <td class="auto-style1">
                <asp:TextBox ID="txtRemarks" runat="server" TextMode="MultiLine" Rows="3"></asp:TextBox>
            </td>
            <td>
                <asp:RequiredFieldValidator ID="rfvRemarks" runat="server"
                    ControlToValidate="txtRemarks"
                    ErrorMessage="Remarks is required"
                    ForeColor="Red" />
            </td>
        </tr>

        <tr>
            <td colspan="2" align="center">
                <asp:Button ID="btnDiscard" runat="server"
                    Text="Discard Application" CssClass="btn" OnClick="btnDiscard_Click" />
            </td>
        </tr>
          <tr>
      <td colspan="3" style="text-align:center;">
          <asp:Label ID="lblMsg" runat="server" ForeColor="Green"></asp:Label>
      </td>
  </tr>
    </table>
</asp:Content>

