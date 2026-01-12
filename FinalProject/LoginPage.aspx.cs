using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Xml.Linq;
using System.Data.OleDb;
using System.Data;
using System.Configuration;
using System.Web.Security;
using System.Web.UI.HtmlControls;

namespace FinalProject
{
    public partial class LoginPage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            
                string db = "DataMain.mdf";
                Helper.ConnectToDb(db);
                string userName = Request.Form["userName"];
                string userPassword = Request.Form["userPassword"];
                string sql = "SELECT * FROM [tblUsers] WHERE userName='" + userName + "' and userPassword='" + userPassword + "'";
            if (Request.Form["submit"] != null)
            {
                if (Helper.IsExist("Database.mdf", sql))
                {
                    DataTable dt = Helper.ExecuteDataTable(db, sql);
                    Session["UserRow"] = dt.Rows[0]["userName"];
                    Response.Write("התחברת בהצלחה!");
                    Response.AddHeader("REFRESH", "1;URL=MainPage.aspx");
                    Application["countvisitors"] = (int)Application["countvisitors"] + 1; ;
                }
                else
                {
                    Response.Write("שם המשתמש או הסיסמה שגויים");
                    Response.AddHeader("REFRESH", "1000;URL=LoginPage.aspx");
                }
            }
        }
    }
}