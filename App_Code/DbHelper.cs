using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Security.Cryptography;
using System.Text;

namespace MovieHub_WebForms
{
    public static class DbHelper
    {
        private static string _connectionString;

        public static string GetConnectionString()
        {
            if (string.IsNullOrEmpty(_connectionString))
            {
                var connSetting = ConfigurationManager.ConnectionStrings["MovieHubDb"];
                if (connSetting != null && !string.IsNullOrWhiteSpace(connSetting.ConnectionString))
                {
                    _connectionString = connSetting.ConnectionString;
                }
                else
                {
                    _connectionString = "Server=(localdb)\\mssqllocaldb;Database=MovieHubDb;Trusted_Connection=True;MultipleActiveResultSets=true;TrustServerCertificate=True";
                }
            }
            return _connectionString;
        }

        public static SqlConnection GetConnection()
        {
            var conn = new SqlConnection(GetConnectionString());
            if (conn.State != ConnectionState.Open)
            {
                conn.Open();
            }
            return conn;
        }

        public static DataTable ExecuteDataTable(string sql, params SqlParameter[] parameters)
        {
            var dt = new DataTable();
            using (var conn = GetConnection())
            {
                using (var cmd = new SqlCommand(sql, conn))
                {
                    if (parameters != null && parameters.Length > 0)
                    {
                        cmd.Parameters.AddRange(parameters);
                    }
                    using (var da = new SqlDataAdapter(cmd))
                    {
                        da.Fill(dt);
                    }
                }
            }
            return dt;
        }

        public static DataRow ExecuteDataRow(string sql, params SqlParameter[] parameters)
        {
            var dt = ExecuteDataTable(sql, parameters);
            if (dt.Rows.Count > 0)
            {
                return dt.Rows[0];
            }
            return null;
        }

        public static int ExecuteNonQuery(string sql, params SqlParameter[] parameters)
        {
            using (var conn = GetConnection())
            {
                using (var cmd = new SqlCommand(sql, conn))
                {
                    if (parameters != null && parameters.Length > 0)
                    {
                        cmd.Parameters.AddRange(parameters);
                    }
                    return cmd.ExecuteNonQuery();
                }
            }
        }

        public static object ExecuteScalar(string sql, params SqlParameter[] parameters)
        {
            using (var conn = GetConnection())
            {
                using (var cmd = new SqlCommand(sql, conn))
                {
                    if (parameters != null && parameters.Length > 0)
                    {
                        cmd.Parameters.AddRange(parameters);
                    }
                    return cmd.ExecuteScalar();
                }
            }
        }

        // ==========================================
        // PASSWORD HASHING (Supports SHA256 and SHA1)
        // ==========================================
        private const int SaltSize = 16;
        private const int KeySize = 32;
        private const int Iterations = 100000;
        private const char Delimiter = ';';

        public static string HashPassword(string password)
        {
            if (string.IsNullOrEmpty(password)) return string.Empty;

            byte[] salt = new byte[SaltSize];
            using (var rng = RandomNumberGenerator.Create())
            {
                rng.GetBytes(salt);
            }

            using (var pbkdf2 = new Rfc2898DeriveBytes(password, salt, Iterations, HashAlgorithmName.SHA256))
            {
                byte[] hash = pbkdf2.GetBytes(KeySize);
                return string.Join(Delimiter.ToString(), Convert.ToBase64String(salt), Convert.ToBase64String(hash));
            }
        }

