<%@ Page Title="Payment Transactions" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="ManagePayments.aspx.cs" Inherits="MovieHub_WebForms.Admin.ManagePayments" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminContent" runat="server">
    <style>
        .payments-header {
            display: flex;
            align-items: flex-start;
            justify-content: space-between;
            margin-bottom: 24px;
        }

        .payments-title {
            font-size: 26px;
            font-weight: 800;
            color: #ffffff;
            margin: 0 0 4px 0;
            letter-spacing: -0.3px;
        }

        .payments-subtitle {
            font-size: 13.5px;
            color: #888890;
        }

        .revenue-pill {
            background: rgba(16, 185, 129, 0.12);
            border: 1px solid rgba(16, 185, 129, 0.3);
            border-radius: 8px;
            padding: 10px 18px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .revenue-pill-label {
            font-size: 12px;
            color: #888890;
            font-weight: 600;
            text-transform: uppercase;
        }

        .revenue-pill-val {
            font-size: 18px;
            font-weight: 800;
            color: #10b981;
        }

        .payments-card {
            background: #141417;
            border: 1px solid rgba(255, 255, 255, 0.06);
            border-radius: 12px;
            overflow: hidden;
            width: 100%;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.4);
        }

        .payments-table {
            width: 100%;
            border-collapse: collapse;
            text-align: left;
        }

        .payments-table th {
            background: #18181c;
            color: #777780;
            font-size: 11.5px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.8px;
            padding: 14px 22px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.06);
        }

        .payments-table td {
            padding: 14px 22px;
            font-size: 13.5px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.04);
            vertical-align: middle;
        }

        .payments-table tr:last-child td {
            border-bottom: none;
        }

        .payments-table tr:hover td {
            background: rgba(255, 255, 255, 0.015);
        }

        .badge-success-pill {
            background: rgba(16, 185, 129, 0.12);
            color: #10b981;
            border: 1px solid rgba(16, 185, 129, 0.25);
            border-radius: 4px;
            padding: 3px 10px;
            font-size: 11.5px;
            font-weight: 600;
            display: inline-block;
        }

        .badge-mode-pill {
            background: rgba(59, 130, 246, 0.12);
            color: #60a5fa;
            border: 1px solid rgba(59, 130, 246, 0.25);
            border-radius: 4px;
            padding: 3px 10px;
            font-size: 11.5px;
            font-weight: 600;
            display: inline-block;
        }
    </style>

    <div class="payments-header">
        <div>
            <h1 class="payments-title">Transactions &amp; Orders</h1>
            <div class="payments-subtitle"><asp:Literal ID="litCount" runat="server">0</asp:Literal> orders recorded</div>
        </div>
        <div class="revenue-pill">
            <span class="revenue-pill-label">Total Revenue:</span>
            <span class="revenue-pill-val">&#8377;<asp:Literal ID="litTotalRev" runat="server">0.00</asp:Literal></span>
        </div>
    </div>

    <div class="payments-card">
        <table class="payments-table">
            <thead>
                <tr>
                    <th style="width: 15%;">TXN ID</th>
                    <th style="width: 20%;">USER EMAIL</th>
                    <th style="width: 25%;">MOVIE TITLE</th>
                    <th style="width: 12%;">AMOUNT</th>
                    <th style="width: 10%;">MODE</th>
                    <th style="width: 8%;">STATUS</th>
                    <th style="width: 10%; text-align: right;">DATE</th>
                </tr>
            </thead>
            <tbody>
                <asp:Repeater ID="rptPayments" runat="server">
                    <ItemTemplate>
                        <tr>
                            <td style="font-family:monospace; color:#888890; font-size:12.5px;">
                                <%# Eval("TransactionId") %>
                            </td>
                            <td style="color:#888890;">
                                <%# Eval("Email") %>
                            </td>
                            <td>
                                <strong style="color:#ffffff;"><%# Eval("Title") %></strong>
                            </td>
                            <td style="color:#ffffff; font-weight:700;">
                                &#8377;<%# Convert.ToDecimal(Eval("TotalAmount")).ToString("F2") %>
                            </td>
                            <td>
                                <span class="badge-mode-pill"><%# Eval("PaymentMethod") %></span>
                            </td>
                            <td>
                                <span class="badge-success-pill"><%# Eval("PaymentStatus") %></span>
                            </td>
                            <td style="color:#888890; font-size:12px; text-align: right;">
                                <%# Convert.ToDateTime(Eval("PaymentDate")).ToString("dd MMM yyyy") %>
                            </td>
                        </tr>
                    </ItemTemplate>
                </asp:Repeater>
            </tbody>
        </table>
    </div>
</asp:Content>
