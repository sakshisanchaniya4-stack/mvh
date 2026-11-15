<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="MovieHub_WebForms.Login" EnableEventValidation="false" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Login - Movie Hub</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary-red: #e50914;
            --primary-red-hover: #c10711;
            --bg-dark: #0a0a0c;
            --input-bg: #1c1c1f;
            --input-border: #2c2c30;
            --text-primary: #ffffff;
            --text-secondary: #8a8a93;
        }

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: 'Plus Jakarta Sans', -apple-system, BlinkMacSystemFont, sans-serif;
            background: var(--bg-dark);
            color: var(--text-primary);
            min-height: 100vh;
            display: flex;
            overflow-x: hidden;
        }

        .split-layout {
            display: flex;
            width: 100vw;
            min-height: 100vh;
        }

        /* LEFT VISUAL PANEL */
        .visual-panel {
            width: 50%;
            min-height: 100vh;
            background: linear-gradient(rgba(10, 10, 12, 0.75), rgba(10, 10, 12, 0.88)),
                        url('https://images.unsplash.com/photo-1517604931442-7e0c8ed2963c?q=80&w=1600&auto=format&fit=crop') center/cover no-repeat;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            padding: 40px;
            position: relative;
        }

        .brand-container {
            width: 100%;
            max-width: 440px;
            text-align: center;
        }

        .brand-logo-title {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            font-size: 34px;
            font-weight: 800;
            color: var(--primary-red);
            text-decoration: none;
            letter-spacing: -0.5px;
            margin-bottom: 16px;
        }

        .brand-logo-title span {
            color: var(--primary-red);
        }

        .brand-description {
            font-size: 14.5px;
            line-height: 1.65;
            color: #a1a1aa;
            margin-bottom: 34px;
        }

        /* MOVIE PILLS (MATCHING SCREENSHOT 2) */
        .movie-pills-list {
            display: flex;
            flex-direction: column;
            gap: 12px;
            width: 100%;
        }

        .movie-pill-item {
            background: rgba(35, 15, 15, 0.45);
            border: 1px solid rgba(229, 9, 20, 0.35);
            border-radius: 10px;
            padding: 13px 20px;
            color: #f4f4f5;
            font-size: 14px;
            font-weight: 700;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            backdrop-filter: blur(8px);
            transition: all 0.2s ease;
        }

        .movie-pill-item:hover {
            transform: translateY(-2px);
            border-color: rgba(229, 9, 20, 0.7);
            background: rgba(45, 18, 18, 0.6);
        }

        /* RIGHT FORM PANEL */
        .form-panel {
            width: 50%;
            min-height: 100vh;
            background: var(--bg-dark);
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 40px 6%;
        }

        .form-box {
            width: 100%;
            max-width: 440px;
        }

        .form-heading {
            font-size: 34px;
            font-weight: 800;
            color: #ffffff;
            margin-bottom: 6px;
            letter-spacing: -0.5px;
        }

        .form-subheading {
            font-size: 14px;
            color: var(--text-secondary);
            margin-bottom: 32px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-label {
            display: block;
            font-size: 13.5px;
            font-weight: 600;
            color: #d4d4d8;
            margin-bottom: 8px;
        }

        .form-input {
            width: 100%;
            background: var(--input-bg);
            border: 1px solid var(--input-border);
            border-radius: 8px;
            padding: 13px 16px;
            color: #ffffff;
            font-size: 14px;
            outline: none;
            transition: border-color 0.2s, box-shadow 0.2s;
        }

        .form-input::placeholder {
            color: #52525b;
        }

        .form-input:focus {
            border-color: var(--primary-red);
            box-shadow: 0 0 0 2px rgba(229, 9, 20, 0.25);
        }

        .options-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 24px;
            font-size: 13.5px;
        }

        .remember-wrap {
            display: flex;
            align-items: center;
            gap: 8px;
            color: #a1a1aa;
            cursor: pointer;
            user-select: none;
        }

        .remember-wrap input[type="checkbox"] {
            accent-color: var(--primary-red);
            width: 16px;
            height: 16px;
            cursor: pointer;
        }

        .forgot-link {
            color: var(--primary-red);
            text-decoration: none;
            font-weight: 600;
            transition: opacity 0.2s;
        }

        .forgot-link:hover {
            text-decoration: underline;
        }

        .btn-submit {
            width: 100%;
            background: var(--primary-red);
            color: #ffffff;
            border: none;
            border-radius: 8px;
            padding: 14px;
            font-size: 15px;
            font-weight: 700;
            cursor: pointer;
            transition: background 0.2s, transform 0.1s;
        }

        .btn-submit:hover {
            background: var(--primary-red-hover);
            transform: translateY(-1px);
        }

        .btn-submit:active {
            transform: translateY(0);
        }

        .footer-text {
            text-align: center;
            margin-top: 22px;
            font-size: 13.5px;
            color: var(--text-secondary);
        }

        .footer-text a {
            color: var(--primary-red);
            text-decoration: none;
            font-weight: 700;
        }

        .footer-text a:hover {
            text-decoration: underline;
        }

        .divider {
            border: none;
            border-top: 1px solid #1f1f23;
            margin: 28px 0 16px;
        }

        .admin-link-wrapper {
            text-align: center;
        }

        .admin-link {
            color: #71717a;
            text-decoration: none;
            font-size: 13px;
            font-weight: 600;
            transition: color 0.2s;
        }

        .admin-link:hover {
            color: #ffffff;
        }

        /* ALERTS */
        .alert-box {
            padding: 12px 16px;
            border-radius: 8px;
            font-size: 13.5px;
            margin-bottom: 20px;
            text-align: center;
            font-weight: 600;
        }

        .alert-error {
            background: rgba(220, 38, 38, 0.15);
            border: 1px solid rgba(220, 38, 38, 0.4);
            color: #f87171;
        }

        .alert-success {
            background: rgba(34, 197, 94, 0.15);
            border: 1px solid rgba(34, 197, 94, 0.4);
            color: #4ade80;
        }

        /* RESPONSIVE */
        @media (max-width: 900px) {
            .split-layout {
                flex-direction: column;
            }
            .visual-panel {
                width: 100%;
                min-height: 280px;
                padding: 30px 20px;
            }
            .form-panel {
                width: 100%;
                min-height: auto;
                padding: 40px 20px;
            }
            .brand-description {
                margin-bottom: 16px;
            }
            .movie-pills-list {
                display: none;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="split-layout">
            <!-- LEFT VISUAL BRANDING PANEL -->
            <div class="visual-panel">
                <div class="brand-container">
                    <a href="Default.aspx" class="brand-logo-title">
                        <svg width="32" height="32" viewBox="0 0 24 24" fill="currentColor"><path d="M18 4l2 4h-3l-2-4h-2l2 4h-3l-2-4H8l2 4H7L5 4H4c-1.1 0-1.99.9-1.99 2L2 18c0 1.1.9 2 2 2h16c1.1 0 2-.9 2-2V4h-4z"/></svg>
                        <span>Movie Hub</span>
                    </a>
                    <p class="brand-description">
                        Stream and download your favourite Hindi, English, South Indian and Regional movies in one place.
                    </p>

                    <div class="movie-pills-list">
                        <div class="movie-pill-item">
                            <svg width="18" height="18" viewBox="0 0 24 24" fill="currentColor" style="color:var(--primary-red);"><path d="M18 4l2 4h-3l-2-4h-2l2 4h-3l-2-4H8l2 4H7L5 4H4c-1.1 0-1.99.9-1.99 2L2 18c0 1.1.9 2 2 2h16c1.1 0 2-.9 2-2V4h-4z"/></svg>
                            Pushpa 2: The Rule
                        </div>
                        <div class="movie-pill-item">
                            <svg width="18" height="18" viewBox="0 0 24 24" fill="currentColor" style="color:var(--primary-red);"><path d="M18 4l2 4h-3l-2-4h-2l2 4h-3l-2-4H8l2 4H7L5 4H4c-1.1 0-1.99.9-1.99 2L2 18c0 1.1.9 2 2 2h16c1.1 0 2-.9 2-2V4h-4z"/></svg>
                            RRR
                        </div>
                        <div class="movie-pill-item">
                            <svg width="18" height="18" viewBox="0 0 24 24" fill="currentColor" style="color:var(--primary-red);"><path d="M18 4l2 4h-3l-2-4h-2l2 4h-3l-2-4H8l2 4H7L5 4H4c-1.1 0-1.99.9-1.99 2L2 18c0 1.1.9 2 2 2h16c1.1 0 2-.9 2-2V4h-4z"/></svg>
                            Oppenheimer
                        </div>
                        <div class="movie-pill-item">
                            <svg width="18" height="18" viewBox="0 0 24 24" fill="currentColor" style="color:var(--primary-red);"><path d="M18 4l2 4h-3l-2-4h-2l2 4h-3l-2-4H8l2 4H7L5 4H4c-1.1 0-1.99.9-1.99 2L2 18c0 1.1.9 2 2 2h16c1.1 0 2-.9 2-2V4h-4z"/></svg>
                            KGF Chapter 2
                        </div>
                    </div>
                </div>
            </div>

            <!-- RIGHT FORM PANEL -->
            <div class="form-panel">
                <div class="form-box">
                    <h1 class="form-heading"><asp:Literal ID="litTitle" runat="server">Welcome Back</asp:Literal></h1>
                    <p class="form-subheading"><asp:Literal ID="litSubTitle" runat="server">Login to your account</asp:Literal></p>

                    <!-- ERROR MESSAGE -->
                    <asp:Panel ID="pnlError" runat="server" Visible="false">
                        <div class="alert-box alert-error">
                            <asp:Literal ID="litError" runat="server" />
                        </div>
                    </asp:Panel>

                    <!-- SUCCESS MESSAGE -->
                    <asp:Panel ID="pnlSuccess" runat="server" Visible="false">
                        <div class="alert-box alert-success">
                            <asp:Literal ID="litSuccess" runat="server" />
                        </div>
                    </asp:Panel>

                    <div class="form-group">
                        <label class="form-label">Email Address</label>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-input" TextMode="Email" Placeholder="you@example.com" />
                    </div>

                    <div class="form-group">
                        <label class="form-label">Password</label>
                        <asp:TextBox ID="txtPassword" runat="server" CssClass="form-input" TextMode="Password" Placeholder="Enter your password" />
                    </div>

                    <div class="options-row">
                        <label class="remember-wrap">
                            <asp:CheckBox ID="chkRemember" runat="server" />
                            <span>Remember Me</span>
                        </label>
                        <asp:HyperLink ID="lnkForgot" runat="server" NavigateUrl="ForgotPassword.aspx" CssClass="forgot-link">Forgot Password?</asp:HyperLink>
                    </div>

                    <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="btn-submit" OnClick="btnLogin_Click" />

                    <div class="footer-text">
                        Don't have an account? <a href="Register.aspx">Register</a>
                    </div>

                    <hr class="divider" />

                    <div class="admin-link-wrapper">
                        <asp:HyperLink ID="lnkAdminToggle" runat="server" NavigateUrl="Login.aspx?admin=true" CssClass="admin-link">
                            Admin Login &rarr;
                        </asp:HyperLink>
                    </div>
                </div>
            </div>
        </div>
    </form>
</body>
</html>
