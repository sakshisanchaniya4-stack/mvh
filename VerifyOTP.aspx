<%@ Page Title="Verify OTP" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="VerifyOTP.aspx.cs" Inherits="MovieHub_WebForms.VerifyOTP" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="auth-wrapper">
        <div class="auth-card">
            <div class="auth-header">
                <a href="Default.aspx" class="auth-logo">
                    <svg width="24" height="24" viewBox="0 0 24 24" fill="currentColor"><path d="M18 4l2 4h-3l-2-4h-2l2 4h-3l-2-4H8l2 4H7L5 4H4c-1.1 0-1.99.9-1.99 2L2 18c0 1.1.9 2 2 2h16c1.1 0 2-.9 2-2V4h-4z"/></svg>
                    Movie<span>Hub</span>
                </a>
                <h1 class="auth-title">Verify OTP Code</h1>
                <p class="auth-subtitle">
                    Enter the 6-digit code sent to <strong style="color:#fff;"><asp:Literal ID="litEmail" runat="server" /></strong>
                </p>
            </div>

            <!-- DEMO OTP HINT -->
            <asp:Panel ID="pnlDemoOtp" runat="server" Visible="false">
                <div style="background:rgba(245,158,11,0.15); border:1px solid rgba(245,158,11,0.4); border-radius:8px; padding:10px 14px; margin-bottom:16px; font-size:13px; color:#fbbf24; text-align:center;">
                    Development OTP: <strong style="font-size:16px; letter-spacing:2px;"><asp:Literal ID="litDemoOtp" runat="server" /></strong>
                </div>
            </asp:Panel>

            <!-- ERROR ALERT -->
            <asp:Panel ID="pnlError" runat="server" Visible="false">
                <div class="auth-alert-error">
                    <asp:Literal ID="litError" runat="server" />
                </div>
            </asp:Panel>

            <div class="form-group">
                <label class="form-label">6-Digit OTP</label>
                <asp:TextBox ID="txtOtp" runat="server" CssClass="form-control" MaxLength="6" Placeholder="123456" style="letter-spacing:4px; font-size:18px; text-align:center; font-weight:700;" />
            </div>

            <div class="form-actions">
                <asp:Button ID="btnVerify" runat="server" Text="Verify & Continue" CssClass="btn-auth-submit" OnClick="btnVerify_Click" />
            </div>

            <div class="auth-footer">
                Didn't receive code? <asp:HyperLink ID="lnkResendOtp" runat="server" NavigateUrl="~/ForgotPassword.aspx">Resend OTP</asp:HyperLink>
            </div>
        </div>
    </div>
</asp:Content>
