using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Configuration;
using System.Web.Security;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls.WebParts;
using System.Xml.Linq;
using System.Data.OleDb;


namespace FinalProject
{
    public partial class MasterMain : System.Web.UI.MasterPage
    {
        public string msg;
        protected void Page_Load(object sender, EventArgs e)
        {
            string db = "DataMain.mdf";
            string sql = "SELECT * FROM [tblUsers] WHERE userName='" + Session["UserRow"] + "'";
            DataTable dt = Helper.ExecuteDataTable(db, sql);
            //Session["IsAdmin"] = dt.Rows[0]["IsAdmin"];
            if (Session["UserRow"] != null)
            {
                msg = "Hello " + ((String)Session["UserRow"]);
            }
            else
            {
                msg = "Hello User";
            }

        }
    }
}