using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Net;
using System.Net.Mail;

namespace GYM_EQUIPMENT_16
{
    public partial class checkout : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnCheckout_Click(object sender, EventArgs e)
        {
            using (gymequipmentEntities db = new gymequipmentEntities())
            {
                tblordermain customerDetail = new tblordermain();
                customerDetail.firstname = txtfname.Text;
                customerDetail.lastname = txtlname.Text;
                customerDetail.email = txtemail.Text;
                customerDetail.phone = txtphone.Text;
                customerDetail.address = txtaddress.Text;
                db.tblordermains.Add(customerDetail);
                db.SaveChanges();
                int custID = customerDetail.ordermainid;
                int tempID = Convert.ToInt32(Session["TempUserID"]);
                var query = db.getcartitems(tempID).ToList();


                tblorderdetail detail = new tblorderdetail();
                int i = 0;
                foreach (var item in query)
                {
                    detail.ordermainid = custID;
                    detail.pid = query[i].pid;
                    detail.pprice = query[i].pprice;
                    detail.pqty = 1;
                    db.tblorderdetails.Add(detail);
                    db.SaveChanges();
                    i++;
                }
                lblmsg.Text = "Order Placed Successfully";

            }
            MailMessage mail = new MailMessage();
            mail.From = new System.Net.Mail.MailAddress("caronavirusuos@gmail.com");
            SmtpClient smtp = new SmtpClient();
            smtp.Port = 587;
            smtp.EnableSsl = true;
            smtp.DeliveryMethod = SmtpDeliveryMethod.Network;
            smtp.UseDefaultCredentials = false;
            smtp.Credentials = new NetworkCredential(mail.From.Address, "elryklmicwharvhz");
            smtp.Host = "smtp.gmail.com";

            //recipient
            mail.To.Add(new MailAddress("mwaqas8764@gmail.com"));

            mail.IsBodyHtml = true;
            string st = "<h1>Hi Please Confirm Your Order from Gym Equipment</h1>";

            mail.Body = st;
            mail.Subject = "Gym Equipment";
            smtp.Send(mail);
        }
        }

    }
