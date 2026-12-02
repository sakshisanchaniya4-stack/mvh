using System;
using System.Data;
using System.Web.UI;

namespace MovieHub_WebForms.Admin
{
    public partial class ManagePayments : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindPayments();
            }
        }

        private void BindPayments()
        {
            try
            {
                string sql = @"SELECT p.PaymentId,
                                      ISNULL(p.TransactionReference, 'TXN-' + CAST(p.PaymentId AS VARCHAR)) AS TransactionId,
                                      ISNULL(p.Amount, 0) AS Amount,
                                      ISNULL(p.GstAmount, 0) AS GstAmount,
                                      ISNULL(p.TotalAmount, p.Amount) AS TotalAmount,
                                      ISNULL(p.PaymentMethod, 'UPI') AS PaymentMethod,
                                      ISNULL(p.TransactionStatus, 'Success') AS PaymentStatus,
                                      p.CreatedAt AS PaymentDate,
                                      ISNULL(u.Email, 'user@example.com') AS Email, 
                                      ISNULL(m.Title, 'Movie #' + CAST(p.MovieId AS VARCHAR)) AS Title 
                               FROM dbo.Payments p
                               LEFT JOIN dbo.Users u ON p.UserId = u.UserId
                               LEFT JOIN dbo.Movies m ON p.MovieId = m.MovieId
                               ORDER BY p.CreatedAt DESC";

                DataTable dt = DbHelper.ExecuteDataTable(sql);
                if (dt != null)
                {
                    if (litCount != null) litCount.Text = dt.Rows.Count.ToString();

                    decimal total = 0.00m;
                    decimal rowTot;
                    foreach (DataRow r in dt.Rows)
                    {
                        if (r["TotalAmount"] != DBNull.Value && decimal.TryParse(r["TotalAmount"].ToString(), out rowTot))
                        {
                            total += rowTot;
                        }
                    }
                    if (litTotalRev != null) litTotalRev.Text = total.ToString("N2");

                    if (rptPayments != null)
                    {
                        rptPayments.DataSource = dt;
                        rptPayments.DataBind();
                    }
                }
            }
            catch
            {
            }
        }
    }
}
