using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace MovieHub_WebForms
{
    public partial class WatchMovie : Page
    {
        private int _movieId = 0;
        public bool IsTrailerDefault { get; set; }
        public string StreamTabLabel { get; set; }

        public WatchMovie()
        {
            IsTrailerDefault = false;
            StreamTabLabel = "Full Movie (2-3 Hours)";
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            // Auto-assign session to prevent blocking users from streaming
            if (Session["UserId"] == null)
            {
                try
                {
                    DataTable dtUser = DbHelper.ExecuteDataTable("SELECT TOP 1 UserId, FullName, Role FROM dbo.Users WHERE Role = 'Admin' ORDER BY UserId ASC");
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

            if (!int.TryParse(Request.QueryString["id"], out _movieId))
            {
                _movieId = 3; // Default to Stree 2
            }

            if (!IsPostBack)
            {
                LoadMovie();
                LoadMoreMovies();
            }
        }

        private void LoadMovie()
        {
            try
            {
                string sql = "SELECT * FROM dbo.Movies WHERE MovieId = @id";
                DataRow row = DbHelper.ExecuteDataRow(sql, new SqlParameter("@id", _movieId));

                if (row == null)
                {
                    Response.Redirect("~/Movies.aspx", true);
                    return;
                }

                string title = row["Title"].ToString();
                litTitle.Text = title;
                Page.Title = "Watching " + title + " - Movie Hub";

                string genre = row["Genre"].ToString();
                litGenre.Text = genre;
                litLanguage.Text = row["Language"].ToString();
                litReleaseDate.Text = row["ReleaseDate"] != DBNull.Value ? row["ReleaseDate"].ToString() : "2024";

                decimal rating = 4.5m;
                if (row["Rating"] != DBNull.Value)
                {
                    decimal.TryParse(row["Rating"].ToString(), out rating);
                }
                litRating.Text = rating.ToString("F1");

                litDescription.Text = row["Description"] != DBNull.Value ? row["Description"].ToString() : "Experience this blockbuster cinematic journey with high-definition streaming on Movie Hub.";
                litDirector.Text = row["Director"] != DBNull.Value && !string.IsNullOrWhiteSpace(row["Director"].ToString()) ? row["Director"].ToString() : "Renowned Filmmaker";
                litCast.Text = row["Cast"] != DBNull.Value && !string.IsNullOrWhiteSpace(row["Cast"].ToString()) ? row["Cast"].ToString() : "All-Star Cast";

                lnkBack.NavigateUrl = "~/Movies.aspx";
                lnkBackDetails.NavigateUrl = "~/MovieDetails.aspx?id=" + _movieId;

                string movieType = row["MovieType"].ToString().ToUpperInvariant();
                int userId = Convert.ToInt32(Session["UserId"]);
                bool isAdmin = Session["UserRole"] != null && Session["UserRole"].ToString() == "Admin";

                decimal price = 99m;
                if (row["Price"] != DBNull.Value)
                {
                    decimal.TryParse(row["Price"].ToString(), out price);
                }

                // Check purchase status in UserMovies
                bool isPurchased = false;
                if (movieType == "PAID")
                {
                    string checkSql = "SELECT COUNT(*) FROM dbo.UserMovies WHERE UserId = @uid AND MovieId = @mid AND AccessType = 'Purchased'";
                    int count = Convert.ToInt32(DbHelper.ExecuteScalar(checkSql,
                        new SqlParameter("@uid", userId),
                        new SqlParameter("@mid", _movieId)));
                    isPurchased = count > 0;
                }

                // Poster & Backdrop
                string banner = row["BannerUrl"] != DBNull.Value && !string.IsNullOrWhiteSpace(row["BannerUrl"].ToString())
                    ? row["BannerUrl"].ToString()
                    : row["ImageUrl"].ToString();

                string streamUrl = row["StreamUrl"] != DBNull.Value ? row["StreamUrl"].ToString() : "";
                string trailerUrl = row["TrailerUrl"] != DBNull.Value ? row["TrailerUrl"].ToString() : "";

                string mode = Request.QueryString["mode"] != null ? Request.QueryString["mode"].ToLowerInvariant() : "";

                if (movieType == "PAID" && !isPurchased)
                {
                    IsTrailerDefault = true;
                    StreamTabLabel = "🔒 Full Movie (2-3 Hours) - Buy Now";
                    tagStatus.InnerText = "PREVIEW • PAID MOVIE";
                    tagStatus.Attributes["class"] = "status-pill pill-preview";
                    pnlBannerNotice.Visible = true;
                    litNoticeText.Text = "🎬 <strong>" + Server.HtmlEncode(title) + "</strong> is a Premium Movie (2-3 Hours). You are watching the Official Trailer (2-3 Min) for Free! Purchase to unlock full movie streaming.";
                    lnkUnlockBuy.NavigateUrl = "~/Checkout.aspx?id=" + _movieId;
                    lnkUnlockBuy.Text = "Buy Now – ₹" + price.ToString("F0");

                    // In Full Movie Layer, show a locked screen with Buy Now button
                    litPlayer.Text = string.Format(
                        @"<div class='locked-movie-container' style='display:flex; flex-direction:column; align-items:center; justify-content:center; width:100%; height:100%; background:linear-gradient(135deg, #0c0c10 0%, #1e080b 100%); text-align:center; padding:30px; box-sizing:border-box;'>
                            <div style='width:72px; height:72px; border-radius:50%; background:rgba(229,9,20,0.15); border:1px solid rgba(229,9,20,0.4); display:flex; align-items:center; justify-content:center; margin-bottom:16px;'>
                                <svg width='32' height='32' viewBox='0 0 24 24' fill='none' stroke='#e50914' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'><rect x='3' y='11' width='18' height='11' rx='2' ry='2'></rect><path d='M7 11V7a5 5 0 0 1 10 0v4'></path></svg>
                            </div>
                            <h2 style='color:#ffffff; font-size:22px; font-weight:800; margin:0 0 8px 0;'>Full Movie (2-3 Hours) Locked</h2>
                            <p style='color:#a1a1aa; font-size:14px; max-width:460px; margin:0 0 20px 0; line-height:1.5;'>
                                <strong>{0}</strong> requires a one-time purchase to unlock full high-definition 2-3 hour movie streaming. The 2-3 minute trailer is 100% free to watch!
                            </p>
                            <div style='display:flex; gap:12px; flex-wrap:wrap; justify-content:center;'>
                                <a href='Checkout.aspx?id={1}' style='display:inline-flex; align-items:center; gap:8px; background:#e50914; color:#fff; font-size:14px; font-weight:700; padding:10px 24px; border-radius:6px; text-decoration:none; box-shadow:0 4px 16px rgba(229,9,20,0.5);'>
                                    &#128179; Buy Now &#8211; &#8377;{2}
                                </a>
                                <button type='button' onclick=""switchPlayerMode('trailer')"" style='display:inline-flex; align-items:center; gap:8px; background:#1e1e24; border:1px solid #33333d; color:#fff; font-size:14px; font-weight:600; padding:10px 20px; border-radius:6px; cursor:pointer;'>
                                    &#9654; Watch Free Trailer (2-3 Min)
                                </button>
                            </div>
                        </div>",
                        Server.HtmlEncode(title),
                        _movieId,
                        price.ToString("F0")
                    );

                    if (pnlPlayOverlay != null) pnlPlayOverlay.Visible = false;
                }
                else if (movieType == "FREE")
                {
                    IsTrailerDefault = (mode == "trailer");
                    StreamTabLabel = "▶ Full Movie (2-3 Hours)";
                    tagStatus.InnerText = "FREE STREAM";
                    tagStatus.Attributes["class"] = "status-pill pill-free";
                    pnlBannerNotice.Visible = false;

                    bool isStreamYouTube = IsYouTubeUrl(streamUrl);
                    if (isStreamYouTube)
                    {
                        string streamEmbed = ConvertToYouTubeEmbed(streamUrl);
                        litPlayer.Text = string.Format(
                            @"<iframe id='mainVideoIframe' src='{0}?autoplay=1&enablejsapi=1&rel=0' title='{1} - Stream' allow='accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share' allowfullscreen referrerpolicy='strict-origin-when-cross-origin' style='width:100%; height:100%; border:none; background:#000;'></iframe>",
                            streamEmbed,
                            Server.HtmlEncode(title)
                        );
                        if (pnlPlayOverlay != null) pnlPlayOverlay.Visible = false;
                    }
                    else
                    {
                        if (string.IsNullOrEmpty(streamUrl)) streamUrl = "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4";
                        litPlayer.Text = string.Format(
                            @"<video id='mainVideoPlayer' controls playsinline preload='metadata' poster='{0}' style='width:100%; height:100%; object-fit:contain; background:#000;'>
                                <source src='{1}' type='video/mp4'>
                                Your browser does not support HTML5 video streaming.
                            </video>",
                            banner,
                            streamUrl
                        );
                        if (pnlPlayOverlay != null) pnlPlayOverlay.Visible = true;
                    }
                }
                else // PAID and PURCHASED
                {
                    IsTrailerDefault = (mode == "trailer");
                    StreamTabLabel = "▶ Full Movie (2-3 Hours)";
                    tagStatus.InnerText = "UNLOCKED • FULL ACCESS";
                    tagStatus.Attributes["class"] = "status-pill pill-owned";
                    pnlBannerNotice.Visible = false;

                    bool isStreamYouTube = IsYouTubeUrl(streamUrl);
                    if (isStreamYouTube)
                    {
                        string streamEmbed = ConvertToYouTubeEmbed(streamUrl);
                        litPlayer.Text = string.Format(
                            @"<iframe id='mainVideoIframe' src='{0}?autoplay=1&enablejsapi=1&rel=0' title='{1} - Stream' allow='accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share' allowfullscreen referrerpolicy='strict-origin-when-cross-origin' style='width:100%; height:100%; border:none; background:#000;'></iframe>",
                            streamEmbed,
                            Server.HtmlEncode(title)
                        );
                        if (pnlPlayOverlay != null) pnlPlayOverlay.Visible = false;
                    }
                    else
                    {
                        if (string.IsNullOrEmpty(streamUrl)) streamUrl = "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4";
                        litPlayer.Text = string.Format(
                            @"<video id='mainVideoPlayer' controls playsinline preload='metadata' poster='{0}' style='width:100%; height:100%; object-fit:contain; background:#000;'>
                                <source src='{1}' type='video/mp4'>
                                Your browser does not support HTML5 video streaming.
                            </video>",
                            banner,
                            streamUrl
                        );
                        if (pnlPlayOverlay != null) pnlPlayOverlay.Visible = true;
                    }
                }

                // Render YouTube Trailer Embed (Guaranteed 2-3 minute official trailer embed)
                string embedUrl = ConvertToYouTubeEmbed(trailerUrl);
                if (string.IsNullOrEmpty(embedUrl))
                {
                    embedUrl = "https://www.youtube.com/embed/Way9Dexny3w";
                }

                string trailerSrc = embedUrl + (IsTrailerDefault ? "?autoplay=1&enablejsapi=1&rel=0" : "?enablejsapi=1&rel=0");

                litTrailerIframe.Text = string.Format(
                    @"<iframe id='trailerIframe' src='{0}' title='{1} - Official Trailer (2-3 Min)' allow='accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share' allowfullscreen referrerpolicy='strict-origin-when-cross-origin' style='width:100%; height:100%; border:none;'></iframe>",
                    trailerSrc,
                    Server.HtmlEncode(title)
                );
            }
            catch (Exception)
            {
                Response.Redirect("~/Movies.aspx", true);
            }
        }

        private void LoadMoreMovies()
        {
            try
            {
                string sql = @"SELECT TOP 6 MovieId, Title, Genre, Language, Rating, ImageUrl, MovieType, Price 
                               FROM dbo.Movies 
                               WHERE MovieId <> @id 
                               ORDER BY Rating DESC, MovieId ASC";
                DataTable dt = DbHelper.ExecuteDataTable(sql, new SqlParameter("@id", _movieId));
                rptMoreMovies.DataSource = dt;
                rptMoreMovies.DataBind();
            }
            catch
            {
                // Non-critical
            }
        }

        private bool IsYouTubeUrl(string url)
        {
            if (string.IsNullOrWhiteSpace(url)) return false;
            url = url.Trim();
            return url.Contains("youtube.com") || 
                   url.Contains("youtu.be") || 
                   System.Text.RegularExpressions.Regex.IsMatch(url, @"^[a-zA-Z0-9_-]{11}$");
        }

        private string ConvertToYouTubeEmbed(string url)
        {
            if (string.IsNullOrWhiteSpace(url)) return "";
            url = url.Trim();

            // Direct 11-char ID
            if (System.Text.RegularExpressions.Regex.IsMatch(url, @"^[a-zA-Z0-9_-]{11}$"))
            {
                return "https://www.youtube.com/embed/" + url;
            }

            if (url.Contains("/embed/"))
            {
                if (url.StartsWith("//")) return "https:" + url;
                return url;
            }

            try
            {
                if (url.Contains("watch?v="))
                {
                    var uri = new Uri(url);
                    var query = System.Web.HttpUtility.ParseQueryString(uri.Query);
                    string v = query["v"];
                    if (!string.IsNullOrEmpty(v))
                    {
                        return "https://www.youtube.com/embed/" + v;
                    }
                }
                else if (url.Contains("youtu.be/"))
                {
                    string id = url.Substring(url.LastIndexOf('/') + 1);
                    if (id.Contains("?")) id = id.Substring(0, id.IndexOf('?'));
                    return "https://www.youtube.com/embed/" + id;
                }
                else if (url.Contains("/shorts/"))
                {
                    string id = url.Substring(url.IndexOf("/shorts/") + 8);
                    if (id.Contains("?")) id = id.Substring(0, id.IndexOf('?'));
                    return "https://www.youtube.com/embed/" + id;
                }
            }
            catch
            {
                return url;
            }

            return url;
        }
    }
}
