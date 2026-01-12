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
    public partial class MainPage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["userName"] != null)
                Response.Write("Hello " + ((DataRow)Session["user"])["userName"].ToString());

        }
    }
}