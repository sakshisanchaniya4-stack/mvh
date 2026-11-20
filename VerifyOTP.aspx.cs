using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace MovieHub_WebForms
{
    public partial class VerifyOTP : Page
    {
        private string _email = "";
        private bool _isAdminMode = false;

        protected void Page_Load(object sender, EventArgs e)
        {
            _email = Request.QueryString["email"];
            _isAdminMode = Request.QueryString["admin"] == "true";

            if (string.IsNullOrEmpty(_email))
            {
                Response.Redirect(_isAdminMode ? "~/ForgotPassword.aspx?admin=true" : "~/ForgotPassword.aspx");
                return;
            }

            if (!IsPostBack)
            {
                litEmail.Text = _email;
                if (lnkResendOtp != null)
                {
                    lnkResendOtp.NavigateUrl = _isAdminMode ? "~/ForgotPassword.aspx?admin=true" : "~/ForgotPassword.aspx";
                }

                string demoOtp = Request.QueryString["demoOtp"];
                if (!string.IsNullOrEmpty(demoOtp))
                {
                    pnlDemoOtp.Visible = true;
                    litDemoOtp.Text = demoOtp;
                    txtOtp.Text = demoOtp;
                }
            }
        }

        protected void btnVerify_Click(object sender, EventArgs e)
        {
            string enteredOtp = txtOtp.Text.Trim();
            if (string.IsNullOrEmpty(enteredOtp) || enteredOtp.Length != 6)
            {
                pnlError.Visible = true;
                litError.Text = "Please enter a valid 6-digit OTP code.";
                return;
            }

            try
            {
                // Find latest valid unexpired OTP record
                string sql = @"SELECT TOP 1 * FROM dbo.PasswordResetOtps 
                               WHERE LOWER(Email) = LOWER(@email) AND IsUsed = 0 AND ExpiryTime > GETUTCDATE()
                               ORDER BY Id DESC";

                DataRow row = DbHelper.ExecuteDataRow(sql, new SqlParameter("@email", _email));

                if (row == null)
                {
                    pnlError.Visible = true;
                    litError.Text = "The OTP has expired or does not exist. Please request a new OTP.";
                    return;
                }

                string storedOtpCode = row["OtpCode"] != DBNull.Value ? row["OtpCode"].ToString() : "";
                string storedOtpHash = row["OtpHash"] != DBNull.Value ? row["OtpHash"].ToString() : "";

                bool isMatch = false;
                if (!string.IsNullOrEmpty(storedOtpCode) && storedOtpCode == enteredOtp)
                {
                    isMatch = true;
                }
                else if (!string.IsNullOrEmpty(storedOtpHash) && DbHelper.VerifyPassword(enteredOtp, storedOtpHash))
                {
                    isMatch = true;
                }

                if (!isMatch)
                {
                    pnlError.Visible = true;
                    litError.Text = "Incorrect OTP code. Please try again.";
                    return;
                }

                // Redirect to ResetPassword
                string resetUrl = string.Format("~/ResetPassword.aspx?email={0}&otp={1}", Server.UrlEncode(_email), Server.UrlEncode(enteredOtp));
                if (_isAdminMode)
                {
                    resetUrl += "&admin=true";
                }
                Response.Redirect(resetUrl);
            }
            catch (Exception ex)
            {
                pnlError.Visible = true;
                litError.Text = "Verification error: " + ex.Message;
            }
        }
    }
}
