-- =======================================================
-- Movie Hub - Complete Database Table Creation Script
-- DBMS: Microsoft SQL Server / Azure SQL / LocalDB
-- Database: MovieHubDb
-- Description: Complete 8-table schema with Primary Keys, 
--              Foreign Keys, Indexes, Constraints & Sample Data
-- =======================================================

-- 1. Create Database (Uncomment if needed)
-- CREATE DATABASE MovieHubDb;
-- GO
-- USE MovieHubDb;
-- GO

-- Drop existing tables in reverse order of Foreign Key dependencies
IF OBJECT_ID('dbo.PasswordResetOtps', 'U') IS NOT NULL DROP TABLE dbo.PasswordResetOtps;
IF OBJECT_ID('dbo.Payments', 'U') IS NOT NULL DROP TABLE dbo.Payments;
IF OBJECT_ID('dbo.UserMovies', 'U') IS NOT NULL DROP TABLE dbo.UserMovies;
IF OBJECT_ID('dbo.Reviews', 'U') IS NOT NULL DROP TABLE dbo.Reviews;
IF OBJECT_ID('dbo.MovieGenres', 'U') IS NOT NULL DROP TABLE dbo.MovieGenres;
IF OBJECT_ID('dbo.Genres', 'U') IS NOT NULL DROP TABLE dbo.Genres;
IF OBJECT_ID('dbo.Movies', 'U') IS NOT NULL DROP TABLE dbo.Movies;
IF OBJECT_ID('dbo.Users', 'U') IS NOT NULL DROP TABLE dbo.Users;
GO

-- =======================================================
-- TABLE 1: Users (Primary Key: UserId)
-- Description: Stores user registrations, roles and auth info
-- =======================================================
CREATE TABLE dbo.Users
(
    UserId INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(150) NOT NULL,
    Email NVARCHAR(256) NOT NULL UNIQUE,
    PasswordHash NVARCHAR(256) NOT NULL,
    Role NVARCHAR(50) NOT NULL DEFAULT 'User', -- 'User' or 'Admin'
    IsActive BIT NOT NULL DEFAULT 1,
    CreatedAt DATETIME2 NOT NULL DEFAULT GETUTCDATE(),
    UpdatedAt DATETIME2 NULL
);
GO

CREATE UNIQUE INDEX IX_Users_Email ON dbo.Users(Email);
GO

-- =======================================================
-- TABLE 2: Movies (Primary Key: MovieId)
-- Description: Stores movie catalog, media URLs, ratings & prices
-- =======================================================
CREATE TABLE dbo.Movies
(
    MovieId INT IDENTITY(1,1) PRIMARY KEY,
    Title NVARCHAR(200) NOT NULL,
    Genre NVARCHAR(100) NOT NULL,
    Language NVARCHAR(50) NOT NULL DEFAULT 'Hindi',
    MovieType NVARCHAR(50) NOT NULL DEFAULT 'PAID', -- 'PAID', 'FREE', 'COMING SOON'
    ReleaseDate NVARCHAR(50) NOT NULL,
    Director NVARCHAR(150) NULL,
    Cast NVARCHAR(500) NULL,
    Description NVARCHAR(MAX) NULL,
    ImageUrl NVARCHAR(500) NOT NULL,
    BannerUrl NVARCHAR(500) NULL,
    TrailerUrl NVARCHAR(500) NULL,
    StreamUrl NVARCHAR(500) NULL,
    Rating DECIMAL(3,1) NOT NULL DEFAULT 0.0,
    Price DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    IsFeatured BIT NOT NULL DEFAULT 0,
    CreatedAt DATETIME2 NOT NULL DEFAULT GETUTCDATE(),
    UpdatedAt DATETIME2 NULL
);
GO

CREATE INDEX IX_Movies_Genre ON dbo.Movies(Genre);
CREATE INDEX IX_Movies_Language ON dbo.Movies(Language);
CREATE INDEX IX_Movies_MovieType ON dbo.Movies(MovieType);
GO

-- =======================================================
-- TABLE 3: Genres (Primary Key: GenreId)
-- Description: Master table for movie genre categories
-- =======================================================
CREATE TABLE dbo.Genres
(
    GenreId INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL,
    Description NVARCHAR(500) NULL,
    CreatedAt DATETIME2 NOT NULL DEFAULT GETUTCDATE()
);
GO

-- =======================================================
-- TABLE 4: MovieGenres (Composite PK + 2 Foreign Keys)
-- Description: Many-to-Many mapping between Movies and Genres
-- =======================================================
CREATE TABLE dbo.MovieGenres
(
    MovieId INT NOT NULL,
    GenreId INT NOT NULL,
    
    CONSTRAINT PK_MovieGenres PRIMARY KEY (MovieId, GenreId),
    CONSTRAINT FK_MovieGenres_Movies FOREIGN KEY (MovieId) REFERENCES dbo.Movies(MovieId) ON DELETE CASCADE,
    CONSTRAINT FK_MovieGenres_Genres FOREIGN KEY (GenreId) REFERENCES dbo.Genres(GenreId) ON DELETE CASCADE
);
GO

