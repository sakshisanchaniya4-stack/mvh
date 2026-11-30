<%@ Page Title="Users Management" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="ManageUsers.aspx.cs" Inherits="MovieHub_WebForms.Admin.ManageUsers" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminContent" runat="server">
    <!-- ALERT -->
    <asp:Panel ID="pnlAlert" runat="server" Visible="false">
        <div class="auth-alert-success" id="divAlert" runat="server">
            <asp:Literal ID="litAlert" runat="server" />
        </div>
    </asp:Panel>

    <div class="admin-card">
        <div class="admin-card-header">
            <h2 class="admin-card-title">Registered Users (<asp:Literal ID="litCount" runat="server">0</asp:Literal>)</h2>
            <div style="font-size:12.5px; color:var(--text-muted);">Manage platform users and administrator privileges</div>
        </div>
        <table class="admin-table">
            <thead>
                <tr>
                    <th>User ID</th>
                    <th>Full Name</th>
                    <th>Email Address</th>
                    <th>Role</th>
                    <th>Status</th>
                    <th>Joined Date</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <asp:Repeater ID="rptUsers" runat="server" OnItemCommand="rptUsers_ItemCommand">
                    <ItemTemplate>
                        <tr>
                            <td>#<%# Eval("UserId") %></td>
                            <td><strong style="color:#fff;"><%# Eval("FullName") %></strong></td>
                            <td><%# Eval("Email") %></td>
                            <td>
                                <span class='badge <%# Eval("Role").ToString() == "Admin" ? "badge-danger" : "badge-info" %>'>
                                    <%# Eval("Role") %>
                                </span>
                            </td>
                            <td>
                                <span class='badge <%# Convert.ToBoolean(Eval("IsActive")) ? "badge-success" : "badge-warning" %>'>
                                    <%# Convert.ToBoolean(Eval("IsActive")) ? "ACTIVE" : "INACTIVE" %>
                                </span>
                            </td>
                            <td style="color:var(--text-muted);"><%# Convert.ToDateTime(Eval("CreatedAt")).ToString("dd MMM yyyy") %></td>
                            <td>
                                <div style="display:flex; gap:6px;">
                                    <asp:LinkButton ID="btnToggleStatus" runat="server" 
                                        CommandName="ToggleStatus" 
                                        CommandArgument='<%# Eval("UserId") %>' 
                                        CssClass='<%# Convert.ToBoolean(Eval("IsActive")) ? "btn-action-sm btn-delete" : "btn-action-sm btn-approve" %>'>
                                        <%# Convert.ToBoolean(Eval("IsActive")) ? "Deactivate" : "Activate" %>
                                    </asp:LinkButton>

                                    <asp:LinkButton ID="btnToggleRole" runat="server" 
                                        CommandName="ToggleRole" 
                                        CommandArgument='<%# Eval("UserId") %>' 
                                        CssClass="btn-action-sm btn-edit">
                                        <%# Eval("Role").ToString() == "Admin" ? "Demote to User" : "Make Admin" %>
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
