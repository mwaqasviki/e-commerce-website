using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GYM_EQUIPMENT_16
{
    public partial class viewproducts : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            //if (Session["adminid"] != null)
            //{
                getproducts();
            //}
            //else
            //{
            //    Response.Redirect("adminlogin.aspx");
            //}
        }

        protected void getproducts()
        {
            using (gymequipmentEntities db = new gymequipmentEntities())
            {
                
                var products = db.getproducts().ToList();
                GVproducts.DataSource = products;
                GVproducts.DataBind();

            }
        }

        protected void GVproducts_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "delete")
            {
                using (gymequipmentEntities db = new gymequipmentEntities())
                {

                    db.deleteproduct(Convert.ToInt32(e.CommandArgument));

                }
                getproducts();

            }
            else
            {
                Response.Redirect("addproduct.aspx?productid=" + e.CommandArgument);


            }
        }

        protected void GVproducts_RowEditing(object sender, GridViewEditEventArgs e)
        {

        }

        protected void GVproducts_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {

        }

        protected void cmdaddproduct_Click(object sender, EventArgs e)
        {
            Response.Redirect("addproduct.aspx");
        }
    }
    }