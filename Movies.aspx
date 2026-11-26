<%@ Page Title="All Movies" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Movies.aspx.cs" Inherits="MovieHub_WebForms.Movies" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <!-- EMBEDDED CSS: ZERO-DEPENDENCY GUARANTEE (IMMUNE TO BROWSER CACHING) -->
    <style type="text/css">
        .movies-page-container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 36px 4% 80px;
            box-sizing: border-box;
        }

        .movies-page-header {
            margin-bottom: 22px;
        }

        .movies-page-title {
            font-size: 34px;
            font-weight: 800;
            color: #ffffff;
            margin: 0 0 4px 0;
            letter-spacing: -0.5px;
            font-family: inherit;
        }

        .movies-page-count {
            color: #888892;
            font-size: 14px;
            font-weight: 500;
        }

        /* FILTER BAR (EXACT MATCH TO REFERENCE DESIGN) */
        .movies-filter-card {
            background: #111113;
            border: 1px solid #1f1f24;
            border-radius: 12px;
            padding: 18px 22px;
            margin-bottom: 32px;
            display: flex;
            align-items: flex-end;
            gap: 16px;
            box-sizing: border-box;
            flex-wrap: wrap;
        }

        .filter-group-search {
            flex: 2.2;
            min-width: 260px;
            display: flex;
            flex-direction: column;
            gap: 6px;
        }

        .filter-group-select {
            flex: 1;
            min-width: 135px;
            display: flex;
            flex-direction: column;
            gap: 6px;
        }

        .filter-group-action {
            display: flex;
            flex-direction: column;
            justify-content: flex-end;
        }

        .filter-field-label {
            color: #71717a;
            font-size: 12.5px;
            font-weight: 500;
        }

        .filter-control-input {
            background: #09090b;
            border: 1px solid #222228;
            color: #ffffff;
            border-radius: 8px;
            padding: 10px 14px;
            font-size: 13.5px;
            font-family: inherit;
            width: 100%;
            box-sizing: border-box;
            outline: none;
            transition: border-color 0.2s ease;
        }

        .filter-control-input:focus {
            border-color: #3f3f48;
        }

        .filter-control-select {
            background: #09090b;
            border: 1px solid #222228;
            color: #ffffff;
            border-radius: 8px;
            padding: 10px 14px;
            font-size: 13.5px;
            font-family: inherit;
            width: 100%;
            box-sizing: border-box;
            outline: none;
            cursor: pointer;
            transition: border-color 0.2s ease;
        }

        .filter-control-select:focus {
            border-color: #3f3f48;
        }

        .filter-control-select option {
            background: #111113;
            color: #ffffff;
        }

        .filter-clear-btn {
            background: #1c1c20;
            border: 1px solid #2a2a32;
            color: #e4e4e7;
            border-radius: 8px;
            padding: 10px 22px;
            font-size: 13.5px;
            font-weight: 600;
            cursor: pointer;
            font-family: inherit;
            transition: all 0.2s ease;
            height: 41px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
        }

        .filter-clear-btn:hover {
            background: #27272e;
            color: #ffffff;
            border-color: #3f3f48;
        }

        /* 6-COLUMN GRID */
        .movies-grid-6col {
            display: grid;
            grid-template-columns: repeat(6, 1fr);
            gap: 18px;
            width: 100%;
            box-sizing: border-box;
        }

        .movie-catalog-card {
            background: #111113;
            border: 1px solid #1c1c22;
            border-radius: 10px;
            overflow: hidden;
            display: flex;
            flex-direction: column;
            text-decoration: none;
            color: inherit;
            transition: transform 0.2s ease, border-color 0.2s ease, box-shadow 0.2s ease;
            box-sizing: border-box;
            cursor: pointer;
        }

        .movie-catalog-card:hover {
            transform: translateY(-4px);
            border-color: #3f3f48;
            box-shadow: 0 12px 28px rgba(0, 0, 0, 0.75);
        }

        .movie-poster-box {
            position: relative;
            width: 100%;
            aspect-ratio: 4 / 5;
            overflow: hidden;
            background: #09090b;
        }

        .movie-poster-box img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            display: block;
            transition: transform 0.3s ease;
        }

        .movie-catalog-card:hover .movie-poster-box img {
            transform: scale(1.04);
        }

        .movie-badge {
            position: absolute;
            top: 8px;
            right: 8px;
            font-size: 10.5px;
            font-weight: 800;
            letter-spacing: 0.5px;
            text-transform: uppercase;
            padding: 3px 8px;
            border-radius: 4px;
            z-index: 2;
        }

        .badge-paid {
            background: #451010;
            color: #ef4444;
            border: 1px solid #7f1d1d;
        }

        .badge-free {
            background: #064e3b;
            color: #10b981;
            border: 1px solid #047857;
        }

        .badge-coming {
            background: #0284c7;
            color: #ffffff;
            border: 1px solid #0369a1;
        }

        .movie-card-content {
            padding: 12px 14px 14px;
            display: flex;
            flex-direction: column;
            flex: 1;
            box-sizing: border-box;
        }

        .movie-card-title {
            font-size: 14.5px;
            font-weight: 700;
            color: #ffffff;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
            margin: 0 0 3px 0;
            font-family: inherit;
        }

        .movie-card-sub {
            font-size: 12px;
            color: #888892;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
            margin-bottom: 6px;
        }

        .movie-card-rating {
            font-size: 12px;
            margin-bottom: 12px;
            display: flex;
            align-items: center;
            gap: 4px;
            min-height: 18px;
        }

        .movie-card-rating .rating-stars {
            color: #f59e0b;
            letter-spacing: 1px;
        }

        .movie-card-rating .rating-val {
            color: #e4e4e7;
            font-weight: 600;
        }

        .movie-card-rating .not-rated {
            color: #71717a;
            font-size: 12px;
        }

        .movie-card-footer {
            margin-top: auto;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .movie-card-price {
            font-size: 13.5px;
            font-weight: 800;
            color: #ffffff;
        }

        .movie-card-price .price-free {
            color: #10b981;
        }

        .btn-card-buy-now {
            background: #e50914;
            color: #ffffff !important;
            border: none;
            border-radius: 5px;
            padding: 6px 13px;
            font-size: 12px;
            font-weight: 700;
            text-decoration: none;
            transition: all 0.2s ease;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            white-space: nowrap;
            box-shadow: 0 2px 8px rgba(229, 9, 20, 0.35);
        }

        .btn-card-buy-now:hover {
            background: #b80710;
            color: #ffffff !important;
            transform: translateY(-1px);
            box-shadow: 0 4px 14px rgba(229, 9, 20, 0.55);
        }

        .btn-card-watch-free {
            background: #059669;
            color: #ffffff !important;
            border: none;
            border-radius: 5px;
            padding: 6px 13px;
            font-size: 12px;
            font-weight: 700;
            text-decoration: none;
            transition: all 0.2s ease;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            white-space: nowrap;
            box-shadow: 0 2px 8px rgba(5, 150, 105, 0.35);
        }

        .btn-card-watch-free:hover {
            background: #047857;
            color: #ffffff !important;
            transform: translateY(-1px);
            box-shadow: 0 4px 14px rgba(5, 150, 105, 0.55);
        }

        .btn-card-watch-now {
            background: #e50914;
            color: #ffffff !important;
            border: none;
            border-radius: 5px;
            padding: 6px 13px;
            font-size: 12px;
            font-weight: 700;
            text-decoration: none;
            transition: all 0.2s ease;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            white-space: nowrap;
            box-shadow: 0 2px 8px rgba(229, 9, 20, 0.35);
        }

        .btn-card-watch-now:hover {
            background: #b80710;
            color: #ffffff !important;
            transform: translateY(-1px);
            box-shadow: 0 4px 14px rgba(229, 9, 20, 0.55);
        }

        .btn-card-view-details {
            background: #18181e;
            color: #d4d4d8;
            border: 1px solid #2a2a34;
            border-radius: 5px;
            padding: 5px 10px;
            font-size: 12px;
            font-weight: 600;
            text-decoration: none;
            transition: all 0.2s ease;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            white-space: nowrap;
        }

        .btn-card-view-details:hover {
            background: #272730;
            color: #ffffff;
            border-color: #3f3f4a;
        }

        .poster-hover-play {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.42);
            display: flex;
            align-items: center;
            justify-content: center;
            opacity: 0;
            transition: opacity 0.2s ease;
            text-decoration: none;
            z-index: 3;
        }

        .movie-catalog-card:hover .poster-hover-play {
            opacity: 1;
        }

        .poster-play-circle {
            width: 44px;
            height: 44px;
            border-radius: 50%;
            background: #e50914;
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: 0 4px 18px rgba(229, 9, 20, 0.7);
            transition: transform 0.2s ease;
        }

        .poster-hover-play:hover .poster-play-circle {
            transform: scale(1.15);
        }

        /* RESPONSIVE */
        @media (max-width: 1200px) {
            .movies-grid-6col {
                grid-template-columns: repeat(4, 1fr);
            }
        }

        @media (max-width: 900px) {
            .movies-filter-card {
                flex-direction: column;
                align-items: stretch;
            }
            .filter-clear-btn {
                width: 100%;
            }
            .movies-grid-6col {
                grid-template-columns: repeat(3, 1fr);
            }
        }

        @media (max-width: 600px) {
            .movies-grid-6col {
                grid-template-columns: repeat(2, 1fr);
                gap: 12px;
            }
        }
    </style>

    <div class="movies-page-container">
        <!-- PAGE TITLE & COUNT -->
        <div class="movies-page-header">
            <h1 class="movies-page-title">All Movies</h1>
            <div class="movies-page-count">
                <asp:Literal ID="litCount" runat="server">0</asp:Literal> movies found
            </div>
        </div>

        <!-- FILTER BAR (MATCHING SCREENSHOT) -->
        <div class="movies-filter-card">
            <!-- SEARCH MOVIE -->
            <div class="filter-group-search">
                <label class="filter-field-label">Search Movie</label>
                <asp:TextBox ID="txtSearch" runat="server" CssClass="filter-control-input" Placeholder="Search by movie name..." AutoPostBack="true" OnTextChanged="btnFilter_Click" />
            </div>

            <!-- GENRE -->
            <div class="filter-group-select">
                <label class="filter-field-label">Genre</label>
                <asp:DropDownList ID="ddlGenre" runat="server" CssClass="filter-control-select" AutoPostBack="true" OnSelectedIndexChanged="btnFilter_Click">
                    <asp:ListItem Value="">All Genres</asp:ListItem>
                    <asp:ListItem Value="Action">Action</asp:ListItem>
                    <asp:ListItem Value="Drama">Drama</asp:ListItem>
                    <asp:ListItem Value="Comedy">Comedy</asp:ListItem>
                    <asp:ListItem Value="Sci-Fi">Sci-Fi</asp:ListItem>
                    <asp:ListItem Value="Thriller">Thriller</asp:ListItem>
                    <asp:ListItem Value="Horror">Horror</asp:ListItem>
                    <asp:ListItem Value="Crime">Crime</asp:ListItem>
                    <asp:ListItem Value="Adventure">Adventure</asp:ListItem>
                    <asp:ListItem Value="Romance">Romance</asp:ListItem>
                </asp:DropDownList>
            </div>

            <!-- LANGUAGE -->
            <div class="filter-group-select">
                <label class="filter-field-label">Language</label>
                <asp:DropDownList ID="ddlLanguage" runat="server" CssClass="filter-control-select" AutoPostBack="true" OnSelectedIndexChanged="btnFilter_Click">
                    <asp:ListItem Value="">All languages</asp:ListItem>
                    <asp:ListItem Value="Hindi">Hindi</asp:ListItem>
                    <asp:ListItem Value="English">English</asp:ListItem>
                    <asp:ListItem Value="Telugu">Telugu</asp:ListItem>
                    <asp:ListItem Value="Tamil">Tamil</asp:ListItem>
                </asp:DropDownList>
            </div>

            <!-- MOVIE TYPE -->
            <div class="filter-group-select">
                <label class="filter-field-label">Movie Type</label>
                <asp:DropDownList ID="ddlType" runat="server" CssClass="filter-control-select" AutoPostBack="true" OnSelectedIndexChanged="btnFilter_Click">
                    <asp:ListItem Value="">All Types</asp:ListItem>
                    <asp:ListItem Value="PAID">PAID</asp:ListItem>
                    <asp:ListItem Value="FREE">FREE</asp:ListItem>
                    <asp:ListItem Value="COMING SOON">COMING SOON</asp:ListItem>
                </asp:DropDownList>
            </div>

            <!-- HIDDEN SORT TO RETAIN DESIGNER COMPATIBILITY -->
            <asp:DropDownList ID="ddlSort" runat="server" Visible="false">
                <asp:ListItem Value="default">Default</asp:ListItem>
            </asp:DropDownList>

            <!-- HIDDEN SEARCH BUTTON (TRIGGERS ON ENTER) -->
            <asp:Button ID="btnSearch" runat="server" OnClick="btnFilter_Click" style="display:none;" />

            <!-- CLEAR BUTTON -->
            <div class="filter-group-action">
                <asp:Button ID="btnReset" runat="server" Text="Clear" CssClass="filter-clear-btn" OnClick="btnReset_Click" />
            </div>
        </div>

        <!-- NO MOVIES FOUND STATE -->
        <asp:Panel ID="pnlNoMovies" runat="server" Visible="false" style="text-align:center; padding: 60px 20px; background:#111113; border-radius:12px; border:1px solid #1f1f24; margin-bottom:40px;">
            <h3 style="font-size:20px; color:#fff; margin-bottom:8px;">No Movies Found</h3>
            <p style="color:#888892; margin-bottom:16px;">Try adjusting your search criteria or clearing filters.</p>
            <asp:LinkButton ID="lnkClear" runat="server" CssClass="btn-card-view-details" OnClick="btnReset_Click">Clear Filters</asp:LinkButton>
        </asp:Panel>

        <!-- 6-COLUMN MOVIES GRID (MATCHING SCREENSHOT) -->
        <div class="movies-grid-6col">
            <asp:Repeater ID="rptMovies" runat="server">
                <ItemTemplate>
                    <div class="movie-catalog-card" onclick="window.location.href='MovieDetails.aspx?id=<%# Eval("MovieId") %>';">
                        <div class="movie-poster-box">
                            <span class='movie-badge <%# GetBadgeClass(Eval("MovieType").ToString()) %>'>
                                <%# Eval("MovieType") %>
                            </span>
                            <img src='<%# Eval("ImageUrl") %>' alt='<%# Eval("Title") %>' loading="lazy" onerror="this.onerror=null;this.src='https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?q=80&w=400&auto=format&fit=crop';" />
                        </div>
                        <div class="movie-card-content">
                            <h3 class="movie-card-title" title='<%# Eval("Title") %>'>
                                <%# Eval("Title") %>
                            </h3>
                            <div class="movie-card-sub"><%# Eval("Genre") %> • <%# Eval("Language") %></div>
                            <div class="movie-card-rating">
                                <%# FormatRating(Eval("Rating")) %>
                            </div>
                            <div class="movie-card-footer">
                                <span class="movie-card-price">
                                    <%# FormatPrice(Eval("MovieType"), Eval("Price")) %>
                                </span>
                                <div style="display:flex; gap:6px; align-items:center;">
                                    <%# RenderActionButtons(Eval("MovieId"), Eval("MovieType"), Eval("Price")) %>
                                </div>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </div>
</asp:Content>
