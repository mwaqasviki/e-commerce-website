using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GYM_EQUIPMENT_16
{
    public partial class adminlogin : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            this.UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;
        }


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


        protected void cmdlogin_Click(object sender, EventArgs e)
        {
            using (gymequipmentEntities db = new gymequipmentEntities())
            {
                var query = db.doadminlogin(txtemail.Text, encryptpass(txtpass.Text)).ToList();
                if (query.Count > 0)
                {
                    Session["adminid"] = query[0].id;
                    Response.Redirect("admin.aspx");

                }
                else
                {
                    lblerror.Text = "Invalid Credentials";
                    //Response.Write("Invalid Credentials!");
                }
            }
        }
    }
}