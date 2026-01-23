<%@ Page Language="C#" AutoEventWireup="true" CodeFile="login.aspx.cs" Inherits="login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <table>
                <tr>
                    <td>Email: </td>
                    <td><asp:TextBox ID="TextEmail" runat="server"></asp:TextBox></td>
                </tr>
                 <tr>
                 <td>Password: </td>
                 <td><asp:TextBox ID="TextBox2" runat="server"></asp:TextBox></td>
             </tr>
                <tr>
                    <td> <asp:Button ID="Button1" runat="server" Text="Sign In" OnClick="Button1_Click" style="height: 29px" /></td>
                    <td> <asp:Button ID="Button2" runat="server" Text="Reset" /></td>
                    <td> <asp:LinkButton ID="LinkButton1" runat="server">Register</asp:LinkButton></td>
                </tr>
            </table>
            <br />
            <asp:Label ID="Label1" runat="server" Text="Label"></asp:Label>
        </div>
    </form>
</body>
</html>
