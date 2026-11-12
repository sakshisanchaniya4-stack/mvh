<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="MovieHub_WebForms.Register" EnableEventValidation="false" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Create Account - Movie Hub</title>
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

        /* LEFT VISUAL PANEL (RED CINEMA AUDITORIUM SEATS) */
        .visual-panel {
            width: 50%;
            min-height: 100vh;
            background: linear-gradient(rgba(10, 10, 12, 0.78), rgba(10, 10, 12, 0.90)),
                        url('https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?q=80&w=1600&auto=format&fit=crop') center/cover no-repeat;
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

        /* 2x2 FEATURE GRID (MATCHING SCREENSHOT 1) */
        .feature-grid-2x2 {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 14px;
            width: 100%;
        }

        .feature-card-item {
            background: rgba(35, 15, 15, 0.45);
            border: 1px solid rgba(229, 9, 20, 0.35);
            border-radius: 12px;
            padding: 22px 14px;
            color: #f4f4f5;
            font-size: 13.5px;
            font-weight: 700;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            gap: 10px;
            backdrop-filter: blur(8px);
            transition: all 0.2s ease;
        }

        .feature-card-item:hover {
            transform: translateY(-3px);
            border-color: rgba(229, 9, 20, 0.7);
            background: rgba(45, 18, 18, 0.6);
        }

        .feature-icon {
            font-size: 24px;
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
            margin-bottom: 28px;
        }

        .form-group {
            margin-bottom: 18px;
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
            margin-top: 10px;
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
            margin-top: 24px;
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
            .feature-grid-2x2 {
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
                        Join thousands of movie lovers who watch and enjoy the best films from India and around the world.
                    </p>

                    <div class="feature-grid-2x2">
                        <div class="feature-card-item">
                            <svg width="24" height="24" viewBox="0 0 24 24" fill="currentColor" style="color:#f43f5e;"><path d="M18 4l2 4h-3l-2-4h-2l2 4h-3l-2-4H8l2 4H7L5 4H4c-1.1 0-1.99.9-1.99 2L2 18c0 1.1.9 2 2 2h16c1.1 0 2-.9 2-2V4h-4z"/></svg>
                            <span>1000+ Movies</span>
                        </div>
                        <div class="feature-card-item">
                            <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="#38bdf8" stroke-width="2"><circle cx="12" cy="12" r="10"></circle><line x1="2" y1="12" x2="22" y2="12"></line><path d="M12 2a15.3 15.3 0 0 1 4 10 15.3 15.3 0 0 1-4 10 15.3 15.3 0 0 1-4-10 15.3 15.3 0 0 1 4-10z"></path></svg>
                            <span>Multi-Language</span>
                        </div>
                        <div class="feature-card-item">
                            <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="#fbbf24" stroke-width="2"><rect x="2" y="6" width="20" height="12" rx="2"></rect><circle cx="12" cy="12" r="2"></circle><path d="M6 12h.01M18 12h.01"></path></svg>
                            <span>Best Prices</span>
                        </div>
                        <div class="feature-card-item">
                            <svg width="24" height="24" viewBox="0 0 24 24" fill="#f59e0b"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"></polygon></svg>
                            <span>Top Rated</span>
                        </div>
                    </div>
                </div>
            </div>

            <!-- RIGHT FORM PANEL -->
            <div class="form-panel">
                <div class="form-box">
                    <h1 class="form-heading">Create Account</h1>
                    <p class="form-subheading">Join Movie Hub today</p>

                    <!-- CLIENT-SIDE ERROR MESSAGE -->
                    <div id="clientErrorBox" class="alert-box alert-error" style="display:none;"></div>

                    <!-- SERVER ERROR MESSAGE -->
                    <asp:Panel ID="pnlError" runat="server" Visible="false">
                        <div class="alert-box alert-error">
                            <asp:Literal ID="litError" runat="server" />
                        </div>
                    </asp:Panel>

                    <div class="form-group">
                        <label class="form-label" for="txtName">Full Name</label>
                        <asp:TextBox ID="txtName" runat="server" CssClass="form-input" Placeholder="Your full name" required="required" autocomplete="name" />
                    </div>

                    <div class="form-group">
                        <label class="form-label" for="txtEmail">Email Address</label>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-input" TextMode="Email" Placeholder="you@example.com" required="required" autocomplete="email" />
                    </div>

                    <div class="form-group">
                        <label class="form-label" for="txtPassword">Password</label>
                        <asp:TextBox ID="txtPassword" runat="server" CssClass="form-input" TextMode="Password" Placeholder="Create a password (min 6 characters)" required="required" autocomplete="new-password" />
                    </div>

                    <div class="form-group">
                        <label class="form-label" for="txtConfirmPassword">Confirm Password</label>
                        <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="form-input" TextMode="Password" Placeholder="Confirm your password" required="required" autocomplete="new-password" />
                    </div>

                    <asp:Button ID="btnRegister" runat="server" Text="Register" CssClass="btn-submit" OnClick="btnRegister_Click" OnClientClick="return validateRegistration();" />

                    <div class="footer-text">
                        Already have an account? <a href="Login.aspx">Login</a>
                    </div>
                </div>
            </div>
        </div>
    </form>

    <script type="text/javascript">
        function validateRegistration() {
            var errBox = document.getElementById('clientErrorBox');
            errBox.style.display = 'none';
            errBox.innerHTML = '';

            var name = document.getElementById('<%= txtName.ClientID %>').value.trim();
            var email = document.getElementById('<%= txtEmail.ClientID %>').value.trim();
            var pwd = document.getElementById('<%= txtPassword.ClientID %>').value;
            var cpwd = document.getElementById('<%= txtConfirmPassword.ClientID %>').value;

            if (!name || !email || !pwd || !cpwd) {
                showClientError('Please fill in all required fields.');
                return false;
            }

            if (pwd.length < 6) {
                showClientError('Password must be at least 6 characters long.');
                document.getElementById('<%= txtPassword.ClientID %>').focus();
                return false;
            }

            if (pwd !== cpwd) {
                showClientError('Passwords do not match. Please re-enter both passwords.');
                document.getElementById('<%= txtConfirmPassword.ClientID %>').focus();
                return false;
            }

            return true;
        }

        function showClientError(msg) {
            var errBox = document.getElementById('clientErrorBox');
            errBox.innerHTML = msg;
            errBox.style.display = 'block';
        }
    </script>
</body>
</html>
