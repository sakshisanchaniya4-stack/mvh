<%@ Page Title="Home - Stream Blockbuster Movies" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="MovieHub_WebForms.Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <!-- EMBEDDED STYLES: FULL-WINDOW SPAN & ULTRA-SPACIOUS BLOCKBUSTER LAYOUT -->
    <style type="text/css">
        .hero-banner {
            position: relative;
            width: 100%;
            min-height: 580px;
            background-size: cover;
            background-position: center 20%;
            display: flex;
            align-items: center;
            overflow: hidden;
            border-bottom: 1px solid #1c1c1f;
        }

        .hero-overlay {
            position: absolute;
            inset: 0;
            background: linear-gradient(90deg, rgba(9, 9, 11, 0.94) 0%, rgba(9, 9, 11, 0.80) 45%, rgba(9, 9, 11, 0.35) 100%),
                        linear-gradient(0deg, #09090b 0%, transparent 60%);
        }

        .hero-container {
            position: relative;
            z-index: 2;
            max-width: 1780px;
            width: 95%;
            margin: 0 auto;
            padding: 80px 0;
            display: flex;
            flex-direction: column;
            gap: 14px;
            box-sizing: border-box;
        }

        .hero-badges-row {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .hero-pill-badge {
            font-size: 10.5px;
            font-weight: 800;
            text-transform: uppercase;
            letter-spacing: 0.6px;
            padding: 4px 10px;
            border-radius: 4px;
            color: #ffffff;
        }

        .pill-paid {
            background: #450a0a;
            border: 1px solid #7f1d1d;
            color: #fca5a5;
        }

        .pill-new {
            background: #e50914;
            color: #ffffff;
        }

        .hero-main-title {
            font-size: 54px;
            font-weight: 800;
            color: #ffffff;
            letter-spacing: -0.8px;
            line-height: 1.1;
            max-width: 840px;
            margin: 4px 0 0;
            font-family: inherit;
        }

        .hero-meta-line {
            font-size: 15px;
            font-weight: 600;
            color: #d4d4d8;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .hero-stars-box {
            color: #f59e0b;
            font-size: 14.5px;
            font-weight: 700;
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .hero-synopsis {
            font-size: 15px;
            color: #a1a1aa;
            line-height: 1.65;
            max-width: 700px;
            margin: 4px 0 10px;
        }

        .hero-buttons-group {
            display: flex;
            align-items: center;
            gap: 14px;
            margin-top: 8px;
        }

        .btn-hero-watch-red {
            background: #e50914;
            color: #ffffff;
            text-decoration: none;
            padding: 13px 28px;
            border-radius: 6px;
            font-size: 15px;
            font-weight: 800;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            box-shadow: 0 6px 18px rgba(229, 9, 20, 0.4);
            transition: all 0.2s;
            border: none;
            cursor: pointer;
        }

        .btn-hero-watch-red:hover {
            background: #c10711;
            transform: translateY(-2px);
        }

        .btn-hero-details-gray {
            background: rgba(255, 255, 255, 0.08);
            color: #ffffff;
            border: 1px solid rgba(255, 255, 255, 0.2);
            text-decoration: none;
            padding: 13px 26px;
            border-radius: 6px;
            font-size: 15px;
            font-weight: 700;
            transition: all 0.2s;
        }

        .btn-hero-details-gray:hover {
            background: rgba(255, 255, 255, 0.16);
        }

        /* FULL-WINDOW SECTIONS */
        .home-section-wrap {
            max-width: 1780px;
            width: 95%;
            margin: 48px auto;
            padding: 0;
            box-sizing: border-box;
        }

        .section-title-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 22px;
        }

        .section-heading-bar {
            font-size: 26px;
            font-weight: 800;
            color: #ffffff;
            display: flex;
            align-items: center;
            gap: 10px;
            margin: 0;
            font-family: inherit;
        }

        .red-indicator-bar {
            width: 4px;
            height: 24px;
            background: #e50914;
            border-radius: 2px;
            display: inline-block;
        }

        .view-all-red-link {
            color: #e50914;
            text-decoration: none;
            font-size: 14px;
            font-weight: 700;
            transition: opacity 0.2s;
        }

        .view-all-red-link:hover {
            opacity: 0.8;
        }

        /* 6-COLUMN FULL WINDOW GRID */
        .home-6col-grid {
            display: grid;
            grid-template-columns: repeat(6, 1fr);
            gap: 20px;
            width: 100%;
            box-sizing: border-box;
        }

        .home-movie-card {
            background: #141416;
            border: 1px solid #222226;
            border-radius: 10px;
            overflow: hidden;
            display: flex;
            flex-direction: column;
            text-decoration: none;
            color: inherit;
            transition: transform 0.2s ease, border-color 0.2s ease, box-shadow 0.2s ease;
            box-sizing: border-box;
        }

        .home-movie-card:hover {
            transform: translateY(-4px);
            border-color: #333338;
            box-shadow: 0 12px 28px rgba(0, 0, 0, 0.7);
        }

        .home-poster-wrap {
            position: relative;
            width: 100%;
            aspect-ratio: 4 / 5;
            overflow: hidden;
            background: #09090b;
        }

        .home-poster-wrap img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            display: block;
            transition: transform 0.3s ease;
        }

        .home-movie-card:hover .home-poster-wrap img {
            transform: scale(1.04);
        }

        .card-top-tag {
            position: absolute;
            top: 8px;
            right: 8px;
            font-size: 10.5px;
            font-weight: 800;
            text-transform: uppercase;
            padding: 3px 8px;
            border-radius: 4px;
            letter-spacing: 0.5px;
            z-index: 2;
        }

        .tag-red-paid { background: #b91c1c; color: #ffffff; }
        .tag-green-free { background: #15803d; color: #ffffff; }
        .tag-cyan-coming { background: #0284c7; color: #ffffff; }

        .home-card-body {
            padding: 14px 16px 16px;
            display: flex;
            flex-direction: column;
            flex: 1;
            box-sizing: border-box;
        }

        .home-card-title {
            font-size: 15px;
            font-weight: 700;
            color: #ffffff;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
            margin-bottom: 3px;
            font-family: inherit;
        }

        .home-card-subinfo {
            font-size: 12.5px;
            color: #888892;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
            margin-bottom: 6px;
        }

        .home-card-stars {
            font-size: 12.5px;
            font-weight: 700;
            color: #f59e0b;
            margin-bottom: 12px;
            display: flex;
            align-items: center;
            gap: 4px;
        }

        .home-card-bottom-row {
            margin-top: auto;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .home-card-price-text {
            font-size: 14px;
            font-weight: 800;
            color: #ffffff;
        }

        .btn-card-red-view {
            background: #e50914;
            color: #ffffff;
            border: none;
            border-radius: 4px;
            padding: 7px 14px;
            font-size: 12.5px;
            font-weight: 700;
            text-decoration: none;
            transition: background 0.2s;
            cursor: pointer;
            display: inline-block;
        }

        .btn-card-red-view:hover {
            background: #c10711;
        }

        /* 3-COLUMN FULL WINDOW GRID (UPCOMING & REVIEWS) */
        .home-3col-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 24px;
            width: 100%;
            box-sizing: border-box;
        }

        .upcoming-card-item {
            background: #141416;
            border: 1px solid #222226;
            border-radius: 10px;
            overflow: hidden;
            display: flex;
            flex-direction: column;
            text-decoration: none;
            color: inherit;
            transition: transform 0.2s ease, border-color 0.2s ease;
        }

        .upcoming-card-item:hover {
            transform: translateY(-4px);
            border-color: #333338;
        }

        .upcoming-landscape-box {
            position: relative;
            width: 100%;
            aspect-ratio: 16/9;
            overflow: hidden;
            background: #09090b;
        }

        .upcoming-landscape-box img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            display: block;
        }

        .badge-centered-coming {
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            background: #0284c7;
            color: #ffffff;
            font-size: 12px;
            font-weight: 800;
            text-transform: uppercase;
            padding: 6px 14px;
            border-radius: 6px;
            letter-spacing: 0.6px;
            box-shadow: 0 4px 12px rgba(2, 132, 199, 0.4);
        }

        .upcoming-body-pad {
            padding: 16px 18px 18px;
        }

        .upcoming-title-text {
            font-size: 16px;
            font-weight: 700;
            color: #ffffff;
            margin-bottom: 4px;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }

        .upcoming-subinfo-text {
            font-size: 13px;
            color: #888892;
            margin-bottom: 6px;
        }

        .upcoming-release-date {
            font-size: 13px;
            color: #a1a1aa;
            font-weight: 500;
        }

        .home-review-card {
            background: #141416;
            border: 1px solid #222226;
            border-radius: 10px;
            padding: 22px 24px;
            display: flex;
            flex-direction: column;
            gap: 10px;
            transition: border-color 0.2s ease;
        }

        .home-review-card:hover {
            border-color: #333338;
        }

        .review-top-meta {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .review-author-name {
            font-size: 15.5px;
            font-weight: 700;
            color: #ffffff;
        }

        .review-rating-stars {
            color: #f59e0b;
            font-size: 13px;
            font-weight: 700;
        }

        .review-movie-sub {
            font-size: 13px;
            color: #888892;
            margin-top: -6px;
        }

        .review-body-quote {
            font-size: 14px;
            line-height: 1.6;
            color: #d1d5db;
        }

        .review-bottom-date {
            font-size: 12px;
            color: #71717a;
            margin-top: auto;
        }

        @media (max-width: 1400px) {
            .home-6col-grid {
                grid-template-columns: repeat(4, 1fr);
            }
        }

        @media (max-width: 900px) {
            .home-6col-grid {
                grid-template-columns: repeat(3, 1fr);
            }
            .home-3col-grid {
                grid-template-columns: 1fr;
            }
            .hero-main-title {
                font-size: 38px;
            }
        }

        @media (max-width: 600px) {
            .home-6col-grid {
                grid-template-columns: repeat(2, 1fr);
                gap: 12px;
            }
        }
    </style>

    <!-- HERO BANNER (MATCHING SCREENSHOT 1) -->
    <asp:Panel ID="pnlHero" runat="server" CssClass="hero-banner">
        <div class="hero-overlay"></div>
        <div class="hero-container">
            <div class="hero-badges-row">
                <span class="hero-pill-badge pill-paid">PAID</span>
                <span class="hero-pill-badge pill-new">NEW RELEASE</span>
            </div>

            <h1 class="hero-main-title">
                <asp:Literal ID="litHeroTitle" runat="server">Pushpa 2: The Rule</asp:Literal>
            </h1>

            <div class="hero-meta-line">
                <span><asp:Literal ID="litHeroGenre" runat="server">Action/Thriller</asp:Literal></span>
                <span>•</span>
                <span><asp:Literal ID="litHeroLanguage" runat="server">Hindi</asp:Literal></span>
                <span>•</span>
                <span><asp:Literal ID="litHeroReleaseDate" runat="server">05 Dec 2024</asp:Literal></span>
            </div>

            <div class="hero-stars-box">
                <span>&#9733;&#9733;&#9733;&#9733;&#9733;</span>
                <span><asp:Literal ID="litHeroRating" runat="server">4.7</asp:Literal></span>
            </div>

            <p class="hero-synopsis">
                <asp:Literal ID="litHeroDesc" runat="server">
                    Pushpa Raj returns as the fearless red sandalwood smuggler who defies authority and expands his empire. As SP Bhanwar Singh Shekwat vows to bring him down, an explosive battle of egos and power begins.
                </asp:Literal>
            </p>

            <div class="hero-buttons-group">
                <asp:HyperLink ID="lnkHeroWatch" runat="server" CssClass="btn-hero-watch-red">
                    &#9658; Watch Now
                </asp:HyperLink>
                <asp:HyperLink ID="lnkHeroDetails" runat="server" CssClass="btn-hero-details-gray">
                    View Details
                </asp:HyperLink>
            </div>
        </div>
    </asp:Panel>

    <!-- POPULAR MOVIES SECTION (MATCHING SCREENSHOT 2) -->
    <section class="home-section-wrap">
        <div class="section-title-row">
            <h2 class="section-heading-bar">
                <span class="red-indicator-bar"></span> Popular Movies
            </h2>
            <a href="Movies.aspx" class="view-all-red-link">View All &rarr;</a>
        </div>
        <div class="home-6col-grid">
            <asp:Repeater ID="rptPopular" runat="server">
                <ItemTemplate>
                    <a href='MovieDetails.aspx?id=<%# Eval("MovieId") %>' class="home-movie-card">
                        <div class="home-poster-wrap">
                            <span class='card-top-tag <%# Eval("MovieType").ToString() == "FREE" ? "tag-green-free" : (Eval("MovieType").ToString() == "COMING SOON" ? "tag-cyan-coming" : "tag-red-paid") %>'>
                                <%# Eval("MovieType") %>
                            </span>
                            <img src='<%# Eval("ImageUrl") %>' alt='<%# Eval("Title") %>' loading="lazy" onerror="this.onerror=null;this.src='https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?q=80&w=400&auto=format&fit=crop';" />
                        </div>
                        <div class="home-card-body">
                            <div class="home-card-title" title='<%# Eval("Title") %>'><%# Eval("Title") %></div>
                            <div class="home-card-subinfo"><%# Eval("Genre") %> • <%# Eval("Language") %></div>
                            <div class="home-card-stars">
                                &#9733;&#9733;&#9733;&#9733;&#9733; <%# Convert.ToDecimal(Eval("Rating")).ToString("F1") %>
                            </div>
                            <div class="home-card-bottom-row">
                                <span class="home-card-price-text">
                                    <%# Eval("MovieType").ToString() == "FREE" ? "Free" : ("&#8377;" + Convert.ToDecimal(Eval("Price")).ToString("F0")) %>
                                </span>
                                <span class="btn-card-red-view">View Details</span>
                            </div>
                        </div>
                    </a>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </section>

    <!-- NEW RELEASES SECTION (MATCHING SCREENSHOT 3) -->
    <section class="home-section-wrap">
        <div class="section-title-row">
            <h2 class="section-heading-bar">
                <span class="red-indicator-bar"></span> New Releases
            </h2>
            <a href="NewReleases.aspx" class="view-all-red-link">View All &rarr;</a>
        </div>
        <div class="home-6col-grid">
            <asp:Repeater ID="rptNewReleases" runat="server">
                <ItemTemplate>
                    <a href='MovieDetails.aspx?id=<%# Eval("MovieId") %>' class="home-movie-card">
                        <div class="home-poster-wrap">
                            <span class='card-top-tag <%# Eval("MovieType").ToString() == "FREE" ? "tag-green-free" : (Eval("MovieType").ToString() == "COMING SOON" ? "tag-cyan-coming" : "tag-red-paid") %>'>
                                <%# Eval("MovieType") %>
                            </span>
                            <img src='<%# Eval("ImageUrl") %>' alt='<%# Eval("Title") %>' loading="lazy" onerror="this.onerror=null;this.src='https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?q=80&w=400&auto=format&fit=crop';" />
                        </div>
                        <div class="home-card-body">
                            <div class="home-card-title" title='<%# Eval("Title") %>'><%# Eval("Title") %></div>
                            <div class="home-card-subinfo"><%# Eval("Genre") %> • <%# Eval("Language") %></div>
                            <div class="home-card-stars">
                                &#9733;&#9733;&#9733;&#9733;&#9733; <%# Convert.ToDecimal(Eval("Rating")).ToString("F1") %>
                            </div>
                            <div class="home-card-bottom-row">
                                <span class="home-card-price-text">
                                    <%# Eval("MovieType").ToString() == "FREE" ? "Free" : ("&#8377;" + Convert.ToDecimal(Eval("Price")).ToString("F0")) %>
                                </span>
                                <span class="btn-card-red-view">View Details</span>
                            </div>
                        </div>
                    </a>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </section>

    <!-- UPCOMING MOVIES SECTION (MATCHING SCREENSHOT 4) -->
    <section class="home-section-wrap">
        <div class="section-title-row">
            <h2 class="section-heading-bar">
                <span class="red-indicator-bar"></span> Upcoming Movies
            </h2>
            <a href="Movies.aspx?filter=upcoming" class="view-all-red-link">View All &rarr;</a>
        </div>
        <div class="home-3col-grid">
            <asp:Repeater ID="rptUpcoming" runat="server">
                <ItemTemplate>
                    <a href='MovieDetails.aspx?id=<%# Eval("MovieId") %>' class="upcoming-card-item">
                        <div class="upcoming-landscape-box">
                            <span class="badge-centered-coming">COMING SOON</span>
                            <img src='<%# Eval("BannerUrl") != DBNull.Value && !string.IsNullOrWhiteSpace(Eval("BannerUrl").ToString()) ? Eval("BannerUrl") : Eval("ImageUrl") %>' alt='<%# Eval("Title") %>' loading="lazy" onerror="this.onerror=null;this.src='https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?q=80&w=600&auto=format&fit=crop';" />
                        </div>
                        <div class="upcoming-body-pad">
                            <h3 class="upcoming-title-text"><%# Eval("Title") %></h3>
                            <div class="upcoming-subinfo-text"><%# Eval("Genre") %> • <%# Eval("Language") %></div>
                            <div class="upcoming-release-date">Release: <%# Eval("ReleaseDate") %></div>
                        </div>
                    </a>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </section>

    <!-- LATEST REVIEWS SECTION (MATCHING SCREENSHOT 5) -->
    <section class="home-section-wrap" style="margin-bottom: 80px;">
        <div class="section-title-row">
            <h2 class="section-heading-bar">
                <span class="red-indicator-bar"></span> Latest Reviews
            </h2>
        </div>
        <div class="home-3col-grid">
            <asp:Repeater ID="rptReviews" runat="server">
                <ItemTemplate>
                    <div class="home-review-card">
                        <div class="review-top-meta">
                            <span class="review-author-name"><%# Eval("UserName") %></span>
                            <span class="review-rating-stars">&#9733;&#9733;&#9733;&#9733;&#9733; <%# Convert.ToDecimal(Eval("Rating")).ToString("F1") %></span>
                        </div>
                        <div class="review-movie-sub"><%# Eval("Title") %></div>
                        <p class="review-body-quote">
                            "<%# Eval("ReviewText") %>"
                        </p>
                        <span class="review-bottom-date"><%# Eval("ReviewDate") %></span>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </section>
</asp:Content>
