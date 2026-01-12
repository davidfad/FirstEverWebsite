<%@ Page Title="" Language="C#" MasterPageFile="~/MasterMain.Master" AutoEventWireup="true" CodeBehind="PrintTable.aspx.cs" Inherits="FinalProject.PrintTable" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>דף מנהל</title>
    <style>
        table, tr, th, td
        {
            border:2px solid black;
            border-collapse:collapse;
            
        }
    </style>
    <script>
        function Detect()
        {
            var DetectF = document.getElementById("DetectF").value;
            if (DetectF == "gender") {
                document.getElementById("Query").innerHTML =
                    "<input type='radio' name='value' value='male' checked='checked' />זכר"
                    "<input type='radio' name='value' value='female' />נקבה"
            }
            else if (DetectF == "cellNumber") {
                document.getElementById("Query").innerHTML =
                    "<select name='value'>" +
                    "<option value='50'>050</option>" +
                    "<option value='52'>052</option>" +
                    "<option value='53'>053</option>" +
                    "<option value='54'>054</option>" +
                    "<option value='58'>058</option>";
            }
            else
            {
                document.getElementById("Query").innerHTML = "<input type='text' name='value' />";
            }
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <form id="pTable" runat="server">
        <center>
        <select id="DetectF" name="DetectF" onclick="Detect()" >
            <option value="firstName">שם פרטי</option>
            <option value="lastName">שם משפחה</option>
            <option value="userName">שם משתמש</option>
            <option value="cellNumber">קידומת</option>
            <option value="phoneNumber">מספר טלפון</option>
            <option value="email">אימייל</option>
            <option value="city">עיר</option>
            <option value="IsAdmin">אדמין</option>
            <option value="gender">מין</option>
            <option value="bday">יום הולדת</option>
        </select>
        <div id="Query"></div>
        <br /><br />
        <input type="submit" name="submit" value="בצע" />
            <p style="font-size:15px">
            אם תרצה לראות את כל המשתמשים לחץ על "בצע" בלי לכתוב כלום בתיבה
            </p>
            </center>
    </form>
    <center>
    <br /><%=second %> <br />
          <%=msg %> <br />
        </center>
</asp:Content>
