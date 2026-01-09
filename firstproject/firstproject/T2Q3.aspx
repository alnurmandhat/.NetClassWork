<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="T2Q3.aspx.cs" Inherits="firstproject.T2Q3" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <asp:FileUpload ID="FileUpload1" runat="server" />
            <asp:Button ID="Button1" runat="server" Text="Upload"  EnableViewState="False" OnClick="Button1_Click" />
            <asp:Label ID="msg" runat="server" Text="Label"></asp:Label>
        </div>
    </form>
</body>
</html>
