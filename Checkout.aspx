<%@ Page Title="Complete Payment" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Checkout.aspx.cs" Inherits="MovieHub_WebForms.Checkout" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <!-- EMBEDDED CSS: ZERO-DEPENDENCY GUARANTEE (IMMUNE TO BROWSER CACHING) -->
    <style type="text/css">
        .checkout-page-container {
            max-width: 1080px;
            width: 92%;
            margin: 0 auto;
            padding: 24px 0 80px;
            box-sizing: border-box;
        }

        /* BACK LINK & TITLE */
        .pay-back-link {
            color: #ef4444;
            font-size: 13.5px;
            font-weight: 600;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            margin-bottom: 12px;
            transition: color 0.2s ease;
        }

        .pay-back-link:hover {
            color: #f87171;
            text-decoration: underline;
        }

        .pay-main-title {
            color: #ffffff;
            font-size: 32px;
            font-weight: 800;
            margin: 0 0 28px 0;
            letter-spacing: -0.5px;
            font-family: inherit;
        }

        /* 2-COLUMN MAIN GRID */
        .pay-grid {
            display: grid;
            grid-template-columns: 1.25fr 0.95fr;
            gap: 32px;
            align-items: start;
        }

        @media (max-width: 860px) {
            .pay-grid {
                grid-template-columns: 1fr;
                gap: 24px;
            }
        }

        /* CARD CONTAINERS */
        .pay-card {
            background: #121215;
            border: 1px solid #1c1c21;
            border-radius: 12px;
            padding: 22px 24px;
            box-sizing: border-box;
        }

        .pay-section-title {
            font-size: 16px;
            font-weight: 700;
            color: #ffffff;
            margin: 0 0 16px 0;
        }

        /* 2x2 PAYMENT METHODS GRID */
        .pm-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 14px;
        }

        @media (max-width: 480px) {
            .pm-grid {
                grid-template-columns: 1fr;
            }
        }

        .pm-card {
            background: #18181c;
            border: 1px solid #27272a;
            border-radius: 9px;
            padding: 14px 16px;
            cursor: pointer;
            display: flex;
            align-items: center;
            gap: 12px;
            transition: all 0.2s ease;
            user-select: none;
        }

        .pm-card:hover {
            border-color: #3f3f46;
            background: #1f1f24;
        }

        .pm-card.active {
            border-color: #ef4444;
            background: rgba(239, 68, 68, 0.08);
            box-shadow: 0 0 0 1px rgba(239, 68, 68, 0.25);
        }

        .pm-icon-wrap {
            width: 28px;
            height: 28px;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }

        .pm-title {
            color: #ffffff;
            font-size: 13.5px;
            font-weight: 600;
        }

        /* PAYMENT FORM BOX */
        .pay-form-card {
            margin-top: 20px;
        }

        .pm-field-label {
            display: block;
            color: #8e8e93;
            font-size: 13px;
            font-weight: 500;
            margin-bottom: 8px;
        }

        .pm-input {
            background: #18181c;
            border: 1px solid #27272a;
            border-radius: 8px;
            padding: 12px 16px;
            color: #ffffff;
            font-size: 14px;
            width: 100%;
            box-sizing: border-box;
            outline: none;
            font-family: inherit;
            transition: border-color 0.2s ease;
        }

        .pm-input:focus {
            border-color: #52525b;
        }

        .pm-subfields-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 12px;
            margin-top: 12px;
        }

        /* ACTION BUTTONS */
        .pay-actions-row {
            display: flex;
            align-items: center;
            gap: 14px;
            margin-top: 22px;
        }

        .btn-pay-red {
            background: #dc2626;
            color: #ffffff;
            border-radius: 8px;
            padding: 13px 28px;
            font-size: 15px;
            font-weight: 700;
            border: none;
            cursor: pointer;
            flex: 1;
            text-align: center;
            transition: background 0.2s ease, transform 0.15s ease;
            box-shadow: 0 4px 14px rgba(220, 38, 38, 0.35);
        }

        .btn-pay-red:hover {
            background: #b91c1c;
            transform: translateY(-1px);
        }

        .btn-pay-cancel {
            background: #18181c;
            border: 1px solid #27272a;
            border-radius: 8px;
            padding: 13px 28px;
            font-size: 14px;
            font-weight: 600;
            color: #a1a1aa;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            transition: background 0.2s ease, color 0.2s ease;
        }

        .btn-pay-cancel:hover {
            background: #27272a;
            color: #ffffff;
        }

        /* RIGHT COLUMN: ORDER SUMMARY CARD */
        .order-summary-card {
            background: #121215;
            border: 1px solid #1c1c21;
            border-radius: 12px;
            overflow: hidden;
            box-sizing: border-box;
        }

        .summary-banner-box {
            width: 100%;
            height: 220px;
            background: #18181c;
            overflow: hidden;
        }

        .summary-banner-img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            display: block;
        }

        .summary-content {
            padding: 22px 24px;
        }

        .summary-movie-title {
            font-size: 20px;
            font-weight: 800;
            color: #ffffff;
            margin: 0 0 6px 0;
            letter-spacing: -0.3px;
        }

        .summary-movie-sub {
            color: #8e8e93;
            font-size: 13.5px;
            margin: 0 0 18px 0;
        }

        .summary-divider {
            border: none;
            border-top: 1px solid #1f1f24;
            margin: 18px 0;
        }

        .summary-section-heading {
            font-size: 15px;
            font-weight: 700;
            color: #ffffff;
            margin: 0 0 14px 0;
        }

        .summary-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            font-size: 14px;
            color: #a1a1aa;
            margin-bottom: 10px;
        }

        .summary-val {
            color: #ffffff;
            font-weight: 600;
        }

        .summary-total-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            font-size: 16px;
            font-weight: 700;
            color: #ffffff;
            padding-top: 2px;
        }

        .summary-total-val {
            color: #ef4444;
            font-size: 20px;
            font-weight: 800;
        }
    </style>

    <div class="checkout-page-container">
        <!-- BACK LINK -->
        <asp:HyperLink ID="lnkBackToMovie" runat="server" CssClass="pay-back-link">
            &larr; Back to Movie
        </asp:HyperLink>

        <!-- PAGE TITLE -->
        <h1 class="pay-main-title">Complete Payment</h1>

        <!-- 2-COLUMN PAYMENT GRID -->
        <div class="pay-grid">
            <!-- LEFT COLUMN: PAYMENT SELECTION & DETAILS -->
            <div>
                <!-- METHOD SELECTION -->
                <div class="pay-card">
                    <h3 class="pay-section-title">Select Payment Method</h3>
                    <div class="pm-grid">
                        <!-- UPI -->
                        <div class="pm-card active" id="pmUpi" onclick="selectPaymentMethod('UPI')">
                            <div class="pm-icon-wrap">
                                <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="#ef4444" stroke-width="2">
                                    <rect x="5" y="2" width="14" height="20" rx="3"/>
                                    <circle cx="12" cy="18" r="1" fill="#ef4444"/>
                                    <rect x="8" y="6" width="2" height="2" fill="#ef4444"/>
                                    <rect x="11" y="6" width="2" height="2" fill="#ef4444"/>
                                    <rect x="14" y="6" width="2" height="2" fill="#ef4444"/>
                                    <rect x="8" y="9" width="2" height="2" fill="#ef4444"/>
                                    <rect x="11" y="9" width="2" height="2" fill="#ef4444"/>
                                    <rect x="14" y="9" width="2" height="2" fill="#ef4444"/>
                                </svg>
                            </div>
                            <span class="pm-title">UPI</span>
                        </div>

                        <!-- CREDIT CARD -->
                        <div class="pm-card" id="pmCredit" onclick="selectPaymentMethod('Credit Card')">
                            <div class="pm-icon-wrap">
                                <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="#38bdf8" stroke-width="2">
                                    <rect x="2" y="5" width="20" height="14" rx="3"/>
                                    <line x1="2" y1="10" x2="22" y2="10"/>
                                    <circle cx="6" cy="15" r="1.5" fill="#38bdf8"/>
                                </svg>
                            </div>
                            <span class="pm-title">Credit Card</span>
                        </div>

                        <!-- DEBIT CARD -->
                        <div class="pm-card" id="pmDebit" onclick="selectPaymentMethod('Debit Card')">
                            <div class="pm-icon-wrap">
                                <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="#3b82f6" stroke-width="2">
                                    <rect x="2" y="5" width="20" height="14" rx="3"/>
                                    <rect x="5" y="8" width="5" height="3" fill="#3b82f6" rx="1"/>
                                    <line x1="5" y1="15" x2="13" y2="15" stroke-width="1.5"/>
                                </svg>
                            </div>
                            <span class="pm-title">Debit Card</span>
                        </div>

                        <!-- NET BANKING -->
                        <div class="pm-card" id="pmNetBanking" onclick="selectPaymentMethod('Net Banking')">
                            <div class="pm-icon-wrap">
                                <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="#a855f7" stroke-width="2">
                                    <path d="M3 9.5L12 3L21 9.5V11H3V9.5Z"/>
                                    <line x1="5" y1="11" x2="5" y2="18"/>
                                    <line x1="10" y1="11" x2="10" y2="18"/>
                                    <line x1="14" y1="11" x2="14" y2="18"/>
                                    <line x1="19" y1="11" x2="19" y2="18"/>
                                    <rect x="2" y="18" width="20" height="3" fill="#a855f7" rx="1"/>
                                </svg>
                            </div>
                            <span class="pm-title">Net Banking</span>
                        </div>
                    </div>
                </div>

                <!-- PAYMENT INPUT DETAILS -->
                <div class="pay-card pay-form-card">
                    <h3 class="pay-section-title" id="lblFormTitle">UPI Payment</h3>
                    
                    <!-- HIDDEN FIELD FOR SELECTED METHOD -->
                    <asp:HiddenField ID="hfPaymentMethod" runat="server" Value="UPI" />

                    <!-- UPI FORM PANEL -->
                    <div id="panelUpi">
                        <label class="pm-field-label">UPI ID</label>
                        <asp:TextBox ID="txtUpiId" runat="server" CssClass="pm-input" placeholder="yourname@upi" Text="yourname@upi" />
                    </div>

                    <!-- CARD FORM PANEL -->
                    <div id="panelCard" style="display: none;">
                        <label class="pm-field-label">Card Number</label>
                        <asp:TextBox ID="txtCardNumber" runat="server" CssClass="pm-input" placeholder="4532 XXXX XXXX 8892" />
                        <div class="pm-subfields-grid">
                            <div>
                                <label class="pm-field-label">Expiry (MM/YY)</label>
                                <asp:TextBox ID="txtExpiry" runat="server" CssClass="pm-input" placeholder="12/28" />
                            </div>
                            <div>
                                <label class="pm-field-label">CVV</label>
                                <asp:TextBox ID="txtCvv" runat="server" CssClass="pm-input" placeholder="123" TextMode="Password" />
                            </div>
                        </div>
                    </div>

                    <!-- NET BANKING PANEL -->
                    <div id="panelNetBanking" style="display: none;">
                        <label class="pm-field-label">Select Your Bank</label>
                        <asp:DropDownList ID="ddlBank" runat="server" CssClass="pm-input">
                            <asp:ListItem Value="HDFC">HDFC Bank</asp:ListItem>
                            <asp:ListItem Value="SBI">State Bank of India (SBI)</asp:ListItem>
                            <asp:ListItem Value="ICICI">ICICI Bank</asp:ListItem>
                            <asp:ListItem Value="AXIS">Axis Bank</asp:ListItem>
                            <asp:ListItem Value="KOTAK">Kotak Mahindra Bank</asp:ListItem>
                        </asp:DropDownList>
                    </div>

                    <!-- ACTION BUTTONS (PAY & CANCEL) -->
                    <div class="pay-actions-row">
                        <asp:Button ID="btnPay" runat="server" Text="Pay ₹99" CssClass="btn-pay-red" OnClick="btnPay_Click" />
                        <asp:HyperLink ID="lnkCancel" runat="server" CssClass="btn-pay-cancel" Text="Cancel" />
                    </div>
                </div>
            </div>

            <!-- RIGHT COLUMN: ORDER SUMMARY -->
            <div class="order-summary-card">
                <!-- BANNER IMAGE -->
                <div class="summary-banner-box">
                    <asp:Image ID="imgBanner" runat="server" CssClass="summary-banner-img" onerror="this.onerror=null;this.src='https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?q=80&w=600&auto=format&fit=crop';" />
                </div>

                <div class="summary-content">
                    <!-- TITLE & SUBTITLE -->
                    <h2 class="summary-movie-title">
                        <asp:Literal ID="litTitle" runat="server">Stree 2</asp:Literal>
                    </h2>
                    <div class="summary-movie-sub">
                        <asp:Literal ID="litGenreLang" runat="server">Horror/Comedy • Hindi</asp:Literal>
                    </div>

                    <hr class="summary-divider" />

                    <!-- ORDER SUMMARY BREAKDOWN -->
                    <h3 class="summary-section-heading">Order Summary</h3>

                    <div class="summary-row">
                        <span>Movie Price</span>
                        <span class="summary-val">&#8377;<asp:Literal ID="litPrice" runat="server">99</asp:Literal></span>
                    </div>

                    <div class="summary-row">
                        <span>GST (18%)</span>
                        <span class="summary-val">&#8377;<asp:Literal ID="litGst" runat="server">18</asp:Literal></span>
                    </div>

                    <hr class="summary-divider" />

                    <!-- TOTAL -->
                    <div class="summary-total-row">
                        <span>Total</span>
                        <span class="summary-total-val">&#8377;<asp:Literal ID="litTotal" runat="server">117</asp:Literal></span>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- CLIENT SCRIPT FOR INSTANT PAYMENT METHOD SWITCHING -->
    <script type="text/javascript">
        function selectPaymentMethod(method) {
            document.getElementById('<%= hfPaymentMethod.ClientID %>').value = method;

            // Reset cards
            document.getElementById('pmUpi').classList.remove('active');
            document.getElementById('pmCredit').classList.remove('active');
            document.getElementById('pmDebit').classList.remove('active');
            document.getElementById('pmNetBanking').classList.remove('active');

            // Hide panels
            document.getElementById('panelUpi').style.display = 'none';
            document.getElementById('panelCard').style.display = 'none';
            document.getElementById('panelNetBanking').style.display = 'none';

            var formTitle = document.getElementById('lblFormTitle');

            if (method === 'UPI') {
                document.getElementById('pmUpi').classList.add('active');
                document.getElementById('panelUpi').style.display = 'block';
                formTitle.innerText = 'UPI Payment';
            } else if (method === 'Credit Card') {
                document.getElementById('pmCredit').classList.add('active');
                document.getElementById('panelCard').style.display = 'block';
                formTitle.innerText = 'Credit Card Payment';
            } else if (method === 'Debit Card') {
                document.getElementById('pmDebit').classList.add('active');
                document.getElementById('panelCard').style.display = 'block';
                formTitle.innerText = 'Debit Card Payment';
            } else if (method === 'Net Banking') {
                document.getElementById('pmNetBanking').classList.add('active');
                document.getElementById('panelNetBanking').style.display = 'block';
                formTitle.innerText = 'Net Banking';
            }
        }
    </script>
</asp:Content>
