using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GYM_EQUIPMENT_16
{
    public partial class signup : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void cmdlogin_Click(object sender, EventArgs e)
        {
            using (gymequipmentEntities db = new gymequipmentEntities())
            {
                tbluser c = new tbluser();
                c.firstname = txtfname.Text;
                c.lastname = txtlname.Text;
                c.email = txtemail.Text;
                c.password = txtpass.Text;
                c.phone = txtphone.Text;
                db.tblusers.Add(c);
                db.SaveChanges();
                lblmsg.Text = "Record Inserted Successfully";

            }
        }
    }
}