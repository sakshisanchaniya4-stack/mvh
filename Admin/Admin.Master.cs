using System;
using System.Web.UI;

namespace MovieHub_WebForms.Admin
{
    public partial class AdminMaster : MasterPage
    {
        protected void Page_Init(object sender, EventArgs e)
        {
            // Security check: Must be authenticated and have role 'Admin'
            if (Session["UserId"] == null)
            {
                Response.Redirect("~/Admin/Login.aspx?returnUrl=" + Server.UrlEncode(Request.RawUrl));
                return;
            }

            string role = Session["UserRole"] != null ? Session["UserRole"].ToString() : "";
            if (!role.Equals("Admin", StringComparison.OrdinalIgnoreCase))
            {
                Response.Redirect("~/Admin/Login.aspx");
                return;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string adminName = Session["UserName"] != null ? Session["UserName"].ToString() : "Admin";
                litAdminName.Text = adminName;
                litAdminAvatar.Text = adminName.Length > 0 ? adminName[0].ToString().ToUpper() : "A";
            }
        }
    }
}
