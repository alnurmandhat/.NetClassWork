<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="T2Q2.aspx.cs" Inherits="firstproject.T2Q2" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <asp:Label ID="currentDate" runat="server" Text="Current Date "></asp:Label>
            <asp:Calendar ID="Calendar1" runat="server"  OnSelectionChanged ="selectedCalendar"></asp:Calendar>
            <asp:Label ID="selectedDate" runat="server" Text="Selected Date"></asp:Label>
            
        </div>
    </form>
</body>
</html>
