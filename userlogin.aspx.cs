using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GYM_EQUIPMENT_16
{
    public partial class userlogin : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void cmdlogin_Click(object sender, EventArgs e)
        {
            using (gymequipmentEntities db = new gymequipmentEntities())
            {
                var query = db.dologin(txtemail.Text, txtpass.Text).ToList();
                if (query.Count > 0)
                {
                    Session["id"] = query[0].customerid;
                    Session["firstname"] = query[0].firstname;
                    Response.Redirect("home.aspx");

                }
                else
                {
                    lblerror.Text = "Invalid Credentials";
                    //Response.Write("Invalid Credentials!");
                }
            }
        }
    }
}