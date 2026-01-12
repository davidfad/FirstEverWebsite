using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

namespace FinalProject
{
    public partial class PrintTable : System.Web.UI.Page
    {
        public string sql, msg, second, msg2;
        protected void Page_Load(object sender, EventArgs e)
        {
            string db = "DataMain.mdf";
            if(Request.Form["submit"] != null)
            {
                string DetectF = Request.Form["DetectF"];
                string value = Request.Form["value"];

                if(DetectF == "gender" || DetectF == "bday")
                {
                    sql = "SELECT * FROM tblUsers WHERE " + DetectF + " = '" + value + "'; ";
                }
                else if(DetectF == "IsAdmin")
                {
                    sql = "SELECT * FROM tblUsers WHERE " + DetectF + " = " + value + "; ";
                }
                else if(DetectF == "email")
                {
                    sql = "SELECT * FROM tblUsers WHERE " + DetectF + " like '%" + value + "%'; ";
                }
                else
                {
                    sql = "SELECT * FROM tblUsers WHERE " + DetectF + " like '" + value + "%'; ";
                }
                DataTable table = Helper.ExecuteDataTable(db, sql);
                int userCount = table.Rows.Count;
                if(userCount == 0)
                {
                    msg = "לא נמצא";
                }
                else
                {
                    msg = "נמצאו " + userCount + " משתמשים";
                    second += "<table>";
                    second += "<tr>";
                    second += "<th>Id </th><th>First Name </th> <th>Last Name </th> <th>Username </th> <th>Password </th> <th>Is Admin </th> <th>BirthDay </th> <th>Email </th> <th>City </th> <th>Gender </th> <th>Telephone </th> </tr>";

                    for(int i = 0; i < userCount; i++)
                    {
                        second += "<tr>";
                        second += "<td>" + table.Rows[i]["Id"] + "</td> ";
                        second += "<td>" + table.Rows[i]["firstName"] + "</td> ";
                        second += "<td>" + table.Rows[i]["lastName"] + "</td> ";
                        second += "<td>" + table.Rows[i]["userName"] + "</td> ";
                        second += "<td>" + table.Rows[i]["userPassword"] + "</td> ";
                        second += "<td>" + table.Rows[i]["IsAdmin"] + "</td> ";
                        second += "<td>" + table.Rows[i]["bday"] + "</td> ";
                        second += "<td>" + table.Rows[i]["email"] + "</td> ";
                        second += "<td>" + table.Rows[i]["city"] + "</td> ";
                        second += "<td>" + table.Rows[i]["gender"] + "</td> <td>" + table.Rows[i]["cellNumber"] + "-" + table.Rows[i]["phoneNumber"] + "</td> <br /> </tr>";
                    }
                    second += "</table>";
                }
            }
            
        }
    }
}