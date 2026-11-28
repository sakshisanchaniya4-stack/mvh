using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MovieHub_WebForms.Admin
{
    public partial class ManageMovies : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadMovies();
            }
        }

        private void LoadMovies(string search = "")
        {
            try
            {
                string sql = "SELECT * FROM dbo.Movies";
                List<SqlParameter> parameters = new List<SqlParameter>();

                if (!string.IsNullOrEmpty(search))
                {
                    sql += " WHERE Title LIKE @s OR Genre LIKE @s OR Language LIKE @s";
                    parameters.Add(new SqlParameter("@s", "%" + search + "%"));
                }

                sql += " ORDER BY MovieId ASC";

                DataTable dt = DbHelper.ExecuteDataTable(sql, parameters.ToArray());
                if (dt != null)
                {
                    if (litCount != null) litCount.Text = dt.Rows.Count.ToString();
                    if (rptMovies != null)
                    {
                        rptMovies.DataSource = dt;
                        rptMovies.DataBind();
                        rptMovies.Visible = dt.Rows.Count > 0;
                    }
                    if (pnlNoMovies != null) pnlNoMovies.Visible = dt.Rows.Count == 0;
                }
            }
            catch (Exception ex)
            {
                if (pnlError != null)
                {
                    pnlError.Visible = true;
                    if (litError != null) litError.Text = "Error loading movies: " + ex.Message;
                }
            }
        }

        protected void txtSearch_TextChanged(object sender, EventArgs e)
        {
            string query = txtSearch != null ? txtSearch.Text.Trim() : "";
            LoadMovies(query);
        }

        protected void rptMovies_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (pnlSuccess != null) pnlSuccess.Visible = false;
            if (pnlError != null) pnlError.Visible = false;

            if (e.CommandName == "EditMovie")
            {
                int movieId = Convert.ToInt32(e.CommandArgument);
                try
                {
                    string sql = "SELECT * FROM dbo.Movies WHERE MovieId = @id";
                    DataRow row = DbHelper.ExecuteDataRow(sql, new SqlParameter("@id", movieId));

                    if (row != null)
                    {
                        if (hfEditMovieId != null) hfEditMovieId.Value = movieId.ToString();
                        if (txtMovieTitle != null) txtMovieTitle.Text = row["Title"].ToString();
                        if (txtGenre != null) txtGenre.Text = row["Genre"].ToString();
                        if (txtLanguage != null) txtLanguage.Text = row["Language"].ToString();
                        if (txtReleaseDate != null) txtReleaseDate.Text = row["ReleaseDate"].ToString();
                        if (txtDirector != null) txtDirector.Text = row["Director"] != DBNull.Value ? row["Director"].ToString() : "";
                        if (txtPrice != null) txtPrice.Text = Convert.ToDecimal(row["Price"]).ToString("0");

                        string mType = row["MovieType"].ToString();
                        if (ddlMovieType != null)
                        {
                            if (mType.Equals("PAID", StringComparison.OrdinalIgnoreCase)) ddlMovieType.SelectedValue = "Paid";
                            else if (mType.Equals("COMING SOON", StringComparison.OrdinalIgnoreCase)) ddlMovieType.SelectedValue = "Coming Soon";
                            else ddlMovieType.SelectedValue = "Free";
                        }

                        if (txtImageUrl != null) txtImageUrl.Text = row["ImageUrl"] != DBNull.Value ? row["ImageUrl"].ToString() : "";

                        ClientScript.RegisterStartupScript(this.GetType(), "openEditModal", "openEditModalDirect();", true);
                    }
                }
                catch (Exception ex)
                {
                    if (pnlError != null)
                    {
                        pnlError.Visible = true;
                        if (litError != null) litError.Text = "Error fetching movie details: " + ex.Message;
                    }
                }
            }
            else if (e.CommandName == "DeleteMovie")
            {
                int movieId = Convert.ToInt32(e.CommandArgument);
                try
                {
                    // Clean up dependencies safely
                    string delSql = @"DELETE FROM dbo.MovieGenres WHERE MovieId = @mid;
                                      DELETE FROM dbo.Reviews WHERE MovieId = @mid;
                                      DELETE FROM dbo.UserMovies WHERE MovieId = @mid;
                                      DELETE FROM dbo.Payments WHERE MovieId = @mid;
                                      DELETE FROM dbo.Movies WHERE MovieId = @mid;";

                    DbHelper.ExecuteNonQuery(delSql, new SqlParameter("@mid", movieId));

                    if (pnlSuccess != null)
                    {
                        pnlSuccess.Visible = true;
                        if (litSuccess != null) litSuccess.Text = "Movie deleted successfully!";
                    }

                    LoadMovies(txtSearch != null ? txtSearch.Text.Trim() : "");
                }
                catch (Exception ex)
                {
                    if (pnlError != null)
                    {
                        pnlError.Visible = true;
                        if (litError != null) litError.Text = "Error deleting movie: " + ex.Message;
                    }
                }
            }
        }

        protected void btnSaveMovie_Click(object sender, EventArgs e)
        {
            string title = txtMovieTitle != null ? txtMovieTitle.Text.Trim() : "";
            string genre = txtGenre != null ? txtGenre.Text.Trim() : "";
            string lang = txtLanguage != null && !string.IsNullOrEmpty(txtLanguage.Text.Trim()) ? txtLanguage.Text.Trim() : "Hindi";
            string rDate = txtReleaseDate != null && !string.IsNullOrEmpty(txtReleaseDate.Text.Trim()) ? txtReleaseDate.Text.Trim() : DateTime.Now.ToString("dd MMM yyyy");
            string dir = txtDirector != null ? txtDirector.Text.Trim() : "";
            string img = txtImageUrl != null && !string.IsNullOrEmpty(txtImageUrl.Text.Trim()) ? txtImageUrl.Text.Trim() : "https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?q=80&w=300&auto=format&fit=crop";

            if (string.IsNullOrEmpty(title) || string.IsNullOrEmpty(genre))
            {
                if (pnlError != null)
                {
                    pnlError.Visible = true;
                    if (litError != null) litError.Text = "Please enter Movie Title and Genre.";
                }
                ClientScript.RegisterStartupScript(this.GetType(), "reopenModal", "openEditModalDirect();", true);
                return;
            }

            decimal price = 0;
            if (txtPrice != null) decimal.TryParse(txtPrice.Text.Trim(), out price);

            string selectedType = ddlMovieType != null ? ddlMovieType.SelectedValue : "Free";
            string dbType = "FREE";
            if (selectedType.Equals("Paid", StringComparison.OrdinalIgnoreCase))
            {
                dbType = "PAID";
                if (price <= 0) price = 99.00m;
            }
            else if (selectedType.Equals("Coming Soon", StringComparison.OrdinalIgnoreCase))
            {
                dbType = "COMING SOON";
            }
            else
            {
                dbType = "FREE";
                price = 0;
            }

            int editId = 0;
            int parsedId;
            if (hfEditMovieId != null && int.TryParse(hfEditMovieId.Value, out parsedId))
            {
                editId = parsedId;
            }

            try
            {
                if (editId > 0)
                {
                    // Update
                    string updateSql = @"UPDATE dbo.Movies 
                                         SET Title = @t, Genre = @g, Language = @l, MovieType = @type, 
                                             ReleaseDate = @rd, Director = @dir, Price = @p, ImageUrl = @img, UpdatedAt = SYSDATETIME()
                                         WHERE MovieId = @mid";

                    DbHelper.ExecuteNonQuery(updateSql,
                        new SqlParameter("@t", title),
                        new SqlParameter("@g", genre),
                        new SqlParameter("@l", lang),
                        new SqlParameter("@type", dbType),
                        new SqlParameter("@rd", rDate),
                        new SqlParameter("@dir", dir),
                        new SqlParameter("@p", price),
                        new SqlParameter("@img", img),
                        new SqlParameter("@mid", editId));

                    DbHelper.SyncMovieGenres(editId, genre);

                    if (pnlSuccess != null)
                    {
                        pnlSuccess.Visible = true;
                        if (litSuccess != null) litSuccess.Text = "Movie updated successfully!";
                    }
                }
                else
                {
                    // Insert
                    string insertSql = @"INSERT INTO dbo.Movies 
                                         (Title, Genre, Language, MovieType, ReleaseDate, Director, Price, ImageUrl, Rating, IsFeatured, IsNewRelease, CreatedAt)
                                         VALUES (@t, @g, @l, @type, @rd, @dir, @p, @img, 4.5, 0, 1, SYSDATETIME());
                                         SELECT CAST(SCOPE_IDENTITY() as int);";

                    object newIdObj = DbHelper.ExecuteScalar(insertSql,
                        new SqlParameter("@t", title),
                        new SqlParameter("@g", genre),
                        new SqlParameter("@l", lang),
                        new SqlParameter("@type", dbType),
                        new SqlParameter("@rd", rDate),
                        new SqlParameter("@dir", dir),
                        new SqlParameter("@p", price),
                        new SqlParameter("@img", img));

                    int newId;
                    if (newIdObj != null && int.TryParse(newIdObj.ToString(), out newId))
                    {
                        DbHelper.SyncMovieGenres(newId, genre);
                    }

                    if (pnlSuccess != null)
                    {
                        pnlSuccess.Visible = true;
                        if (litSuccess != null) litSuccess.Text = "New movie added successfully!";
                    }
                }

                ClientScript.RegisterStartupScript(this.GetType(), "closeModal", "closeMovieModal();", true);
                LoadMovies(txtSearch != null ? txtSearch.Text.Trim() : "");
            }
            catch (Exception ex)
            {
                if (pnlError != null)
                {
                    pnlError.Visible = true;
                    if (litError != null) litError.Text = "Error saving movie: " + ex.Message;
                }
                ClientScript.RegisterStartupScript(this.GetType(), "reopenModal", "openEditModalDirect();", true);
            }
        }

        protected string FormatTypeBadgeClass(object typeObj)
        {
            if (typeObj == null) return "badge-type-free";
            string t = typeObj.ToString().Trim().ToUpper();
            if (t == "PAID") return "badge-type-paid";
            if (t == "COMING SOON") return "badge-type-coming";
            return "badge-type-free";
        }

        protected string FormatPrice(object priceObj, object typeObj)
        {
            string t = typeObj != null ? typeObj.ToString().Trim().ToUpper() : "";
            decimal price = 0;
            if (priceObj != null) decimal.TryParse(priceObj.ToString(), out price);

            if (t == "FREE" || price <= 0)
            {
                return "<span style='color:#10b981; font-weight:700;'>Free</span>";
            }
            return "<strong style='color:#ffffff; font-weight:700;'>₹" + price.ToString("0") + "</strong>";
        }
    }
}
