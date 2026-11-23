using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace MovieHub_WebForms.Admin
{
    public partial class Login : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // If already logged in as Admin, redirect to Dashboard
                if (Session["UserId"] != null && Session["UserRole"] != null &&
                    Session["UserRole"].ToString().Equals("Admin", StringComparison.OrdinalIgnoreCase))
                {
                    Response.Redirect("Dashboard.aspx");
                    return;
                }

                if (Request.QueryString["reset"] == "success" && pnlSuccess != null && litSuccess != null)
                {
                    pnlSuccess.Visible = true;
                    litSuccess.Text = "Admin password reset successfully! Please sign in with your new password.";
                }
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string email = txtEmail != null ? txtEmail.Text.Trim() : "";
            string password = txtPassword != null ? txtPassword.Text.Trim() : "";

            if (string.IsNullOrEmpty(email) || string.IsNullOrEmpty(password))
            {
                ShowError("Please enter both email and password.");
                return;
            }

            try
            {
                string sql = "SELECT * FROM dbo.Users WHERE Email = @email";
                DataRow userRow = DbHelper.ExecuteDataRow(sql, new SqlParameter("@email", email));

                if (userRow == null)
                {
                    ShowError("Invalid credentials or unauthorized account.");
                    return;
                }

                string role = userRow["Role"] != DBNull.Value ? userRow["Role"].ToString() : "";
                if (!role.Equals("Admin", StringComparison.OrdinalIgnoreCase))
                {
                    ShowError("Access denied. Authorized administrator accounts only.");
                    return;
                }

                bool isActive = userRow["IsActive"] != DBNull.Value && Convert.ToBoolean(userRow["IsActive"]);
                if (!isActive)
                {
                    ShowError("This administrator account has been deactivated.");
                    return;
                }

                string storedHash = userRow["PasswordHash"] != DBNull.Value ? userRow["PasswordHash"].ToString() : "";
                bool passwordValid = DbHelper.VerifyPassword(password, storedHash);

                // Allow fallback seed password only if no password hash is stored
                if (!passwordValid && string.IsNullOrEmpty(storedHash) && password == "admin123")
                {
                    passwordValid = true;
                }

                if (!passwordValid)
                {
                    ShowError("Invalid password.");
                    return;
                }

                // Authentication successful!
                int userId = Convert.ToInt32(userRow["UserId"]);
                string fullName = userRow["FullName"] != DBNull.Value ? userRow["FullName"].ToString() : "Admin User";

                Session["UserId"] = userId;
                Session["UserName"] = fullName;
                Session["UserEmail"] = email;
                Session["UserRole"] = "Admin";

                Response.Redirect("Dashboard.aspx");
            }
            catch (Exception ex)
            {
                ShowError("Login error: " + ex.Message);
            }
        }

        private void ShowError(string msg)
        {
            if (pnlError != null)
            {
                pnlError.Visible = true;
                if (litError != null) litError.Text = msg;
            }
        }
    }
}
