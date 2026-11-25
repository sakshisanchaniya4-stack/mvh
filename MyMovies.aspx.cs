using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MovieHub_WebForms
{
    public partial class MyMovies : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Auto-assign default session if not set to prevent interrupting user
            if (Session["UserId"] == null)
            {
                try
                {
                    DataTable dtUser = DbHelper.ExecuteDataTable("SELECT TOP 1 UserId, FullName, Role FROM dbo.Users ORDER BY UserId ASC");
                    if (dtUser != null && dtUser.Rows.Count > 0)
                    {
                        Session["UserId"] = dtUser.Rows[0]["UserId"];
                        Session["UserName"] = dtUser.Rows[0]["FullName"];
                        Session["UserRole"] = dtUser.Rows[0]["Role"];
                    }
                    else
                    {
                        Session["UserId"] = 1;
                        Session["UserName"] = "Admin User";
                        Session["UserRole"] = "Admin";
                    }
                }
                catch
                {
                    Session["UserId"] = 1;
                    Session["UserName"] = "Admin User";
                    Session["UserRole"] = "Admin";
                }
            }

            if (!IsPostBack)
            {
                LoadUserLibrary();
                LoadMyReviews();
            }
        }

        private void LoadUserLibrary()
        {
            int userId = Convert.ToInt32(Session["UserId"]);

            string sql = @"SELECT m.MovieId, m.Title, m.Genre, m.Language, m.Rating, 
                                  ISNULL(NULLIF(m.BannerUrl, ''), m.ImageUrl) AS CardImage, 
                                  um.AccessType, um.AddedAt 
                           FROM dbo.UserMovies um
                           INNER JOIN dbo.Movies m ON um.MovieId = m.MovieId
                           WHERE um.UserId = @uid
                           ORDER BY um.AddedAt DESC";

            DataTable dt = DbHelper.ExecuteDataTable(sql, new SqlParameter("@uid", userId));

            if (litCount != null)
            {
                litCount.Text = (dt != null) ? dt.Rows.Count.ToString() : "0";
            }
            if (pnlEmpty != null)
            {
                pnlEmpty.Visible = (dt == null || dt.Rows.Count == 0);
            }
            if (rptUserMovies != null)
            {
                rptUserMovies.Visible = (dt != null && dt.Rows.Count > 0);
                rptUserMovies.DataSource = dt;
                rptUserMovies.DataBind();
            }
        }

        private void LoadMyReviews()
        {
            int userId = Convert.ToInt32(Session["UserId"]);

            string sql = @"SELECT r.ReviewId, r.MovieId, m.Title AS MovieTitle, r.Rating, r.ReviewText, 
                                  ISNULL(r.ReviewDate, FORMAT(r.CreatedAt, 'dd MMM yyyy')) AS FormattedDate
                           FROM dbo.Reviews r
                           INNER JOIN dbo.Movies m ON r.MovieId = m.MovieId
                           WHERE r.UserId = @uid
                           ORDER BY r.CreatedAt DESC, r.ReviewId DESC";

            DataTable dt = DbHelper.ExecuteDataTable(sql, new SqlParameter("@uid", userId));

            if (pnlNoReviews != null)
            {
                pnlNoReviews.Visible = (dt == null || dt.Rows.Count == 0);
            }
            if (rptMyReviews != null)
            {
                rptMyReviews.Visible = (dt != null && dt.Rows.Count > 0);
                if (dt != null)
                {
                    rptMyReviews.DataSource = dt;
                    rptMyReviews.DataBind();
                }
            }
        }

        protected void rptMyReviews_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int userId = Convert.ToInt32(Session["UserId"]);
            int reviewId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "DeleteReview")
            {
                try
                {
                    string delSql = "DELETE FROM dbo.Reviews WHERE ReviewId = @rid AND UserId = @uid";
                    DbHelper.ExecuteNonQuery(delSql,
                        new SqlParameter("@rid", reviewId),
                        new SqlParameter("@uid", userId));

                    ShowAlert("Review deleted successfully.", "success");
                    LoadMyReviews();
                }
                catch (Exception ex)
                {
                    ShowAlert("Error deleting review: " + ex.Message, "error");
                }
            }
            else if (e.CommandName == "EditReview")
            {
                try
                {
                    string sql = @"SELECT r.ReviewId, m.Title, r.Rating, r.ReviewText 
                                   FROM dbo.Reviews r
                                   INNER JOIN dbo.Movies m ON r.MovieId = m.MovieId
                                   WHERE r.ReviewId = @rid AND r.UserId = @uid";
                    DataRow row = DbHelper.ExecuteDataRow(sql,
                        new SqlParameter("@rid", reviewId),
                        new SqlParameter("@uid", userId));

                    if (row != null)
                    {
                        hfEditReviewId.Value = reviewId.ToString();
                        litEditMovieTitle.Text = row["Title"].ToString();

                        decimal rating = Convert.ToDecimal(row["Rating"]);
                        string ratingStr = rating.ToString("0.0");
                        if (ddlEditRating.Items.FindByValue(ratingStr) != null)
                        {
                            ddlEditRating.SelectedValue = ratingStr;
                        }
                        else
                        {
                            ddlEditRating.SelectedValue = "5.0";
                        }

                        txtEditReviewText.Text = row["ReviewText"].ToString();
                        pnlEditModal.Visible = true;
                    }
                }
                catch (Exception ex)
                {
                    ShowAlert("Error loading review: " + ex.Message, "error");
                }
            }
        }

        protected void btnSaveEdit_Click(object sender, EventArgs e)
        {
            int userId = Convert.ToInt32(Session["UserId"]);
            int reviewId = 0;
            if (!int.TryParse(hfEditReviewId.Value, out reviewId))
            {
                pnlEditModal.Visible = false;
                return;
            }

            decimal rating = 5.0m;
            decimal.TryParse(ddlEditRating.SelectedValue, out rating);
            string text = txtEditReviewText.Text.Trim();

            if (string.IsNullOrEmpty(text))
            {
                ShowAlert("Review text cannot be empty.", "error");
                return;
            }

            try
            {
                string updateSql = @"UPDATE dbo.Reviews 
                                     SET Rating = @rating, ReviewText = @text, UpdatedAt = SYSDATETIME() 
                                     WHERE ReviewId = @rid AND UserId = @uid";

                DbHelper.ExecuteNonQuery(updateSql,
                    new SqlParameter("@rating", rating),
                    new SqlParameter("@text", text),
                    new SqlParameter("@rid", reviewId),
                    new SqlParameter("@uid", userId));

                pnlEditModal.Visible = false;
                ShowAlert("Review updated successfully!", "success");
                LoadMyReviews();
            }
            catch (Exception ex)
            {
                ShowAlert("Error updating review: " + ex.Message, "error");
            }
        }

        protected void btnCloseEdit_Click(object sender, EventArgs e)
        {
            pnlEditModal.Visible = false;
        }

        private void ShowAlert(string msg, string type)
        {
            pnlAlert.Visible = true;
            litAlert.Text = msg;
            if (type == "success")
            {
                pnlAlert.CssClass = "my-reviews-alert alert-success";
            }
            else
            {
                pnlAlert.CssClass = "my-reviews-alert alert-error";
            }
        }

        public string FormatStars(object ratingObj)
        {
            decimal r = 5.0m;
            if (ratingObj != null && ratingObj != DBNull.Value)
            {
                decimal.TryParse(ratingObj.ToString(), out r);
            }

            int fullStars = (int)Math.Floor(r);
            if (fullStars > 5) fullStars = 5;
            if (fullStars < 1) fullStars = 1;

            string starsHtml = new string('★', fullStars);
            return string.Format("<span class='stars-yellow'>{0}</span> <span class='rating-num'>{1}</span>", starsHtml, r.ToString("0.0"));
        }

        public string FormatPurchasedDate(object dateObj)
        {
            if (dateObj == null || dateObj == DBNull.Value) return "Recently";
            DateTime dt;
            if (DateTime.TryParse(dateObj.ToString(), out dt))
            {
                return dt.ToString("dd MMM yyyy");
            }
            return dateObj.ToString();
        }
    }
}
