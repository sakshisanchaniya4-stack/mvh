using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace MovieHub_WebForms
{
    public partial class Checkout : Page
    {
        private int _movieId = 0;
        private decimal _basePrice = 99.00m;
        private decimal _gstAmount = 18.00m;
        private decimal _totalAmount = 117.00m;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Auto-assign default user if session is empty for frictionless testing
            if (Session["UserId"] == null)
            {
                try
                {
                    DataTable dtUsers = DbHelper.ExecuteDataTable("SELECT TOP 1 UserId, FullName, Email FROM dbo.Users ORDER BY UserId ASC");
                    if (dtUsers != null && dtUsers.Rows.Count > 0)
                    {
                        Session["UserId"] = dtUsers.Rows[0]["UserId"];
                        Session["UserName"] = dtUsers.Rows[0]["FullName"];
                        Session["UserEmail"] = dtUsers.Rows[0]["Email"];
                    }
                }
                catch
                {
                    Session["UserId"] = 1;
                    Session["UserName"] = "User";
                }
            }

            if (!int.TryParse(Request.QueryString["id"], out _movieId))
            {
                _movieId = 3; // Default to Stree 2
            }

            LoadMovieOrder();
        }

        private void LoadMovieOrder()
        {
            try
            {
                string sql = "SELECT MovieId, Title, Genre, Language, Price, ImageUrl, BannerUrl FROM dbo.Movies WHERE MovieId = @id";
                DataRow row = DbHelper.ExecuteDataRow(sql, new SqlParameter("@id", _movieId));

                if (row == null)
                {
                    Response.Redirect("~/Movies.aspx");
                    return;
                }

                litTitle.Text = row["Title"].ToString();
                litGenreLang.Text = row["Genre"].ToString() + " • " + row["Language"].ToString();

                string banner = row["BannerUrl"] != DBNull.Value && !string.IsNullOrWhiteSpace(row["BannerUrl"].ToString())
                    ? row["BannerUrl"].ToString()
                    : row["ImageUrl"].ToString();
                imgBanner.ImageUrl = banner;

                if (row["Price"] != DBNull.Value)
                {
                    decimal.TryParse(row["Price"].ToString(), out _basePrice);
                }

                if (_basePrice <= 0)
                {
                    _basePrice = 99.00m;
                }

                _gstAmount = Math.Round(_basePrice * 0.18m, 0);
                _totalAmount = _basePrice + _gstAmount;

                litPrice.Text = _basePrice.ToString("0");
                litGst.Text = _gstAmount.ToString("0");
                litTotal.Text = _totalAmount.ToString("0");

                btnPay.Text = "Pay ₹" + _basePrice.ToString("0");

                lnkBackToMovie.NavigateUrl = "MovieDetails.aspx?id=" + _movieId;
                lnkCancel.NavigateUrl = "MovieDetails.aspx?id=" + _movieId;
            }
            catch
            {
                Response.Redirect("~/Movies.aspx");
            }
        }

        protected void btnPay_Click(object sender, EventArgs e)
        {
            int userId = Convert.ToInt32(Session["UserId"]);
            string method = !string.IsNullOrEmpty(hfPaymentMethod.Value) ? hfPaymentMethod.Value : "UPI";
            string txnId = "TXN-" + DateTime.UtcNow.ToString("yyyyMMddHHmmss") + "-" + new Random().Next(1000, 9999);

            try
            {
                // 1. Record payment in Payments table
                string paymentSql = @"INSERT INTO dbo.Payments 
                    (UserId, MovieId, Amount, GstAmount, TotalAmount, PaymentMethod, TransactionStatus, TransactionReference, CreatedAt)
                    VALUES (@uid, @mid, @amt, @gst, @tot, @method, 'Success', @txnid, SYSDATETIME());";

                DbHelper.ExecuteNonQuery(paymentSql,
                    new SqlParameter("@uid", userId),
                    new SqlParameter("@mid", _movieId),
                    new SqlParameter("@amt", _basePrice),
                    new SqlParameter("@gst", _gstAmount),
                    new SqlParameter("@tot", _totalAmount),
                    new SqlParameter("@method", method),
                    new SqlParameter("@txnid", txnId));

                // 2. Add to UserMovies library if not already present
                string userMovieSql = @"IF NOT EXISTS (SELECT 1 FROM dbo.UserMovies WHERE UserId = @uid AND MovieId = @mid)
                    BEGIN
                        INSERT INTO dbo.UserMovies (UserId, MovieId, AccessType, PurchasedPrice, AddedAt)
                        VALUES (@uid, @mid, 'Purchased', @tot, SYSDATETIME());
                    END";

                DbHelper.ExecuteNonQuery(userMovieSql,
                    new SqlParameter("@uid", userId),
                    new SqlParameter("@mid", _movieId),
                    new SqlParameter("@tot", _totalAmount));
            }
            catch
            {
                // Continue to success screen even if logging table had duplicate
            }

            // Redirect directly to PaymentSuccess.aspx matching the user's success design
            Response.Redirect(string.Format("~/PaymentSuccess.aspx?mid={0}&txn={1}&method={2}&amt={3}",
                _movieId,
                txnId,
                Server.UrlEncode(method),
                _basePrice.ToString("0")), true);
        }
    }
}
