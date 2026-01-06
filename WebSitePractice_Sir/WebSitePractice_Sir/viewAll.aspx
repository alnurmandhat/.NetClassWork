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
            <%--DataSourceID="SqlDataSource1"--%>

            <Columns>
                <asp:BoundField DataField="LoanNo" HeaderText="LoanNo" />
                <asp:BoundField DataField="AccountNo" HeaderText="AccountNo" />
                <asp:BoundField DataField="ActHolderName" HeaderText="ActHolderName" />
                <asp:BoundField DataField="Profession" HeaderText="Profession" />
                <asp:BoundField DataField="Email" HeaderText="Email" />
                <asp:BoundField DataField="ContactNo" HeaderText="ContactNo" />
                <asp:BoundField DataField="LoanCategory" HeaderText="LoanCategory" />
                <asp:BoundField DataField="LoanType" HeaderText="LoanType" />
                <asp:BoundField DataField="IssueDate" HeaderText="IssueDate" />
                <asp:BoundField DataField="Amount" HeaderText="Amount" />
                <asp:BoundField DataField="CurrentAddress" HeaderText="CurrentAddress" />
                <asp:BoundField DataField="LoanStatus" HeaderText="LoanStatus" />
            </Columns>

        </asp:GridView>

        <!-- SqlDataSource -->
       
         <%-- <asp:SqlDataSource ID="SqlDataSource1" runat="server"
      ConnectionStrings:YourConnectionString %>"
     SelectCommand="SELECT * FROM LoanTable">
 </asp:SqlDataSource>--%>
        <!-- Footer -->
        <div class="footer">
            Total No. of Entries :
            <asp:Label ID="lblTotal" runat="server" Text="0"></asp:Label>
            &nbsp;&nbsp;
            <asp:Button ID="btnTotal" runat="server"
                Text="Get Total" CssClass="btn" />
        </div>

    </div>
</asp:Content>

