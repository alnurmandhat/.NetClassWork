<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="addition.aspx.cs" Inherits="firstproject.addition" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
        </div>
        <asp:Label ID="Label1" runat="server" Text="number 1: "></asp:Label>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
        <asp:TextBox ID="num1" runat="server"></asp:TextBox>
        <p>
            <asp:Label ID="Label2" runat="server" Text="number 2: "></asp:Label>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            <asp:TextBox ID="num2" runat="server"></asp:TextBox>
        </p>
        <p>
            <asp:Label ID="Label3" runat="server" Text="Result : "></asp:Label>
            <asp:Label ID="resultlabel" runat="server" Text="   "></asp:Label>
        </p>
        <p>
            &nbsp;</p>
        <asp:Button ID="addbtn" runat="server" Text="Add" Width="95px" OnClick="addbtn_Click" />
       &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
        <asp:Button ID="subbtn" runat="server" Text="sub" Width="95px" OnClick="subbtn_Click" />
       &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
        <asp:Button ID="mulbtn" runat="server" Text="Mul" Width="95px" OnClick="mulbtn_Click" />
       &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
        <asp:Button ID="divbtn" runat="server" Text="Div" Width="95px" OnClick="divbtn_Click" />
       &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
        <asp:Button ID="resetbtn" runat="server" Text="Reset" Width="96px" OnClick="resetbtn_Click" />
    </form>
</body>
</html>
