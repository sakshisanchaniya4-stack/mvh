using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace MovieHub_WebForms
{
    public partial class Register : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Do not forcefully kick the user out if they explicitly visit Register.aspx;
            // allowing them to register a new account smoothly.
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            string name = txtName.Text != null ? txtName.Text.Trim() : "";
            string email = txtEmail.Text != null ? txtEmail.Text.Trim() : "";
            string password = txtPassword.Text != null ? txtPassword.Text : "";
            string confirmPwd = txtConfirmPassword.Text != null ? txtConfirmPassword.Text : "";

            if (string.IsNullOrEmpty(name) || string.IsNullOrEmpty(email) || string.IsNullOrEmpty(password))
            {
                pnlError.Visible = true;
                litError.Text = "Please fill in all required fields.";
                return;
            }

            if (password.Length < 6)
            {
                pnlError.Visible = true;
                litError.Text = "Password must be at least 6 characters long.";
                return;
            }

            if (password != confirmPwd)
            {
                pnlError.Visible = true;
                litError.Text = "Passwords do not match.";
                return;
            }

            try
            {
                // Check if email already exists
                string checkSql = "SELECT COUNT(*) FROM dbo.Users WHERE LOWER(Email) = LOWER(@email)";
                int existingCount = Convert.ToInt32(DbHelper.ExecuteScalar(checkSql, new SqlParameter("@email", email)));

                if (existingCount > 0)
                {
                    pnlError.Visible = true;
                    litError.Text = "An account with this email already exists. <a href='Login.aspx' style='color:#ffffff;text-decoration:underline;margin-left:6px;font-weight:700;'>Sign In &rarr;</a>";
                    return;
                }

                string hash = DbHelper.HashPassword(password);

                string insertSql = @"INSERT INTO dbo.Users (FullName, Email, PasswordHash, Role, IsActive, CreatedAt)
                                     VALUES (@name, @email, @hash, 'User', 1, GETUTCDATE());
                                     SELECT SCOPE_IDENTITY();";

                object newId = DbHelper.ExecuteScalar(insertSql,
                    new SqlParameter("@name", name),
                    new SqlParameter("@email", email),
                    new SqlParameter("@hash", hash));

                int userId = Convert.ToInt32(newId);

                // Auto login new user
                Session["UserId"] = userId;
                Session["UserName"] = name;
                Session["UserEmail"] = email;
                Session["UserRole"] = "User";

                Response.Redirect("~/Default.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
                return;
            }
            catch (System.Threading.ThreadAbortException)
            {
                // Normal ASP.NET response redirect
            }
            catch (Exception ex)
            {
                pnlError.Visible = true;
                litError.Text = "Registration error: " + ex.Message;
            }
        }
    }
}
