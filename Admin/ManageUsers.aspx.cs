using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MovieHub_WebForms.Admin
{
    public partial class ManageUsers : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindUsers();
            }
        }

        private void BindUsers()
        {
            string sql = "SELECT * FROM dbo.Users ORDER BY UserId DESC";
            DataTable dt = DbHelper.ExecuteDataTable(sql);
            litCount.Text = dt.Rows.Count.ToString();
            rptUsers.DataSource = dt;
            rptUsers.DataBind();
        }

        protected void rptUsers_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int targetUserId = Convert.ToInt32(e.CommandArgument);
            int currentAdminId = Convert.ToInt32(Session["UserId"]);

            if (e.CommandName == "ToggleStatus")
            {
                if (targetUserId == currentAdminId)
                {
                    pnlAlert.Visible = true;
                    divAlert.Attributes["class"] = "auth-alert-error";
                    litAlert.Text = "You cannot deactivate your own admin account!";
                    return;
                }

                string toggleSql = "UPDATE dbo.Users SET IsActive = ~IsActive, UpdatedAt = GETUTCDATE() WHERE UserId = @id";
                DbHelper.ExecuteNonQuery(toggleSql, new SqlParameter("@id", targetUserId));

                pnlAlert.Visible = true;
                divAlert.Attributes["class"] = "auth-alert-success";
                litAlert.Text = "User status updated.";
                BindUsers();
            }
            else if (e.CommandName == "ToggleRole")
            {
                if (targetUserId == currentAdminId)
                {
                    pnlAlert.Visible = true;
                    divAlert.Attributes["class"] = "auth-alert-error";
                    litAlert.Text = "You cannot change your own admin role!";
                    return;
                }

                string roleSql = "UPDATE dbo.Users SET Role = CASE WHEN Role = 'Admin' THEN 'User' ELSE 'Admin' END, UpdatedAt = GETUTCDATE() WHERE UserId = @id";
                DbHelper.ExecuteNonQuery(roleSql, new SqlParameter("@id", targetUserId));

                pnlAlert.Visible = true;
                divAlert.Attributes["class"] = "auth-alert-success";
                litAlert.Text = "User role modified.";
                BindUsers();
            }
        }
    }
}
