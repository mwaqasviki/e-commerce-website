using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GYM_EQUIPMENT_16
{
    public partial class dashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void cmdlogin_Click(object sender, EventArgs e)
        {
            using (gymequipmentEntities db = new gymequipmentEntities())
            {
                tbladmin c = new tbladmin();
                c.firstname = txtfname.Text;
                c.lastname = txtlname.Text;
                c.phone = txtphone.Text;
                c.email = txtemail.Text;
                c.password = txtpass.Text;
                db.tbladmins.Add(c);
                db.SaveChanges();
                lblmsg.Text = "Record Inserted Successfully";

            }
        }
    }
}