using System;
using System.Collections.Generic;
using System.Text.RegularExpressions;

namespace MovieHub_WebForms
{
    public static class TrailerHelper
    {
        private static readonly Dictionary<string, string> VerifiedTrailers = new Dictionary<string, string>(StringComparer.OrdinalIgnoreCase)
        {
            { "Game Changer", "QSu9-DBjMPI" },
            { "Toxic: A Fairy Tale for Grown-ups", "JKa05nyUmuQ" },
            { "Alpha", "vqu4z34wENw" },
            { "War 2", "6amIq_mP4xM" },
            { "Kalki 2898 AD – Part 2", "kQDd1AhGIHk" },
            { "Kalki 2898 AD", "kQDd1AhGIHk" },
            { "Pushpa 2: The Rule", "1kVK0MZlbI4" },
            { "Don 3", "vqu4z34wENw" },
            { "Maidaan", "JRXjRVmjg0g" },
            { "Crew", "3uvfq4Cu8R8" },
            { "Maharaja", "Otcr-vRuaQs" },
            { "Bad Newz", "Ujb2c508yw0" },
            { "Interstellar", "zSWdZVtXT7E" },
            { "The Dark Knight", "EXeTwQWrcwY" },
            { "Pathaan", "vqu4z34wENw" },
            { "Salaar: Part 1 – Ceasefire", "4GPvYMKtrtI" },
            { "Animal", "Dydmpfo68DA" },
            { "Fighter", "6amIq_mP4xM" },
            { "RRR", "NgBoMJy386M" },
            { "John Wick: Chapter 4", "qEVUtrk8_B4" }
        };

        private static readonly HashSet<string> BrokenIds = new HashSet<string>(StringComparer.OrdinalIgnoreCase)
        {
            "7V22uN9iL6s", "8KqM_yHw_E4", "8xN27R4c_sM", "tQ0mzXZvmGs", "k_U8x71f3Xw",
            "g3JUbgOIxSc", "C_b-1lVpZk8", "ScMzIvxBSi4", "73_Bu9s226E", "KVnheBRey2g",
            "lA_U0b4W4Qc", "7-zFw27W_44", "kR6aV5Xv3_U", "Xh_u59g-m5A", "07hZgT5b8oQ",
            "jxCRlebieWc", "c3U51LdGjR8", "TqHn_15t74E", "OMbkJq04s8E", "F3zWw4M94eE",
            "IHQQK4rB_x0", "s5R5r7h2WfI", "W3W60qZ7l8U", "8a4Mh8j2Lp8", "fV7iYv6w364",
            "4rgIUv45_0g"
        };

        private const string DefaultWorkingId = "QSu9-DBjMPI";

        public static string ExtractVideoId(string url)
        {
            if (string.IsNullOrWhiteSpace(url)) return null;

            url = url.Trim();

            // Already a plain 11-char YouTube ID
            if (Regex.IsMatch(url, @"^[a-zA-Z0-9_-]{11}$"))
                return url;

            // standard: youtube.com/watch?v=ID
            var m = Regex.Match(url, @"(?:v=|\/embed\/|\/shorts\/|\/v\/|youtu\.be\/|\/e\/|watch\?v%3D|watch\?feature=player_embedded&v=)([a-zA-Z0-9_-]{11})");
            if (m.Success)
                return m.Groups[1].Value;

            return null;
        }

        public static string GetSafeTrailerUrl(string rawUrl, string movieTitle = null)
        {
            string verifiedId;
            if (!string.IsNullOrWhiteSpace(movieTitle) &&
                VerifiedTrailers.TryGetValue(movieTitle.Trim(), out verifiedId))
            {
                return string.Format("https://www.youtube-nocookie.com/embed/{0}?rel=0&autoplay=1", verifiedId);
            }

            string extractedId = ExtractVideoId(rawUrl);

            if (!string.IsNullOrEmpty(extractedId) && !BrokenIds.Contains(extractedId))
            {
                return string.Format("https://www.youtube-nocookie.com/embed/{0}?rel=0&autoplay=1", extractedId);
            }

            return string.Format("https://www.youtube-nocookie.com/embed/{0}?rel=0&autoplay=1", DefaultWorkingId);
        }
    }
}
