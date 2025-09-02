using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GYM_EQUIPMENT_16
{
    public partial class checkcart : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            getproducts();

        }

        protected void getproducts()
        {
            using (gymequipmentEntities db = new gymequipmentEntities())
            {

                var products = db.getproducts().ToList();
                rptrcart.DataSource = products;
                rptrcart.DataBind();

            }
        }
    }
}