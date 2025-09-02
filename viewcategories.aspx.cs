using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GYM_EQUIPMENT_16
{
    public partial class viewcategories : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            //if (Session["adminid"] != null)
            //{
            getcategories();
            //}
            //else
            //{
            //    Response.Redirect("adminlogin.aspx");
            //}
        }

        protected void getcategories()
        {
            using (gymequipmentEntities db = new gymequipmentEntities())
            {
                var products = db.getcategories().ToList();
                GVproducts.DataSource = products;
                GVproducts.DataBind();

            }
        }

        protected void cmdadd_Click(object sender, EventArgs e)
        {
            Response.Redirect("addcategory.aspx");
        }

        protected void GVproducts_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "delete")
            {
                using (gymequipmentEntities db = new gymequipmentEntities())
                {

                    db.deletecategory(Convert.ToInt32(e.CommandArgument));

                }
                getcategories();

            }
            else
            {
                Response.Redirect("addproduct.aspx?categoryid=" + e.CommandArgument);


            }

        }

        protected void GVproducts_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {

        }

        protected void GVproducts_RowEditing(object sender, GridViewEditEventArgs e)
        {

        }
    }

 
    }