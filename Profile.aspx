<%@ Page Title="My Profile" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="MovieHub_WebForms.Profile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        /* PROFILE SPECIFIC EMBEDDED STYLES (MATCHING USER SCREENSHOT EXACTLY) */
        .profile-page-wrapper {
            max-width: 940px;
            margin: 40px auto 60px;
            padding: 0 20px;
            box-sizing: border-box;
        }

        /* TOP USER PROFILE CARD */
        .profile-card {
            background: #141414;
            border: 1px solid rgba(255, 255, 255, 0.08);
            border-radius: 16px;
            padding: 38px 44px;
            display: flex;
            align-items: center;
            gap: 36px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.5);
        }

        /* AVATAR CIRCLE */
        .profile-avatar-circle {
            width: 86px;
            height: 86px;
            min-width: 86px;
            background: #dc2626;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 30px;
            font-weight: 800;
            color: #ffffff;
            letter-spacing: 0.5px;
            box-shadow: 0 4px 16px rgba(220, 38, 38, 0.4);
        }

        /* PROFILE DETAILS */
        .profile-info {
            flex: 1;
            display: flex;
            flex-direction: column;
        }

        .profile-user-name {
            font-size: 26px;
            font-weight: 800;
            color: #ffffff;
            margin: 0 0 4px 0;
            letter-spacing: -0.3px;
        }

        .profile-user-email {
            font-size: 14px;
            color: #888888;
            margin: 0 0 22px 0;
            font-weight: 400;
        }

        /* STATS ROW */
        .profile-stats-row {
            display: flex;
            gap: 52px;
            margin-bottom: 24px;
            align-items: flex-start;
        }

        .profile-stat-item {
            text-align: center;
        }

        .profile-stat-value {
            font-size: 24px;
            font-weight: 800;
            color: #dc2626;
            line-height: 1.2;
        }

        .profile-stat-label {
            font-size: 12.5px;
            color: #888888;
            font-weight: 500;
            margin-top: 4px;
        }

        /* ACTION BUTTONS ROW */
        .profile-actions-row {
            display: flex;
            gap: 14px;
            align-items: center;
        }

        .btn-profile-edit {
            background: #dc2626;
            color: #ffffff !important;
            padding: 9px 22px;
            border-radius: 6px;
            font-size: 13.5px;
            font-weight: 700;
            border: none;
            cursor: pointer;
            text-decoration: none;
            transition: background 0.2s ease, transform 0.1s ease;
            display: inline-flex;
            align-items: center;
            justify-content: center;
        }

        .btn-profile-edit:hover {
            background: #b91c1c;
            transform: translateY(-1px);
        }

        .btn-profile-mymovies {
            background: #1e1e1e;
            border: 1px solid rgba(255, 255, 255, 0.14);
            color: #dddddd !important;
            padding: 9px 22px;
            border-radius: 6px;
            font-size: 13.5px;
            font-weight: 600;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            transition: all 0.2s ease;
        }

        .btn-profile-mymovies:hover {
            background: #2a2a2a;
            color: #ffffff !important;
            border-color: rgba(255, 255, 255, 0.25);
            transform: translateY(-1px);
        }

        .btn-profile-logout {
            background: #170e10;
            border: 1px solid #7f1d1d;
            color: #ef4444 !important;
            padding: 9px 22px;
            border-radius: 6px;
            font-size: 13.5px;
            font-weight: 600;
            cursor: pointer;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            transition: all 0.2s ease;
        }

        .btn-profile-logout:hover {
            background: #2b1115;
            border-color: #dc2626;
            color: #ff6b6b !important;
            transform: translateY(-1px);
        }

        /* SECTION HEADING WITH RED ACCENT BAR */
        .history-section-title {
            border-left: 3.5px solid #dc2626;
            padding-left: 10px;
            font-size: 20px;
            font-weight: 800;
            color: #ffffff;
            letter-spacing: -0.2px;
            margin: 42px 0 16px 0;
            display: flex;
            align-items: center;
        }

        /* PAYMENT HISTORY TABLE */
        .history-table-container {
            background: #141414;
            border: 1px solid rgba(255, 255, 255, 0.06);
            border-radius: 12px;
            overflow: hidden;
            width: 100%;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.4);
        }

        .history-table {
            width: 100%;
            border-collapse: collapse;
            text-align: left;
        }

        .history-table th {
            background: #191919;
            color: #777777;
            font-size: 11.5px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.8px;
            padding: 15px 24px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.06);
        }

        .history-table td {
            padding: 16px 24px;
            font-size: 13.5px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.04);
            vertical-align: middle;
        }

        .history-table tr:last-child td {
            border-bottom: none;
        }

        .history-table tr:hover td {
            background: rgba(255, 255, 255, 0.015);
        }

        .col-pay-id {
            color: #888888;
            font-family: Consolas, monospace, sans-serif;
            font-size: 13px;
        }

        .col-movie {
            color: #ffffff;
            font-weight: 700;
        }

        .col-amount {
            color: #ffffff;
            font-weight: 700;
        }

        .col-date {
            color: #888888;
            font-size: 13px;
        }

        .badge-success-pill {
            background: rgba(16, 185, 129, 0.12);
            color: #10b981;
            border: 1px solid rgba(16, 185, 129, 0.25);
            border-radius: 4px;
            padding: 4px 12px;
            font-size: 11.5px;
            font-weight: 600;
            display: inline-block;
            text-align: center;
        }

        /* MODAL STYLES */
        .edit-modal-backdrop {
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(0, 0, 0, 0.84);
            backdrop-filter: blur(6px);
            z-index: 9999;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        .edit-modal-box {
            background: #181818;
            border: 1px solid rgba(255, 255, 255, 0.12);
            border-radius: 14px;
            width: 100%;
            max-width: 480px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.7);
            overflow: hidden;
            animation: modalFadeIn 0.2s ease-out;
        }

        @keyframes modalFadeIn {
            from { opacity: 0; transform: scale(0.96); }
            to { opacity: 1; transform: scale(1); }
        }

        .edit-modal-header {
            padding: 18px 24px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.08);
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .edit-modal-header h3 {
            margin: 0;
            font-size: 18px;
            font-weight: 700;
            color: #ffffff;
        }

        .modal-close-btn {
            background: transparent;
            border: none;
            color: #888;
            font-size: 18px;
            cursor: pointer;
            text-decoration: none;
            padding: 4px 8px;
            line-height: 1;
        }

        .modal-close-btn:hover { color: #fff; }

        .edit-modal-body {
            padding: 24px;
            display: flex;
            flex-direction: column;
            gap: 16px;
        }

        .modal-field-group {
            display: flex;
            flex-direction: column;
            gap: 6px;
        }

        .modal-field-group label {
            font-size: 12.5px;
            font-weight: 600;
            color: #aaa;
        }

        .modal-field-group .form-control {
            background: #222;
            border: 1px solid rgba(255, 255, 255, 0.14);
            color: #fff;
            padding: 10px 14px;
            border-radius: 6px;
            font-size: 14px;
            outline: none;
            box-sizing: border-box;
            width: 100%;
        }

        .modal-field-group .form-control:focus {
            border-color: #dc2626;
        }

        .edit-modal-footer {
            padding: 16px 24px;
            border-top: 1px solid rgba(255, 255, 255, 0.08);
            background: #141414;
            display: flex;
            justify-content: flex-end;
            gap: 12px;
        }

        .btn-modal-save {
            background: #dc2626;
            color: #fff;
            border: none;
            padding: 9px 22px;
            border-radius: 6px;
            font-weight: 700;
            font-size: 13.5px;
            cursor: pointer;
        }

        .btn-modal-save:hover { background: #b91c1c; }

        .btn-modal-cancel {
            background: #2a2a2a;
            color: #ddd;
            border: 1px solid rgba(255, 255, 255, 0.1);
            padding: 9px 18px;
            border-radius: 6px;
            font-weight: 600;
            font-size: 13.5px;
            cursor: pointer;
            text-decoration: none;
        }

        .btn-modal-cancel:hover { background: #333; color: #fff; }

        /* ALERT NOTIFICATIONS */
        .profile-alert-box {
            padding: 12px 18px;
            border-radius: 8px;
            margin-bottom: 20px;
            font-size: 13.5px;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        .profile-alert-success {
            background: rgba(16, 185, 129, 0.12);
            border: 1px solid rgba(16, 185, 129, 0.3);
            color: #10b981;
        }
        .profile-alert-error {
            background: rgba(220, 38, 38, 0.12);
            border: 1px solid rgba(220, 38, 38, 0.3);
            color: #ef4444;
        }
    </style>

    <div class="profile-page-wrapper">
        <!-- NOTIFICATIONS -->
        <asp:Panel ID="pnlSuccess" runat="server" Visible="false">
            <div class="profile-alert-box profile-alert-success">
                <span>✓</span>
                <asp:Literal ID="litSuccess" runat="server" />
            </div>
        </asp:Panel>
        <asp:Panel ID="pnlError" runat="server" Visible="false">
            <div class="profile-alert-box profile-alert-error">
                <span>⚠</span>
                <asp:Literal ID="litError" runat="server" />
            </div>
        </asp:Panel>

        <!-- USER PROFILE CARD -->
        <div class="profile-card">
            <!-- AVATAR -->
            <div class="profile-avatar-circle">
                <asp:Literal ID="litAvatar" runat="server">RS</asp:Literal>
            </div>

            <!-- INFO & STATS & BUTTONS -->
            <div class="profile-info">
                <h2 class="profile-user-name">
                    <asp:Literal ID="litFullName" runat="server">Rahul Sharma</asp:Literal>
                </h2>
                <div class="profile-user-email">
                    <asp:Literal ID="litEmail" runat="server">rahul@example.com</asp:Literal>
                </div>

                <!-- STATS -->
                <div class="profile-stats-row">
                    <div class="profile-stat-item">
                        <div class="profile-stat-value">
                            <asp:Literal ID="litPurchasedCount" runat="server">3</asp:Literal>
                        </div>
                        <div class="profile-stat-label">Purchased Movies</div>
                    </div>
                    <div class="profile-stat-item">
                        <div class="profile-stat-value">
                            <asp:Literal ID="litTotalReviews" runat="server">2</asp:Literal>
                        </div>
                        <div class="profile-stat-label">Total Reviews</div>
                    </div>
                    <div class="profile-stat-item">
                        <div class="profile-stat-value">
                            <asp:Literal ID="litMemberSince" runat="server">Jan 2024</asp:Literal>
                        </div>
                        <div class="profile-stat-label">Member Since</div>
                    </div>
                </div>

                <!-- ACTION BUTTONS -->
                <div class="profile-actions-row">
                    <button type="button" id="btnEditProfileTrigger" class="btn-profile-edit" onclick="openProfileModal();">
                        Edit Profile
                    </button>
                    <a href="MyMovies.aspx" class="btn-profile-mymovies">
                        My Movies
                    </a>
                    <asp:LinkButton ID="btnLogoutProfile" runat="server" CssClass="btn-profile-logout" OnClick="btnLogout_Click">
                        Logout
                    </asp:LinkButton>
                </div>
            </div>
        </div>

        <!-- PAYMENT HISTORY SECTION -->
        <div class="history-section-title">
            Payment History
        </div>

        <div class="history-table-container">
            <asp:Repeater ID="rptPayments" runat="server">
                <HeaderTemplate>
                    <table class="history-table">
                        <thead>
                            <tr>
                                <th style="width: 18%;">PAYMENT ID</th>
                                <th style="width: 34%;">MOVIE</th>
                                <th style="width: 16%;">AMOUNT</th>
                                <th style="width: 18%;">DATE</th>
                                <th style="width: 14%; text-align: right;">STATUS</th>
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>
                <ItemTemplate>
                    <tr>
                        <td class="col-pay-id">
                            <%# FormatPaymentId(Eval("PaymentId"), Eval("TransactionReference")) %>
                        </td>
                        <td class="col-movie">
                            <%# Eval("MovieTitle") %>
                        </td>
                        <td class="col-amount">
                            ₹<%# FormatAmount(Eval("TotalAmount"), Eval("Amount")) %>
                        </td>
                        <td class="col-date">
                            <%# FormatDate(Eval("CreatedAt")) %>
                        </td>
                        <td style="text-align: right;">
                            <span class="badge-success-pill">
                                <%# Eval("TransactionStatus") != null && !string.IsNullOrEmpty(Eval("TransactionStatus").ToString()) ? Eval("TransactionStatus") : "Success" %>
                            </span>
                        </td>
                    </tr>
                </ItemTemplate>
                <FooterTemplate>
                        </tbody>
                    </table>
                </FooterTemplate>
            </asp:Repeater>

            <asp:Panel ID="pnlNoPayments" runat="server" Visible="false" style="padding: 48px; text-align: center; color: #777;">
                <p style="font-size: 14px; margin: 0;">No payment transactions recorded yet.</p>
            </asp:Panel>
        </div>
    </div>

    <!-- EDIT PROFILE MODAL -->
    <div id="editProfileModalWrapper" class="edit-modal-backdrop" style="display:none;">
        <div class="edit-modal-box">
            <div class="edit-modal-header">
                <h3>Edit Profile</h3>
                <button type="button" class="modal-close-btn" onclick="closeProfileModal();">✕</button>
            </div>
            <div class="edit-modal-body">
                <div class="modal-field-group">
                    <label>Full Name</label>
                    <asp:TextBox ID="txtEditFullName" runat="server" CssClass="form-control" />
                </div>
                <div class="modal-field-group">
                    <label>Email Address</label>
                    <asp:TextBox ID="txtEditEmail" runat="server" CssClass="form-control" TextMode="Email" />
                </div>
                <div class="modal-field-group">
                    <label>New Password (leave empty to keep current password)</label>
                    <asp:TextBox ID="txtEditNewPassword" runat="server" CssClass="form-control" TextMode="Password" />
                </div>
            </div>
            <div class="edit-modal-footer">
                <button type="button" class="btn-modal-cancel" onclick="closeProfileModal();">Cancel</button>
                <asp:Button ID="btnSaveProfile" runat="server" Text="Save Changes" CssClass="btn-modal-save" OnClick="btnSaveProfile_Click" />
            </div>
        </div>
    </div>

    <script type="text/javascript">
        function openProfileModal() {
            var m = document.getElementById('editProfileModalWrapper');
            if (m) m.style.display = 'flex';
        }
        function closeProfileModal() {
            var m = document.getElementById('editProfileModalWrapper');
            if (m) m.style.display = 'none';
        }
    </script>
</asp:Content>
