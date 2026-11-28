<%@ Page Title="Manage Movies" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="ManageMovies.aspx.cs" Inherits="MovieHub_WebForms.Admin.ManageMovies" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminContent" runat="server">
    <style>
        /* MANAGE MOVIES PAGE STYLES (MATCHING IMAGES 3, 4, 5) */
        .movies-header-row {
            display: flex;
            align-items: flex-start;
            justify-content: space-between;
            margin-bottom: 24px;
        }

        .movies-title {
            font-size: 26px;
            font-weight: 800;
            color: #ffffff;
            margin: 0 0 4px 0;
            letter-spacing: -0.3px;
        }

        .movies-subtitle {
            font-size: 13.5px;
            color: #888890;
        }

        .btn-add-movie-top {
            background: #e50914;
            color: #ffffff !important;
            border: none;
            padding: 10px 22px;
            border-radius: 6px;
            font-size: 13.5px;
            font-weight: 700;
            cursor: pointer;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            transition: background 0.2s, transform 0.1s;
        }

        .btn-add-movie-top:hover {
            background: #b80710;
            transform: translateY(-1px);
        }

        /* SEARCH BAR ROW */
        .search-bar-row {
            margin-bottom: 20px;
        }

        .admin-search-input {
            width: 100%;
            max-width: 320px;
            background: #141417;
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 8px;
            padding: 11px 16px;
            color: #ffffff;
            font-size: 13.5px;
            font-family: inherit;
            outline: none;
            transition: border-color 0.2s;
        }

        .admin-search-input::placeholder {
            color: #55555c;
        }

        .admin-search-input:focus {
            border-color: #e50914;
        }

        /* MOVIES TABLE CONTAINER */
        .movies-table-container {
            background: #141417;
            border: 1px solid rgba(255, 255, 255, 0.06);
            border-radius: 12px;
            overflow: hidden;
            width: 100%;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.4);
        }

        .movies-table {
            width: 100%;
            border-collapse: collapse;
            text-align: left;
        }

        .movies-table th {
            background: #18181c;
            color: #777780;
            font-size: 11.5px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.8px;
            padding: 14px 22px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.06);
        }

        .movies-table td {
            padding: 14px 22px;
            font-size: 13.5px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.04);
            vertical-align: middle;
        }

        .movies-table tr:last-child td {
            border-bottom: none;
        }

        .movies-table tr:hover td {
            background: rgba(255, 255, 255, 0.015);
        }

        .movie-poster-thumb {
            width: 38px;
            height: 52px;
            object-fit: cover;
            border-radius: 4px;
            background: #222;
            display: block;
        }

        /* BADGES */
        .badge-type-paid {
            background: rgba(220, 38, 38, 0.12);
            color: #ef4444;
            border: 1px solid rgba(220, 38, 38, 0.25);
            border-radius: 4px;
            padding: 3px 10px;
            font-size: 11.5px;
            font-weight: 700;
            display: inline-block;
        }

        .badge-type-free {
            background: rgba(16, 185, 129, 0.12);
            color: #10b981;
            border: 1px solid rgba(16, 185, 129, 0.25);
            border-radius: 4px;
            padding: 3px 10px;
            font-size: 11.5px;
            font-weight: 700;
            display: inline-block;
        }

        .badge-type-coming {
            background: rgba(59, 130, 246, 0.12);
            color: #60a5fa;
            border: 1px solid rgba(59, 130, 246, 0.25);
            border-radius: 4px;
            padding: 3px 10px;
            font-size: 11.5px;
            font-weight: 700;
            display: inline-block;
        }

        /* ACTION BUTTONS */
        .btn-action-edit {
            background: #1e3a8a;
            color: #93c5fd !important;
            border: none;
            padding: 5px 14px;
            border-radius: 4px;
            font-size: 12.5px;
            font-weight: 600;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
            transition: background 0.2s;
        }

        .btn-action-edit:hover {
            background: #1d4ed8;
            color: #ffffff !important;
        }

        .btn-action-delete {
            background: #251214;
            border: 1px solid #7f1d1d;
            color: #ef4444 !important;
            padding: 5px 14px;
            border-radius: 4px;
            font-size: 12.5px;
            font-weight: 600;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
            transition: all 0.2s;
        }

        .btn-action-delete:hover {
            background: #3b1317;
            border-color: #dc2626;
            color: #ff6b6b !important;
        }

        /* MODAL (MATCHING IMAGE 5) */
        .movie-modal-backdrop {
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(0, 0, 0, 0.85);
            backdrop-filter: blur(6px);
            z-index: 9999;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        .movie-modal-box {
            background: #151518;
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 14px;
            width: 100%;
            max-width: 520px;
            max-height: 90vh;
            overflow-y: auto;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.7);
            padding: 32px 36px;
            animation: modalFadeIn 0.2s ease-out;
        }

        @keyframes modalFadeIn {
            from { opacity: 0; transform: scale(0.96); }
            to { opacity: 1; transform: scale(1); }
        }

        .modal-title-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 24px;
        }

        .modal-title-text {
            font-size: 22px;
            font-weight: 800;
            color: #ffffff;
            letter-spacing: -0.3px;
        }

        .modal-close-icon {
            background: transparent;
            border: none;
            color: #888;
            font-size: 18px;
            cursor: pointer;
            padding: 4px 8px;
        }
        .modal-close-icon:hover { color: #fff; }

        .modal-form-group {
            display: flex;
            flex-direction: column;
            gap: 6px;
            margin-bottom: 16px;
        }

        .modal-form-group label {
            font-size: 12.5px;
            font-weight: 600;
            color: #cccccc;
        }

        .modal-form-input {
            background: #1c1c20;
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 8px;
            padding: 11px 14px;
            color: #ffffff;
            font-size: 13.5px;
            font-family: inherit;
            outline: none;
            width: 100%;
            box-sizing: border-box;
            transition: border-color 0.2s;
        }

        .modal-form-input::placeholder {
            color: #55555c;
        }

        .modal-form-input:focus {
            border-color: #e50914;
        }

        .btn-modal-submit {
            background: #e50914;
            color: #ffffff;
            border: none;
            border-radius: 8px;
            padding: 13px;
            font-size: 14px;
            font-weight: 700;
            width: 100%;
            cursor: pointer;
            margin-top: 10px;
            transition: background 0.2s;
        }

        .btn-modal-submit:hover {
            background: #b80710;
        }

        /* ALERT NOTIFICATIONS */
        .admin-alert-box {
            padding: 12px 18px;
            border-radius: 8px;
            margin-bottom: 20px;
            font-size: 13.5px;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        .admin-alert-success {
            background: rgba(16, 185, 129, 0.12);
            border: 1px solid rgba(16, 185, 129, 0.3);
            color: #10b981;
        }
        .admin-alert-error {
            background: rgba(220, 38, 38, 0.12);
            border: 1px solid rgba(220, 38, 38, 0.3);
            color: #ef4444;
        }
    </style>

    <!-- HEADER ROW -->
    <div class="movies-header-row">
        <div>
            <h1 class="movies-title">Manage Movies</h1>
            <div class="movies-subtitle"><asp:Literal ID="litCount" runat="server">0</asp:Literal> movies total</div>
        </div>
        <button type="button" class="btn-add-movie-top" onclick="openAddMovieModal();">
            + Add Movie
        </button>
    </div>

    <!-- ALERTS -->
    <asp:Panel ID="pnlSuccess" runat="server" Visible="false">
        <div class="admin-alert-box admin-alert-success">
            <span>✓</span>
            <asp:Literal ID="litSuccess" runat="server" />
        </div>
    </asp:Panel>
    <asp:Panel ID="pnlError" runat="server" Visible="false">
        <div class="admin-alert-box admin-alert-error">
            <span>⚠</span>
            <asp:Literal ID="litError" runat="server" />
        </div>
    </asp:Panel>

    <!-- SEARCH BAR ROW -->
    <div class="search-bar-row">
        <asp:TextBox ID="txtSearch" runat="server" CssClass="admin-search-input" placeholder="Search by movie name..." AutoPostBack="true" OnTextChanged="txtSearch_TextChanged" />
    </div>

    <!-- MOVIES TABLE -->
    <div class="movies-table-container">
        <asp:Repeater ID="rptMovies" runat="server" OnItemCommand="rptMovies_ItemCommand">
            <HeaderTemplate>
                <table class="movies-table">
                    <thead>
                        <tr>
                            <th style="width: 8%;">POSTER</th>
                            <th style="width: 28%;">MOVIE NAME</th>
                            <th style="width: 18%;">GENRE</th>
                            <th style="width: 12%;">LANGUAGE</th>
                            <th style="width: 12%;">TYPE</th>
                            <th style="width: 10%;">PRICE</th>
                            <th style="width: 12%; text-align: right;">ACTIONS</th>
                        </tr>
                    </thead>
                    <tbody>
            </HeaderTemplate>
            <ItemTemplate>
                <tr>
                    <td>
                        <img src='<%# Eval("ImageUrl") %>' alt='<%# Eval("Title") %>' class="movie-poster-thumb" onerror="this.src='https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?q=80&w=300&auto=format&fit=crop';" />
                    </td>
                    <td>
                        <strong style="color:#ffffff; font-size:14px;"><%# Eval("Title") %></strong>
                    </td>
                    <td style="color:#888890;">
                        <%# Eval("Genre") %>
                    </td>
                    <td style="color:#888890;">
                        <%# Eval("Language") %>
                    </td>
                    <td>
                        <span class='<%# FormatTypeBadgeClass(Eval("MovieType")) %>'>
                            <%# Eval("MovieType") %>
                        </span>
                    </td>
                    <td>
                        <%# FormatPrice(Eval("Price"), Eval("MovieType")) %>
                    </td>
                    <td style="text-align: right;">
                        <div style="display:inline-flex; gap:8px; align-items:center;">
                            <asp:LinkButton ID="btnEdit" runat="server" CommandName="EditMovie" CommandArgument='<%# Eval("MovieId") %>' CssClass="btn-action-edit">
                                Edit
                            </asp:LinkButton>
                            <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteMovie" CommandArgument='<%# Eval("MovieId") %>' CssClass="btn-action-delete" OnClientClick="return confirm('Are you sure you want to delete this movie?');">
                                Delete
                            </asp:LinkButton>
                        </div>
                    </td>
                </tr>
            </ItemTemplate>
            <FooterTemplate>
                    </tbody>
                </table>
            </FooterTemplate>
        </asp:Repeater>

        <asp:Panel ID="pnlNoMovies" runat="server" Visible="false" style="padding: 48px; text-align: center; color: #777;">
            <p style="font-size: 14px; margin: 0;">No movies found matching your criteria.</p>
        </asp:Panel>
    </div>

    <!-- ADD / EDIT MOVIE MODAL (MATCHING IMAGE 5) -->
    <div id="movieModalWrapper" class="movie-modal-backdrop" style="display:none;">
        <div class="movie-modal-box">
            <div class="modal-title-row">
                <h2 class="modal-title-text" id="modalHeadingText">Add New Movie</h2>
                <button type="button" class="modal-close-icon" onclick="closeMovieModal();">✕</button>
            </div>

            <asp:HiddenField ID="hfEditMovieId" runat="server" Value="0" />

            <div class="modal-form-group">
                <label>Movie Title</label>
                <asp:TextBox ID="txtMovieTitle" runat="server" CssClass="modal-form-input" placeholder="Enter movie title" />
            </div>

            <div class="modal-form-group">
                <label>Genre</label>
                <asp:TextBox ID="txtGenre" runat="server" CssClass="modal-form-input" placeholder="e.g. Action/Thriller" />
            </div>

            <div class="modal-form-group">
                <label>Language</label>
                <asp:TextBox ID="txtLanguage" runat="server" CssClass="modal-form-input" placeholder="e.g. Hindi, English" />
            </div>

            <div class="modal-form-group">
                <label>Release Date</label>
                <asp:TextBox ID="txtReleaseDate" runat="server" CssClass="modal-form-input" placeholder="DD MMM YYYY" />
            </div>

            <div class="modal-form-group">
                <label>Director</label>
                <asp:TextBox ID="txtDirector" runat="server" CssClass="modal-form-input" placeholder="Director name" />
            </div>

            <div class="modal-form-group">
                <label>Price (₹)</label>
                <asp:TextBox ID="txtPrice" runat="server" CssClass="modal-form-input" placeholder="0 for free" />
            </div>

            <div class="modal-form-group">
                <label>Movie Type</label>
                <asp:DropDownList ID="ddlMovieType" runat="server" CssClass="modal-form-input">
                    <asp:ListItem Value="Free">Free</asp:ListItem>
                    <asp:ListItem Value="Paid">Paid</asp:ListItem>
                    <asp:ListItem Value="Coming Soon">Coming Soon</asp:ListItem>
                </asp:DropDownList>
            </div>

            <div class="modal-form-group">
                <label>Poster Image URL</label>
                <asp:TextBox ID="txtImageUrl" runat="server" CssClass="modal-form-input" placeholder="https://... or image url (optional)" />
            </div>

            <asp:Button ID="btnSaveMovie" runat="server" Text="Save Movie" CssClass="btn-modal-submit" OnClick="btnSaveMovie_Click" />
        </div>
    </div>

    <script type="text/javascript">
        function openAddMovieModal() {
            document.getElementById('<%= hfEditMovieId.ClientID %>').value = "0";
            document.getElementById('modalHeadingText').innerText = "Add New Movie";
            document.getElementById('<%= txtMovieTitle.ClientID %>').value = "";
            document.getElementById('<%= txtGenre.ClientID %>').value = "";
            document.getElementById('<%= txtLanguage.ClientID %>').value = "Hindi";
            document.getElementById('<%= txtReleaseDate.ClientID %>').value = "";
            document.getElementById('<%= txtDirector.ClientID %>').value = "";
            document.getElementById('<%= txtPrice.ClientID %>').value = "0";
            document.getElementById('<%= ddlMovieType.ClientID %>').value = "Free";
            document.getElementById('<%= txtImageUrl.ClientID %>').value = "";
            document.getElementById('movieModalWrapper').style.display = 'flex';
        }

        function openEditModalDirect() {
            document.getElementById('modalHeadingText').innerText = "Edit Movie";
            document.getElementById('movieModalWrapper').style.display = 'flex';
        }

        function closeMovieModal() {
            document.getElementById('movieModalWrapper').style.display = 'none';
        }
    </script>
</asp:Content>
