<%@ Page Title="" Language="C#" MasterPageFile="~/MasterMain.Master" AutoEventWireup="true" CodeBehind="RegisterPage.aspx.cs" Inherits="FinalProject.RegisterPage" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>דף הרשמה</title>
        <style>
        .textBox {
            font-size: 26px;
            height: 25px;
            width: 250px
        }

        .alert {
            font-size: 19px;
            color: red;
            font-style: italic;
        }
            .auto-style1 {
                height: 33px;
            }
            .auto-style2 {
                font-size: 19px;
                color: red;
                font-style: italic;
                height: 33px;
            }
    </style>
    <script>
        function CheckUserName() 
        {
            var userName = document.getElementById("userName").value;
            var userNameAlert = document.getElementById("userNameAlert");
            if (userName.length <= 3) {
                userNameAlert.innerHTML = "שם משתמש חייב יותר משלושה תווים";
                return false;
            }
            if (userName[0] >= 0 && userName[0] <= 9) {
                userNameAlert.innerHTML = "תו ראשון לא יכול להיות מספר";
                return false;
            }
            userNameAlert.innerHTML = "";
            return true;
        }
        function CheckPassword() {
            var userPassword = document.getElementById("userPassword").value;
            var userPasswordAlert = document.getElementById("userPasswordAlert");
            var char = false;
            if (userPassword.length <= 6) {
                userPasswordAlert.innerHTML = "סיסמא חייבת יותר משישה תווים";
                return false;
            }
            for (var i = 0; i < userPassword.length; i++) {
                if (userPassword[i] == "~" || userPassword[i] == "`" || userPassword[i] == "!" || userPassword[i] == "@" || userPassword[i] == "#" || userPassword[i] == "$" || userPassword[i] == "%" || userPassword[i] == "^" || userPassword[i] == "&" || userPassword[i] == "*" || userPassword[i] == "(" || userPassword[i] == ")" || userPassword[i] == "-" || userPassword[i] == "_" || userPassword[i] == "=" || userPassword[i] == "+" || userPassword[i] == "{" || userPassword[i] == "}" || userPassword[i] == "[" || userPassword[i] == "]" || userPassword[i] == "|" || userPassword[i] == ":" || userPassword[i] == "/" || userPassword[i] == ";" || userPassword[i] == "'" || userPassword[i] == "<" || userPassword[i] == ">" || userPassword[i] == "," || userPassword[i] == "." || userPassword[i] == "?") {
                    char = true;
                }
            }
            if (char == false) {
                userPasswordAlert.innerHTML = "סיסמא חייבת לפחות תו מיוחד אחד";
                return false;
            }
            userPasswordAlert.innerHTML = "";
            return true;
        }
        function CheckRePassword() {
            var userPassword = document.getElementById("userPassword").value;
            var rePassword = document.getElementById("rePassword").value;
            var rePasswordAlert = document.getElementById("rePasswordAlert");
            if (rePassword != userPassword) {
                rePasswordAlert.innerHTML = "אישור סיסמא חייב להיות זהה לסיסמא";
                return false;
            }
            rePasswordAlert.innerHTML = "";
            return true;
        }
        function CheckFirstName() {
            var firstName = document.getElementById("firstName").value;
            var firstNameAlert = document.getElementById("firstNameAlert");
            if (firstName.length <= 1) {
                firstNameAlert.innerHTML = "שם פרטי חייב יותר מתו אחד";
                return false;
            }
            firstNameAlert.innerHTML = "";
            return true;
        }
        function CheckLastName() {
            var lastName = document.getElementById("lastName").value;
            var lastNameAlert = document.getElementById("lastNameAlert");
            if (lastName.length <= 1) {
                lastNameAlert.innerHTML = "שם משפחה חייב יותר מתו אחד";
                return false;
            }
            lastNameAlert.innerHTML = "";
            return true;
        }
        function CheckEmail() {
            var email = document.getElementById("email").value;
            var emailAlert = document.getElementById("emailAlert");
            if (email.length <= 6) {
                emailAlert.innerHTML = "כתובת דוא''ל חייבת יותר משישה תווים";
                return false;
            }
            if (email[0] == "@" || email[(email.length - 1)] == "@") {
                emailAlert.innerHTML = "סימן כרוכית לא יכול להיות תו ראשון או אחרון";
                return false;
            }
            var aSign = 0;
            var aSignLoc = -1;
            var dot = 0;
            var dotLoc = -1;
            var spec = false;
            for (var i = 0; i < email.length; i++) {
                if (email[i] == "@") {
                    aSign++;
                    aSignLoc = i;
                }
                if (email[i] == ".") {
                    dot++;
                    dotLoc = i;
                }
            }
            if (aSign != 1) {
                emailAlert.innerHTML = "כתובת דוא''ל חייבת סימן כרוכית אחד";
                return false;
            }
            if (dot != 1) {
                emailAlert.innerHTML = "כתובת דוא''ל חייבת נקודה אחת";
                return false;
            }
            if ((dotLoc - 3) < aSignLoc) {
                emailAlert.innerHTML = "נקודה צריכה להיות לפחות שני תווים אחרי סימן הכרוכית";
                return false;
            }
            if (dotLoc == (email.length - 1)) {
                emailAlert.innerHTML = "נקודה לא יכולה להיות התו האחרון";
                return false;
            }
            for (var i = 0; i < email.length; i++) {
                if (email[i] == "~" || email[i] == "`" || email[i] == "!" || email[i] == "#" || email[i] == "$" || email[i] == "%" || email[i] == "^" || email[i] == "&" || email[i] == "*" || email[i] == "(" || email[i] == ")" || email[i] == "-" || email[i] == "_" || email[i] == "=" || email[i] == "+" || email[i] == "{" || email[i] == "}" || email[i] == "[" || email[i] == "]" || email[i] == "|" || email[i] == ":" || email[i] == "/" || email[i] == ";" || email[i] == "'" || email[i] == "<" || email[i] == ">" || email[i] == "," || email[i] == "?") {
                    spec = true;
                }
            }
            if (spec == true) {
                emailAlert.innerHTML = "כתובת דוא''ל לא יכולה להכיל תווים מיוחדים";
                return false;
            }
            emailAlert.innerHTML = "";
            return true;
        }</script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <body>
    <center>
    <h1 style="font-size: 70px; text-align: center; text-decoration: underline">טופס רישום</h1>
        <div style="height:400px;width:300px">
            <br />
            <form style="font-size: 26px" runat="server">  
                <table style="text-align:center; direction: rtl">
                    <tr>
                        <td><label>שם משתמש</label></td>
                        <td>
                            <input type="text" id="userName" name="userName" value="" class="textBox" onchange="return CheckUserName()" />
                        </td>
                    </tr>
                    <tr>
                        <td></td>
                        <td class=alert id="userNameAlert"></td>
                    </tr>
                    <tr>
                        <td><label>סיסמה</label></td>
                        <td>
                            <input type="password" id="userPassword" name="userPassword" value="" class="textBox" onchange="return CheckPassword()" />
                        </td>
                    </tr>
                    <tr>
                        <td></td>
                        <td class=alert id="userPasswordAlert"></td>
                    </tr>
                    <tr>
                        <td><label>אישור סיסמא</label></td>
                        <td>
                            <input type="password" id="rePassword" value="" class="textBox" onchange="return CheckRePassword()" />
                        </td>
                    </tr>
                    <tr>
                        <td></td>
                        <td class=alert id="rePasswordAlert"></td>
                    </tr>
                    <tr>
                        <td><label>שם פרטי</label></td>
                        <td>
                            <input type="text" id="firstName" name="firstName" value="" class="textBox" onchange="return CheckFirstName()" />
                        </td>
                    </tr>
                    <tr>
                        <td></td>
                        <td class=alert id="firstNameAlert"></td>
                    </tr>
                    <tr>
                        <td><label>שם משפחה</label></td>
                        <td>
                            <input type="text" id="lastName" name="lastName" value="" class="textBox" onchange="return CheckLastName()" />
                        <td />
                    </tr>
                    <tr>
                        <td></td>
                        <td class=alert id="lastNameAlert"></td>
                    </tr>
                    <tr>
                        <td><label>מגדר</label></td>
                        <td>
                            <input type="radio" id="male" name="gender" value="male">
                            <label for="male">זכר</label><br>
                            <input type="radio" id="female" name="gender" value="female">
                            <label for="female">נקבה</label><br>
                        </td>
                    </tr>
                    <tr>
                        <td><label>טלפון</label></td>
                        <td>
                            <input type="text" id="phoneNumber" name="phoneNumber" value="" class="textBox" />
                        </td>
                        <td>
                            <select id="cellNumber" name="cellNumber" style="font-size:26px">
                                <option value="50">050</option>
                                <option value="52">052</option>
                                <option value="53">053</option>
                                <option value="54">054</option>
                                <option value="58">058</option>
                            </select>
                        </td>
                    </tr>
                    <tr>
                        <td><label>דוא"ל</label></td>
                        <td>
                            <input type="text" id="email" name="email" value="" class="textBox" style="direction: ltr" onchange="return CheckEmail()" />
                        <td />
                    </tr>
                    <tr>
                        <td class="auto-style1"></td>
                        <td class=auto-style2 id="emailAlert"></td>
                    </tr>
                    <tr>
                        <td>
                            עיר מגורים:</td>
                    <td>
                            <select onchange="return CheckAdress()" id="adress" name="city" style="font-size: 24px; height: 36px; width: 250px" name="D1">
                                <option value="blank"></option>
                                <option value="Tel Aviv">תל אביב</option>
                                <option value="Beer Sheva">באר שבע</option>
                                <option value="Eilat">אילת</option>
                                <option value="Kadima">קדימה</option>
                                <option value="Jerusalem">ירושלים</option>
                                <option value="Natanya">נתניה</option>
                                <option value="Kiryat Ekron">קריית עקרון</option>
                            </select></td>
                        <td>
                            &nbsp;</td>
                    </tr>
                    <tr>
                        <td></td>
                        <td class=alert id="adressAlert"></td>
                    </tr>
                    <tr>
                        <td><label>תאריך יום הולדת</label></td>
                        <td>
                            <input type="date" id="bday" name="bday" value="" class="textBox" style="direction: ltr" />
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <input type="submit" name="submit" value="שלח" style="font-size:20px" />
                            
                        </td>
                       
                    </tr>
                    <tr>
                        <td>
                            <input type="reset" value="אפס" style="font-size:20px" />
                        </td>
                    </tr>
                </table>
            </form>
    <p style="width: 408px; height: 47px">
            <%=msg %>
        </p>
            <br />
        </div>
        </center>
</body>
    </asp:Content>
