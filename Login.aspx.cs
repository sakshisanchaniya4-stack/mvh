using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace MovieHub_WebForms
{
    public partial class Login : Page
    {
        private bool _isAdminMode = false;

        protected void Page_Load(object sender, EventArgs e)
        {
            _isAdminMode = Request.QueryString["admin"] == "true";

            if (!IsPostBack)
            {
                if (Session["UserId"] != null && !_isAdminMode && Request.QueryString["switch"] != "true")
                {
                    Response.Redirect("~/Default.aspx", false);
                    Context.ApplicationInstance.CompleteRequest();
                    return;
                }

                if (_isAdminMode)
                {
                    litTitle.Text = "Admin Login";
                    litSubTitle.Text = "Authorised personnel only";
                    txtEmail.Attributes["placeholder"] = "admin@moviehub.com";
                    lnkForgot.NavigateUrl = "ForgotPassword.aspx?admin=true";
                    lnkAdminToggle.Text = "&larr; Back to User Login";
                    lnkAdminToggle.NavigateUrl = "Login.aspx";
                }
                else
                {
                    litTitle.Text = "Welcome Back";
                    litSubTitle.Text = "Login to your account";
                    txtEmail.Attributes["placeholder"] = "you@example.com";
                    lnkForgot.NavigateUrl = "ForgotPassword.aspx";
                    lnkAdminToggle.Text = "Admin Login &rarr;";
                    lnkAdminToggle.NavigateUrl = "Login.aspx?admin=true";
                }

                if (Request.QueryString["reset"] == "success")
                {
                    pnlSuccess.Visible = true;
                    litSuccess.Text = "Password reset successfully! Please sign in with your new password.";
                }
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text;

            if (string.IsNullOrEmpty(email) || string.IsNullOrEmpty(password))
            {
                pnlError.Visible = true;
                litError.Text = "Please enter both email and password.";
                return;
            }

            try
            {
                string sql = "SELECT * FROM dbo.Users WHERE LOWER(Email) = LOWER(@email)";
                DataRow userRow = DbHelper.ExecuteDataRow(sql, new SqlParameter("@email", email));

                if (userRow == null)
                {
                    pnlError.Visible = true;
                    litError.Text = "Invalid email address or password.";
                    return;
                }

                bool isActive = Convert.ToBoolean(userRow["IsActive"]);
                if (!isActive)
                {
                    pnlError.Visible = true;
                    litError.Text = "Your account has been deactivated. Please contact support.";
                    return;
                }

                string role = userRow["Role"].ToString();

                // If in Admin mode, require Admin role
                if (_isAdminMode && !role.Equals("Admin", StringComparison.OrdinalIgnoreCase))
                {
                    pnlError.Visible = true;
                    litError.Text = "Access denied. This account does not have Administrator privileges.";
                    return;
                }

                string storedHash = userRow["PasswordHash"].ToString();
                bool isValid = DbHelper.VerifyPassword(password, storedHash);

                if (!isValid)
                {
                    pnlError.Visible = true;
                    litError.Text = "Invalid email address or password.";
                    return;
                }

                // Successful Authentication: Setup Session
                Session["UserId"] = userRow["UserId"];
                Session["UserName"] = userRow["FullName"].ToString();
                Session["UserEmail"] = userRow["Email"].ToString();
                Session["UserRole"] = role;

                string returnUrl = Request.QueryString["returnUrl"];
                if (!string.IsNullOrEmpty(returnUrl))
                {
                    Response.Redirect(returnUrl, false);
                }
                else if (role.Equals("Admin", StringComparison.OrdinalIgnoreCase))
                {
                    Response.Redirect("~/Admin/Dashboard.aspx", false);
                }
                else
                {
                    Response.Redirect("~/Default.aspx", false);
                }
                Context.ApplicationInstance.CompleteRequest();
                return;
            }
            catch (System.Threading.ThreadAbortException)
            {
                // Normal ASP.NET redirect abort
            }
            catch (Exception ex)
            {
                pnlError.Visible = true;
                litError.Text = "Login error: " + ex.Message;
            }
        }
    }
}
