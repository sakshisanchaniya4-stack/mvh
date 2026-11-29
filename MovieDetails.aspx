<%@ Page Title="Movie Details" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="MovieDetails.aspx.cs" Inherits="MovieHub_WebForms.MovieDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <!-- EMBEDDED CSS: ZERO-DEPENDENCY GUARANTEE (IMMUNE TO BROWSER CACHING) -->
    <style type="text/css">
        .movie-details-hero {
            position: relative;
            width: 100%;
            min-height: 520px;
            display: flex;
            align-items: center;
            padding: 50px 5% 65px;
            box-sizing: border-box;
            background-color: #09090b;
        }

        .details-wrapper {
            position: relative;
            z-index: 2;
            max-width: 1360px;
            width: 100%;
            margin: 0 auto;
            display: flex;
            gap: 46px;
            align-items: flex-start;
            box-sizing: border-box;
        }

        .details-poster-box {
            flex-shrink: 0;
            width: 285px;
            border-radius: 12px;
            overflow: hidden;
            border: 1px solid rgba(255, 255, 255, 0.12);
            box-shadow: 0 16px 40px rgba(0, 0, 0, 0.75);
            background: #141416;
        }

        .details-poster-box img {
            width: 100%;
            height: 425px;
            object-fit: cover;
            display: block;
            border-radius: 12px;
        }

        .details-info-box {
            flex: 1;
            max-width: 860px;
            padding-top: 6px;
            box-sizing: border-box;
        }

        .details-type-tag {
            display: inline-block;
            padding: 4px 10px;
            border-radius: 4px;
            font-size: 11px;
            font-weight: 800;
            letter-spacing: 0.6px;
            text-transform: uppercase;
        }

        .details-type-tag.paid {
            background: #3b1111;
            color: #f87171;
            border: 1px solid #7f1d1d;
        }

        .details-type-tag.free {
            background: #064e3b;
            color: #34d399;
            border: 1px solid #047857;
        }

        .details-type-tag.coming {
            background: #0c4a6e;
            color: #38bdf8;
            border: 1px solid #0369a1;
        }

        .details-movie-title {
            font-size: 38px;
            font-weight: 800;
            color: #ffffff;
            margin: 12px 0 8px;
            line-height: 1.18;
            letter-spacing: -0.4px;
            font-family: inherit;
        }

        .details-rating-row {
            display: flex;
            align-items: center;
            gap: 8px;
            margin-bottom: 24px;
        }

        .details-stars {
            color: #f59e0b;
            font-size: 15px;
            letter-spacing: 2px;
        }

        .details-rating-val {
            color: #d4d4d8;
            font-size: 14px;
            font-weight: 600;
        }

        .details-meta-grid {
            display: grid;
            grid-template-columns: 240px 1fr;
            row-gap: 16px;
            column-gap: 30px;
            margin-bottom: 16px;
        }

        .details-meta-item {
            display: flex;
            flex-direction: column;
            gap: 4px;
        }

        .details-meta-label {
            color: #71717a;
            font-size: 13px;
            font-weight: 500;
        }

        .details-meta-val {
            color: #ffffff;
            font-size: 15px;
            font-weight: 600;
        }

        .details-cast-section {
            margin-bottom: 22px;
        }

        .details-synopsis {
            color: #a1a1aa;
            font-size: 14.5px;
            line-height: 1.65;
            max-width: 800px;
            margin-bottom: 30px;
        }

        .details-actions-row {
            display: flex;
            align-items: center;
            gap: 14px;
            flex-wrap: wrap;
        }

        .btn-details-trailer {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: #1c1c20;
            border: 1px solid #2e2e34;
            color: #ffffff;
            font-size: 14px;
            font-weight: 600;
            padding: 10px 22px;
            border-radius: 6px;
            text-decoration: none;
            cursor: pointer;
            transition: all 0.2s ease;
        }

        .btn-details-trailer:hover {
            background: #27272e;
            border-color: #3f3f46;
            color: #ffffff;
        }

        .btn-details-buy {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: #e50914;
            border: none;
            color: #ffffff;
            font-size: 14px;
            font-weight: 700;
            padding: 10px 24px;
            border-radius: 6px;
            text-decoration: none;
            cursor: pointer;
            box-shadow: 0 4px 16px rgba(229, 9, 20, 0.45);
            transition: all 0.2s ease;
        }

        .btn-details-buy:hover {
            background: #c10711;
            box-shadow: 0 6px 20px rgba(229, 9, 20, 0.6);
            color: #ffffff;
            transform: translateY(-1px);
        }

        .btn-details-review {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: #1c1c20;
            border: 1px solid #2e2e34;
            color: #ffffff;
            font-size: 14px;
            font-weight: 600;
            padding: 10px 20px;
            border-radius: 6px;
            text-decoration: none;
            cursor: pointer;
            transition: all 0.2s ease;
        }

        .btn-details-review:hover {
            background: #27272e;
            border-color: #3f3f46;
            color: #ffffff;
        }

        /* REVIEWS SECTION */
        .details-reviews-wrap {
            max-width: 1360px;
            margin: 40px auto 80px;
            padding: 0 5%;
            box-sizing: border-box;
        }

        .reviews-grid-layout {
            display: grid;
            grid-template-columns: 1fr 380px;
            gap: 40px;
            align-items: flex-start;
        }

        .review-item-card {
            background: #141416;
            border: 1px solid #1e1e22;
            border-radius: 12px;
            padding: 20px 24px;
            margin-bottom: 16px;
            transition: border-color 0.2s ease;
        }

        .review-item-card:hover {
            border-color: #2e2e34;
        }

        .review-item-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 10px;
        }

        .review-user-info {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .review-user-avatar {
            width: 32px;
            height: 32px;
            border-radius: 50%;
            background: #27272a;
            color: #e4e4e7;
            font-size: 12px;
            font-weight: 700;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .review-user-name {
            color: #ffffff;
            font-size: 14.5px;
            font-weight: 700;
        }

        .review-date-badge {
            color: #71717a;
            font-size: 12px;
            margin-left: 6px;
        }

        .review-stars {
            color: #f59e0b;
            font-size: 13px;
            font-weight: 700;
        }

        .review-comment-text {
            color: #d1d5db;
            font-size: 14px;
            line-height: 1.6;
        }

        .write-review-card {
            background: #141416;
            border: 1px solid #1e1e22;
            border-radius: 12px;
            padding: 24px;
            position: sticky;
            top: 90px;
        }

        .write-review-title {
            color: #ffffff;
            font-size: 18px;
            font-weight: 800;
            margin-bottom: 16px;
        }

        /* TRAILER MODAL */
        .trailer-modal-backdrop {
            position: fixed;
            inset: 0;
            background: rgba(0, 0, 0, 0.85);
            backdrop-filter: blur(8px);
            z-index: 9999;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        .trailer-modal-dialog {
            width: 100%;
            max-width: 900px;
            background: #141416;
            border: 1px solid #27272a;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 25px 60px rgba(0, 0, 0, 0.8);
        }

        .trailer-modal-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 14px 20px;
            border-bottom: 1px solid #222226;
        }

        .trailer-modal-title {
            color: #ffffff;
            font-size: 15px;
            font-weight: 700;
        }

        .trailer-modal-close {
            background: transparent;
            border: none;
            color: #a1a1aa;
            font-size: 26px;
            cursor: pointer;
            line-height: 1;
            padding: 0 4px;
            transition: color 0.2s;
        }

        .trailer-modal-close:hover {
            color: #ffffff;
        }

        .trailer-video-container {
            position: relative;
            padding-bottom: 56.25%; /* 16:9 */
            height: 0;
            overflow: hidden;
            background: #000000;
        }

        .trailer-video-container iframe {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
        }

        @media (max-width: 900px) {
            .details-wrapper {
                flex-direction: column;
                align-items: center;
                text-align: center;
                gap: 30px;
            }
            .details-meta-grid {
                grid-template-columns: 1fr 1fr;
                text-align: left;
            }
            .details-cast-section {
                text-align: left;
            }
            .details-actions-row {
                justify-content: center;
            }
            .reviews-grid-layout {
                grid-template-columns: 1fr;
            }
            .write-review-card {
                position: static;
            }
        }
    </style>

    <!-- HERO BACKDROP SECTION (EXACT MATCH TO REFERENCE DESIGN) -->
    <asp:Panel ID="pnlBackdrop" runat="server" CssClass="movie-details-hero">
        <div class="details-wrapper" style="display: flex; gap: 46px; align-items: flex-start; max-width: 1360px; margin: 0 auto; width: 100%; position: relative; z-index: 2;">
            <!-- POSTER IMAGE (LEFT) -->
            <div class="details-poster-box" style="flex-shrink: 0; width: 285px; border-radius: 12px; overflow: hidden; border: 1px solid rgba(255, 255, 255, 0.12); box-shadow: 0 16px 40px rgba(0, 0, 0, 0.75); background: #141416;">
                <asp:Image ID="imgPoster" runat="server" AlternateText="Movie Poster" onerror="this.onerror=null;this.src='https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?q=80&w=400&auto=format&fit=crop';" style="width: 100%; height: 425px; object-fit: cover; display: block; border-radius: 12px;" />
            </div>

            <!-- MOVIE INFORMATION (RIGHT) -->
            <div class="details-info-box" style="flex: 1; max-width: 860px; padding-top: 6px;">
                <!-- TYPE TAG -->
                <span id="lblMovieType" runat="server" class="details-type-tag paid">PAID</span>

                <!-- TITLE -->
                <h1 class="details-movie-title" style="font-size: 38px; font-weight: 800; color: #ffffff; margin: 12px 0 8px; line-height: 1.18; letter-spacing: -0.4px;">
                    <asp:Literal ID="litTitle" runat="server">Movie Title</asp:Literal>
                </h1>

                <!-- RATING STARS -->
                <div class="details-rating-row" style="display: flex; align-items: center; gap: 8px; margin-bottom: 24px;">
                    <span class="details-stars" style="color: #f59e0b; font-size: 15px; letter-spacing: 2px;">&#9733;&#9733;&#9733;&#9733;&#9733;</span>
                    <span class="details-rating-val" style="color: #d4d4d8; font-size: 14px; font-weight: 600;">
                        <asp:Literal ID="litRating" runat="server">4.6</asp:Literal>
                    </span>
                </div>

                <!-- METADATA 2-COLUMN GRID (GENRE, LANGUAGE, RELEASE DATE, DIRECTOR) -->
                <div class="details-meta-grid" style="display: grid; grid-template-columns: 240px 1fr; row-gap: 16px; column-gap: 30px; margin-bottom: 16px;">
                    <div class="details-meta-item" style="display: flex; flex-direction: column; gap: 4px;">
                        <span class="details-meta-label" style="color: #71717a; font-size: 13px; font-weight: 500;">Genre</span>
                        <span class="details-meta-val" style="color: #ffffff; font-size: 15px; font-weight: 600;"><asp:Literal ID="litGenre" runat="server">-</asp:Literal></span>
                    </div>
                    <div class="details-meta-item" style="display: flex; flex-direction: column; gap: 4px;">
                        <span class="details-meta-label" style="color: #71717a; font-size: 13px; font-weight: 500;">Language</span>
                        <span class="details-meta-val" style="color: #ffffff; font-size: 15px; font-weight: 600;"><asp:Literal ID="litLanguage" runat="server">-</asp:Literal></span>
                    </div>
                    <div class="details-meta-item" style="display: flex; flex-direction: column; gap: 4px;">
                        <span class="details-meta-label" style="color: #71717a; font-size: 13px; font-weight: 500;">Release Date</span>
                        <span class="details-meta-val" style="color: #ffffff; font-size: 15px; font-weight: 600;"><asp:Literal ID="litReleaseDate" runat="server">-</asp:Literal></span>
                    </div>
                    <div class="details-meta-item" style="display: flex; flex-direction: column; gap: 4px;">
                        <span class="details-meta-label" style="color: #71717a; font-size: 13px; font-weight: 500;">Director</span>
                        <span class="details-meta-val" style="color: #ffffff; font-size: 15px; font-weight: 600;"><asp:Literal ID="litDirector" runat="server">N/A</asp:Literal></span>
                    </div>
                </div>

                <!-- CAST SECTION -->
                <div class="details-cast-section" style="margin-bottom: 22px;">
                    <div class="details-meta-label" style="color: #71717a; font-size: 13px; font-weight: 500; margin-bottom: 5px;">Cast</div>
                    <div class="details-meta-val" style="color: #ffffff; font-size: 15px; font-weight: 600; line-height: 1.5;">
                        <asp:Literal ID="litCast" runat="server">N/A</asp:Literal>
                    </div>
                </div>

                <!-- DESCRIPTION SYNOPSIS -->
                <p class="details-synopsis" style="color: #a1a1aa; font-size: 14.5px; line-height: 1.65; max-width: 800px; margin-bottom: 30px;">
                    <asp:Literal ID="litDescription" runat="server">Movie plot description goes here.</asp:Literal>
                </p>

                <!-- ACTION BUTTONS ROW -->
                <div class="details-actions-row" style="display: flex; align-items: center; gap: 14px; flex-wrap: wrap;">
                    <!-- WATCH TRAILER (FREE 2-3 MIN FOR EVERYONE) -->
                    <asp:HyperLink ID="btnTrailer" runat="server" CssClass="btn-details-trailer" ClientIDMode="Static">
                        <svg width="15" height="15" viewBox="0 0 24 24" fill="currentColor" style="display:inline-block; vertical-align:middle; margin-right:4px;"><path d="M8 5v14l11-7z"/></svg>
                        <span>Watch Trailer (Free &#8226; 2-3 Min)</span>
                    </asp:HyperLink>

                    <!-- BUY NOW -->
                    <asp:HyperLink ID="btnBuy" runat="server" CssClass="btn-details-buy">
                        <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="display:inline-block; vertical-align:middle; margin-right:6px;"><rect x="2" y="5" width="20" height="14" rx="2"/><line x1="2" y1="10" x2="22" y2="10"/></svg>
                        <span><asp:Literal ID="litBuyPrice" runat="server">Buy Full Movie &#8211; &#8377;99</asp:Literal></span>
                    </asp:HyperLink>

                    <!-- WATCH MOVIE (FREE / PURCHASED) -->
                    <asp:HyperLink ID="btnWatch" runat="server" CssClass="btn-details-buy" style="background:#059669; box-shadow:0 4px 16px rgba(5,150,105,0.4);" Visible="false">
                        <svg width="16" height="16" viewBox="0 0 24 24" fill="currentColor" style="display:inline-block; vertical-align:middle; margin-right:6px;"><path d="M8 5v14l11-7z"/></svg>
                        <span>Watch Free</span>
                    </asp:HyperLink>

                    <!-- WRITE REVIEW -->
                    <a href="#reviews-section" class="btn-details-review" onclick="focusReviewInput(event);">
                        <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="display:inline-block; vertical-align:middle; margin-right:5px;"><path d="M12 20h9"></path><path d="M16.5 3.5a2.121 2.121 0 0 1 3 3L7 19l-4 1 1-4L16.5 3.5z"></path></svg>
                        <span>Write Review</span>
                    </a>
                </div>
            </div>
        </div>
    </asp:Panel>

    <!-- AUDIENCE REVIEWS SECTION -->
    <div id="reviews-section" class="details-reviews-wrap">
        <div class="section-title-wrap" style="margin-bottom: 24px;">
            <h2 class="section-title">
                <span class="title-accent-bar"></span>Audience Reviews (<asp:Literal ID="litReviewCount" runat="server">0</asp:Literal>)
            </h2>
        </div>

        <div class="reviews-grid-layout">
            <!-- REVIEWS LIST -->
            <div>
                <asp:Panel ID="pnlNoReviews" runat="server" Visible="false" style="padding:36px; background:#141416; border-radius:12px; border:1px solid #1e1e22; color:#8e8e93; text-align:center; font-size:14.5px;">
                    No reviews yet. Be the first to share your thoughts on this movie!
                </asp:Panel>

                <asp:Repeater ID="rptReviews" runat="server">
                    <ItemTemplate>
                        <div class="review-item-card">
                            <div class="review-item-header">
                                <div class="review-user-info">
                                    <div class="review-user-avatar">
                                        <%# Eval("UserName").ToString().Substring(0, 1).ToUpper() %>
                                    </div>
                                    <div>
                                        <span class="review-user-name"><%# Eval("UserName") %></span>
                                        <span class="review-date-badge">• <%# Eval("ReviewDate") %></span>
                                    </div>
                                </div>
                                <div class="review-stars">
                                    &#9733;&#9733;&#9733;&#9733;&#9733; <%# Convert.ToDecimal(Eval("Rating")).ToString("F1") %>
                                </div>
                            </div>
                            <p class="review-comment-text">
                                "<%# Eval("ReviewText") %>"
                            </p>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>

            <!-- WRITE REVIEW CARD -->
            <div>
                <div class="write-review-card" id="review-form-box">
                    <h3 class="write-review-title">Write a Review</h3>

                    <asp:Panel ID="pnlReviewAlert" runat="server" Visible="false">
                        <div class="auth-alert-success" id="divReviewSuccess" runat="server" style="margin-bottom:16px;">
                            <asp:Literal ID="litReviewMsg" runat="server" />
                        </div>
                    </asp:Panel>

                    <asp:Panel ID="pnlReviewForm" runat="server">
                        <div class="form-group" style="margin-bottom:16px;">
                            <label class="form-label">Your Rating</label>
                            <asp:DropDownList ID="ddlRating" runat="server" CssClass="form-control" style="background:#09090b; border:1px solid #27272a; color:#fff; padding:10px 14px; border-radius:6px; width:100%;">
                                <asp:ListItem Value="5.0">&#9733;&#9733;&#9733;&#9733;&#9733; (5.0) Masterpiece</asp:ListItem>
                                <asp:ListItem Value="4.5">&#9733;&#9733;&#9733;&#9733;&#9733; (4.5) Outstanding</asp:ListItem>
                                <asp:ListItem Value="4.0">&#9733;&#9733;&#9733;&#9733;&#9734; (4.0) Very Good</asp:ListItem>
                                <asp:ListItem Value="3.5">&#9733;&#9733;&#9733;&#9734;&#9734; (3.5) Good</asp:ListItem>
                                <asp:ListItem Value="3.0">&#9733;&#9733;&#9733;&#9734;&#9734; (3.0) Average</asp:ListItem>
                                <asp:ListItem Value="2.0">&#9733;&#9733;&#9734;&#9734;&#9734; (2.0) Disappointing</asp:ListItem>
                                <asp:ListItem Value="1.0">&#9733;&#9734;&#9734;&#9734;&#9734; (1.0) Poor</asp:ListItem>
                            </asp:DropDownList>
                        </div>

                        <div class="form-group" style="margin-bottom:18px;">
                            <label class="form-label">Your Review Comment</label>
                            <asp:TextBox ID="txtReviewText" runat="server" TextMode="MultiLine" Rows="4" CssClass="form-control" style="background:#09090b; border:1px solid #27272a; color:#fff; padding:12px; border-radius:6px; width:100%; resize:vertical; font-family:inherit; font-size:14px;" Placeholder="What did you think of the story, acting, direction and music?" />
                        </div>

                        <asp:Button ID="btnSubmitReview" runat="server" Text="Submit Review" CssClass="btn-details-buy" style="width:100%; justify-content:center;" OnClick="btnSubmitReview_Click" />
                    </asp:Panel>

                    <asp:Panel ID="pnlLoginToReview" runat="server" Visible="false">
                        <p style="color:#a1a1aa; font-size:14px; line-height:1.6; margin-bottom:16px;">
                            Please sign in with your Movie Hub account to write and publish a verified review.
                        </p>
                        <a href="Login.aspx" class="btn-details-buy" style="display:inline-flex; width:100%; justify-content:center; text-decoration:none;">Sign In to Review</a>
                    </asp:Panel>
                </div>
            </div>
        </div>
    </div>

    <!-- TRAILER MODAL POPUP -->
    <div id="trailerModal" class="trailer-modal-backdrop" style="display:none;" onclick="closeTrailerModal(event);">
        <div class="trailer-modal-dialog" onclick="event.stopPropagation();">
            <div class="trailer-modal-header">
                <span class="trailer-modal-title">Official Movie Trailer (Free &#8226; 2-3 Min)</span>
                <button type="button" class="trailer-modal-close" onclick="closeTrailerModal();">&times;</button>
            </div>
            <div class="trailer-video-container">
                <iframe id="trailerIframe" src="" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" allowfullscreen referrerpolicy="strict-origin-when-cross-origin"></iframe>
            </div>
        </div>
    </div>

    <!-- CLIENT JAVASCRIPT FOR TRAILER & REVIEW SCROLL -->
    <script type="text/javascript">
        function openTrailer(url) {
            var modal = document.getElementById('trailerModal');
            var iframe = document.getElementById('trailerIframe');
            if (modal && iframe && url) {
                var embedUrl = url;
                if (/^[a-zA-Z0-9_-]{11}$/.test(embedUrl)) {
                    embedUrl = 'https://www.youtube.com/embed/' + embedUrl;
                } else if (embedUrl.indexOf('watch?v=') > -1) {
                    var vId = embedUrl.split('watch?v=')[1].split('&')[0];
                    embedUrl = 'https://www.youtube.com/embed/' + vId;
                } else if (embedUrl.indexOf('youtu.be/') > -1) {
                    var vId = embedUrl.split('youtu.be/')[1].split('?')[0];
                    embedUrl = 'https://www.youtube.com/embed/' + vId;
                }
                embedUrl += (embedUrl.indexOf('?') > -1 ? '&autoplay=1&enablejsapi=1&rel=0' : '?autoplay=1&enablejsapi=1&rel=0');
                iframe.src = embedUrl;
                modal.style.display = 'flex';
                document.body.style.overflow = 'hidden';
            }
        }

        function closeTrailerModal() {
            var modal = document.getElementById('trailerModal');
            var iframe = document.getElementById('trailerIframe');
            if (modal && iframe) {
                iframe.src = '';
                modal.style.display = 'none';
                document.body.style.overflow = '';
            }
        }

        function focusReviewInput(e) {
            if (e) e.preventDefault();
            var revSection = document.getElementById('reviews-section');
            if (revSection) {
                revSection.scrollIntoView({ behavior: 'smooth' });
            }
            var txt = document.getElementById('<%= txtReviewText.ClientID %>');
            if (txt) {
                setTimeout(function () {
                    txt.focus();
                }, 400);
            }
        }

        // Close modal on Escape key
        document.addEventListener('keydown', function (e) {
            if (e.key === 'Escape') {
                closeTrailerModal();
            }
        });
    </script>
</asp:Content>
