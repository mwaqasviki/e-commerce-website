using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GYM_EQUIPMENT_16
{
    public partial class user : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request.Cookies["TempUser"] != null)
            {
                Session["TempUserID"] = Request.Cookies["TempUser"]["TempUserID"];

                Session.Timeout = 720;

            }
            else
            {
                Response.Cookies["TempUser"]["TempUserID"] = DateTime.Now.ToString("MMHHmmss");
                Response.Cookies["GYM"].Expires = DateTime.Now.AddDays(1);


                Session["TempUserID"] = Request.Cookies["TempUser"]["TempUserID"];


            }

        }
    }
}