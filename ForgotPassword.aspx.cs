using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace MovieHub_WebForms
{
    public partial class ForgotPassword : Page
    {
        private bool _isAdminMode = false;

        protected void Page_Load(object sender, EventArgs e)
        {
            _isAdminMode = Request.QueryString["admin"] == "true";

            if (!IsPostBack)
            {
                if (_isAdminMode)
                {
                    litHeading.Text = "Reset Admin Password";
                    litSubHeading.Text = "Enter your registered administrator email to receive an OTP";
                    txtEmail.Attributes["placeholder"] = "e.g. admin@moviehub.com";
                    lnkBackLogin.NavigateUrl = "~/Admin/Login.aspx";
                    lnkBackLogin.Text = "Back to Admin Login";
                }
                else
                {
                    lnkBackLogin.NavigateUrl = "~/Login.aspx";
                    lnkBackLogin.Text = "Sign In here";
                }
            }
        }

        protected void btnSendOtp_Click(object sender, EventArgs e)
        {
            string email = txtEmail.Text.Trim();
            if (string.IsNullOrEmpty(email))
            {
                pnlError.Visible = true;
                litError.Text = "Please enter your registered email address.";
                return;
            }

            try
            {
                // Verify user exists (and has Admin role if admin mode)
                string checkSql = _isAdminMode
                    ? "SELECT COUNT(*) FROM dbo.Users WHERE LOWER(Email) = LOWER(@email) AND LOWER(Role) = 'admin'"
                    : "SELECT COUNT(*) FROM dbo.Users WHERE LOWER(Email) = LOWER(@email)";

                int count = Convert.ToInt32(DbHelper.ExecuteScalar(checkSql, new SqlParameter("@email", email)));

                if (count == 0)
                {
                    pnlError.Visible = true;
                    litError.Text = _isAdminMode
                        ? "No administrator account was found with this email address."
                        : "No user account was found with this email address.";
                    return;
                }

                // Generate 6-digit numeric OTP
                string otp = new Random().Next(100000, 999999).ToString();
                DateTime expiry = DateTime.UtcNow.AddMinutes(15);

                // Insert into PasswordResetOtps
                string insertSql = @"INSERT INTO dbo.PasswordResetOtps (Email, OtpCode, OtpHash, ExpiryTime, IsUsed, CreatedAt)
                                     VALUES (@email, @code, @hash, @expiry, 0, GETUTCDATE())";

                DbHelper.ExecuteNonQuery(insertSql,
                    new SqlParameter("@email", email),
                    new SqlParameter("@code", otp),
                    new SqlParameter("@hash", DbHelper.HashPassword(otp)),
                    new SqlParameter("@expiry", expiry));

                // Redirect to OTP verification page
                string targetUrl = "~/VerifyOTP.aspx?email=" + Server.UrlEncode(email) + "&demoOtp=" + otp;
                if (_isAdminMode)
                {
                    targetUrl += "&admin=true";
                }
                Response.Redirect(targetUrl);
            }
            catch (Exception ex)
            {
                pnlError.Visible = true;
                litError.Text = "Error: " + ex.Message;
            }
        }
    }
}