        public static bool VerifyPassword(string password, string hashedPassword)
        {
            if (string.IsNullOrWhiteSpace(hashedPassword) || string.IsNullOrWhiteSpace(password))
            {
                return false;
            }

            // Plain-text fallback for seed or legacy passwords
            if (hashedPassword == password)
            {
                return true;
            }

            string[] parts = hashedPassword.Split(Delimiter);
            if (parts.Length != 2)
            {
                return false;
            }

            try
            {
                byte[] salt = Convert.FromBase64String(parts[0]);
                byte[] hash = Convert.FromBase64String(parts[1]);

                // 1. Try HMAC-SHA256 first (standard modern format used in DbInitializer and PasswordService)
                try
                {
                    using (var pbkdf2 = new Rfc2898DeriveBytes(password, salt, Iterations, HashAlgorithmName.SHA256))
                    {
                        byte[] computedHash = pbkdf2.GetBytes(KeySize);
                        if (hash.Length == computedHash.Length)
                        {
                            int diff = 0;
                            for (int i = 0; i < hash.Length; i++)
                            {
                                diff |= hash[i] ^ computedHash[i];
                            }
                            if (diff == 0) return true;
                        }
                    }
                }
                catch { }

                // 2. Try HMAC-SHA1 fallback (.NET Framework legacy default)
                try
                {
                    using (var pbkdf2 = new Rfc2898DeriveBytes(password, salt, Iterations))
                    {
                        byte[] computedHash = pbkdf2.GetBytes(KeySize);
                        if (hash.Length == computedHash.Length)
                        {
                            int diff = 0;
                            for (int i = 0; i < hash.Length; i++)
                            {
                                diff |= hash[i] ^ computedHash[i];
                            }
                            if (diff == 0) return true;
                        }
                    }
                }
                catch { }

                return false;
            }
            catch
            {
                return false;
            }
        }

        public static void SyncMovieGenres(int movieId, string genreText)
        {
            if (movieId <= 0 || string.IsNullOrWhiteSpace(genreText)) return;
            try
            {
                string movieTitle = "";
                object titleObj = ExecuteScalar("SELECT Title FROM dbo.Movies WHERE MovieId = @mid", new SqlParameter("@mid", movieId));
                if (titleObj != null && titleObj != DBNull.Value)
                {
                    movieTitle = titleObj.ToString();
                }

                DataTable dtGenres = ExecuteDataTable("SELECT GenreId, Name FROM dbo.Genres");
                var genreDict = new System.Collections.Generic.Dictionary<int, string>();
                var matchedGenreIds = new System.Collections.Generic.HashSet<int>();

                string lowerGenreText = genreText.ToLowerInvariant();
                foreach (DataRow row in dtGenres.Rows)
                {
                    int gid = Convert.ToInt32(row["GenreId"]);
                    string gname = row["Name"].ToString();
                    genreDict[gid] = gname;

                    if (lowerGenreText.Contains(gname.ToLowerInvariant()))
                    {
                        matchedGenreIds.Add(gid);
                    }
                }

                if (lowerGenreText.Contains("spy")) { matchedGenreIds.Add(1); matchedGenreIds.Add(4); }
                if (lowerGenreText.Contains("mystery")) { matchedGenreIds.Add(4); matchedGenreIds.Add(9); }
                if (lowerGenreText.Contains("sports")) { matchedGenreIds.Add(10); matchedGenreIds.Add(2); }
                if (lowerGenreText.Contains("heist")) { matchedGenreIds.Add(9); matchedGenreIds.Add(3); }
                if (lowerGenreText.Contains("historical")) { matchedGenreIds.Add(2); matchedGenreIds.Add(8); }
                if (lowerGenreText.Contains("political")) { matchedGenreIds.Add(2); }

                if (matchedGenreIds.Count == 0)
                {
                    matchedGenreIds.Add(1);
                }

                using (var conn = GetConnection())
                {
                    using (var delCmd = new SqlCommand("DELETE FROM dbo.MovieGenres WHERE MovieId = @mid", conn))
                    {
                        delCmd.Parameters.AddWithValue("@mid", movieId);
                        delCmd.ExecuteNonQuery();
                    }

                    foreach (int gid in matchedGenreIds)
                    {
                        string gName = genreDict.ContainsKey(gid) ? genreDict[gid] : "Action";
                        using (var insCmd = new SqlCommand("INSERT INTO dbo.MovieGenres (MovieId, GenreId, MovieTitle, GenreName) VALUES (@mid, @gid, @mtitle, @gname)", conn))
                        {
                            insCmd.Parameters.AddWithValue("@mid", movieId);
                            insCmd.Parameters.AddWithValue("@gid", gid);
                            insCmd.Parameters.AddWithValue("@mtitle", string.IsNullOrEmpty(movieTitle) ? (object)DBNull.Value : movieTitle);
                            insCmd.Parameters.AddWithValue("@gname", gName);
                            insCmd.ExecuteNonQuery();
                        }
                    }
                }
            }
            catch { }
        }
    }
}
