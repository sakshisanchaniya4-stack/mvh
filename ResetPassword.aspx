<%@ Page Title="Create New Password" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ResetPassword.aspx.cs" Inherits="MovieHub_WebForms.ResetPassword" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="auth-wrapper">
        <div class="auth-card">
            <div class="auth-header">
                <a href="Default.aspx" class="auth-logo">
                    <svg width="24" height="24" viewBox="0 0 24 24" fill="currentColor"><path d="M18 4l2 4h-3l-2-4h-2l2 4h-3l-2-4H8l2 4H7L5 4H4c-1.1 0-1.99.9-1.99 2L2 18c0 1.1.9 2 2 2h16c1.1 0 2-.9 2-2V4h-4z"/></svg>
                    Movie<span>Hub</span>
                </a>
                <h1 class="auth-title">Create New Password</h1>
                <p class="auth-subtitle">
                    Enter a strong password for <strong style="color:#fff;"><asp:Literal ID="litEmail" runat="server" /></strong>
                </p>
            </div>

            <!-- ERROR ALERT -->
            <asp:Panel ID="pnlError" runat="server" Visible="false">
                <div class="auth-alert-error">
                    <asp:Literal ID="litError" runat="server" />
                </div>
            </asp:Panel>

            <div class="form-group">
                <label class="form-label">New Password</label>
                <asp:TextBox ID="txtNewPassword" runat="server" CssClass="form-control" TextMode="Password" Placeholder="At least 6 characters" />
            </div>

            <div class="form-group">
                <label class="form-label">Confirm New Password</label>
                <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="form-control" TextMode="Password" Placeholder="Re-enter new password" />
            </div>

            <div class="form-actions">
                <asp:Button ID="btnReset" runat="server" Text="Save New Password" CssClass="btn-auth-submit" OnClick="btnReset_Click" />
            </div>

            <div class="auth-footer">
                Back to <asp:HyperLink ID="lnkSignIn" runat="server" NavigateUrl="~/Login.aspx">Sign In</asp:HyperLink>
            </div>
        </div>
    </div>
</asp:Content>
