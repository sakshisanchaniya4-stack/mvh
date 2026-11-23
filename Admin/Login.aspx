<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="MovieHub_WebForms.Admin.Login" EnableEventValidation="false" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Admin Login - Movie Hub</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary-red: #e50914;
            --primary-red-hover: #b80710;
            --bg-dark: #0f0f11;
            --card-bg: #151518;
            --input-bg: #1c1c20;
            --input-border: rgba(255, 255, 255, 0.1);
            --text-primary: #ffffff;
            --text-muted: #888890;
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
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding: 24px;
        }

        /* BRAND LOGO HEADER */
        .admin-login-brand {
            display: flex;
            flex-direction: column;
            align-items: center;
            margin-bottom: 28px;
            text-align: center;
        }

        .brand-logo-row {
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 32px;
            font-weight: 800;
            text-decoration: none;
            letter-spacing: -0.5px;
        }

        .brand-logo-row .logo-icon {
            font-size: 30px;
        }

        .brand-logo-row .logo-white {
            color: #ffffff;
        }

        .brand-logo-row .logo-red {
            color: var(--primary-red);
        }

        .brand-subtitle {
            font-size: 11px;
            font-weight: 800;
            text-transform: uppercase;
            letter-spacing: 3px;
            color: #888890;
            margin-top: 6px;
        }

        /* LOGIN CARD */
        .admin-login-card {
            background: var(--card-bg);
            border: 1px solid rgba(255, 255, 255, 0.08);
            border-radius: 14px;
            width: 100%;
            max-width: 440px;
            padding: 38px 40px;
            box-shadow: 0 16px 40px rgba(0, 0, 0, 0.6);
        }

        .card-header-title {
            font-size: 24px;
            font-weight: 800;
            color: #ffffff;
            margin-bottom: 6px;
            letter-spacing: -0.3px;
        }

        .card-header-subtitle {
            font-size: 13.5px;
            color: var(--text-muted);
            margin-bottom: 26px;
        }

        /* FORM CONTROLS */
        .form-group {
            display: flex;
            flex-direction: column;
            gap: 8px;
            margin-bottom: 20px;
        }

        .form-label {
            font-size: 13px;
            font-weight: 600;
            color: #cccccc;
        }

        .form-input {
            background: var(--input-bg);
            border: 1px solid var(--input-border);
            border-radius: 8px;
            padding: 13px 16px;
            color: #ffffff;
            font-size: 14px;
            font-family: inherit;
            outline: none;
            transition: border-color 0.2s, box-shadow 0.2s;
            width: 100%;
        }

        .form-input::placeholder {
            color: #55555c;
        }

        .form-input:focus {
            border-color: var(--primary-red);
            box-shadow: 0 0 0 3px rgba(229, 9, 20, 0.15);
        }

        /* SUBMIT BUTTON */
        .btn-admin-login {
            background: var(--primary-red);
            color: #ffffff;
            border: none;
            border-radius: 8px;
            padding: 14px;
            font-size: 14.5px;
            font-weight: 700;
            width: 100%;
            cursor: pointer;
            margin-top: 8px;
            transition: background 0.2s, transform 0.1s;
        }

        .btn-admin-login:hover {
            background: var(--primary-red-hover);
            transform: translateY(-1px);
        }

        .btn-admin-login:active {
            transform: translateY(0);
        }

        /* FOOTER LINK */
        .back-link-wrapper {
            margin-top: 24px;
            text-align: center;
        }

        .back-link {
            color: #888890;
            text-decoration: none;
            font-size: 13.5px;
            font-weight: 500;
            transition: color 0.2s;
        }

        .back-link:hover {
            color: #ffffff;
        }

        /* ALERT */
        .alert-error {
            background: rgba(220, 38, 38, 0.12);
            border: 1px solid rgba(220, 38, 38, 0.3);
            color: #ef4444;
            padding: 12px 14px;
            border-radius: 8px;
            font-size: 13px;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .alert-success {
            background: rgba(34, 197, 94, 0.12);
            border: 1px solid rgba(34, 197, 94, 0.35);
            color: #4ade80;
            padding: 12px 14px;
            border-radius: 8px;
            font-size: 13px;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .forgot-link-row {
            display: flex;
            justify-content: flex-end;
            margin: -8px 0 18px 0;
        }

        .forgot-link {
            color: var(--primary-red);
            font-size: 13px;
            font-weight: 600;
            text-decoration: none;
        }

        .forgot-link:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <!-- BRAND -->
        <div class="admin-login-brand">
            <div class="brand-logo-row">
                <span class="logo-icon">🎬</span>
                <span class="logo-white">Movie</span>
                <span class="logo-red">Hub</span>
            </div>
            <div class="brand-subtitle">ADMIN PANEL</div>
        </div>

        <!-- CARD -->
        <div class="admin-login-card">
            <h1 class="card-header-title">Admin Login</h1>
            <p class="card-header-subtitle">Restricted access &mdash; authorised personnel only</p>

            <asp:Panel ID="pnlError" runat="server" Visible="false">
                <div class="alert-error">
                    <span>⚠</span>
                    <asp:Literal ID="litError" runat="server" />
                </div>
            </asp:Panel>

            <asp:Panel ID="pnlSuccess" runat="server" Visible="false">
                <div class="alert-success">
                    <span>✓</span>
                    <asp:Literal ID="litSuccess" runat="server" />
                </div>
            </asp:Panel>

            <div class="form-group">
                <label class="form-label">Admin Email</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-input" placeholder="admin@moviehub.com" TextMode="Email" />
            </div>

            <div class="form-group">
                <label class="form-label">Password</label>
                <asp:TextBox ID="txtPassword" runat="server" CssClass="form-input" placeholder="Enter admin password" TextMode="Password" />
            </div>

            <div class="forgot-link-row">
                <a href="../ForgotPassword.aspx?admin=true" class="forgot-link">Forgot Password?</a>
            </div>

            <asp:Button ID="btnLogin" runat="server" Text="Login to Admin Panel" CssClass="btn-admin-login" OnClick="btnLogin_Click" />

            <div class="back-link-wrapper">
                <a href="../Login.aspx" class="back-link">&larr; Back to User Login</a>
            </div>
        </div>
    </form>
</body>
</html>
