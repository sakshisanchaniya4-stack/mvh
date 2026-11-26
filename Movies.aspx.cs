using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace MovieHub_WebForms
{
    public partial class Movies : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Read query strings if navigated from navbar or pills
                if (!string.IsNullOrEmpty(Request.QueryString["q"]))
                {
                    txtSearch.Text = Request.QueryString["q"];
                }

                if (!string.IsNullOrEmpty(Request.QueryString["genre"]))
                {
                    var item = ddlGenre.Items.FindByValue(Request.QueryString["genre"]);
                    if (item != null)
                    {
                        ddlGenre.SelectedValue = Request.QueryString["genre"];
                    }
                }

                if (!string.IsNullOrEmpty(Request.QueryString["type"]))
                {
                    var item = ddlType.Items.FindByValue(Request.QueryString["type"]);
                    if (item != null)
                    {
                        ddlType.SelectedValue = Request.QueryString["type"];
                    }
                }

                if (!string.IsNullOrEmpty(Request.QueryString["filter"]))
                {
                    string f = Request.QueryString["filter"].ToLower();
                    if (f == "upcoming")
                    {
                        ddlType.SelectedValue = "COMING SOON";
                    }
                    else if (f == "new")
                    {
                        Response.Redirect("NewReleases.aspx", true);
                        return;
                    }
                }

                BindMovies();
            }
        }

        protected void btnFilter_Click(object sender, EventArgs e)
        {
            BindMovies();
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            ddlGenre.SelectedIndex = 0;
            ddlLanguage.SelectedIndex = 0;
            ddlType.SelectedIndex = 0;
            ddlSort.SelectedIndex = 0;
            BindMovies();
        }

        private void BindMovies()
        {
            try
            {
                var sql = "SELECT * FROM dbo.Movies WHERE 1=1";
                var parameters = new List<SqlParameter>();

                // Search query
                string q = txtSearch.Text.Trim();
                if (!string.IsNullOrEmpty(q))
                {
                    sql += " AND (Title LIKE @query OR Director LIKE @query OR Cast LIKE @query OR Genre LIKE @query)";
                    parameters.Add(new SqlParameter("@query", "%" + q + "%"));
                }

                // Genre
                string genre = ddlGenre.SelectedValue;
                if (!string.IsNullOrEmpty(genre))
                {
                    sql += " AND (Genre LIKE @genre OR MovieId IN (SELECT mg.MovieId FROM dbo.MovieGenres mg JOIN dbo.Genres g ON mg.GenreId = g.GenreId WHERE g.Name = @genreExact))";
                    parameters.Add(new SqlParameter("@genre", "%" + genre + "%"));
                    parameters.Add(new SqlParameter("@genreExact", genre));
                }

                // Language
                string lang = ddlLanguage.SelectedValue;
                if (!string.IsNullOrEmpty(lang))
                {
                    sql += " AND Language = @lang";
                    parameters.Add(new SqlParameter("@lang", lang));
                }

                // Movie Type
                string type = ddlType.SelectedValue;
                if (!string.IsNullOrEmpty(type))
                {
                    sql += " AND MovieType = @type";
                    parameters.Add(new SqlParameter("@type", type));
                }

                // Sort Order (default to MovieId ASC so Pushpa 2, Chhaava, Stree 2, War 2, Jawan, Pathaan appear first)
                if (ddlSort != null && !string.IsNullOrEmpty(ddlSort.SelectedValue))
                {
                    switch (ddlSort.SelectedValue)
                    {
                        case "rating":
                            sql += " ORDER BY Rating DESC";
                            break;
                        case "price_low":
                            sql += " ORDER BY Price ASC";
                            break;
                        case "price_high":
                            sql += " ORDER BY Price DESC";
                            break;
                        case "title":
                            sql += " ORDER BY Title ASC";
                            break;
                        default:
                            sql += " ORDER BY MovieId ASC";
                            break;
                    }
                }
                else
                {
                    sql += " ORDER BY MovieId ASC";
                }

                // Load user purchases
                _purchasedMovieIds.Clear();
                if (Session["UserId"] != null)
                {
                    try
                    {
                        int uid = Convert.ToInt32(Session["UserId"]);
                        DataTable dtOwned = DbHelper.ExecuteDataTable("SELECT MovieId FROM dbo.UserMovies WHERE UserId = @uid AND AccessType = 'Purchased'", new SqlParameter("@uid", uid));
                        if (dtOwned != null)
                        {
                            foreach (DataRow orow in dtOwned.Rows)
                            {
                                _purchasedMovieIds.Add(Convert.ToInt32(orow["MovieId"]));
                            }
                        }
                    }
                    catch { }
                }

                DataTable dt = DbHelper.ExecuteDataTable(sql, parameters.ToArray());

                litCount.Text = dt.Rows.Count.ToString();
                pnlNoMovies.Visible = dt.Rows.Count == 0;
                rptMovies.Visible = dt.Rows.Count > 0;

                rptMovies.DataSource = dt;
                rptMovies.DataBind();
            }
            catch
            {
                pnlNoMovies.Visible = true;
                rptMovies.Visible = false;
            }
        }

        private readonly HashSet<int> _purchasedMovieIds = new HashSet<int>();

        public string RenderActionButtons(object movieIdObj, object movieTypeObj, object priceObj)
        {
            int movieId = Convert.ToInt32(movieIdObj);
            string type = movieTypeObj != null ? movieTypeObj.ToString().ToUpperInvariant() : "PAID";
            decimal price = (priceObj != null && priceObj != DBNull.Value) ? Convert.ToDecimal(priceObj) : 99m;

            if (type == "FREE")
            {
                return string.Format(
                    "<a href='WatchMovie.aspx?id={0}' class='btn-card-watch-free' onclick='event.stopPropagation();'>&#9654; Watch Free</a>",
                    movieId
                );
            }
            else if (type == "COMING SOON")
            {
                return "";
            }
            else // PAID
            {
                if (_purchasedMovieIds.Contains(movieId))
                {
                    return string.Format(
                        "<a href='WatchMovie.aspx?id={0}' class='btn-card-watch-now' onclick='event.stopPropagation();'>&#9654; Watch Movie</a>",
                        movieId
                    );
                }
                else
                {
                    return string.Format(
                        "<a href='Checkout.aspx?id={0}' class='btn-card-buy-now' onclick='event.stopPropagation();'>Buy Now</a>",
                        movieId
                    );
                }
            }
        }

        public string GetBadgeClass(string movieType)
        {
            if (string.Equals(movieType, "FREE", StringComparison.OrdinalIgnoreCase)) return "badge-free";
            if (string.Equals(movieType, "COMING SOON", StringComparison.OrdinalIgnoreCase)) return "badge-coming";
            return "badge-paid";
        }

        public string FormatRating(object ratingObj)
        {
            if (ratingObj == null || ratingObj == DBNull.Value) return "<span class=\"not-rated\">Not rated yet</span>";
            decimal r = Convert.ToDecimal(ratingObj);
            if (r <= 0) return "<span class=\"not-rated\">Not rated yet</span>";
            return "<span class=\"rating-stars\">&#9733;&#9733;&#9733;&#9733;&#9733;</span> <span class=\"rating-val\">" + r.ToString("F1") + "</span>";
        }

        public string FormatPrice(object typeObj, object priceObj)
        {
            string t = typeObj != null ? typeObj.ToString() : "";
            if (string.Equals(t, "FREE", StringComparison.OrdinalIgnoreCase)) return "<span class=\"price-free\">Free</span>";
            decimal p = priceObj != null && priceObj != DBNull.Value ? Convert.ToDecimal(priceObj) : 0;
            return "&#8377;" + p.ToString("F0");
        }
    }
}
