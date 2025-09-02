using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GYM_EQUIPMENT_16
{
    public partial class addcategory : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void cmdadd_Click(object sender, EventArgs e)
        {
            using (gymequipmentEntities db = new gymequipmentEntities())
            {
                if (Request.QueryString["pc_id"] == null)
                {
                    tblcategory c = new tblcategory();
                    c.cattitle = txttitle.Text;
                    c.catdesc = txtdescription.Value;
                    c.catstatus = Convert.ToInt32(1);
                    db.tblcategories.Add(c);
                    db.SaveChanges();
                    lblmsg.Text = "Category Added Succesfully";
                }
                //else
                //{
                //    int ProdCatID = Convert.ToInt32(Request.QueryString["pc_id"]);
                //    ProductCategory brand = db.ProductCategories.FirstOrDefault(x => x.ProdCatID == ProdCatID);
                //    brand.ProdCatTitle = txtName.Text;
                //    // db.Brands.Add(brand);
                //    db.SaveChanges();

                //}


            }

        }
    }
}