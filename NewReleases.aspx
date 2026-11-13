<%@ Page Title="New Releases" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="NewReleases.aspx.cs" Inherits="MovieHub_WebForms.NewReleases" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <!-- EMBEDDED CSS: ZERO-DEPENDENCY GUARANTEE (IMMUNE TO BROWSER CACHING) -->
    <style type="text/css">
        .nr-page-container {
            max-width: 1780px;
            width: 95%;
            margin: 0 auto;
            padding: 36px 0 80px;
            box-sizing: border-box;
        }

        /* HEADER SECTION MATCHING USER SCREENSHOT */
        .nr-header {
            margin-bottom: 28px;
        }

        .nr-title-row {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .nr-title-bar {
            width: 4px;
            height: 32px;
            background: #e50914;
            border-radius: 2px;
            display: inline-block;
        }

        .nr-title {
            font-size: 32px;
            font-weight: 800;
            color: #ffffff;
            margin: 0;
            letter-spacing: -0.5px;
            font-family: inherit;
        }

        .nr-subtitle {
            color: #8e8e93;
            font-size: 14.5px;
            font-weight: 400;
            margin: 8px 0 0 0;
        }

        /* 5-COLUMN GRID MATCHING SCREENSHOT EXACTLY */
        .nr-grid {
            display: grid;
            grid-template-columns: repeat(5, 1fr);
            gap: 22px;
            width: 100%;
            box-sizing: border-box;
        }

        @media (max-width: 1440px) {
            .nr-grid {
                grid-template-columns: repeat(4, 1fr);
                gap: 18px;
            }
        }

        @media (max-width: 1100px) {
            .nr-grid {
                grid-template-columns: repeat(3, 1fr);
                gap: 16px;
            }
        }

        @media (max-width: 768px) {
            .nr-grid {
                grid-template-columns: repeat(2, 1fr);
                gap: 14px;
            }
            .nr-page-container {
                width: 92%;
                padding: 24px 0 60px;
            }
            .nr-title {
                font-size: 26px;
            }
        }

        @media (max-width: 480px) {
            .nr-grid {
                grid-template-columns: 1fr;
            }
        }

        /* MOVIE CARD MATCHING SCREENSHOT */
        .nr-card {
            background: #121215;
            border: 1px solid #1c1c21;
            border-radius: 12px;
            overflow: hidden;
            display: flex;
            flex-direction: column;
            transition: transform 0.25s ease, border-color 0.25s ease, box-shadow 0.25s ease;
            position: relative;
        }

        .nr-card:hover {
            transform: translateY(-5px);
            border-color: rgba(229, 9, 20, 0.45);
            box-shadow: 0 14px 30px rgba(0, 0, 0, 0.65);
        }

        /* POSTER & TOP-LEFT BADGE */
        .nr-poster-box {
            position: relative;
            width: 100%;
            height: 250px;
            overflow: hidden;
            background: #18181c;
            display: block;
        }

        .nr-poster-img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            display: block;
            transition: transform 0.4s ease;
        }

        .nr-card:hover .nr-poster-img {
            transform: scale(1.04);
        }

        /* BADGE PINNED TO TOP-LEFT */
        .nr-badge {
            position: absolute;
            top: 10px;
            left: 10px;
            font-size: 10.5px;
            font-weight: 800;
            letter-spacing: 0.5px;
            text-transform: uppercase;
            padding: 3px 8px;
            border-radius: 4px;
            z-index: 2;
            line-height: 1.2;
        }

        .badge-paid {
            background: #3f0d12;
            color: #f87171;
            border: 1px solid rgba(248, 113, 113, 0.25);
        }

        .badge-free {
            background: #064e3b;
            color: #34d399;
            border: 1px solid rgba(52, 211, 153, 0.25);
        }

        .badge-coming {
            background: #082f49;
            color: #38bdf8;
            border: 1px solid rgba(56, 189, 248, 0.25);
        }

        /* CARD BODY */
        .nr-body {
            padding: 16px;
            display: flex;
            flex-direction: column;
            flex-grow: 1;
            background: #121215;
        }

        .nr-title-link {
            font-size: 16.5px;
            font-weight: 700;
            color: #ffffff;
            text-decoration: none;
            line-height: 1.3;
            margin-bottom: 5px;
            display: -webkit-box;
            -webkit-line-clamp: 1;
            -webkit-box-orient: vertical;
            overflow: hidden;
            transition: color 0.2s ease;
        }

        .nr-title-link:hover {
            color: #e50914;
        }

        .nr-genre-lang {
            font-size: 13px;
            color: #8e8e93;
            margin-bottom: 8px;
            display: -webkit-box;
            -webkit-line-clamp: 1;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }

        /* CALENDAR ROW */
        .nr-date-row {
            display: flex;
            align-items: center;
            gap: 6px;
            font-size: 12.5px;
            color: #9ca3af;
            margin-bottom: 9px;
        }

        .nr-date-icon {
            width: 14px;
            height: 14px;
            flex-shrink: 0;
            vertical-align: middle;
        }

        /* RATING ROW */
        .nr-rating-row {
            display: flex;
            align-items: center;
            gap: 6px;
            margin-bottom: 16px;
        }

        .nr-stars {
            color: #f59e0b;
            font-size: 13.5px;
            letter-spacing: 1px;
        }

        .nr-rating-val {
            font-size: 13px;
            font-weight: 600;
            color: #d4d4d8;
        }

        /* BOTTOM ROW WITH PRICE & BUY NOW BUTTON */
        .nr-bottom-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-top: auto;
            padding-top: 4px;
        }

        .nr-price {
            font-size: 17px;
            font-weight: 700;
            color: #ffffff;
        }

        .nr-price-free {
            font-size: 16px;
            font-weight: 700;
            color: #34d399;
        }

        .btn-nr-buy {
            background: #e50914;
            color: #ffffff;
            text-decoration: none;
            font-size: 13px;
            font-weight: 700;
            padding: 7px 18px;
            border-radius: 6px;
            transition: background 0.2s ease, transform 0.15s ease;
            display: inline-block;
            text-align: center;
            line-height: 1.3;
            border: none;
            cursor: pointer;
        }

        .btn-nr-buy:hover {
            background: #b91c1c;
            transform: translateY(-1px);
            color: #ffffff;
        }

        .btn-nr-watch {
            background: #059669;
            color: #ffffff;
            text-decoration: none;
            font-size: 13px;
            font-weight: 700;
            padding: 7px 18px;
            border-radius: 6px;
            transition: background 0.2s ease, transform 0.15s ease;
            display: inline-block;
            text-align: center;
            line-height: 1.3;
        }

        .btn-nr-watch:hover {
            background: #047857;
            transform: translateY(-1px);
            color: #ffffff;
        }

        /* EMPTY STATE */
        .nr-empty-state {
            background: #121215;
            border: 1px solid #1c1c21;
            border-radius: 12px;
            padding: 60px 20px;
            text-align: center;
            color: #8e8e93;
            font-size: 16px;
        }
    </style>

    <div class="nr-page-container">
        <!-- HEADER -->
        <div class="nr-header">
            <div class="nr-title-row">
                <span class="nr-title-bar"></span>
                <h1 class="nr-title">New Releases</h1>
            </div>
            <p class="nr-subtitle">Latest movies released in 2024–2025</p>
        </div>

        <!-- 5-COLUMN MOVIES GRID -->
        <div class="nr-grid">
            <asp:Repeater ID="rptNewReleases" runat="server">
                <ItemTemplate>
                    <div class="nr-card" onclick="window.location.href='MovieDetails.aspx?id=<%# Eval("MovieId") %>';" style="cursor:pointer;">
                        <!-- POSTER WITH TOP-LEFT BADGE -->
                        <a href='MovieDetails.aspx?id=<%# Eval("MovieId") %>' class="nr-poster-box">
                            <span class='nr-badge <%# GetBadgeClass(Eval("MovieType").ToString()) %>'>
                                <%# Eval("MovieType") %>
                            </span>
                            <img class="nr-poster-img" src='<%# Eval("ImageUrl") %>' alt='<%# Eval("Title") %>' loading="lazy" onerror="this.onerror=null;this.src='https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?q=80&w=400&auto=format&fit=crop';" />
                        </a>

                        <!-- CARD BODY -->
                        <div class="nr-body">
                            <!-- TITLE -->
                            <a href='MovieDetails.aspx?id=<%# Eval("MovieId") %>' class="nr-title-link" title='<%# Eval("Title") %>'>
                                <%# Eval("Title") %>
                            </a>

                            <!-- GENRE & LANGUAGE -->
                            <div class="nr-genre-lang">
                                <%# Eval("Genre") %> • <%# Eval("Language") %>
                            </div>

                            <!-- RELEASE DATE WITH CALENDAR SVG -->
                            <div class="nr-date-row">
                                <svg class="nr-date-icon" viewBox="0 0 20 20" fill="none" xmlns="http://www.w3.org/2000/svg">
                                    <rect x="2" y="3.5" width="16" height="14.5" rx="3" fill="#1e293b" stroke="#3b82f6" stroke-width="1.6"/>
                                    <path d="M2 7.5H18" stroke="#3b82f6" stroke-width="1.6"/>
                                    <path d="M6 2V4.5" stroke="#60a5fa" stroke-width="1.8" stroke-linecap="round"/>
                                    <path d="M14 2V4.5" stroke="#60a5fa" stroke-width="1.8" stroke-linecap="round"/>
                                    <circle cx="6" cy="11" r="0.9" fill="#93c5fd"/>
                                    <circle cx="10" cy="11" r="0.9" fill="#93c5fd"/>
                                    <circle cx="14" cy="11" r="0.9" fill="#93c5fd"/>
                                    <circle cx="6" cy="14.5" r="0.9" fill="#93c5fd"/>
                                    <circle cx="10" cy="14.5" r="0.9" fill="#93c5fd"/>
                                    <circle cx="14" cy="14.5" r="0.9" fill="#93c5fd"/>
                                </svg>
                                <span><%# FormatReleaseDate(Eval("ReleaseDate")) %></span>
                            </div>

                            <!-- STAR RATING -->
                            <div class="nr-rating-row">
                                <%# FormatRating(Eval("Rating")) %>
                            </div>

                            <!-- PRICE & BUY NOW / WATCH NOW BUTTON -->
                            <div class="nr-bottom-row">
                                <%# FormatPrice(Eval("MovieType"), Eval("Price")) %>
                                <%# GetActionButton(Convert.ToInt32(Eval("MovieId")), Eval("MovieType").ToString(), Eval("Price")) %>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <!-- EMPTY STATE PANEL -->
        <asp:Panel ID="pnlNoMovies" runat="server" Visible="false" CssClass="nr-empty-state">
            No new releases found at this moment. Please check back soon!
        </asp:Panel>
    </div>
</asp:Content>
