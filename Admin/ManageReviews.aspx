<%@ Page Title="Review Moderation" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="ManageReviews.aspx.cs" Inherits="MovieHub_WebForms.Admin.ManageReviews" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminContent" runat="server">
    <!-- ALERT -->
    <asp:Panel ID="pnlAlert" runat="server" Visible="false">
        <div class="auth-alert-success" id="divAlert" runat="server">
            <asp:Literal ID="litAlert" runat="server" />
        </div>
    </asp:Panel>

    <div class="admin-card">
        <div class="admin-card-header">
            <h2 class="admin-card-title">User Reviews Moderation (<asp:Literal ID="litCount" runat="server">0</asp:Literal>)</h2>
            <div style="font-size:12.5px; color:var(--text-muted);">Approve or remove audience movie reviews</div>
        </div>
        <table class="admin-table">
            <thead>
                <tr>
                    <th>Movie</th>
                    <th>User</th>
                    <th>Rating</th>
                    <th>Review Content</th>
                    <th>Status</th>
                    <th>Date</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <asp:Repeater ID="rptReviews" runat="server" OnItemCommand="rptReviews_ItemCommand">
                    <ItemTemplate>
                        <tr>
                            <td><strong><%# Eval("Title") %></strong></td>
                            <td><%# Eval("UserName") %></td>
                            <td style="color:var(--gold-accent); font-weight:700;">&#9733; <%# Convert.ToDecimal(Eval("Rating")).ToString("F1") %></td>
                            <td style="max-width:320px; font-size:12.5px; line-height:1.4;"><%# Eval("ReviewText") %></td>
                            <td>
                                <span class='badge <%# Convert.ToBoolean(Eval("IsApproved")) ? "badge-success" : "badge-warning" %>'>
                                    <%# Convert.ToBoolean(Eval("IsApproved")) ? "APPROVED" : "PENDING" %>
                                </span>
                            </td>
                            <td style="color:var(--text-muted); font-size:12px;"><%# Eval("ReviewDate") %></td>
                            <td>
                                <div style="display:flex; gap:6px;">
                                    <asp:LinkButton ID="btnToggle" runat="server" 
                                        CommandName="ToggleApprove" 
                                        CommandArgument='<%# Eval("ReviewId") %>' 
                                        CssClass='<%# Convert.ToBoolean(Eval("IsApproved")) ? "btn-action-sm btn-delete" : "btn-action-sm btn-approve" %>'>
                                        <%# Convert.ToBoolean(Eval("IsApproved")) ? "Hide" : "Approve" %>
                                    </asp:LinkButton>
                                    <asp:LinkButton ID="btnDelete" runat="server" 
                                        CommandName="DeleteReview" 
                                        CommandArgument='<%# Eval("ReviewId") %>' 
                                        CssClass="btn-action-sm btn-delete" 
                                        OnClientClick="return confirm('Permanently delete this review?');">
                                        Delete
                                    </asp:LinkButton>
                                </div>
                            </td>
                        </tr>
                    </ItemTemplate>
                </asp:Repeater>
            </tbody>
        </table>
    </div>
</asp:Content>
