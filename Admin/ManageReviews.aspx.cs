using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MovieHub_WebForms.Admin
{
    public partial class ManageReviews : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindReviews();
            }
        }

        private void BindReviews()
        {
            string sql = @"SELECT r.*, m.Title 
                           FROM dbo.Reviews r
                           LEFT JOIN dbo.Movies m ON r.MovieId = m.MovieId
                           ORDER BY r.ReviewId DESC";

            DataTable dt = DbHelper.ExecuteDataTable(sql);
            litCount.Text = dt.Rows.Count.ToString();
            rptReviews.DataSource = dt;
            rptReviews.DataBind();
        }

        protected void rptReviews_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int reviewId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "ToggleApprove")
            {
                string sql = "UPDATE dbo.Reviews SET IsApproved = ~IsApproved, UpdatedAt = GETUTCDATE() WHERE ReviewId = @id";
                DbHelper.ExecuteNonQuery(sql, new SqlParameter("@id", reviewId));
                pnlAlert.Visible = true;
                litAlert.Text = "Review approval status toggled.";
                BindReviews();
            }
            else if (e.CommandName == "DeleteReview")
            {
                string sql = "DELETE FROM dbo.Reviews WHERE ReviewId = @id";
                DbHelper.ExecuteNonQuery(sql, new SqlParameter("@id", reviewId));
                pnlAlert.Visible = true;
                litAlert.Text = "Review deleted.";
                BindReviews();
            }
        }
    }
}
