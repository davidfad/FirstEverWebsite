<%@ Page Title="" Language="C#" MasterPageFile="~/MasterMain.Master" AutoEventWireup="true" CodeBehind="EditPage.aspx.cs" Inherits="FinalProject.EditPage" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>עדכון פרטים</title>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h1 style="text-align:center; text-underline-position:auto">עדכון פרטים</h1>
    <form id="edit" runat="server" style="direction:ltr; margin-left:20px">
        First Name: <input type="text" name="firstName" id="firstName" value="<%=firstName %>" />
                    <input type="text" id="firstNameMsg" style="visibility:hidden; color:red" />
        <br /> <br />
        Last Name: <input type="text" name="lastName" id="lastName" value="<%=lastName %>" />
                    <input type="text" id="lastNameMsg" style="visibility:hidden; color:red" />
        <br /><br />
        Gender:
        <%if (gender == "male")
          { %>
                <input type="radio" name="gender" value="male" checked="checked" /> Male
                <input type="radio" name="gender" value="female" /> Female
       <% } %>
       <% if (gender == "female")
          { %>
                <input type="radio" name="gender" value="male" /> Male
                <input type="radio" name="gender" value="female" checked="checked" /> Female
       <% } %>

       <br /><br />
        Birthday: <input type="date" id="bday" name="bday" value="<%=bday %>" /> <%=bday %>
       <br /><br />
        Phone: <select id="cellNumber" name="cellNumber">
            <%if (cellNumber == "")
              { %>

           <% } %>
                    <option <%if(cellNumber == "")%> selected></option>
                    <option value="50" <%if(cellNumber == "50")%> selected>050</option> 
                    <option value="52" <%if(cellNumber == "52")%> selected>052</option>
                    <option value="53" <%if(cellNumber == "53")%> selected>053</option>
                    <option value="54" <%if(cellNumber == "54")%> selected>054</option>
                    <option value="58" <%if(cellNumber == "58")%> selected>058</option>
               </select>
        <input type="number" id="phoneNumber" name="phoneNumber" value="<%=phoneNumber %>" />
        <input type="text" id="phoneNumberMsg" style="visibility:hidden; color:red" />
        <br /><br />
        Email: <input type="email" id="email" name="email" value="<%=email %>" />
               <input type="text" id="emailMsg" style="visibility:hidden; color:red" />
        <br /><br />
        City: <select id="city" name="city">
            <%if (city == "")
              { %>

           <% } %>
                    <option <%if(city == "")%> selected></option>
                    <option value="Tel Aviv" <%if(city == "Tel Aviv")%> selected>תל אביב</option> 
                    <option value="Beer Sheva" <%if(city == "Beer Sheva")%> selected>באר שבע</option>
                    <option value="Eilat" <%if(city == "Eilat")%> selected>אילת</option>
                    <option value="Kadima" <%if(city == "Kadima")%> selected>קדימה</option>
                    <option value="Jerusalem" <%if(city == "Jerusalem")%> selected>ירושלים</option>
                    <option value="Natanya" <%if(city == "Natanya")%> selected>נתניה</option>
                    <option value="Kiryat Ekron" <%if(city == "Kiryat Ekron")%> selected>קריית עקרון</option>
               </select>
        <br /><br />
        UserName: <input type="text" id="userName" name="userName" value="<%=userName %>" />
                  <input type="text" id="userNameMsg" style="visibility:hidden; color:red" />
        <br /><br />
        Password: <input type="password" id="userPassword" name="userPassword" value="<%=userPassword %>" />
                  <input type="text" id="userPasswordMsg" style="visibility:hidden; color:red" />
        <br /><br />
        Confirm Password: <input type="password" id="confirmUserPassword" name="confirmUserPassword" value="<%=userPassword %>" />
                          <input type="text" id="confirmUserPasswordMsg" style="visibility:hidden; color:red" />
        <br /><br />
        <input type="submit" id="submit" name="submit" value="שלח" />
    </form>
    <br /><br />
    <%=msg %><br /><br />
    <%=sql %>
</asp:Content>
