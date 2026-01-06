<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="clientSide.aspx.cs" Inherits="firstproject.clientSide" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            1) ViewState Exaple<br />
            <asp:TextBox ID="TextBox1_view" runat="server" AutoPostBack="True"></asp:TextBox>
            <br />
            <br />
            <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Sava in View State" />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            <asp:Label ID="Label1" runat="server" Text="labelView"></asp:Label>
            <br />
            <br />
            2) HiddenField Example<br />
            <br />
            <asp:HiddenField ID="HiddenField1" runat="server" />
            <br />
            <asp:Button ID="Button2" runat="server" OnClick="Button2_Click" Text="Save Hiden Button" />
&nbsp;&nbsp;&nbsp;&nbsp;
            <asp:Label ID="Label2" runat="server" Text="labelHidden"></asp:Label>
            <br />
            <br />
            3)Cookie Example<br />
            <asp:TextBox ID="TextBox2_cookie" runat="server"></asp:TextBox>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            <asp:Button ID="Button3" runat="server" OnClick="Button3_Click" Text="create" />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            <asp:Button ID="Button4" runat="server" OnClick="Button4_Click" Text="Read" />
&nbsp;&nbsp;&nbsp;&nbsp;
            <asp:Label ID="Label3" runat="server" Text="labelCokkie"></asp:Label>
            <br />
            <br />
            <br />
            4) Query String Example<br />
            <br />
            <asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            <asp:Button ID="Button5" runat="server" OnClick="Button5_Click" Text="Save via Query String" />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            <asp:Label ID="Label4" runat="server" Text="labelQuery"></asp:Label>
            <br />
        </div>
    </form>
</body>
</html>
