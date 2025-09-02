using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GYM_EQUIPMENT_16
{
    public partial class home : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack) return;
            getproducts();
            getcategory();
        }

        protected void getproducts()
        {
            using (gymequipmentEntities db = new gymequipmentEntities())
            {
                var products = db.getproducts().ToList();
                repproducts.DataSource = products;
                repproducts.DataBind();

                RepAllProducts.DataSource = products;
                RepAllProducts.DataBind();

            }
        }
        protected void getcategory()
        {
            using (gymequipmentEntities db = new gymequipmentEntities())
            {
                var cat = db.getcategories().ToList();
                RepBtnCategory.DataSource = cat;
                RepBtnCategory.DataBind();

            }

        }


        protected void RepAllProducts_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            using (gymequipmentEntities db = new gymequipmentEntities())
            {

                
                    tblcartitem cart = new tblcartitem();
                    cart.pid = Convert.ToInt32(e.CommandArgument);
                    cart.userid = Convert.ToInt32(Session["TempUserID"]);
                    db.tblcartitems.Add(cart);
                    db.SaveChanges();

                    
                
                
            }


            }

        }
    }
