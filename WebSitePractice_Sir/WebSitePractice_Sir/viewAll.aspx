<%@ Page Title="" Language="C#" MasterPageFile="~/LoanMaster.master" AutoEventWireup="true" CodeFile="viewAll.aspx.cs" Inherits="viewAll" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

    <div class="container">

        <!-- GridView -->
        <asp:GridView ID="GridView1" runat="server"
            CssClass="grid"
            AutoGenerateColumns="False"
            GridLines="Both"
            BorderWidth="1"
            CellPadding="4">
            
            <Columns>
                <asp:BoundField DataField="LoanNo" HeaderText="LoanNo" />
                <asp:BoundField DataField="AccountNo" HeaderText="AccountNo" />
                <asp:BoundField DataField="ActholderName" HeaderText="ActholderName" />
                <asp:BoundField DataField="Profession" HeaderText="Profession" />
                <asp:BoundField DataField="Email" HeaderText="Email" />
                <asp:BoundField DataField="ContactNo" HeaderText="ContactNo" />
                <asp:BoundField DataField="LoanCategory" HeaderText="LoanCategory" />
                <asp:BoundField DataField="LoanType" HeaderText="LoanType" />
                <asp:BoundField DataField="IssueDate" HeaderText="IssueDate" />
                <asp:BoundField DataField="Amount" HeaderText="Amount" />
                <asp:BoundField DataField="CurrentAddress" HeaderText="CurrentAddress" />
                <asp:BoundField DataField="LoanRemarks" HeaderText="LoanRemarks" />
            </Columns>

        </asp:GridView>

        <!-- Footer -->
        <div class="footer" style="margin-top:10px;">
            Total No. of Entries :
            <asp:Label ID="lblTotal" runat="server" Text="0"></asp:Label>
            &nbsp;&nbsp;
            <asp:Button ID="btnTotal" runat="server"
                Text="Get Total"
                CssClass="btn"
                OnClick="btnTotal_Click" />
        </div>

    </div>

</asp:Content>