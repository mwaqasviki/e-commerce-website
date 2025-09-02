using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GYM_EQUIPMENT_16
{
    public partial class viewadmins : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["adminid"]!= null)
            {
                getadmins();
            }
            else
            {
                Response.Redirect("adminlogin.aspx");
            }
        }

        protected void getadmins()
        {
            using (gymequipmentEntities db = new gymequipmentEntities())
            {
                var admins = db.getadmins().ToList();
                GV.DataSource = admins;
                GV.DataBind();

            }
        }

        protected void GV_RowEditing(object sender, GridViewEditEventArgs e)
        {

        }

        protected void GV_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {

        }

        protected void GV_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "edit")
            {
                Response.Redirect("addadmin.aspx?adminid=" + e.CommandArgument);
            }
            else if(e.CommandName=="delete")
            {
                using (gymequipmentEntities db= new gymequipmentEntities())
                {
                    int adminid = Convert.ToInt32(e.CommandArgument);
                    db.deleteadmin(adminid);
                }
                getadmins();
            }
        }

        

        protected void cmdlogin_Click(object sender, EventArgs e)
        {
            Response.Redirect("addadmin.aspx");
        }
    }
}