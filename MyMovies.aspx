<%@ Page Title="My Movies" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="MyMovies.aspx.cs" Inherits="MovieHub_WebForms.MyMovies" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <!-- EMBEDDED CSS: ZERO-DEPENDENCY GUARANTEE (EXACT MATCH TO REFERENCE DESIGN) -->
    <style type="text/css">
        .my-movies-container {
            max-width: 1360px;
            margin: 0 auto;
            padding: 30px 4% 80px;
            box-sizing: border-box;
        }

        /* TOP SECTION: PURCHASED MOVIES GRID */
        .purchased-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(260px, 280px));
            gap: 22px;
            margin-bottom: 54px;
        }

        .purchased-card {
            background: #111114;
            border: 1px solid #1c1c22;
            border-radius: 10px;
            overflow: hidden;
            display: flex;
            flex-direction: column;
            transition: transform 0.2s ease, border-color 0.2s ease, box-shadow 0.2s ease;
            box-sizing: border-box;
        }

        .purchased-card:hover {
            transform: translateY(-4px);
            border-color: #33333d;
            box-shadow: 0 12px 28px rgba(0, 0, 0, 0.7);
        }

        .purchased-poster-box {
            width: 100%;
            height: 220px;
            overflow: hidden;
            background: #09090b;
        }

        .purchased-poster-box img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            display: block;
            transition: transform 0.3s ease;
        }

        .purchased-card:hover .purchased-poster-box img {
            transform: scale(1.04);
        }

        .purchased-card-body {
            padding: 14px 16px 16px;
            display: flex;
            flex-direction: column;
            flex: 1;
            box-sizing: border-box;
        }

        .purchased-title {
            font-size: 15px;
            font-weight: 700;
            color: #ffffff;
            margin: 0 0 6px 0;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
            font-family: inherit;
        }

        .purchased-date {
            font-size: 12.5px;
            color: #888892;
            margin-bottom: 16px;
            font-weight: 500;
        }

        .btn-card-watch-now {
            background: #e50914;
            color: #ffffff !important;
            border: none;
            border-radius: 6px;
            padding: 9px 0;
            font-size: 13.5px;
            font-weight: 700;
            text-decoration: none;
            text-align: center;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
            cursor: pointer;
            transition: background 0.2s ease, transform 0.15s ease;
            margin-top: auto;
        }

        .btn-card-watch-now:hover {
            background: #b80710;
            color: #ffffff !important;
            transform: translateY(-1px);
        }

        /* EMPTY LIBRARY STATE */
        .empty-library-box {
            text-align: center;
            padding: 60px 20px;
            background: #111114;
            border-radius: 12px;
            border: 1px solid #1f1f26;
            margin-bottom: 50px;
        }

        /* SECTION HEADER: MY REVIEWS */
        .section-heading-row {
            display: flex;
            align-items: center;
            margin-bottom: 20px;
        }

        .red-accent-bar {
            width: 4px;
            height: 20px;
            background: #e50914;
            border-radius: 2px;
            margin-right: 10px;
            display: inline-block;
        }

        .section-heading-title {
            font-size: 22px;
            font-weight: 800;
            color: #ffffff;
            margin: 0;
            letter-spacing: -0.3px;
        }

        /* REVIEWS TABLE (EXACT MATCH TO REFERENCE) */
        .reviews-table-wrapper {
            background: #111114;
            border: 1px solid #1c1c22;
            border-radius: 10px;
            overflow: hidden;
            margin-bottom: 40px;
            box-sizing: border-box;
        }

        .reviews-table {
            width: 100%;
            border-collapse: collapse;
            text-align: left;
        }

        .reviews-table th {
            background: #141418;
            color: #888892;
            font-size: 12px;
            font-weight: 700;
            letter-spacing: 0.6px;
            text-transform: uppercase;
            padding: 14px 20px;
            border-bottom: 1px solid #1c1c22;
        }

        .reviews-table td {
            padding: 18px 20px;
            border-bottom: 1px solid #18181e;
            vertical-align: middle;
            font-size: 13.5px;
        }

        .reviews-table tr:last-child td {
            border-bottom: none;
        }

        .reviews-table tr:hover td {
            background: rgba(255, 255, 255, 0.015);
        }

        .td-movie-title {
            color: #ffffff;
            font-weight: 700;
            font-size: 14px;
            min-width: 170px;
        }

        .td-rating {
            min-width: 130px;
            white-space: nowrap;
        }

        .stars-yellow {
            color: #f59e0b;
            letter-spacing: 1.5px;
            font-size: 13px;
        }

        .rating-num {
            color: #e4e4e7;
            font-weight: 600;
            font-size: 13px;
            margin-left: 4px;
        }

        .td-review-text {
            color: #d1d5db;
            line-height: 1.5;
            max-width: 480px;
        }

        .td-date {
            color: #888892;
            font-size: 12.5px;
            white-space: nowrap;
            min-width: 110px;
        }

        .td-actions {
            text-align: right;
            white-space: nowrap;
            min-width: 150px;
        }

        /* ACTIONS BUTTONS */
        .btn-act-edit {
            background: #1c1c20;
            border: 1px solid #2a2a32;
            color: #e4e4e7;
            border-radius: 4px;
            padding: 6px 14px;
            font-size: 12px;
            font-weight: 600;
            cursor: pointer;
            margin-right: 6px;
            transition: all 0.2s ease;
            display: inline-block;
        }

        .btn-act-edit:hover {
            background: #27272e;
            color: #ffffff;
            border-color: #3f3f48;
        }

        .btn-act-delete {
            background: #231215;
            border: 1px solid #4a191e;
            color: #f87171;
            border-radius: 4px;
            padding: 6px 14px;
            font-size: 12px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.2s ease;
            display: inline-block;
        }

        .btn-act-delete:hover {
            background: #36151a;
            color: #ef4444;
            border-color: #631d25;
        }

        /* ALERT NOTIFICATION */
        .my-reviews-alert {
            padding: 12px 18px;
            border-radius: 8px;
            font-size: 13.5px;
            margin-bottom: 20px;
            font-weight: 600;
        }

        .alert-success {
            background: rgba(16, 185, 129, 0.15);
            border: 1px solid rgba(16, 185, 129, 0.4);
            color: #34d399;
        }

        .alert-error {
            background: rgba(239, 68, 68, 0.15);
            border: 1px solid rgba(239, 68, 68, 0.4);
            color: #f87171;
        }

        /* EDIT REVIEW MODAL */
        .edit-modal-backdrop {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.78);
            z-index: 9999;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
            box-sizing: border-box;
        }

        .edit-modal-box {
            background: #141417;
            border: 1px solid #272730;
            border-radius: 12px;
            padding: 26px;
            max-width: 500px;
            width: 100%;
            box-shadow: 0 20px 50px rgba(0, 0, 0, 0.85);
            box-sizing: border-box;
        }

        .edit-modal-title {
            font-size: 18px;
            font-weight: 800;
            color: #ffffff;
            margin: 0 0 16px 0;
        }

        .edit-field-group {
            margin-bottom: 16px;
        }

        .edit-field-label {
            display: block;
            color: #888892;
            font-size: 12.5px;
            font-weight: 600;
            margin-bottom: 6px;
        }

        .edit-control-input {
            width: 100%;
            background: #09090b;
            border: 1px solid #272730;
            border-radius: 6px;
            color: #ffffff;
            padding: 10px 12px;
            font-size: 13.5px;
            box-sizing: border-box;
            outline: none;
            font-family: inherit;
        }

        .edit-control-input:focus {
            border-color: #e50914;
        }

        .edit-modal-actions {
            display: flex;
            justify-content: flex-end;
            gap: 10px;
            margin-top: 20px;
        }

        .btn-modal-save {
            background: #e50914;
            color: #ffffff;
            border: none;
            border-radius: 6px;
            padding: 9px 20px;
            font-size: 13.5px;
            font-weight: 700;
            cursor: pointer;
            transition: background 0.2s;
        }

        .btn-modal-save:hover {
            background: #b80710;
        }

        .btn-modal-cancel {
            background: #1c1c20;
            color: #e4e4e7;
            border: 1px solid #2a2a32;
            border-radius: 6px;
            padding: 9px 18px;
            font-size: 13.5px;
            font-weight: 600;
            cursor: pointer;
            transition: background 0.2s;
        }

        .btn-modal-cancel:hover {
            background: #27272e;
        }
    </style>

    <div class="my-movies-container">
        <!-- ALERT MESSAGE -->
        <asp:Panel ID="pnlAlert" runat="server" Visible="false">
            <asp:Literal ID="litAlert" runat="server" />
        </asp:Panel>

        <!-- EMPTY STATE IF USER HAS NO MOVIES -->
        <asp:Panel ID="pnlEmpty" runat="server" Visible="false" CssClass="empty-library-box">
            <div style="font-size:42px; margin-bottom:12px;">&#127916;</div>
            <h2 style="font-size:20px; font-weight:800; color:#fff; margin-bottom:8px;">Your Movie Library is Empty</h2>
            <p style="color:#888892; font-size:14px; margin-bottom:20px;">
                You haven't purchased any movies yet. Explore our blockbuster movies catalog!
            </p>
            <a href="Movies.aspx" class="btn-card-watch-now" style="display:inline-block; padding:10px 24px;">Browse Movies</a>
        </asp:Panel>

        <!-- TOP SECTION: PURCHASED MOVIES GRID (EXACT MATCH TO REFERENCE DESIGN) -->
        <div class="purchased-grid">
            <asp:Repeater ID="rptUserMovies" runat="server">
                <ItemTemplate>
                    <div class="purchased-card">
                        <div class="purchased-poster-box">
                            <img src='<%# Eval("CardImage") %>' alt='<%# Eval("Title") %>' loading="lazy" onerror="this.onerror=null;this.src='https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?q=80&w=400&auto=format&fit=crop';" />
                        </div>
                        <div class="purchased-card-body">
                            <h3 class="purchased-title" title='<%# Eval("Title") %>'><%# Eval("Title") %></h3>
                            <div class="purchased-date">
                                Purchased: <%# FormatPurchasedDate(Eval("AddedAt")) %>
                            </div>
                            <a href='WatchMovie.aspx?id=<%# Eval("MovieId") %>' class="btn-card-watch-now">
                                &#9654; Watch Now
                            </a>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <!-- BOTTOM SECTION: | MY REVIEWS -->
        <div class="section-heading-row">
            <span class="red-accent-bar"></span>
            <h2 class="section-heading-title">My Reviews</h2>
        </div>

        <!-- REVIEWS TABLE (MATCHING SCREENSHOT) -->
        <div class="reviews-table-wrapper">
            <!-- NO REVIEWS STATE -->
            <asp:Panel ID="pnlNoReviews" runat="server" Visible="false" style="text-align:center; padding: 40px 20px; color:#888892;">
                You haven't written any reviews yet. Share your thoughts on movies you've watched!
            </asp:Panel>

            <table class="reviews-table">
                <thead>
                    <tr>
                        <th>MOVIE</th>
                        <th>RATING</th>
                        <th>REVIEW</th>
                        <th>DATE</th>
                        <th style="text-align:right;">ACTIONS</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="rptMyReviews" runat="server" OnItemCommand="rptMyReviews_ItemCommand">
                        <ItemTemplate>
                            <tr>
                                <td class="td-movie-title"><%# Eval("MovieTitle") %></td>
                                <td class="td-rating"><%# FormatStars(Eval("Rating")) %></td>
                                <td class="td-review-text"><%# Eval("ReviewText") %></td>
                                <td class="td-date"><%# Eval("FormattedDate") %></td>
                                <td class="td-actions">
                                    <asp:LinkButton ID="btnEdit" runat="server" CssClass="btn-act-edit" CommandName="EditReview" CommandArgument='<%# Eval("ReviewId") %>'>
                                        Edit
                                    </asp:LinkButton>
                                    <asp:LinkButton ID="btnDelete" runat="server" CssClass="btn-act-delete" CommandName="DeleteReview" CommandArgument='<%# Eval("ReviewId") %>' OnClientClick="return confirm('Are you sure you want to delete this review?');">
                                        Delete
                                    </asp:LinkButton>
                                </td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </tbody>
            </table>
        </div>
    </div>

    <!-- EDIT REVIEW MODAL -->
    <asp:Panel ID="pnlEditModal" runat="server" Visible="false" CssClass="edit-modal-backdrop">
        <div class="edit-modal-box">
            <h3 class="edit-modal-title">Edit Review for <asp:Literal ID="litEditMovieTitle" runat="server" /></h3>
            <asp:HiddenField ID="hfEditReviewId" runat="server" />

            <div class="edit-field-group">
                <label class="edit-field-label">Rating</label>
                <asp:DropDownList ID="ddlEditRating" runat="server" CssClass="edit-control-input">
                    <asp:ListItem Value="5.0">&#9733;&#9733;&#9733;&#9733;&#9733; 5.0 (Masterpiece)</asp:ListItem>
                    <asp:ListItem Value="4.5">&#9733;&#9733;&#9733;&#9733;&#9733; 4.5 (Excellent)</asp:ListItem>
                    <asp:ListItem Value="4.0">&#9733;&#9733;&#9733;&#9733;&#9734; 4.0 (Very Good)</asp:ListItem>
                    <asp:ListItem Value="3.5">&#9733;&#9733;&#9733;&#9734;&#9734; 3.5 (Good)</asp:ListItem>
                    <asp:ListItem Value="3.0">&#9733;&#9733;&#9733;&#9734;&#9734; 3.0 (Average)</asp:ListItem>
                    <asp:ListItem Value="2.0">&#9733;&#9733;&#9734;&#9734;&#9734; 2.0 (Below Average)</asp:ListItem>
                    <asp:ListItem Value="1.0">&#9733;&#9734;&#9734;&#9734;&#9734; 1.0 (Poor)</asp:ListItem>
                </asp:DropDownList>
            </div>

            <div class="edit-field-group">
                <label class="edit-field-label">Review Text</label>
                <asp:TextBox ID="txtEditReviewText" runat="server" TextMode="MultiLine" Rows="4" CssClass="edit-control-input" />
            </div>

            <div class="edit-modal-actions">
                <asp:Button ID="btnCloseEdit" runat="server" Text="Cancel" CssClass="btn-modal-cancel" OnClick="btnCloseEdit_Click" />
                <asp:Button ID="btnSaveEdit" runat="server" Text="Save Changes" CssClass="btn-modal-save" OnClick="btnSaveEdit_Click" />
            </div>
        </div>
    </asp:Panel>
</asp:Content>
