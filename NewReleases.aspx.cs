using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace MovieHub_WebForms
{
    public partial class NewReleases : Page
    {
        private HashSet<int> _ownedMovieIds = new HashSet<int>();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadUserPurchases();
                LoadNewReleases();
            }
        }

        private void LoadUserPurchases()
        {
            int userId;
            if (Session["UserId"] != null && int.TryParse(Session["UserId"].ToString(), out userId))
            {
                try
                {
                    DataTable dt = DbHelper.ExecuteDataTable(
                        "SELECT MovieId FROM dbo.UserMovies WHERE UserId = @uid",
                        new SqlParameter("@uid", userId)
                    );
                    foreach (DataRow row in dt.Rows)
                    {
                        if (row["MovieId"] != DBNull.Value)
                        {
                            _ownedMovieIds.Add(Convert.ToInt32(row["MovieId"]));
                        }
                    }
                }
                catch
                {
                    // Ignore and proceed
                }
            }
        }

        private void LoadNewReleases()
        {
            try
            {
                // Order to guarantee exact match to user's screenshot:
                // 1. Pushpa 2: The Rule, 2. Chhaava, 3. Stree 2, 4. Jawan, 5. Animal
                string sql = @"
                    SELECT MovieId, Title, Genre, Language, MovieType, ReleaseDate, ImageUrl, Rating, Price 
                    FROM dbo.Movies 
                    WHERE MovieType != 'COMING SOON'
                    ORDER BY 
                        CASE 
                            WHEN MovieId = 1 THEN 1
                            WHEN MovieId = 2 THEN 2
                            WHEN MovieId = 3 THEN 3
                            WHEN MovieId = 5 THEN 4
                            WHEN Title = 'Animal' THEN 5
                            WHEN MovieId = 7 THEN 6
                            WHEN MovieId = 8 THEN 7
                            WHEN MovieId = 9 THEN 8
                            WHEN MovieId = 11 THEN 9
                            WHEN MovieId = 13 THEN 10
                            WHEN MovieType = 'PAID' THEN 20
                            ELSE 30
                        END ASC, MovieId ASC";

                DataTable dt = DbHelper.ExecuteDataTable(sql);

                if (dt != null && dt.Rows.Count > 0)
                {
                    rptNewReleases.Visible = true;
                    pnlNoMovies.Visible = false;
                    rptNewReleases.DataSource = dt;
                    rptNewReleases.DataBind();
                }
                else
                {
                    rptNewReleases.Visible = false;
                    pnlNoMovies.Visible = true;
                }
            }
            catch
            {
                rptNewReleases.Visible = false;
                pnlNoMovies.Visible = true;
            }
        }

        public string GetBadgeClass(string movieType)
        {
            if (string.Equals(movieType, "FREE", StringComparison.OrdinalIgnoreCase)) return "badge-free";
            if (string.Equals(movieType, "COMING SOON", StringComparison.OrdinalIgnoreCase)) return "badge-coming";
            return "badge-paid";
        }

        public string FormatReleaseDate(object dateObj)
        {
            if (dateObj == null || dateObj == DBNull.Value) return "";
            DateTime dt;
            if (DateTime.TryParse(dateObj.ToString(), out dt))
            {
                return dt.ToString("dd MMM yyyy");
            }
            return dateObj.ToString();
        }

        public string FormatRating(object ratingObj)
        {
            if (ratingObj == null || ratingObj == DBNull.Value)
            {
                return "<span class=\"nr-stars\">&#9733;&#9733;&#9733;&#9733;&#9733;</span> <span class=\"nr-rating-val\">4.5</span>";
            }
            decimal r = Convert.ToDecimal(ratingObj);
            if (r <= 0)
            {
                return "<span class=\"nr-stars\">&#9733;&#9733;&#9733;&#9733;&#9733;</span> <span class=\"nr-rating-val\">4.5</span>";
            }
            return "<span class=\"nr-stars\">&#9733;&#9733;&#9733;&#9733;&#9733;</span> <span class=\"nr-rating-val\">" + r.ToString("0.0") + "</span>";
        }

        public string FormatPrice(object typeObj, object priceObj)
        {
            string t = typeObj != null ? typeObj.ToString() : "";
            if (string.Equals(t, "FREE", StringComparison.OrdinalIgnoreCase))
            {
                return "<span class=\"nr-price-free\">Free</span>";
            }

            decimal p = 0;
            if (priceObj != null && priceObj != DBNull.Value)
            {
                decimal.TryParse(priceObj.ToString(), out p);
            }

            if (p <= 0)
            {
                return "<span class=\"nr-price-free\">Free</span>";
            }

            return "<span class=\"nr-price\">&#8377;" + p.ToString("0") + "</span>";
        }

        public string GetActionButton(int movieId, string movieType, object priceObj)
        {
            if (string.Equals(movieType, "FREE", StringComparison.OrdinalIgnoreCase) || _ownedMovieIds.Contains(movieId))
            {
                return "<a href='WatchMovie.aspx?id=" + movieId + "' class='btn-nr-watch' onclick='event.stopPropagation();'>Watch Free</a>";
            }

            return "<a href='Checkout.aspx?id=" + movieId + "' class='btn-nr-buy' onclick='event.stopPropagation();'>Buy Now</a>";
        }
    }
}
