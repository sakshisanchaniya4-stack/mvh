using System;
using System.Data;
using System.Web.UI;

namespace MovieHub_WebForms.Admin
{
    public partial class Dashboard : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadStats();
                LoadRecentUsers();
                LoadRecentPayments();
            }
        }

        private void LoadStats()
        {
            try
            {
                // Total Movies
                object movieCount = DbHelper.ExecuteScalar("SELECT COUNT(*) FROM dbo.Movies");
                litTotalMovies.Text = movieCount != null ? movieCount.ToString() : "0";

                // Total Users
                object userCount = DbHelper.ExecuteScalar("SELECT COUNT(*) FROM dbo.Users");
                litTotalUsers.Text = userCount != null ? userCount.ToString() : "0";

                // Total Revenue
                object revObj = DbHelper.ExecuteScalar("SELECT ISNULL(SUM(TotalAmount), 0) FROM dbo.Payments");
                decimal rev = revObj != null ? Convert.ToDecimal(revObj) : 0.00m;
                litTotalRevenue.Text = rev.ToString("N2");

                // Total Reviews
                object revCount = DbHelper.ExecuteScalar("SELECT COUNT(*) FROM dbo.Reviews");
                litTotalReviews.Text = revCount != null ? revCount.ToString() : "0";
            }
            catch { }
        }

        private void LoadRecentUsers()
        {
            try
            {
                string sql = @"SELECT TOP 5 UserId, FullName, Email, IsActive, CreatedAt
                               FROM dbo.Users
                               WHERE Role = 'User'
                               ORDER BY CreatedAt ASC";

                DataTable dt = DbHelper.ExecuteDataTable(sql);
                if (rptRecentUsers != null)
                {
                    rptRecentUsers.DataSource = dt;
                    rptRecentUsers.DataBind();
                }
            }
            catch { }
        }

        private void LoadRecentPayments()
        {
            try
            {
                string sql = @"SELECT TOP 6 p.PaymentId, 
                                      ISNULL(p.TransactionReference, 'TXN-' + CAST(p.PaymentId AS VARCHAR)) AS TransactionId,
                                      p.TotalAmount, p.PaymentMethod,
                                      ISNULL(p.TransactionStatus, 'Success') AS PaymentStatus,
                                      p.CreatedAt AS PaymentDate,
                                      ISNULL(u.Email, 'user@example.com') AS Email, 
                                      ISNULL(m.Title, 'Movie #' + CAST(p.MovieId AS VARCHAR)) AS Title
                               FROM dbo.Payments p
                               LEFT JOIN dbo.Users u ON p.UserId = u.UserId
                               LEFT JOIN dbo.Movies m ON p.MovieId = m.MovieId
                               ORDER BY p.CreatedAt DESC";

                DataTable dt = DbHelper.ExecuteDataTable(sql);
                if (rptRecentPayments != null)
                {
                    rptRecentPayments.DataSource = dt;
                    rptRecentPayments.DataBind();
                }
            }
            catch { }
        }

        protected string GetUserInitials(object nameObj)
        {
            if (nameObj == null) return "U";
            string name = nameObj.ToString().Trim();
            var parts = name.Split(new[] { ' ' }, StringSplitOptions.RemoveEmptyEntries);
            if (parts.Length >= 2)
                return (parts[0][0].ToString() + parts[parts.Length - 1][0].ToString()).ToUpper();
            if (parts.Length == 1 && parts[0].Length > 0)
                return parts[0][0].ToString().ToUpper();
            return "U";
        }

        protected string FormatJoinedDate(object dateObj)
        {
            DateTime dt;
            if (dateObj != null && DateTime.TryParse(dateObj.ToString(), out dt))
            {
                return dt.ToString("dd MMM yyyy");
            }
            return "-";
        }
    }
}
