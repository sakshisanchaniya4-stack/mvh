<%@ Page Title="Stream Movie" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="WatchMovie.aspx.cs" Inherits="MovieHub_WebForms.WatchMovie" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <!-- EMBEDDED CSS: ZERO-DEPENDENCY THEATER STYLING -->
    <style type="text/css">
        .theater-body-dimmed {
            background-color: #050507 !important;
        }

        .theater-container {
            max-width: 1360px;
            margin: 0 auto;
            padding: 24px 4% 80px;
            box-sizing: border-box;
            transition: all 0.3s ease;
        }

        /* TOP NAVIGATION / BREADCRUMB BAR */
        .theater-top-bar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            flex-wrap: wrap;
            gap: 14px;
        }

        .theater-nav-links {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .btn-theater-back {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: #141417;
            border: 1px solid #27272f;
            color: #d4d4d8;
            font-size: 13.5px;
            font-weight: 600;
            padding: 8px 16px;
            border-radius: 8px;
            text-decoration: none;
            transition: all 0.2s ease;
        }

        .btn-theater-back:hover {
            background: #1f1f26;
            color: #ffffff;
            border-color: #3f3f4a;
        }

        .theater-controls-bar {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        /* TAB SWITCHER */
        .player-tabs-wrap {
            display: inline-flex;
            background: #121215;
            padding: 4px;
            border-radius: 10px;
            border: 1px solid #22222a;
        }

        .player-tab-btn {
            background: transparent;
            border: none;
            color: #a1a1aa;
            font-size: 13px;
            font-weight: 600;
            padding: 8px 18px;
            border-radius: 7px;
            cursor: pointer;
            transition: all 0.2s ease;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            font-family: inherit;
        }

        .player-tab-btn.active {
            background: #e50914;
            color: #ffffff;
            box-shadow: 0 2px 10px rgba(229, 9, 20, 0.45);
        }

        .player-tab-btn:hover:not(.active) {
            color: #ffffff;
            background: #1c1c24;
        }

        .btn-theater-light {
            background: #141417;
            border: 1px solid #27272f;
            color: #d4d4d8;
            font-size: 13px;
            font-weight: 600;
            padding: 8px 14px;
            border-radius: 8px;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            font-family: inherit;
            transition: all 0.2s ease;
        }

        .btn-theater-light:hover {
            background: #1f1f26;
            color: #ffffff;
        }

        /* VIDEO STAGE (CINEMA 16:9 SCREEN) */
        .theater-screen-wrapper {
            position: relative;
            width: 100%;
            background: #000000;
            border-radius: 16px;
            overflow: hidden;
            border: 1px solid #22222b;
            box-shadow: 0 25px 60px rgba(0, 0, 0, 0.85);
            margin-bottom: 24px;
        }

        .theater-screen-inner {
            position: relative;
            width: 100%;
            padding-top: 56.25%; /* 16:9 Aspect Ratio */
            background: #000000;
        }

        .player-layer {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            display: none;
        }

        .player-layer.active {
            display: block;
        }

        .player-layer video {
            width: 100%;
            height: 100%;
            object-fit: contain;
            background: #000000;
            outline: none;
        }

        .player-layer iframe {
            width: 100%;
            height: 100%;
            border: none;
            background: #000000;
        }

        /* CUSTOM PLAY OVERLAY FOR SOUND & INSTANT PLAY */
        .video-play-overlay {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.45);
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            cursor: pointer;
            z-index: 10;
            transition: opacity 0.3s ease;
        }

        .video-play-overlay.hidden {
            opacity: 0;
            pointer-events: none;
        }

        .play-big-circle {
            width: 84px;
            height: 84px;
            border-radius: 50%;
            background: #e50914;
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: 0 0 35px rgba(229, 9, 20, 0.7);
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }

        .video-play-overlay:hover .play-big-circle {
            transform: scale(1.1);
            box-shadow: 0 0 50px rgba(229, 9, 20, 0.9);
        }

        .play-big-circle svg {
            width: 36px;
            height: 36px;
            fill: #ffffff;
            margin-left: 5px;
        }

        .play-prompt-text {
            color: #ffffff;
            font-size: 15px;
            font-weight: 700;
            margin-top: 14px;
            letter-spacing: 0.5px;
            text-shadow: 0 2px 10px rgba(0, 0, 0, 0.8);
        }

        /* NOTICE BANNER */
        .theater-notice-banner {
            background: linear-gradient(90deg, rgba(229, 9, 20, 0.15) 0%, rgba(20, 20, 26, 0.8) 100%);
            border: 1px solid rgba(229, 9, 20, 0.4);
            border-radius: 12px;
            padding: 14px 20px;
            margin-bottom: 24px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 12px;
        }

        .notice-text {
            color: #e4e4e7;
            font-size: 14px;
            font-weight: 500;
        }

        .notice-buy-btn {
            background: #e50914;
            color: #ffffff;
            padding: 8px 20px;
            border-radius: 6px;
            font-size: 13.5px;
            font-weight: 700;
            text-decoration: none;
            transition: background 0.2s ease;
        }

        .notice-buy-btn:hover {
            background: #c10711;
            color: #ffffff;
        }

        /* DETAILS 2-COLUMN SECTION */
        .theater-details-grid {
            display: grid;
            grid-template-columns: 1fr 360px;
            gap: 32px;
            align-items: flex-start;
        }

        .theater-main-info {
            background: #111114;
            border: 1px solid #1f1f26;
            border-radius: 14px;
            padding: 28px;
            box-sizing: border-box;
        }

        .title-header-row {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            flex-wrap: wrap;
            gap: 12px;
            margin-bottom: 12px;
        }

        .theater-movie-title {
            font-size: 28px;
            font-weight: 800;
            color: #ffffff;
            margin: 0;
            letter-spacing: -0.4px;
        }

        .status-pill {
            display: inline-block;
            font-size: 11.5px;
            font-weight: 800;
            letter-spacing: 0.6px;
            text-transform: uppercase;
            padding: 4px 10px;
            border-radius: 5px;
        }

        .pill-owned {
            background: #064e3b;
            color: #34d399;
            border: 1px solid #059669;
        }

        .pill-free {
            background: #064e3b;
            color: #10b981;
            border: 1px solid #047857;
        }

        .pill-preview {
            background: #451010;
            color: #f87171;
            border: 1px solid #7f1d1d;
        }

        /* METADATA PILLS ROW */
        .theater-meta-pills {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 20px;
            flex-wrap: wrap;
        }

        .meta-pill-rating {
            background: #1c1c22;
            color: #f59e0b;
            font-size: 13px;
            font-weight: 700;
            padding: 3px 9px;
            border-radius: 5px;
            border: 1px solid #2e2e38;
            display: inline-flex;
            align-items: center;
            gap: 4px;
        }

        .meta-pill-badge {
            background: #18181e;
            color: #a1a1aa;
            font-size: 12.5px;
            font-weight: 600;
            padding: 3px 9px;
            border-radius: 5px;
            border: 1px solid #272730;
        }

        .meta-pill-spec {
            background: #141419;
            color: #22c55e;
            font-size: 12px;
            font-weight: 700;
            padding: 3px 9px;
            border-radius: 5px;
            border: 1px solid #166534;
        }

        .theater-synopsis {
            color: #d1d5db;
            font-size: 14.5px;
            line-height: 1.7;
            margin-bottom: 24px;
        }

        .crew-section {
            border-top: 1px solid #1c1c24;
            padding-top: 18px;
            margin-bottom: 24px;
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 16px;
        }

        .crew-block-label {
            font-size: 12.5px;
            color: #71717a;
            font-weight: 500;
            margin-bottom: 4px;
        }

        .crew-block-val {
            font-size: 14px;
            color: #f4f4f5;
            font-weight: 600;
            line-height: 1.4;
        }

        /* RIGHT SIDEBAR (MORE MOVIES / UP NEXT) */
        .theater-sidebar {
            background: #111114;
            border: 1px solid #1f1f26;
            border-radius: 14px;
            padding: 22px;
            box-sizing: border-box;
        }

        .sidebar-title {
            font-size: 16px;
            font-weight: 800;
            color: #ffffff;
            margin: 0 0 16px 0;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .sidebar-title::before {
            content: '';
            display: inline-block;
            width: 4px;
            height: 16px;
            background: #e50914;
            border-radius: 2px;
        }

        .sidebar-movies-list {
            display: flex;
            flex-direction: column;
            gap: 14px;
        }

        .sidebar-movie-item {
            display: flex;
            gap: 12px;
            align-items: center;
            background: #0a0a0c;
            border: 1px solid #1c1c22;
            border-radius: 8px;
            padding: 8px;
            text-decoration: none;
            color: inherit;
            transition: all 0.2s ease;
        }

        .sidebar-movie-item:hover {
            border-color: #33333d;
            background: #141418;
            transform: translateX(4px);
        }

        .sidebar-thumb {
            width: 60px;
            height: 75px;
            object-fit: cover;
            border-radius: 6px;
            flex-shrink: 0;
        }

        .sidebar-info {
            flex: 1;
            min-width: 0;
        }

        .sidebar-movie-title {
            font-size: 13.5px;
            font-weight: 700;
            color: #ffffff;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
            margin-bottom: 4px;
        }

        .sidebar-sub {
            font-size: 11.5px;
            color: #888892;
            margin-bottom: 4px;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }

        .sidebar-bottom-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .sidebar-rating {
            color: #f59e0b;
            font-size: 11.5px;
            font-weight: 700;
        }

        .sidebar-play-tag {
            color: #e50914;
            font-size: 11.5px;
            font-weight: 700;
        }

        @media (max-width: 960px) {
            .theater-details-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>

    <div class="theater-container" id="theaterContainer">
        <!-- TOP BREADCRUMB & CONTROLS BAR -->
        <div class="theater-top-bar">
            <div class="theater-nav-links">
                <asp:HyperLink ID="lnkBack" runat="server" CssClass="btn-theater-back">
                    &larr; All Movies
                </asp:HyperLink>
                <asp:HyperLink ID="lnkBackDetails" runat="server" CssClass="btn-theater-back">
                    Movie Details
                </asp:HyperLink>
            </div>

            <!-- CONTROLS & TAB SWITCHER -->
            <div class="theater-controls-bar">
                <div class="player-tabs-wrap">
                    <button type="button" class="player-tab-btn <%= IsTrailerDefault ? "" : "active" %>" id="btnTabStream" onclick="switchPlayerMode('stream')">
                        <svg width="14" height="14" viewBox="0 0 24 24" fill="currentColor"><path d="M8 5v14l11-7z"/></svg>
                        <%= StreamTabLabel %>
                    </button>
                    <button type="button" class="player-tab-btn <%= IsTrailerDefault ? "active" : "" %>" id="btnTabTrailer" onclick="switchPlayerMode('trailer')">
                        <svg width="14" height="14" viewBox="0 0 24 24" fill="currentColor"><path d="M19 4H5c-1.11 0-2 .9-2 2v12c0 1.1.89 2 2 2h14c1.1 0 2-.9 2-2V6c0-1.1-.9-2-2-2zm-9 13V7l7 5-7 5z"/></svg>
                        HD Trailer (Free &#8226; 2-3 Min)
                    </button>
                </div>

                <button type="button" class="btn-theater-light" onclick="toggleCinemaLights()" title="Dim/Restore background lights">
                    <span id="lightIcon">&#9790;</span> Lights
                </button>
            </div>
        </div>

        <!-- UNLOCK / PURCHASE NOTICE IF APPLICABLE -->
        <asp:Panel ID="pnlBannerNotice" runat="server" CssClass="theater-notice-banner" Visible="false">
            <div class="notice-text">
                <asp:Literal ID="litNoticeText" runat="server" />
            </div>
            <asp:HyperLink ID="lnkUnlockBuy" runat="server" CssClass="notice-buy-btn">
                Buy Full Movie
            </asp:HyperLink>
        </asp:Panel>

        <!-- CINEMA THEATER SCREEN STAGE -->
        <div class="theater-screen-wrapper">
            <div class="theater-screen-inner">
                <!-- LAYER 1: VIDEO STREAM / YOUTUBE PLAYER -->
                <div class="player-layer <%= IsTrailerDefault ? "" : "active" %>" id="layerStream">
                    <asp:Literal ID="litPlayer" runat="server" />

                    <!-- INTERACTIVE PLAY OVERLAY FOR SOUND GUARANTEE -->
                    <asp:Panel ID="pnlPlayOverlay" runat="server">
                        <div class="video-play-overlay" id="playOverlay" onclick="startVideoPlayback()">
                            <div class="play-big-circle">
                                <svg viewBox="0 0 24 24"><path d="M8 5v14l11-7z"/></svg>
                            </div>
                            <div class="play-prompt-text">&#9654; Click to Play Full Movie (2-3 Hours)</div>
                        </div>
                    </asp:Panel>
                </div>

                <!-- LAYER 2: YOUTUBE TRAILER IFRAME -->
                <div class="player-layer <%= IsTrailerDefault ? "active" : "" %>" id="layerTrailer">
                    <asp:Literal ID="litTrailerIframe" runat="server" />
                </div>
            </div>
        </div>

        <!-- DETAILS 2-COLUMN SECTION -->
        <div class="theater-details-grid">
            <!-- MAIN INFO (LEFT) -->
            <div class="theater-main-info">
                <div class="title-header-row">
                    <h1 class="theater-movie-title">
                        <asp:Literal ID="litTitle" runat="server">Movie Title</asp:Literal>
                    </h1>
                    <span class="status-pill pill-owned" id="tagStatus" runat="server">NOW STREAMING</span>
                </div>

                <!-- METADATA PILLS -->
                <div class="theater-meta-pills">
                    <span class="meta-pill-rating">&#9733; <asp:Literal ID="litRating" runat="server">4.5</asp:Literal></span>
                    <span class="meta-pill-badge"><asp:Literal ID="litReleaseDate" runat="server">2024</asp:Literal></span>
                    <span class="meta-pill-badge"><asp:Literal ID="litGenre" runat="server">Action</asp:Literal></span>
                    <span class="meta-pill-badge"><asp:Literal ID="litLanguage" runat="server">Hindi</asp:Literal></span>
                    <span class="meta-pill-spec">4K Ultra HD</span>
                    <span class="meta-pill-spec">Dolby Atmos 5.1</span>
                </div>

                <!-- SYNOPSIS -->
                <div class="theater-synopsis">
                    <asp:Literal ID="litDescription" runat="server" />
                </div>

                <!-- CREW DETAILS -->
                <div class="crew-section">
                    <div>
                        <div class="crew-block-label">Director</div>
                        <div class="crew-block-val"><asp:Literal ID="litDirector" runat="server">N/A</asp:Literal></div>
                    </div>
                    <div>
                        <div class="crew-block-label">Starring Cast</div>
                        <div class="crew-block-val"><asp:Literal ID="litCast" runat="server">N/A</asp:Literal></div>
                    </div>
                </div>
            </div>

            <!-- UP NEXT / MORE MOVIES (RIGHT) -->
            <div class="theater-sidebar">
                <div class="sidebar-title">More Movies to Watch</div>
                <div class="sidebar-movies-list">
                    <asp:Repeater ID="rptMoreMovies" runat="server">
                        <ItemTemplate>
                            <a href='WatchMovie.aspx?id=<%# Eval("MovieId") %>' class="sidebar-movie-item" title='Watch <%# Eval("Title") %>'>
                                <img src='<%# Eval("ImageUrl") %>' alt='<%# Eval("Title") %>' class="sidebar-thumb" loading="lazy" onerror="this.onerror=null;this.src='https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?q=80&w=400&auto=format&fit=crop';" />
                                <div class="sidebar-info">
                                    <div class="sidebar-movie-title"><%# Eval("Title") %></div>
                                    <div class="sidebar-sub"><%# Eval("Genre") %> • <%# Eval("Language") %></div>
                                    <div class="sidebar-bottom-row">
                                        <span class="sidebar-rating">&#9733; <%# Convert.ToDecimal(Eval("Rating")).ToString("F1") %></span>
                                        <span class="sidebar-play-tag">&#9654; Watch</span>
                                    </div>
                                </div>
                            </a>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </div>
        </div>
    </div>

    <!-- CLIENT JAVASCRIPT: TAB SWITCHER & PLAYER CONTROLS -->
    <script type="text/javascript">
        function switchPlayerMode(mode) {
            var streamLayer = document.getElementById('layerStream');
            var trailerLayer = document.getElementById('layerTrailer');
            var btnStream = document.getElementById('btnTabStream');
            var btnTrailer = document.getElementById('btnTabTrailer');
            var video = document.getElementById('mainVideoPlayer');
            var streamIframe = document.getElementById('mainVideoIframe');
            var trailerIframe = document.getElementById('trailerIframe');

            if (mode === 'stream') {
                streamLayer.classList.add('active');
                trailerLayer.classList.remove('active');
                btnStream.classList.add('active');
                btnTrailer.classList.remove('active');

                // Pause trailer iframe by resetting src or removing autoplay
                if (trailerIframe && trailerIframe.src) {
                    var src = trailerIframe.src;
                    trailerIframe.src = src.replace('&autoplay=1', '').replace('autoplay=1&', '').replace('?autoplay=1', '');
                }

                // If user switched to stream, start stream
                if (video) {
                    video.play().catch(function () { });
                    var overlay = document.getElementById('playOverlay');
                    if (overlay) overlay.classList.add('hidden');
                }

                if (streamIframe && streamIframe.src && streamIframe.src.indexOf('autoplay=1') === -1) {
                    streamIframe.src = streamIframe.src + (streamIframe.src.indexOf('?') > -1 ? '&autoplay=1' : '?autoplay=1');
                }
            } else {
                trailerLayer.classList.add('active');
                streamLayer.classList.remove('active');
                btnTrailer.classList.add('active');
                btnStream.classList.remove('active');

                // Pause video if HTML5
                if (video) {
                    video.pause();
                }

                // Pause stream iframe if YouTube by refreshing src without autoplay
                if (streamIframe && streamIframe.src) {
                    var stSrc = streamIframe.src;
                    streamIframe.src = stSrc.replace('&autoplay=1', '').replace('autoplay=1&', '').replace('?autoplay=1', '');
                }

                // Autoplay trailer
                if (trailerIframe && trailerIframe.src && trailerIframe.src.indexOf('autoplay=1') === -1) {
                    trailerIframe.src = trailerIframe.src + (trailerIframe.src.indexOf('?') > -1 ? '&autoplay=1' : '?autoplay=1');
                }
            }
        }

        function startVideoPlayback() {
            var video = document.getElementById('mainVideoPlayer');
            var overlay = document.getElementById('playOverlay');
            if (video) {
                video.play().then(function () {
                    if (overlay) overlay.classList.add('hidden');
                }).catch(function (err) {
                    console.log("Autoplay with sound prevented, playing muted: " + err);
                    video.muted = true;
                    video.play();
                    if (overlay) overlay.classList.add('hidden');
                });
            }
        }

        // Hide overlay automatically when user uses native player controls
        document.addEventListener('DOMContentLoaded', function () {
            var video = document.getElementById('mainVideoPlayer');
            var overlay = document.getElementById('playOverlay');
            if (video && overlay) {
                video.addEventListener('play', function () {
                    overlay.classList.add('hidden');
                });
                video.addEventListener('pause', function () {
                    // Do not show overlay on normal pause
                });
            }
        });

        var isLightsOff = false;
        function toggleCinemaLights() {
            isLightsOff = !isLightsOff;
            var container = document.getElementById('theaterContainer');
            var icon = document.getElementById('lightIcon');
            if (isLightsOff) {
                document.body.style.backgroundColor = '#020204';
                if (container) container.style.opacity = '1';
                if (icon) icon.innerHTML = '&#9788;';
            } else {
                document.body.style.backgroundColor = '';
                if (container) container.style.opacity = '1';
                if (icon) icon.innerHTML = '&#9790;';
            }
        }
    </script>
</asp:Content>
