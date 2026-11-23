
using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace MovieHub_WebForms
{
    public partial class ResetPassword : Page
    {
        private string _email = "";
        private string _otp = "";
        private bool _isAdminMode = false;

        protected void Page_Load(object sender, EventArgs e)
        {
            _email = Request.QueryString["email"];
            _otp = Request.QueryString["otp"];
            _isAdminMode = Request.QueryString["admin"] == "true";

            if (string.IsNullOrEmpty(_email))
            {
                Response.Redirect(_isAdminMode ? "~/ForgotPassword.aspx?admin=true" : "~/ForgotPassword.aspx");
                return;
            }

            if (!IsPostBack)
            {
                litEmail.Text = _email;
                if (lnkSignIn != null)
                {
                    lnkSignIn.NavigateUrl = _isAdminMode ? "~/Admin/Login.aspx" : "~/Login.aspx";
                    lnkSignIn.Text = _isAdminMode ? "Admin Sign In" : "Sign In";
                }
            }
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            string newPassword = txtNewPassword.Text;
            string confirmPassword = txtConfirmPassword.Text;

            if (string.IsNullOrEmpty(newPassword) || newPassword.Length < 6)
            {
                pnlError.Visible = true;
                litError.Text = "Password must be at least 6 characters long.";
                return;
            }
            

            if (newPassword != confirmPassword)
            {
                pnlError.Visible = true;
                litError.Text = "Passwords do not match.";
                return;
            }

            try
            {
                // 1. Hash new password
                string newHash = DbHelper.HashPassword(newPassword);

                // 2. Update Users table
                string updateSql = "UPDATE dbo.Users SET PasswordHash = @hash, UpdatedAt = GETUTCDATE() WHERE LOWER(Email) = LOWER(@email)";
                DbHelper.ExecuteNonQuery(updateSql,
                    new SqlParameter("@hash", newHash),
                    new SqlParameter("@email", _email));

                // 3. Mark OTP as used
                string markOtpSql = "UPDATE dbo.PasswordResetOtps SET IsUsed = 1 WHERE LOWER(Email) = LOWER(@email)";
                DbHelper.ExecuteNonQuery(markOtpSql, new SqlParameter("@email", _email));

                // Redirect to Login with success parameter
                Response.Redirect(_isAdminMode ? "~/Admin/Login.aspx?reset=success" : "~/Login.aspx?reset=success");
            }
            catch (Exception ex)
            {
                pnlError.Visible = true;
                litError.Text = "Failed to update password: " + ex.Message;
            }
        }
    }
}
