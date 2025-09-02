using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GYM_EQUIPMENT_16
{
    public partial class addadmin : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            //this.UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;

            if (Session["adminid"] != null)
            {
                if (IsPostBack != false) return;
                this.UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;

                using (gymequipmentEntities db = new gymequipmentEntities())
                {
                    if (Request.QueryString["adminid"] != null)
                    {

                        int adminID = Convert.ToInt32(Request.QueryString["adminid"]);
                        tbladmin ad = db.tbladmins.FirstOrDefault(v => v.id == adminID);
                        if (ad != null)
                        {
                            txtfname.Text = ad.firstname;
                            txtlname.Text = ad.lastname;
                            txtphone.Text = ad.phone;
                            txtemail.Text = ad.email;
                            txtpass.Text = decryptpass(ad.password);
                            txtconfpass.Text = decryptpass(ad.password);

                        }
                    }
                }
            }
            
            else
            {
                Response.Redirect("adminlogin.aspx");
            }
        }

        //this function Convert to Encode your Password 
        public static string encryptpass(string password)
        {
            try
            {
                byte[] encData_byte = new byte[password.Length];
                encData_byte = System.Text.Encoding.UTF8.GetBytes(password);
                string encodedData = Convert.ToBase64String(encData_byte);
                return encodedData;
            }
            catch (Exception ex)
            {
                throw new Exception("Error in base64Encode" + ex.Message);
            }
        }



        //this function Convert to Decord your Password

        public string decryptpass(string encodedData)
        {
            System.Text.UTF8Encoding encoder = new System.Text.UTF8Encoding();
            System.Text.Decoder utf8Decode = encoder.GetDecoder();
            byte[] todecode_byte = Convert.FromBase64String(encodedData);
            int charCount = utf8Decode.GetCharCount(todecode_byte, 0, todecode_byte.Length);
            char[] decoded_char = new char[charCount];
            utf8Decode.GetChars(todecode_byte, 0, todecode_byte.Length, decoded_char, 0);
            string result = new String(decoded_char);
            return result;
        }


        protected void cmdadd_Click(object sender, EventArgs e)
        {
            using (gymequipmentEntities db = new gymequipmentEntities())
            {
               //update admin

                if (Request.QueryString["adminid"] != null)
                {
                    int adminID = Convert.ToInt32(Request.QueryString["adminid"]);
                    tbladmin c = db.tbladmins.FirstOrDefault(v => v.id == adminID);
                    c.firstname = txtfname.Text;
                    c.lastname = txtlname.Text;
                    c.phone = txtphone.Text;
                    c.email = txtemail.Text;
                    c.password = encryptpass(txtpass.Text);
                    db.SaveChanges();
                    lblmsg.Text = "Record Updated Successfully";
                }

                //Add New

                else
                {
                    
                    tbladmin c = new tbladmin();
                    c.firstname = txtfname.Text;
                    c.lastname = txtlname.Text;
                    c.phone = txtphone.Text;
                    c.email = txtemail.Text;
                    c.password = encryptpass(txtpass.Text);
                    c.status = 1;
                    db.tbladmins.Add(c);
                    db.SaveChanges();
                    lblmsg.Text = "Record Inserted Successfully";
                }

            }
        }

        protected void cancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("viewadmins.aspx");
        }
    }
}