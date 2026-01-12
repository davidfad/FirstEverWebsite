<%@ Page Title="" Language="C#" MasterPageFile="~/MasterMain.Master" AutoEventWireup="true" CodeBehind="LoginPage.aspx.cs" Inherits="FinalProject.LoginPage" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
        <title>דף כניסה</title>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h1 style="text-align:center">דף כניסה לחשבון</h1>
    <form name="register" onsubmit="return IsValid()" method="post">

        <div style="font-size:20px; margin-left:20px">Username</div>

        <input type="text" placeholder="Username or Email Address" name="userName" id="userName" value="" style="font-size:25px; margin-left:20px" /><br /><br />

        <div style="font-size:20px; margin-left:20px">Password</div>

        <input type="password" placeholder="Password" name="userPassword" id="userPassword" value="" style="font-size:25px; margin-left:20px" /><br /><br />

        <input type="submit" id="submit" name="submit" value="Sign In" style="font-size:15px; margin-left:20px"/>
        <div class="ErrorSummary" id="ErrorSummary"></div>
    </form>
    <br />
    <br />
    <a href="RegisterPage.aspx" style="margin-left:20px">אם אין לך חשבון תלחץ כאן כדי ליצור אחד</a>
</asp:Content>
