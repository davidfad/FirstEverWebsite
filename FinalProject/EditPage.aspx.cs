using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

namespace FinalProject
{
    public partial class EditPage : System.Web.UI.Page
    {
        public string firstName, lastName, userName, userPassword, cellNumber, phoneNumber, email, city, gender, bday;
        public string msg, sql, db;
        protected void Page_Load(object sender, EventArgs e)
        {
            db = "DataMain.mdf";
            DateTime dt;
            userName = (string)Session["UserRow"];
            sql = "SELECT * FROM tblUsers WHERE userName= '" + userName + "'";
            DataTable table = Helper.ExecuteDataTable(db, sql);
            if(table.Rows.Count == 0)
            {
                msg = "משתמש לא נמצא";
            }
            else
            {
                firstName = (string)table.Rows[0]["firstName"];
                lastName = (string)table.Rows[0]["lastName"];
                gender = (string)table.Rows[0]["gender"];
                dt = (DateTime)table.Rows[0]["bday"];
                bday = dt.Date.ToString("dd/MM/yyyy");
                msg = bday;
                cellNumber = (string)table.Rows[0]["cellNumber"];
                phoneNumber = (string)table.Rows[0]["phoneNumber"];
                email = (string)table.Rows[0]["email"];
                city = (string)table.Rows[0]["city"];
                userPassword = (string)table.Rows[0]["userPassword"];
            }
            if(Request.Form["submit"] != null)
            {
                firstName = Request.Form["firstName"];
                lastName = Request.Form["lastName"];
                userName = Request.Form["userName"];
                userPassword = Request.Form["userPassword"];
                cellNumber = Request.Form["cellNumber"];
                phoneNumber = Request.Form["phoneNumber"];
                email = Request.Form["email"];
                city = Request.Form["city"];
                gender = Request.Form["gender"];
                bday = Request.Form["bday"];

                sql = "UPDATE tblUsers SET firstName = '" + firstName + "', lastName = '" + lastName + "', userName = '" + userName + "', userPassword = '" + userPassword + 
                    "', phoneNumber = '" + phoneNumber + "', cellNumber = '" + cellNumber + "', email = '" + email + "', city = '" + city + "', gender = '" + gender + "', bday = '" + bday + 
                    "' WHERE userName = '" + userName + "' ;";

                Helper.DoQuery(db, sql);
                msg = "עדכון הפרטים עבר בהצלחה!";
            }
        }
    }
}