using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GYM_EQUIPMENT_16
{
    public partial class addproduct : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack != false) return;
            this.UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;
            using (gymequipmentEntities db = new gymequipmentEntities())
            {
                if (IsPostBack) return;

                if (Request.QueryString["productid"] != null)
                {
                    int ProductID = Convert.ToInt32(Request.QueryString["productid"]);
                    tblproduct p = db.tblproducts.FirstOrDefault(x => x.pid == ProductID);
                    txttitle.Text = p.ptitle;
                    txtdescription.Value = p.pdescription;
                    txtdiscount.Text = Convert.ToString(p.pdiscount);
                    txtbrand.Text = p.pbrand;
                    txtprice.Text = Convert.ToString(p.pprice);
                    ddlcat.Text = p.catid.ToString();
                    productimge.ImageUrl = p.pimage;
                }
            }




            fillcategory();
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

        protected void cmdaddproduct_Click(object sender, EventArgs e)
        {
            txtprice.Text = Convert.ToString(txtprice.Text).Replace("$", String.Empty);

            if (productimage.HasFile)
            {
                string str = productimage.FileName;
                //string str = productimage.FileName + DateTime.Now.ToString("MMMHHmmss");
                productimage.PostedFile.SaveAs(Server.MapPath("~/files/" + str));
                string ProductImage = "/files/"+ str.ToString();
                productimge.ImageUrl = ProductImage;
                //productimage.ImageUrl = ProductImage;

                using (gymequipmentEntities db = new gymequipmentEntities())
                {
                    if (Request.QueryString["productid"] == null)
                    {
                        tblproduct p = new tblproduct();
                        p.ptitle = txttitle.Text;
                        p.pdescription = txtdescription.Value;
                        p.pprice = Convert.ToDecimal(txtprice.Text);
                        //productimage.SaveAs(Server.MapPath("~/files/" + productimage.FileName));
                        p.pimage = ProductImage;
                        p.pbrand = txtbrand.Text;
                        p.pstatus = 1;
                        p.pdiscount = Convert.ToInt32(txtdiscount.Text);
                        p.catid = Convert.ToInt32(ddlcat.Text);
                        db.tblproducts.Add(p);
                        db.SaveChanges();
                        lblmsg.Text = "Record Inserted Successfully";
                    }

                    else
                    {
                          int ProductID = Convert.ToInt32(Request.QueryString["productid"]);
                          tblproduct p = db.tblproducts.FirstOrDefault(x => x.pid == ProductID);
                          p.ptitle = txttitle.Text;
                          p.pdescription = txtdescription.Value;
                          p.pprice = Convert.ToDecimal(txtprice.Text);
                          productimage.SaveAs(Server.MapPath("/files/" + productimage.FileName));
                          p.pimage = ProductImage;
                          p.pbrand = txtbrand.Text;
                          p.pstatus = 1;
                          p.pdiscount = Convert.ToInt32(txtdiscount.Text);
                          p.catid = Convert.ToInt32(ddlcat.Text);
                          db.SaveChanges();
                        lblmsg.Text = "Record Updated Successfully";


                    }


                }
            }
            else
            {
                Response.Write("Some Error");
            }

        }
            
    }
}