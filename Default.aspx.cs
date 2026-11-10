using System;
using System.Data;
using System.Web.UI;

namespace MovieHub_WebForms
{
    public partial class Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadHeroBanner();
                LoadPopularMovies();
                LoadNewReleases();
                LoadUpcomingMovies();
                LoadLatestReviews();
            }
        }

        private void LoadHeroBanner()
        {
            try
            {
                // Specifically look for Pushpa 2: The Rule first to match Screenshot 1, or fallback to highest rated featured
                string sql = "SELECT TOP 1 * FROM dbo.Movies WHERE Title LIKE '%Pushpa 2%'";
                DataRow row = DbHelper.ExecuteDataRow(sql);

                if (row == null)
                {
                    sql = "SELECT TOP 1 * FROM dbo.Movies WHERE IsFeatured = 1 ORDER BY Rating DESC";
                    row = DbHelper.ExecuteDataRow(sql);
                }

                if (row == null)
                {
                    sql = "SELECT TOP 1 * FROM dbo.Movies ORDER BY Rating DESC";
                    row = DbHelper.ExecuteDataRow(sql);
                }

                if (row != null)
                {
                    litHeroTitle.Text = row["Title"].ToString();
                    litHeroGenre.Text = row["Genre"].ToString();
                    litHeroLanguage.Text = row["Language"].ToString();
                    litHeroReleaseDate.Text = row["ReleaseDate"].ToString();
                    litHeroRating.Text = Convert.ToDecimal(row["Rating"]).ToString("F1");
                    litHeroDesc.Text = row["Description"].ToString();

                    string movieId = row["MovieId"].ToString();
                    string mType = row["MovieType"].ToString().ToUpperInvariant();
                    lnkHeroDetails.NavigateUrl = "MovieDetails.aspx?id=" + movieId;

                    bool isHeroPurchased = false;
                    if (Session["UserId"] != null)
                    {
                        try
                        {
                            int uid = Convert.ToInt32(Session["UserId"]);
                            int mid = Convert.ToInt32(movieId);
                            int cnt = Convert.ToInt32(DbHelper.ExecuteScalar("SELECT COUNT(*) FROM dbo.UserMovies WHERE UserId = @u AND MovieId = @m", new System.Data.SqlClient.SqlParameter("@u", uid), new System.Data.SqlClient.SqlParameter("@m", mid)));
                            isHeroPurchased = cnt > 0;
                        }
                        catch { }
                    }

                    if (mType == "FREE" || isHeroPurchased)
                    {
                        lnkHeroWatch.Text = "&#9658; Watch Free";
                        lnkHeroWatch.NavigateUrl = "WatchMovie.aspx?id=" + movieId;
                        lnkHeroWatch.Attributes["style"] = "background:#059669;";
                    }
                    else
                    {
                        lnkHeroWatch.Text = "Buy Now";
                        lnkHeroWatch.NavigateUrl = "Checkout.aspx?id=" + movieId;
                        lnkHeroWatch.Attributes["style"] = "background:#e50914;";
                    }

                    string bgImg = row["BannerUrl"] != DBNull.Value && !string.IsNullOrWhiteSpace(row["BannerUrl"].ToString())
                        ? row["BannerUrl"].ToString()
                        : row["ImageUrl"].ToString();

                    pnlHero.Attributes["style"] = "background-image: url('" + bgImg + "'); background-size: cover; background-position: center 25%; background-repeat: no-repeat;";
                }
            }
            catch { }
        }

        private void LoadPopularMovies()
        {
            try
            {
                // Load 6 popular movies (Screenshot 2: Stree 2, Jawan, Pathaan, Animal, Avatar, Avengers)
                string sql = "SELECT TOP 6 * FROM dbo.Movies WHERE MovieType != 'COMING SOON' ORDER BY Rating DESC, MovieId ASC";
                DataTable dt = DbHelper.ExecuteDataTable(sql);
                rptPopular.DataSource = dt;
                rptPopular.DataBind();
            }
            catch { }
        }

        private void LoadNewReleases()
        {
            try
            {
                // Load 6 new releases (Screenshot 3: Pushpa 2, Chhaava, Bhool Bhulaiyaa 3, Oppenheimer, Dune, Salaar)
                string sql = "SELECT TOP 6 * FROM dbo.Movies WHERE MovieType != 'COMING SOON' ORDER BY MovieId DESC";
                DataTable dt = DbHelper.ExecuteDataTable(sql);
                rptNewReleases.DataSource = dt;
                rptNewReleases.DataBind();
            }
            catch { }
        }

        private void LoadUpcomingMovies()
        {
            try
            {
                // Load 3 upcoming movies (Screenshot 4: War 2, Kalki 2898 AD, Don 3)
                string sql = "SELECT TOP 3 * FROM dbo.Movies WHERE MovieType = 'COMING SOON' ORDER BY MovieId ASC";
                DataTable dt = DbHelper.ExecuteDataTable(sql);
                rptUpcoming.DataSource = dt;
                rptUpcoming.DataBind();
            }
            catch { }
        }

        private void LoadLatestReviews()
        {
            try
            {
                // Load 3 latest audience reviews (Screenshot 5: Rahul Sharma, Priya Patel, Amit Kumar)
                string sql = @"SELECT TOP 3 r.ReviewId, r.UserName, r.Rating, r.ReviewText, r.ReviewDate, m.Title 
                               FROM dbo.Reviews r
                               INNER JOIN dbo.Movies m ON r.MovieId = m.MovieId
                               WHERE r.IsApproved = 1
                               ORDER BY r.ReviewId DESC";

                DataTable dt = DbHelper.ExecuteDataTable(sql);
                rptReviews.DataSource = dt;
                rptReviews.DataBind();
            }
            catch { }
        }
    }
}
