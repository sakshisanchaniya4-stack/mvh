using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace MovieHub_WebForms
{
    public partial class PaymentSuccess : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                int movieId = 0;
                int.TryParse(Request.QueryString["mid"], out movieId);

                string method = Request.QueryString["method"];
                if (string.IsNullOrEmpty(method))
                {
                    method = "UPI";
                }
                litMethod.Text = method;

                string amtStr = Request.QueryString["amt"];

                if (movieId > 0)
                {
                    try
                    {
                        string sql = "SELECT Title, Price FROM dbo.Movies WHERE MovieId = @mid";
                        DataRow row = DbHelper.ExecuteDataRow(sql, new SqlParameter("@mid", movieId));
                        if (row != null)
                        {
                            litMovieTitle.Text = row["Title"].ToString();

                            if (string.IsNullOrEmpty(amtStr))
                            {
                                decimal price = 99;
                                if (row["Price"] != DBNull.Value)
                                {
                                    decimal.TryParse(row["Price"].ToString(), out price);
                                }
                                litAmount.Text = price.ToString("0");
                            }
                            else
                            {
                                litAmount.Text = amtStr;
                            }
                        }
                        else
                        {
                            litMovieTitle.Text = "Stree 2";
                            litAmount.Text = !string.IsNullOrEmpty(amtStr) ? amtStr : "99";
                        }
                    }
                    catch
                    {
                        litMovieTitle.Text = "Stree 2";
                        litAmount.Text = !string.IsNullOrEmpty(amtStr) ? amtStr : "99";
                    }
                }
                else
                {
                    litMovieTitle.Text = "Stree 2";
                    litAmount.Text = !string.IsNullOrEmpty(amtStr) ? amtStr : "99";
                }
            }
        }
    }
}
