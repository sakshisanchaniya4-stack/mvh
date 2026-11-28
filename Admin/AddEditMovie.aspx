<%@ Page Title="Add / Edit Movie" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="AddEditMovie.aspx.cs" Inherits="MovieHub_WebForms.Admin.AddEditMovie" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminContent" runat="server">
    <div style="max-width: 900px; margin: 0 auto;">
        <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:20px;">
            <h2 style="font-size:22px; font-weight:800; color:#fff;">
                <asp:Literal ID="litFormTitle" runat="server">Add New Movie</asp:Literal>
            </h2>
            <a href="ManageMovies.aspx" class="btn-action-sm btn-edit">&larr; Back to Catalog</a>
        </div>

        <!-- ALERT -->
        <asp:Panel ID="pnlAlert" runat="server" Visible="false">
            <div class="auth-alert-success" id="divAlert" runat="server">
                <asp:Literal ID="litAlert" runat="server" />
            </div>
        </asp:Panel>

        <div class="admin-card" style="padding: 28px;">
            <div style="display:grid; grid-template-columns: 1fr 1fr; gap: 20px;">
                <div class="form-group" style="grid-column: span 2;">
                    <label class="form-label">Movie Title *</label>
                    <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control" Placeholder="e.g. Inception" />
                </div>

                <div class="form-group">
                    <label class="form-label">Genre(s) *</label>
                    <asp:TextBox ID="txtGenre" runat="server" CssClass="form-control" Placeholder="e.g. Action, Sci-Fi" />
                </div>

                <div class="form-group">
                    <label class="form-label">Language *</label>
                    <asp:DropDownList ID="ddlLanguage" runat="server" CssClass="form-control">
                        <asp:ListItem Value="Hindi">Hindi</asp:ListItem>
                        <asp:ListItem Value="English">English</asp:ListItem>
                        <asp:ListItem Value="Telugu">Telugu</asp:ListItem>
                        <asp:ListItem Value="Tamil">Tamil</asp:ListItem>
                        <asp:ListItem Value="Malayalam">Malayalam</asp:ListItem>
                    </asp:DropDownList>
                </div>

                <div class="form-group">
                    <label class="form-label">Access Type *</label>
                    <asp:DropDownList ID="ddlMovieType" runat="server" CssClass="form-control">
                        <asp:ListItem Value="PAID">PAID (Rental / Purchase)</asp:ListItem>
                        <asp:ListItem Value="FREE">FREE (Watch Free)</asp:ListItem>
                        <asp:ListItem Value="COMING SOON">COMING SOON</asp:ListItem>
                    </asp:DropDownList>
                </div>

                <div class="form-group">
                    <label class="form-label">Release Date / Year *</label>
                    <asp:TextBox ID="txtReleaseDate" runat="server" CssClass="form-control" Placeholder="e.g. 2024 or 05 Dec 2024" />
                </div>

                <div class="form-group">
                    <label class="form-label">Price (&#8377;) *</label>
                    <asp:TextBox ID="txtPrice" runat="server" CssClass="form-control" Text="199.00" />
                </div>

                <div class="form-group">
                    <label class="form-label">Rating (0.0 to 10.0)</label>
                    <asp:TextBox ID="txtRating" runat="server" CssClass="form-control" Text="8.0" />
                </div>

                <div class="form-group">
                    <label class="form-label">Director</label>
                    <asp:TextBox ID="txtDirector" runat="server" CssClass="form-control" Placeholder="Director name" />
                </div>

                <div class="form-group">
                    <label class="form-label">Cast / Actors</label>
                    <asp:TextBox ID="txtCast" runat="server" CssClass="form-control" Placeholder="Lead actors separated by commas" />
                </div>

                <div class="form-group" style="grid-column: span 2;">
                    <label class="form-label">Poster Image URL *</label>
                    <asp:TextBox ID="txtImageUrl" runat="server" CssClass="form-control" Placeholder="https://..." />
                </div>

                <div class="form-group" style="grid-column: span 2;">
                    <label class="form-label">Backdrop / Banner URL</label>
                    <asp:TextBox ID="txtBannerUrl" runat="server" CssClass="form-control" Placeholder="https://..." />
                </div>

                <div class="form-group" style="grid-column: span 2;">
                    <label class="form-label">Trailer Video URL (YouTube embed or watch link)</label>
                    <asp:TextBox ID="txtTrailerUrl" runat="server" CssClass="form-control" Placeholder="https://www.youtube.com/watch?v=..." />
                </div>

                <div class="form-group" style="grid-column: span 2;">
                    <label class="form-label">Movie Stream Video URL (MP4 or stream link)</label>
                    <asp:TextBox ID="txtStreamUrl" runat="server" CssClass="form-control" Placeholder="https://..." />
                </div>

                <div class="form-group" style="grid-column: span 2;">
                    <label class="form-label">Synopsis / Description</label>
                    <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" Rows="4" CssClass="form-control" Placeholder="Movie storyline summary..." />
                </div>

                <div class="form-group" style="grid-column: span 2; display:flex; align-items:center; gap:8px;">
                    <asp:CheckBox ID="chkFeatured" runat="server" />
                    <label for="<%= chkFeatured.ClientID %>" style="color:#fff; font-size:13.5px; cursor:pointer;">
                        <strong>Feature this movie on the Home Page Hero Banner</strong>
                    </label>
                </div>
            </div>

            <div style="margin-top: 24px; display:flex; gap:12px;">
                <asp:Button ID="btnSave" runat="server" Text="Save Movie" CssClass="btn-primary" OnClick="btnSave_Click" />
                <a href="ManageMovies.aspx" class="btn-secondary">Cancel</a>
            </div>
        </div>
    </div>
</asp:Content>
