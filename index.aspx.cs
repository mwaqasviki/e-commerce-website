using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GYM_EQUIPMENT_16
{
    public partial class index : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack) return;
            Session["userid"] = 1;
            getproducts();
            fillcategory();
        }

        protected void getproducts()
        {
            using (gymequipmentEntities db = new gymequipmentEntities())
            {

                var products = db.getproducts().ToList();
                repproducts.DataSource = products;
                repproducts.DataBind();

            }
        }

        protected void fillcategory()
        {
            using (gymequipmentEntities db = new gymequipmentEntities())
            {


                var query = db.selectcategory().ToList();
                ddlcat.DataSource = query;
                ddlcat.DataTextField = "cattitle";
                ddlcat.DataValueField = "catid";
                ddlcat.DataBind();


            }


        }

        protected void addtocart_Click(object sender, EventArgs e)
        {
            using (gymequipmentEntities db = new gymequipmentEntities())
            {


                if (Session["userid"]!=null)
                {
                    tblcartitem c = new tblcartitem();
                    c.pid = Convert.ToInt32(1);
                    c.userid = Convert.ToInt32(Session["userid"]);
                    //c.pid = Convert.ToInt32(e.CommandArgument);

                    db.tblcartitems.Add(c);
                    db.SaveChanges();
                    
                }


            }
        }
    }
}