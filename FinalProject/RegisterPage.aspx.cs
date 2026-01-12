using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data; // !!!!!!!! חשוב וחובה!

namespace FinalProject
{
    public partial class RegisterPage : System.Web.UI.Page
    {
        public string msg;
        public string sql;
        protected void Page_Load(object sender, EventArgs e)
        {
            msg = "Enter your information and press Enter key!";
            if (Request.Form["submit"] != null)
            {



                string firstName = Request.Form["firstName"];
                string lastName = Request.Form["lastName"];
                string userName = Request.Form["userName"];
                string userPassword = Request.Form["userPassword"];
                string email = Request.Form["email"];
                string city = Request.Form["city"];
                string cellNumber = Request.Form["cellNumber"];
                string phoneNumber = Request.Form["phoneNumber"];
                string bday = Request.Form["bday"];
                string gender = Request.Form["gender"];
                int IsAdmin = 0;

                string fileName = "DataMain.mdf";
                sql = "SELECT * FROM tblUsers WHERE userName='" + userName + "';";
                if (Helper.IsExist(fileName, sql))
                {
                    msg = "The Username is already taken!";
                }
                else
                {
                    sql = "INSERT INTO tblUsers Values('" + firstName + "','" + lastName + "','" + userName + "','" + userPassword + "','" + cellNumber + "','" + phoneNumber + "','" + email + "','" + city + "','" + IsAdmin + "','" + gender + "','" + bday + "');";
                    Helper.DoQuery(fileName, sql);
                    msg = "Successfuly Registered";
                    Response.AddHeader("REFRESH", "5;URL=LoginPage.aspx");
                }
            }
        }
    }
}