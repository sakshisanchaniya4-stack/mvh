<%@ Page Title="Forgot Password" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ForgotPassword.aspx.cs" Inherits="MovieHub_WebForms.ForgotPassword" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="auth-wrapper">
        <div class="auth-card">
            <div class="auth-header">
                <a href="Default.aspx" class="auth-logo">
                    <svg width="24" height="24" viewBox="0 0 24 24" fill="currentColor"><path d="M18 4l2 4h-3l-2-4h-2l2 4h-3l-2-4H8l2 4H7L5 4H4c-1.1 0-1.99.9-1.99 2L2 18c0 1.1.9 2 2 2h16c1.1 0 2-.9 2-2V4h-4z"/></svg>
                    Movie<span>Hub</span>
                </a>
                <h1 class="auth-title"><asp:Literal ID="litHeading" runat="server">Reset Password</asp:Literal></h1>
                <p class="auth-subtitle"><asp:Literal ID="litSubHeading" runat="server">Enter your registered email and we'll send you an OTP</asp:Literal></p>
            </div>

            <!-- ERROR ALERT -->
            <asp:Panel ID="pnlError" runat="server" Visible="false">
                <div class="auth-alert-error">
                    <asp:Literal ID="litError" runat="server" />
                </div>
            </asp:Panel>

            <div class="form-group">
                <label class="form-label">Email Address</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" Placeholder="e.g. rahul@example.com" />
            </div>

            <div class="form-actions">
                <asp:Button ID="btnSendOtp" runat="server" Text="Send 6-Digit OTP" CssClass="btn-auth-submit" OnClick="btnSendOtp_Click" />
            </div>

            <div class="auth-footer">
                Remember your password? <asp:HyperLink ID="lnkBackLogin" runat="server" NavigateUrl="~/Login.aspx">Sign In here</asp:HyperLink>
            </div>
        </div>
    </div>
</asp:Content>
