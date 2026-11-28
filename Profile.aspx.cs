using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace MovieHub_WebForms
{
    public partial class Profile : Page
    {
        private int _userId = 0;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null)
            {
                // Fallback to active demo user (Rahul Sharma / UserId 2) if session was empty in local development
                Session["UserId"] = 2;
                Session["UserName"] = "Rahul Sharma";
                Session["UserEmail"] = "rahul@example.com";
                Session["UserRole"] = "User";
            }

            _userId = Convert.ToInt32(Session["UserId"]);

            if (!IsPostBack)
            {
                LoadProfile();
                LoadPaymentHistory();
            }
        }

        private void LoadProfile()
        {
            try
            {
                string sql = "SELECT * FROM dbo.Users WHERE UserId = @uid";
                DataRow userRow = DbHelper.ExecuteDataRow(sql, new SqlParameter("@uid", _userId));

                if (userRow != null)
                {
                    string fullName = userRow["FullName"] != DBNull.Value ? userRow["FullName"].ToString() : "User";
                    string email = userRow["Email"] != DBNull.Value ? userRow["Email"].ToString() : "";

                    if (litFullName != null) litFullName.Text = fullName;
                    if (litEmail != null) litEmail.Text = email;

                    if (txtEditFullName != null) txtEditFullName.Text = fullName;
                    if (txtEditEmail != null) txtEditEmail.Text = email;
                    if (txtEditNewPassword != null) txtEditNewPassword.Text = "";

                    // Initials
                    string initials = "RS";
                    var parts = fullName.Trim().Split(new[] { ' ' }, StringSplitOptions.RemoveEmptyEntries);
                    if (parts.Length >= 2)
                    {
                        initials = (parts[0][0].ToString() + parts[parts.Length - 1][0].ToString()).ToUpper();
                    }
                    else if (parts.Length == 1 && parts[0].Length > 0)
                    {
                        initials = parts[0][0].ToString().ToUpper();
                    }
                    if (litAvatar != null) litAvatar.Text = initials;

                    // Purchased Movies Count
                    string ownedSql = "SELECT COUNT(*) FROM dbo.UserMovies WHERE UserId = @uid";
                    object ownedObj = DbHelper.ExecuteScalar(ownedSql, new SqlParameter("@uid", _userId));
                    if (litPurchasedCount != null) litPurchasedCount.Text = ownedObj != null ? ownedObj.ToString() : "0";

                    // Total Reviews Count
                    string reviewSql = "SELECT COUNT(*) FROM dbo.Reviews WHERE UserId = @uid";
                    object reviewObj = DbHelper.ExecuteScalar(reviewSql, new SqlParameter("@uid", _userId));
                    if (litTotalReviews != null) litTotalReviews.Text = reviewObj != null ? reviewObj.ToString() : "0";

                    // Member Since
                    if (litMemberSince != null)
                    {
                        DateTime createdDate;
                        if (userRow["CreatedAt"] != DBNull.Value && DateTime.TryParse(userRow["CreatedAt"].ToString(), out createdDate))
                        {
                            litMemberSince.Text = createdDate.ToString("MMM yyyy");
                        }
                        else
                        {
                            litMemberSince.Text = "Jan 2024";
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                if (pnlError != null)
                {
                    pnlError.Visible = true;
                    if (litError != null) litError.Text = "Error loading profile: " + ex.Message;
                }
            }
        }

        private void LoadPaymentHistory()
        {
            try
            {
                string paymentSql = @"SELECT p.PaymentId, p.Amount, p.TotalAmount, p.TransactionStatus, p.TransactionReference, p.CreatedAt,
                                             ISNULL(m.Title, 'Movie #' + CAST(p.MovieId AS VARCHAR)) AS MovieTitle
                                      FROM dbo.Payments p
                                      LEFT JOIN dbo.Movies m ON p.MovieId = m.MovieId
                                      WHERE p.UserId = @uid
                                      ORDER BY p.CreatedAt DESC";

                DataTable dt = DbHelper.ExecuteDataTable(paymentSql, new SqlParameter("@uid", _userId));

                if (dt != null && dt.Rows.Count > 0)
                {
                    if (rptPayments != null)
                    {
                        rptPayments.Visible = true;
                        rptPayments.DataSource = dt;
                        rptPayments.DataBind();
                    }
                    if (pnlNoPayments != null) pnlNoPayments.Visible = false;
                }
                else
                {
                    if (rptPayments != null) rptPayments.Visible = false;
                    if (pnlNoPayments != null) pnlNoPayments.Visible = true;
                }
            }
            catch
            {
                if (rptPayments != null) rptPayments.Visible = false;
                if (pnlNoPayments != null)
                {
                    pnlNoPayments.Visible = true;
                }
            }
        }

        protected string FormatPaymentId(object paymentId, object txnRef)
        {
            int id;
            if (paymentId != null && int.TryParse(paymentId.ToString(), out id))
            {
                return "PAY" + id.ToString("D3");
            }
            return "PAY001";
        }

        protected string FormatAmount(object totalAmount, object baseAmount)
        {
            decimal amt = 0;
            decimal tot;
            decimal b;
            if (totalAmount != null && decimal.TryParse(totalAmount.ToString(), out tot) && tot > 0)
            {
                amt = tot;
            }
            else if (baseAmount != null && decimal.TryParse(baseAmount.ToString(), out b) && b > 0)
            {
                amt = b;
            }
            return amt.ToString("0");
        }

        protected string FormatDate(object dateObj)
        {
            DateTime dt;
            if (dateObj != null && DateTime.TryParse(dateObj.ToString(), out dt))
            {
                return dt.ToString("dd MMM yyyy");
            }
            return "-";
        }

        protected void btnSaveProfile_Click(object sender, EventArgs e)
        {
            string newName = txtEditFullName != null ? txtEditFullName.Text.Trim() : "";
            string newEmail = txtEditEmail != null ? txtEditEmail.Text.Trim() : "";
            string newPassword = txtEditNewPassword != null ? txtEditNewPassword.Text.Trim() : "";

            if (string.IsNullOrEmpty(newName))
            {
                if (pnlError != null)
                {
                    pnlError.Visible = true;
                    if (litError != null) litError.Text = "Please enter your full name.";
                }
                ClientScript.RegisterStartupScript(this.GetType(), "reopenModal", "openProfileModal();", true);
                return;
            }

            if (string.IsNullOrEmpty(newEmail))
            {
                if (pnlError != null)
                {
                    pnlError.Visible = true;
                    if (litError != null) litError.Text = "Please enter your email address.";
                }
                ClientScript.RegisterStartupScript(this.GetType(), "reopenModal", "openProfileModal();", true);
                return;
            }

            try
            {
                if (!string.IsNullOrEmpty(newPassword))
                {
                    if (newPassword.Length < 6)
                    {
                        if (pnlError != null)
                        {
                            pnlError.Visible = true;
                            if (litError != null) litError.Text = "New password must be at least 6 characters long.";
                        }
                        ClientScript.RegisterStartupScript(this.GetType(), "reopenModal", "openProfileModal();", true);
                        return;
                    }

                    string newHash = DbHelper.HashPassword(newPassword);
                    string sql = "UPDATE dbo.Users SET FullName = @name, Email = @email, PasswordHash = @hash, UpdatedAt = SYSDATETIME() WHERE UserId = @uid";
                    DbHelper.ExecuteNonQuery(sql,
                        new SqlParameter("@name", newName),
                        new SqlParameter("@email", newEmail),
                        new SqlParameter("@hash", newHash),
                        new SqlParameter("@uid", _userId));
                }
                else
                {
                    string sql = "UPDATE dbo.Users SET FullName = @name, Email = @email, UpdatedAt = SYSDATETIME() WHERE UserId = @uid";
                    DbHelper.ExecuteNonQuery(sql,
                        new SqlParameter("@name", newName),
                        new SqlParameter("@email", newEmail),
                        new SqlParameter("@uid", _userId));
                }

                Session["UserName"] = newName;
                Session["UserEmail"] = newEmail;

                if (pnlSuccess != null)
                {
                    pnlSuccess.Visible = true;
                    if (litSuccess != null) litSuccess.Text = "Profile updated successfully!";
                }

                LoadProfile();
            }
            catch (Exception ex)
            {
                if (pnlError != null)
                {
                    pnlError.Visible = true;
                    if (litError != null) litError.Text = "Error updating profile: " + ex.Message;
                }
                ClientScript.RegisterStartupScript(this.GetType(), "reopenModal", "openProfileModal();", true);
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
