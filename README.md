# MovieHub - ASP.NET Web Forms (.NET Framework 4.8)

This project has been completely converted to **ASP.NET Web Forms (.aspx & .aspx.cs)** with **ZERO Controllers** and **ZERO Models** as requested. All data operations utilize classic, direct **ADO.NET** (`SqlConnection`, `SqlCommand`, `SqlDataAdapter`, `DataTable`) connected to Microsoft SQL Server (`MovieHubDb`).

---

## Architecture & Structure

```
MovieHub_WebForms/
│
├── App_Code/
│   └── DbHelper.cs                  # Direct ADO.NET queries, commands & password hashing
│
├── css/
│   ├── style.css                    # Modern sleek dark theme design system
│   └── admin.css                    # Admin dashboard & management tables styling
│
├── Site.Master & Site.Master.cs     # Master page with dynamic navigation, auth & search
├── Default.aspx & .aspx.cs          # Home page (Hero banner, Trending, New Releases, Free)
├── Movies.aspx & .aspx.cs           # Catalog with search, filters (genre, language, type)
├── MovieDetails.aspx & .aspx.cs     # Movie details, trailers, reviews & ratings, watch/buy
├── WatchMovie.aspx & .aspx.cs       # Video player / streaming room
├── MyMovies.aspx & .aspx.cs         # User purchased library
├── Checkout.aspx & .aspx.cs         # Order checkout with 18% GST & UPI/Card/NetBanking
├── PaymentSuccess.aspx & .aspx.cs   # Payment confirmation receipt
├── Login.aspx & .aspx.cs            # Sign in with session management
├── Register.aspx & .aspx.cs         # New account registration
├── ForgotPassword.aspx & .aspx.cs   # 6-Digit OTP generator for password reset
├── VerifyOTP.aspx & .aspx.cs        # OTP code verification
├── ResetPassword.aspx & .aspx.cs    # Set new password
├── Profile.aspx & .aspx.cs          # Account management & change password
├── Logout.aspx & .aspx.cs           # Clear session and logout
│
├── Admin/
│   ├── Admin.Master & .cs           # Admin navigation sidebar with role authorization
│   ├── Dashboard.aspx & .cs         # Analytics metrics, total revenue, recent orders
│   ├── ManageMovies.aspx & .cs      # Movie catalog table with search & delete
│   ├── AddEditMovie.aspx & .cs      # Create or update movie form
│   ├── ManageUsers.aspx & .cs       # User accounts, active status toggle, role change
│   ├── ManageReviews.aspx & .cs     # Audience review moderation (Approve / Remove)
│   └── ManagePayments.aspx & .cs    # Transaction log & total revenue
│
├── Web.config                       # Database connection strings & .NET 4.8 runtime config
├── MovieHub_WebForms.csproj         # Visual Studio C# Project File
├── MovieHub_WebForms.sln            # Visual Studio Solution File
└── run.ps1                          # One-click IIS Express launcher script
```

---

## Pre-Configured Login Credentials

### 1. Administrator Account:
* **Email:** `admin@moviehub.com`
* **Password:** `admin123`
* **Access:** Full Admin Portal (`/Admin/Dashboard.aspx`), movie management, order metrics.

### 2. Standard User Account:
* **Email:** `rahul@example.com`
* **Password:** `demo123`
* **Access:** Movie streaming, checkout, personal library, reviews.

---

## How to Run

### Method 1: Using Visual Studio (Recommended for College Submission)
1. Double-click [MovieHub_WebForms.sln](file:///c:/Users/HP/source/repos/mvh/MovieHub_WebForms/MovieHub_WebForms.sln) to open in **Visual Studio**.
2. In Solution Explorer, right-click `Default.aspx` and select **"Set As Start Page"**.
3. Press **F5** or **Ctrl + F5** to launch the site in your browser.

### Method 2: Using the PowerShell Launcher
Run the following in PowerShell:
```powershell
.\run.ps1
```
This automatically launches IIS Express at `http://localhost:51234/Default.aspx`.
