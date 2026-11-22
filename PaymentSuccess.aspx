<%@ Page Title="Payment Successful" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="PaymentSuccess.aspx.cs" Inherits="MovieHub_WebForms.PaymentSuccess" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <!-- EMBEDDED CSS: ZERO-DEPENDENCY GUARANTEE (IMMUNE TO BROWSER CACHING) -->
    <style type="text/css">
        .success-page-wrapper {
            min-height: calc(100vh - 280px);
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 60px 20px;
            box-sizing: border-box;
        }

        .success-card {
            max-width: 520px;
            width: 100%;
            text-align: center;
            margin: 0 auto;
        }

        /* 3D GLOSSY GREEN SQUARE WITH WHITE CHECKMARK (MATCHING SCREENSHOT EXACTLY) */
        .success-icon-box {
            width: 72px;
            height: 72px;
            border-radius: 18px;
            background: linear-gradient(145deg, #4ade80 0%, #16a34a 100%);
            box-shadow: 0 10px 25px rgba(22, 163, 74, 0.4), inset 0 2px 4px rgba(255, 255, 255, 0.35);
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 24px;
        }

        .success-title {
            font-size: 32px;
            font-weight: 800;
            color: #ffffff;
            margin: 0 0 10px 0;
            letter-spacing: -0.5px;
            font-family: inherit;
        }

        .success-subtitle {
            color: #a1a1aa;
            font-size: 15px;
            margin: 0 0 10px 0;
            font-weight: 400;
        }

        .success-subtitle strong {
            color: #ffffff;
            font-weight: 700;
        }

        .success-amount-line {
            color: #22c55e;
            font-size: 14.5px;
            font-weight: 600;
            margin: 0 0 32px 0;
        }

        .success-actions-row {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 14px;
        }

        .btn-success-red {
            background: #dc2626;
            color: #ffffff;
            font-size: 14.5px;
            font-weight: 700;
            padding: 12px 26px;
            border-radius: 8px;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            transition: background 0.2s ease, transform 0.15s ease;
            box-shadow: 0 4px 14px rgba(220, 38, 38, 0.35);
        }

        .btn-success-red:hover {
            background: #b91c1c;
            transform: translateY(-1px);
            color: #ffffff;
        }

        .btn-success-dark {
            background: #18181c;
            border: 1px solid #27272a;
            color: #e4e4e7;
            font-size: 14.5px;
            font-weight: 600;
            padding: 12px 26px;
            border-radius: 8px;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            transition: background 0.2s ease, color 0.2s ease;
        }

        .btn-success-dark:hover {
            background: #27272a;
            color: #ffffff;
        }
    </style>

    <div class="success-page-wrapper">
        <div class="success-card">
            <!-- 3D GREEN ROUNDED SQUARE WITH WHITE CHECKMARK -->
            <div class="success-icon-box">
                <svg width="36" height="36" viewBox="0 0 24 24" fill="none" stroke="#ffffff" stroke-width="3.5" stroke-linecap="round" stroke-linejoin="round">
                    <polyline points="20 6 9 17 4 12"></polyline>
                </svg>
            </div>

            <!-- TITLE -->
            <h1 class="success-title">Payment Successful!</h1>

            <!-- SUBTITLE -->
            <p class="success-subtitle">
                <strong><asp:Literal ID="litMovieTitle" runat="server">Stree 2</asp:Literal></strong> has been added to your library.
            </p>

            <!-- GREEN AMOUNT & METHOD LINE -->
            <p class="success-amount-line">
                &#8377;<asp:Literal ID="litAmount" runat="server">99</asp:Literal> paid successfully via <asp:Literal ID="litMethod" runat="server">UPI</asp:Literal>
            </p>

            <!-- ACTION BUTTONS -->
            <div class="success-actions-row">
                <a href='WatchMovie.aspx?id=<%: Request.QueryString["mid"] ?? "3" %>' class="btn-success-red">&#9658; Watch Movie Now</a>
                <a href="MyMovies.aspx" class="btn-success-dark">Go to My Movies</a>
                <a href="Default.aspx" class="btn-success-dark">Back to Home</a>
            </div>
        </div>
    </div>
</asp:Content>
