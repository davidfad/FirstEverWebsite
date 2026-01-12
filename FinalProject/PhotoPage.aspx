<%@ Page Title="" Language="C#" MasterPageFile="~/MasterMain.Master" AutoEventWireup="true" CodeBehind="PhotoPage.aspx.cs" Inherits="FinalProject.PhotoPage" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
        <title>אלבום תמונות</title>
       <script type="text/javascript">

           var prev = 1; // מספר תמונה 1
           var last = 4;
           var current = 1;
           function NextPhoto() {
               var photo = document.getElementById("photo");
               if (current < last) {
                   current++;
                   photo.src = "Photos/" + current + ".jpg";
                   document.getElementById('numberphoto').innerHTML = "תמונה מספר " + current;
                   if (current == next) {
                       document.getElementById("nextphotoId").disabled = "disabled";
                   }
               }
               document.getElementById("prevphotoId").disabled = "none";
           }
           function PrevPhoto() {
               var photo = document.getElementById("photo");
               if (current > prev) {
                   current = current - 1;
                   photo.src = "Photos/" + current + ".jpg"
                   document.getElementById('numberphoto').innerHTML = "תמונה מספר " + current;
                   if (current == prev) {
                       document.getElementById("prevphotoId").disabled = "disabled";
                   }
               }
               document.getElementById("nextphotoId").disabled = "none";
           }
           function RandomPhoto() {
               var photo = document.getElementById("photo");
               current = Math.random() * (last);
               current = Math.round(current + 0.5);
               photo.src = "Photos/" + current + ".jpg";
               document.getElementById('numberphoto').innerHTML = "תמונה מספר " + current;
           }
           document.getElementById('numberphoto').innerHTML = current;
       </script>
    <style>
        .active {
            background-color: #4CAF50;
        }
        a.botton {
            border: 1px solid #bbb;
            background-color: #808080;
            color: black;
            padding: 8px 19px;
            text-decoration: none;
            font-size: 24px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <ul style="line-height:25px; width:100%; text-align:center; background-color: #808080">
        <a href="Elephant.aspx">פיל</a>
        <a href="Lion.aspx">אריה</a>
        <a href="Eagle.aspx">נשר</a>
    </ul>
 
    <div style="text-align: center;font-size:20px; ">
        <h1>אלבום תמונות</h1><br /><br />
        <a class="botton" id="randomphotoId" href="javascript:RandomPhoto()">רנדומלי</a><br /><br />
        <a class="botton" id="prevphotoId" href="javascript:PrevPhoto()">הקודם</a>
        <a class="botton" id="nextphotoId" href="javascript:NextPhoto()">הבא</a><br /><br />
        <div class="numberphoto" id="numberphoto">תמונה מספר 1</div>
        <img id="photo" src="Photos/1.jpg" alt="" width="890" height="600" />
    </div>
</asp:Content>
