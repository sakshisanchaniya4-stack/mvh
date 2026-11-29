using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace MovieHub_WebForms
{
    public partial class MovieDetails : Page
    {
        private int _movieId = 0;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!int.TryParse(Request.QueryString["id"], out _movieId))
            {
                Response.Redirect("~/Movies.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadMovieDetails();
                LoadReviews();
                CheckUserReviewAccess();
            }
        }

        private void LoadMovieDetails()
        {
            string sql = "SELECT * FROM dbo.Movies WHERE MovieId = @id";
            DataRow row = DbHelper.ExecuteDataRow(sql, new SqlParameter("@id", _movieId));

            if (row == null)
            {
                Response.Redirect("~/Movies.aspx");
                return;
            }

            string title = row["Title"].ToString();
            litTitle.Text = title;
            Page.Title = title;
            litGenre.Text = row["Genre"].ToString();
            litLanguage.Text = row["Language"].ToString();
            litReleaseDate.Text = row["ReleaseDate"].ToString();
            litDescription.Text = row["Description"].ToString();
            litRating.Text = Convert.ToDecimal(row["Rating"]).ToString("F1");
            litDirector.Text = row["Director"] != DBNull.Value ? row["Director"].ToString() : "N/A";
            litCast.Text = row["Cast"] != DBNull.Value ? row["Cast"].ToString() : "N/A";

            string imgUrl = row["ImageUrl"].ToString();
            imgPoster.ImageUrl = imgUrl;

            string bannerUrl = row["BannerUrl"] != DBNull.Value && !string.IsNullOrWhiteSpace(row["BannerUrl"].ToString())
                ? row["BannerUrl"].ToString()
                : imgUrl;
            pnlBackdrop.Attributes["style"] = 
                "background-image: linear-gradient(180deg, rgba(9, 9, 11, 0.76) 0%, rgba(9, 9, 11, 0.92) 65%, #09090b 100%), " +
                "radial-gradient(circle at 25% 40%, rgba(0, 0, 0, 0.35) 0%, rgba(9, 9, 11, 0.88) 100%), " +
                "url('" + bannerUrl + "'); " +
                "background-size: cover; background-position: center 25%; background-repeat: no-repeat;";

            string movieType = row["MovieType"].ToString();
            decimal price = Convert.ToDecimal(row["Price"]);
            lblMovieType.InnerText = movieType;

            if (movieType == "FREE")
            {
                lblMovieType.Attributes["class"] = "details-type-tag free";
                btnWatch.Visible = true;
                btnBuy.Visible = false;
                btnWatch.NavigateUrl = "~/WatchMovie.aspx?id=" + _movieId;
            }
            else if (movieType == "COMING SOON")
            {
                lblMovieType.Attributes["class"] = "details-type-tag coming";
                btnWatch.Visible = false;
                btnBuy.Visible = false;
            }
            else // PAID
            {
                lblMovieType.Attributes["class"] = "details-type-tag paid";
                litBuyPrice.Text = "Buy Now &#8211; &#8377;" + price.ToString("F0");
                btnBuy.NavigateUrl = "~/Checkout.aspx?id=" + _movieId;

                // Check if user already owns this movie
                bool isPurchased = false;
                if (Session["UserId"] != null)
                {
                    int userId = Convert.ToInt32(Session["UserId"]);
                    string checkSql = "SELECT COUNT(*) FROM dbo.UserMovies WHERE UserId = @uid AND MovieId = @mid AND AccessType = 'Purchased'";
                    int count = Convert.ToInt32(DbHelper.ExecuteScalar(checkSql, 
                        new SqlParameter("@uid", userId), 
                        new SqlParameter("@mid", _movieId)));
                    isPurchased = count > 0;
                }

                if (isPurchased)
                {
                    // Paid movie is ALREADY purchased by the logged-in user -> Allow watching
                    btnWatch.Visible = true;
                    btnWatch.NavigateUrl = "~/WatchMovie.aspx?id=" + _movieId;
                    btnBuy.Visible = false;
                }
                else
                {
                    // Paid movie is NOT purchased -> Hide "Watch Movie", show only "Buy Now"
                    btnBuy.Visible = true;
                    btnWatch.Visible = false;
                }
            }

            // Trailer URL
            string trailerUrl = row["TrailerUrl"] != DBNull.Value ? row["TrailerUrl"].ToString() : "";
            if (!string.IsNullOrEmpty(trailerUrl))
            {
                btnTrailer.Visible = true;
                btnTrailer.Attributes["onclick"] = "openTrailer('" + trailerUrl + "'); return false;";
                btnTrailer.NavigateUrl = trailerUrl;
            }
            else
            {
                btnTrailer.Visible = false;
            }
        }

        private void LoadReviews()
        {
            string sql = "SELECT * FROM dbo.Reviews WHERE MovieId = @mid AND IsApproved = 1 ORDER BY ReviewId DESC";
            DataTable dt = DbHelper.ExecuteDataTable(sql, new SqlParameter("@mid", _movieId));

            litReviewCount.Text = dt.Rows.Count.ToString();
            pnlNoReviews.Visible = dt.Rows.Count == 0;
            rptReviews.Visible = dt.Rows.Count > 0;

            rptReviews.DataSource = dt;
            rptReviews.DataBind();
        }

        private void CheckUserReviewAccess()
        {
            if (Session["UserId"] == null)
            {
                pnlReviewForm.Visible = false;
                pnlLoginToReview.Visible = true;
            }
            else
            {
                pnlReviewForm.Visible = true;
                pnlLoginToReview.Visible = false;
            }
        }

        protected void btnSubmitReview_Click(object sender, EventArgs e)
        {
            if (Session["UserId"] == null)
            {
                Response.Redirect("~/Login.aspx?returnUrl=" + Server.UrlEncode(Request.RawUrl));
                return;
            }

            string reviewText = txtReviewText.Text.Trim();
            if (string.IsNullOrEmpty(reviewText))
            {
                return;
            }

            int userId = Convert.ToInt32(Session["UserId"]);
            string userName = Session["UserName"] != null ? Session["UserName"].ToString() : "Anonymous";
            decimal rating = Convert.ToDecimal(ddlRating.SelectedValue);
            string dateStr = DateTime.Now.ToString("dd MMM yyyy");

            string insertSql = @"INSERT INTO dbo.Reviews (MovieId, UserId, UserName, Rating, ReviewText, ReviewDate, IsApproved, CreatedAt)
                                 VALUES (@mid, @uid, @uname, @rating, @text, @rdate, 1, GETUTCDATE())";

            DbHelper.ExecuteNonQuery(insertSql,
                new SqlParameter("@mid", _movieId),
                new SqlParameter("@uid", userId),
                new SqlParameter("@uname", userName),
                new SqlParameter("@rating", rating),
                new SqlParameter("@text", reviewText),
                new SqlParameter("@rdate", dateStr));

            // Dynamically recalculate movie rating in dbo.Movies
            try
            {
                string updateMovieRatingSql = @"
                    UPDATE dbo.Movies 
                    SET Rating = (SELECT ISNULL(ROUND(AVG(CAST(Rating AS DECIMAL(3,1))), 1), 4.5) 
                                  FROM dbo.Reviews 
                                  WHERE MovieId = @mid AND IsApproved = 1)
                    WHERE MovieId = @mid";
                DbHelper.ExecuteNonQuery(updateMovieRatingSql, new SqlParameter("@mid", _movieId));
            }
            catch { }

            txtReviewText.Text = "";
            pnlReviewAlert.Visible = true;
            litReviewMsg.Text = "Thank you! Your review has been published.";

            LoadReviews();
        }
    }
}
