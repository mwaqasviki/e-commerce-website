using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GYM_EQUIPMENT_16
{
    public partial class cart : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack) return;
            getproducts();
        }

        protected void getproducts()
        {
            using (gymequipmentEntities db = new gymequipmentEntities())
            {
                var products = db.getcartitems(Convert.ToInt32(Session["TempUserID"])).ToList();
                repcartproducts.DataSource = products;
                repcartproducts.DataBind();




            }
        }

        protected void cmdcheckout_Click(object sender, EventArgs e)
        {
            Response.Redirect("checkout.aspx");
        }

        protected void cmdcheckout_Click1(object sender, EventArgs e)
        {

        }

        protected void repcartproducts_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
             if (e.CommandName == "delete")
            {
                using (gymequipmentEntities db = new gymequipmentEntities())
                {
                    int cid = Convert.ToInt32(e.CommandArgument);
                    db.deletecartitem(cid);
                }
                getproducts();
            }
        }

    }
}