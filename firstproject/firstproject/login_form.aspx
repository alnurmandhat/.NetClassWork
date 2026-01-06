<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="login_form.aspx.cs" Inherits="firstproject.login_form" %>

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
          <td> <asp:Button ID="submit" runat="server" Text="Sign In" OnClick="submit_Click" /></td>
          <td> <asp:Button ID="Button2" runat="server" Text="Reset" /></td>
          <td> <asp:LinkButton ID="LinkButton1" runat="server">error</asp:LinkButton></td>
      </tr>
  </table>
  
    </div>
    </form>
</body>
</html>
