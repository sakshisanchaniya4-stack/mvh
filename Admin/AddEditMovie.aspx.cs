using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace MovieHub_WebForms.Admin
{
    public partial class AddEditMovie : Page
    {
        private int _movieId = 0;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (int.TryParse(Request.QueryString["id"], out _movieId))
            {
                litFormTitle.Text = "Edit Movie #" + _movieId;
            }
            else
            {
                litFormTitle.Text = "Add New Movie to Catalog";
            }

            if (!IsPostBack)
            {
                if (_movieId > 0)
                {
                    LoadMovieData();
                }
            }
        }

        private void LoadMovieData()
        {
            string sql = "SELECT * FROM dbo.Movies WHERE MovieId = @id";
            DataRow row = DbHelper.ExecuteDataRow(sql, new SqlParameter("@id", _movieId));

            if (row != null)
            {
                txtTitle.Text = row["Title"].ToString();
                txtGenre.Text = row["Genre"].ToString();
                ddlLanguage.SelectedValue = row["Language"].ToString();
                ddlMovieType.SelectedValue = row["MovieType"].ToString();
                txtReleaseDate.Text = row["ReleaseDate"].ToString();
                txtPrice.Text = Convert.ToDecimal(row["Price"]).ToString("F2");
                txtRating.Text = Convert.ToDecimal(row["Rating"]).ToString("F1");
                txtDirector.Text = row["Director"] != DBNull.Value ? row["Director"].ToString() : "";
                txtCast.Text = row["Cast"] != DBNull.Value ? row["Cast"].ToString() : "";
                txtImageUrl.Text = row["ImageUrl"].ToString();
                txtBannerUrl.Text = row["BannerUrl"] != DBNull.Value ? row["BannerUrl"].ToString() : "";
                txtTrailerUrl.Text = row["TrailerUrl"] != DBNull.Value ? row["TrailerUrl"].ToString() : "";
                txtStreamUrl.Text = row["StreamUrl"] != DBNull.Value ? row["StreamUrl"].ToString() : "";
                txtDescription.Text = row["Description"] != DBNull.Value ? row["Description"].ToString() : "";
                chkFeatured.Checked = row["IsFeatured"] != DBNull.Value && Convert.ToBoolean(row["IsFeatured"]);
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            string title = txtTitle.Text.Trim();
            string genre = txtGenre.Text.Trim();
            string language = ddlLanguage.SelectedValue;
            string movieType = ddlMovieType.SelectedValue;
            string releaseDate = txtReleaseDate.Text.Trim();
            string imgUrl = txtImageUrl.Text.Trim();

            if (string.IsNullOrEmpty(title) || string.IsNullOrEmpty(genre) || string.IsNullOrEmpty(imgUrl))
            {
                pnlAlert.Visible = true;
                divAlert.Attributes["class"] = "auth-alert-error";
                litAlert.Text = "Title, Genre, and Image URL are required fields.";
                return;
            }

            decimal price = 0.00m;
            decimal.TryParse(txtPrice.Text.Trim(), out price);

            decimal rating = 0.0m;
            decimal.TryParse(txtRating.Text.Trim(), out rating);

            string director = txtDirector.Text.Trim();
            string cast = txtCast.Text.Trim();
            string bannerUrl = txtBannerUrl.Text.Trim();
            string trailerUrl = txtTrailerUrl.Text.Trim();
            string streamUrl = txtStreamUrl.Text.Trim();
            string desc = txtDescription.Text.Trim();
            bool isFeatured = chkFeatured.Checked;

            try
            {
                if (_movieId > 0)
                {
                    // Update
                    string updateSql = @"UPDATE dbo.Movies SET 
                        Title = @title, Genre = @genre, Language = @lang, MovieType = @type, 
                        ReleaseDate = @rdate, Director = @dir, Cast = @cast, Description = @desc,
                        ImageUrl = @img, BannerUrl = @banner, TrailerUrl = @trailer, StreamUrl = @stream,
                        Rating = @rating, Price = @price, IsFeatured = @featured, UpdatedAt = GETUTCDATE()
                        WHERE MovieId = @id";

                    DbHelper.ExecuteNonQuery(updateSql,
                        new SqlParameter("@title", title),
                        new SqlParameter("@genre", genre),
                        new SqlParameter("@lang", language),
                        new SqlParameter("@type", movieType),
                        new SqlParameter("@rdate", releaseDate),
                        new SqlParameter("@dir", director),
                        new SqlParameter("@cast", cast),
                        new SqlParameter("@desc", desc),
                        new SqlParameter("@img", imgUrl),
                        new SqlParameter("@banner", bannerUrl),
                        new SqlParameter("@trailer", trailerUrl),
                        new SqlParameter("@stream", streamUrl),
                        new SqlParameter("@rating", rating),
                        new SqlParameter("@price", price),
                        new SqlParameter("@featured", isFeatured),
                        new SqlParameter("@id", _movieId));

                    DbHelper.SyncMovieGenres(_movieId, genre);

                    pnlAlert.Visible = true;
                    divAlert.Attributes["class"] = "auth-alert-success";
                    litAlert.Text = "Movie updated successfully!";
                }
                else
                {
                    // Insert
                    string insertSql = @"INSERT INTO dbo.Movies 
                        (Title, Genre, Language, MovieType, ReleaseDate, Director, Cast, Description,
                         ImageUrl, BannerUrl, TrailerUrl, StreamUrl, Rating, Price, IsFeatured, CreatedAt)
                        VALUES 
                        (@title, @genre, @lang, @type, @rdate, @dir, @cast, @desc,
                         @img, @banner, @trailer, @stream, @rating, @price, @featured, GETUTCDATE());
                        SELECT SCOPE_IDENTITY();";

                    object newId = DbHelper.ExecuteScalar(insertSql,
                        new SqlParameter("@title", title),
                        new SqlParameter("@genre", genre),
                        new SqlParameter("@lang", language),
                        new SqlParameter("@type", movieType),
                        new SqlParameter("@rdate", releaseDate),
                        new SqlParameter("@dir", director),
                        new SqlParameter("@cast", cast),
                        new SqlParameter("@desc", desc),
                        new SqlParameter("@img", imgUrl),
                        new SqlParameter("@banner", bannerUrl),
                        new SqlParameter("@trailer", trailerUrl),
                        new SqlParameter("@stream", streamUrl),
                        new SqlParameter("@rating", rating),
                        new SqlParameter("@price", price),
                        new SqlParameter("@featured", isFeatured));

                    int newMid;
                    if (newId != null && int.TryParse(newId.ToString(), out newMid))
                    {
                        DbHelper.SyncMovieGenres(newMid, genre);
                    }

                    pnlAlert.Visible = true;
                    divAlert.Attributes["class"] = "auth-alert-success";
                    litAlert.Text = "New movie created with ID #" + newId + "!";
                    Response.Redirect("ManageMovies.aspx");
                }
            }
            catch (Exception ex)
            {
                pnlAlert.Visible = true;
                divAlert.Attributes["class"] = "auth-alert-error";
                litAlert.Text = "Error saving movie: " + ex.Message;
            }
        }
    }
}
