<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="controller.aspx.cs" Inherits="firstproject.controller" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
        &nbsp;
            <asp:Label ID="Label1" runat="server" Text="Adverticement"></asp:Label>
            <br />
            <asp:AdRotator ID="AdRotator1" runat="server" AdvertisementFile="~/Adverticement.xml" />
            <br />
            <br />
            <br />
            <br />
            <br />
            <br />
            <br />
            <asp:Label ID="Label2" runat="server" Text="Calender"></asp:Label>
            <br />
            <br />
            <asp:Label ID="Label3" runat="server" Text=" "></asp:Label>
            <asp:Calendar ID="Calendar1" runat="server" BackColor="White" BorderColor="#999999" CellPadding="4" DayNameFormat="Shortest" Font-Names="Verdana" Font-Size="8pt" ForeColor="Black" Height="180px" OnSelectionChanged="Calendar1_SelectionChanged" Width="200px">
                <DayHeaderStyle BackColor="#CCCCCC" Font-Bold="True" Font-Size="7pt" />
                <NextPrevStyle VerticalAlign="Bottom" />
                <OtherMonthDayStyle ForeColor="#808080" />
                <SelectedDayStyle BackColor="#666666" Font-Bold="True" ForeColor="White" />
                <SelectorStyle BackColor="#CCCCCC" />
                <TitleStyle BackColor="#999999" BorderColor="Black" Font-Bold="True" />
                <TodayDayStyle BackColor="#CCCCCC" ForeColor="Black" />
                <WeekendDayStyle BackColor="#FFFFCC" />
            </asp:Calendar>
            <br />
            <br />
            <asp:FileUpload ID="FileUpload1" runat="server" />
           &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            <asp:Button ID="upload_btn" runat="server" Text="upload" EnableViewState="False" OnClick="upload_btn_Click" />
            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<br />
            &nbsp;<asp:Label ID="Label5" runat="server" Text="Label"></asp:Label>
           &nbsp;<br />
            <br />
            <br />
            <br />
            Multiview<br />
            <asp:MultiView ID="MultiView1" runat="server" ActiveViewIndex="0">
                <br />
                <asp:View ID="View1" runat="server">
                    this is view 1<br />
                     <asp:Button runat="server" Text="Next" OnClick="nextbtn1" />
                </asp:View>
               
                <asp:View ID="View2" runat="server">
                      this is view 2<br />
                      <asp:Button runat="server" Text="Previos" OnClick="previewbtn2" style="width: 82px" />
                      <asp:Button runat="server" Text="Next" OnClick="nextbtn2" />
                </asp:View>
                <asp:View ID="View3" runat="server">this is view 3<br />
                    <asp:Button ID="Button1" runat="server" OnClick="previewbtn3" Text="Previos" />
                    <asp:Button ID="Button2" runat="server" OnClick="nextbtn3" Text="Next" />
                </asp:View>
                <asp:View ID="View4" runat="server">this is view 4<br />
                    <asp:Button ID="Button3" runat="server" OnClick="previewbtn4" Text="Previos" />
                </asp:View>
                
            </asp:MultiView>
            <br />
            <br />
            Wizerd<br />
            <asp:Wizard ID="Wizard1" runat="server" OnFinishButtonClick="Wizard1_FinishButtonClick">
                <WizardSteps>
                    <asp:WizardStep runat="server" title="Step 1">
                    </asp:WizardStep>
                    <asp:WizardStep runat="server" title="Step 2">
                    </asp:WizardStep>
                </WizardSteps>
            </asp:Wizard>
            <br />
            <br />
            <br />
            <br />
        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            <asp:Label ID="Label4" runat="server" Text="  "></asp:Label>
        </div>
    </form>
</body>
</html>