-- =======================================================
-- TABLE 5: Reviews (Primary Key: ReviewId + 2 Foreign Keys)
-- Description: User ratings & reviews for movies
-- =======================================================
CREATE TABLE dbo.Reviews
(
    ReviewId INT IDENTITY(1,1) PRIMARY KEY,
    MovieId INT NOT NULL,
    UserId INT NULL,
    UserName NVARCHAR(150) NOT NULL,
    Rating DECIMAL(2,1) NOT NULL CHECK (Rating >= 1.0 AND Rating <= 5.0),
    ReviewText NVARCHAR(MAX) NOT NULL,
    ReviewDate NVARCHAR(50) NOT NULL,
    IsApproved BIT NOT NULL DEFAULT 1,
    CreatedAt DATETIME2 NOT NULL DEFAULT GETUTCDATE(),
    UpdatedAt DATETIME2 NULL,

    CONSTRAINT FK_Reviews_Movies FOREIGN KEY (MovieId) REFERENCES dbo.Movies(MovieId) ON DELETE CASCADE,
    CONSTRAINT FK_Reviews_Users FOREIGN KEY (UserId) REFERENCES dbo.Users(UserId) ON DELETE SET NULL
);
GO

CREATE INDEX IX_Reviews_MovieId ON dbo.Reviews(MovieId);
CREATE INDEX IX_Reviews_UserId ON dbo.Reviews(UserId);
GO

-- =======================================================
-- TABLE 6: UserMovies (Primary Key: UserMovieId + 2 Foreign Keys)
-- Description: User library of purchased or watchlist movies
-- =======================================================
CREATE TABLE dbo.UserMovies
(
    UserMovieId INT IDENTITY(1,1) PRIMARY KEY,
    UserId INT NOT NULL,
    MovieId INT NOT NULL,
    AccessType NVARCHAR(50) NOT NULL DEFAULT 'Purchased', -- 'Purchased', 'Free', 'Wishlist'
    PurchasedPrice DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    AddedAt DATETIME2 NOT NULL DEFAULT GETUTCDATE(),

    CONSTRAINT FK_UserMovies_Users FOREIGN KEY (UserId) REFERENCES dbo.Users(UserId) ON DELETE CASCADE,
    CONSTRAINT FK_UserMovies_Movies FOREIGN KEY (MovieId) REFERENCES dbo.Movies(MovieId) ON DELETE CASCADE,
    CONSTRAINT UQ_User_Movie UNIQUE (UserId, MovieId)
);
GO

CREATE INDEX IX_UserMovies_UserId ON dbo.UserMovies(UserId);
CREATE INDEX IX_UserMovies_MovieId ON dbo.UserMovies(MovieId);
GO

-- =======================================================
-- TABLE 7: Payments (Primary Key: PaymentId + 2 Foreign Keys)
-- Description: Stores order transactions and payment status
-- =======================================================
CREATE TABLE dbo.Payments
(
    PaymentId INT IDENTITY(1,1) PRIMARY KEY,
    UserId INT NOT NULL,
     MovieId INT NOT NULL,
    Amount DECIMAL(10,2) NOT NULL,
    GstAmount DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    TotalAmount DECIMAL(10,2) NOT NULL,
    TransactionId NVARCHAR(100) NOT NULL,
    PaymentStatus NVARCHAR(50) NOT NULL DEFAULT 'Success',
    PaymentMethod NVARCHAR(50) NOT NULL DEFAULT 'UPI', -- 'UPI', 'CARD', 'NETBANKING'
    PaymentDate DATETIME2 NOT NULL DEFAULT GETUTCDATE(),

    CONSTRAINT FK_Payments_Users FOREIGN KEY (UserId) REFERENCES dbo.Users(UserId) ON DELETE CASCADE,
    CONSTRAINT FK_Payments_Movies FOREIGN KEY (MovieId) REFERENCES dbo.Movies(MovieId) ON DELETE CASCADE
);
GO

CREATE INDEX IX_Payments_UserId ON dbo.Payments(UserId);
CREATE INDEX IX_Payments_MovieId ON dbo.Payments(MovieId);
GO

-- =======================================================
-- TABLE 8: PasswordResetOtps (Primary Key: Id)
-- Description: Temporary OTP tokens for password reset flow
-- =======================================================
CREATE TABLE dbo.PasswordResetOtps
(
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Email NVARCHAR(256) NOT NULL,
    OtpCode NVARCHAR(50) NULL,
    OtpHash NVARCHAR(MAX) NULL,
    ExpiryTime DATETIME2 NOT NULL,
    IsUsed BIT NOT NULL DEFAULT 0,
    CreatedAt DATETIME2 NOT NULL DEFAULT GETUTCDATE()
);
GO

CREATE INDEX IX_PasswordResetOtps_Email ON dbo.PasswordResetOtps(Email);
GO
