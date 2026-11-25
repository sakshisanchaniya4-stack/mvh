<%@ Page Title="Dashboard Overview" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="MovieHub_WebForms.Admin.Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminContent" runat="server">
    <style>
        /* DASHBOARD STYLING MATCHING USER SCREENSHOTS */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 20px;
            margin-bottom: 32px;
        }

        .stat-card {
            background: #141417;
            border: 1px solid rgba(255, 255, 255, 0.06);
            border-radius: 12px;
            padding: 22px;
            display: flex;
            flex-direction: column;
            gap: 6px;
        }

        .stat-label {
            font-size: 12px;
            font-weight: 700;
            color: #888890;
            text-transform: uppercase;
            letter-spacing: 0.8px;
        }

        .stat-value {
            font-size: 28px;
            font-weight: 800;
            color: #ffffff;
            margin: 4px 0;
        }

        /* RECENT USERS CARD (MATCHING IMAGE 2 EXACTLY) */
        .recent-users-card {
            background: #141417;
            border: 1px solid rgba(255, 255, 255, 0.06);
            border-radius: 12px;
            overflow: hidden;
            margin-bottom: 32px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.4);
        }

        .recent-users-header {
            padding: 20px 24px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            border-bottom: 1px solid rgba(255, 255, 255, 0.06);
        }

        .recent-users-title {
            font-size: 18px;
            font-weight: 800;
            color: #ffffff;
            letter-spacing: -0.2px;
            margin: 0;
        }

        .recent-users-viewall {
            color: #e50914;
            font-size: 13.5px;
            font-weight: 700;
            text-decoration: none;
            transition: color 0.2s;
            display: inline-flex;
            align-items: center;
            gap: 4px;
        }

        .recent-users-viewall:hover {
            color: #ff3b47;
        }

        .dashboard-table {
            width: 100%;
            border-collapse: collapse;
            text-align: left;
        }

        .dashboard-table th {
            background: #18181c;
            color: #777780;
            font-size: 11.5px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.8px;
            padding: 14px 24px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.06);
        }

        .dashboard-table td {
            padding: 16px 24px;
            font-size: 13.5px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.04);
            vertical-align: middle;
        }

        .dashboard-table tr:last-child td {
            border-bottom: none;
        }

        .dashboard-table tr:hover td {
            background: rgba(255, 255, 255, 0.015);
        }

        .user-avatar-circle {
            width: 34px;
            height: 34px;
            min-width: 34px;
            border-radius: 50%;
            background: #dc2626;
            color: #ffffff;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 12.5px;
            font-weight: 700;
        }

        .badge-active-pill {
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

        .badge-blocked-pill {
            background: rgba(220, 38, 38, 0.12);
            color: #ef4444;
            border: 1px solid rgba(220, 38, 38, 0.25);
            border-radius: 4px;
            padding: 4px 12px;
            font-size: 11.5px;
            font-weight: 600;
            display: inline-block;
            text-align: center;
        }
    </style>

    <!-- STAT CARDS -->
    <div class="stats-grid">
        <div class="stat-card">
            <span class="stat-label">Total Catalog Movies</span>
            <div class="stat-value"><asp:Literal ID="litTotalMovies" runat="server">0</asp:Literal></div>
            <a href="ManageMovies.aspx" style="color:var(--primary-red); font-size:12.5px; font-weight:700; text-decoration:none;">View all movies &rarr;</a>
        </div>

        <div class="stat-card">
            <span class="stat-label">Registered Users</span>
            <div class="stat-value"><asp:Literal ID="litTotalUsers" runat="server">0</asp:Literal></div>
            <a href="ManageUsers.aspx" style="color:#60a5fa; font-size:12.5px; font-weight:700; text-decoration:none;">Manage accounts &rarr;</a>
        </div>

        <div class="stat-card">
            <span class="stat-label">Gross Platform Revenue</span>
            <div class="stat-value" style="color:#22c55e;">&#8377;<asp:Literal ID="litTotalRevenue" runat="server">0.00</asp:Literal></div>
            <a href="ManagePayments.aspx" style="color:#4ade80; font-size:12.5px; font-weight:700; text-decoration:none;">View transactions &rarr;</a>
        </div>

        <div class="stat-card">
            <span class="stat-label">Audience Reviews</span>
            <div class="stat-value" style="color:var(--gold-accent);"><asp:Literal ID="litTotalReviews" runat="server">0</asp:Literal></div>
            <a href="ManageReviews.aspx" style="color:#fbbf24; font-size:12.5px; font-weight:700; text-decoration:none;">Moderate reviews &rarr;</a>
        </div>
    </div>

    <!-- RECENT USERS TABLE (MATCHING IMAGE 2 EXACTLY) -->
    <div class="recent-users-card">
        <div class="recent-users-header">
            <h2 class="recent-users-title">Recent Users</h2>
            <a href="ManageUsers.aspx" class="recent-users-viewall">View All &rarr;</a>
        </div>
        <table class="dashboard-table">
            <thead>
                <tr>
                    <th style="width: 32%;">NAME</th>
                    <th style="width: 32%;">EMAIL</th>
                    <th style="width: 22%;">JOINED DATE</th>
                    <th style="width: 14%;">STATUS</th>
                </tr>
            </thead>
            <tbody>
                <asp:Repeater ID="rptRecentUsers" runat="server">
                    <ItemTemplate>
                        <tr>
                            <td>
                                <div style="display:flex; align-items:center; gap:12px;">
                                    <div class="user-avatar-circle">
                                        <%# GetUserInitials(Eval("FullName")) %>
                                    </div>
                                    <strong style="color:#ffffff; font-size:13.5px;"><%# Eval("FullName") %></strong>
                                </div>
                            </td>
                            <td style="color:#888890; font-size:13.5px;"><%# Eval("Email") %></td>
                            <td style="color:#888890; font-size:13.5px;"><%# FormatJoinedDate(Eval("CreatedAt")) %></td>
                            <td>
                                <span class='<%# Convert.ToBoolean(Eval("IsActive")) ? "badge-active-pill" : "badge-blocked-pill" %>'>
                                    <%# Convert.ToBoolean(Eval("IsActive")) ? "Active" : "Blocked" %>
                                </span>
                            </td>
                        </tr>
                    </ItemTemplate>
                </asp:Repeater>
            </tbody>
        </table>
    </div>

    <!-- RECENT TRANSACTIONS TABLE -->
    <div class="recent-users-card">
        <div class="recent-users-header">
            <h2 class="recent-users-title">Recent Customer Orders &amp; Transactions</h2>
            <a href="ManagePayments.aspx" class="recent-users-viewall">View All &rarr;</a>
        </div>
        <table class="dashboard-table">
            <thead>
                <tr>
                    <th>PAYMENT ID</th>
                    <th>CUSTOMER</th>
                    <th>MOVIE TITLE</th>
                    <th>AMOUNT</th>
                    <th>STATUS</th>
                    <th>DATE</th>
                </tr>
            </thead>
            <tbody>
                <asp:Repeater ID="rptRecentPayments" runat="server">
                    <ItemTemplate>
                        <tr>
                            <td style="font-family:monospace; color:#888890;"><%# Eval("TransactionId") %></td>
                            <td><%# Eval("Email") %></td>
                            <td><strong style="color:#fff;"><%# Eval("Title") %></strong></td>
                            <td style="color:#fff; font-weight:700;">&#8377;<%# Convert.ToDecimal(Eval("TotalAmount")).ToString("0") %></td>
                            <td><span class="badge-active-pill"><%# Eval("PaymentStatus") %></span></td>
                            <td style="color:#888890;"><%# Convert.ToDateTime(Eval("PaymentDate")).ToString("dd MMM yyyy") %></td>
                        </tr>
                    </ItemTemplate>
                </asp:Repeater>
            </tbody>
        </table>
    </div>
</asp:Content>
