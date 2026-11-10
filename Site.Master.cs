using System;
using System.Web.UI;

namespace MovieHub_WebForms
{
    public partial class SiteMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CheckUserAuthentication();
            }
        }

        private void CheckUserAuthentication()
        {
            if (Session["UserId"] != null)
            {
                pnlUser.Visible = true;
                pnlGuest.Visible = false;

                string userName = Session["UserName"] != null ? Session["UserName"].ToString() : "User";
                string initials = "RS";

                var parts = userName.Trim().Split(new[] { ' ' }, StringSplitOptions.RemoveEmptyEntries);
                if (parts.Length >= 2)
                {
                    initials = (parts[0][0].ToString() + parts[parts.Length - 1][0].ToString()).ToUpper();
                }
                else if (parts.Length == 1 && parts[0].Length > 0)
                {
                    initials = parts[0][0].ToString().ToUpper();
                }
                litAvatar.Text = initials;
            }
            else
            {
                pnlUser.Visible = false;
                pnlGuest.Visible = true;
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/Login.aspx");
        }
    }
}
