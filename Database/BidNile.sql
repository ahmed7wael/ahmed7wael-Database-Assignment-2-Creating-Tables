CREATE DATABASE BidNile;
GO

USE BidNile;
GO

CREATE SCHEMA Members;
GO

CREATE TABLE Members.City
(
    ID INT IDENTITY(1,1) NOT NULL,

    Name NVARCHAR(60) NOT NULL,

    CountryCode CHAR(2) NOT NULL,

    CONSTRAINT PK_City
        PRIMARY KEY (ID),

    CONSTRAINT UQ_City_Name_CountryCode
        UNIQUE (Name, CountryCode),

    CONSTRAINT CK_City_CountryCode
        CHECK (CountryCode IN ('EG', 'SA', 'AE'))
    
);
GO

CREATE TABLE Members.Member
(
    ID UNIQUEIDENTIFIER NOT NULL
        CONSTRAINT DF_Member_ID
        DEFAULT NEWID(),

    FullName NVARCHAR(100) NOT NULL,

    Email VARCHAR(254) NOT NULL,

    Mobile VARCHAR(16) NOT NULL,

    NationalIDOrPassport VARCHAR(20) NOT NULL,

    BirthDate DATE NOT NULL,

    IsVerified BIT NOT NULL
        CONSTRAINT DF_Member_IsVerified
        DEFAULT 0,

    RegisteredAt DATETIME2(3) NOT NULL
        CONSTRAINT DF_Member_RegisteredAt
        DEFAULT SYSDATETIME(),

    CityId INT NOT NULL,

    InvitedByMemberId UNIQUEIDENTIFIER NULL,

    CONSTRAINT PK_Member
        PRIMARY KEY (ID),

    CONSTRAINT UQ_Member_Email
        UNIQUE (Email),

    CONSTRAINT UQ_Member_Mobile
        UNIQUE (Mobile),

    CONSTRAINT UQ_Member_NationalIDOrPassport
        UNIQUE (NationalIDOrPassport)
);
GO       

CREATE TABLE Members.Wallet
(
    MemberId UNIQUEIDENTIFIER NOT NULL,

    Balance DECIMAL(13,2) NOT NULL
        CONSTRAINT DF_Wallet_Balance
        DEFAULT 0,

    AmountOnHold DECIMAL(13,2) NOT NULL
        CONSTRAINT DF_Wallet_AmountOnHold
        DEFAULT 0,

    Currency CHAR(3) NOT NULL
        CONSTRAINT DF_Wallet_Currency
        DEFAULT 'EGP',

    LastUpdatedAt DATETIME2(3) NOT NULL
        CONSTRAINT DF_Wallet_LastUpdatedAt
        DEFAULT SYSDATETIME(),

    CONSTRAINT PK_Wallet
        PRIMARY KEY (MemberId),

    CONSTRAINT CK_Wallet_Balance
        CHECK (Balance >= 0),

    CONSTRAINT CK_Wallet_AmountOnHold
        CHECK (AmountOnHold >= 0),

    CONSTRAINT CK_Wallet_AmountOnHold_Balance
        CHECK (AmountOnHold <= Balance),

    CONSTRAINT CK_Wallet_Currency
        CHECK (Currency IN ('EGP', 'SAR', 'AED'))
);
GO
--============================================================
CREATE SCHEMA Warehouses;
GO

CREATE TABLE Warehouses.Warehouse
(
    ID INT IDENTITY(1,1) NOT NULL,

    Name NVARCHAR(80) NOT NULL,

    Capacity INT NOT NULL,

    Latitude FLOAT NOT NULL,

    Longitude FLOAT NOT NULL,

    CityId INT NOT NULL,

    ManagerId INT NOT NULL,

    ManagementStartDate DATE NOT NULL,

    CONSTRAINT PK_Warehouse
        PRIMARY KEY (ID),

    CONSTRAINT UQ_Warehouse_Name
        UNIQUE (Name),

    CONSTRAINT UQ_Warehouse_ManagerId
        UNIQUE (ManagerId),

    CONSTRAINT CK_Warehouse_Capacity
        CHECK (Capacity > 0),

    CONSTRAINT CK_Warehouse_Latitude
        CHECK (Latitude BETWEEN -90 AND 90),

    CONSTRAINT CK_Warehouse_Longitude
        CHECK (Longitude BETWEEN -180 AND 180)
);
GO


CREATE TABLE Warehouses.Employee
(
    ID INT IDENTITY(1,1) NOT NULL,

    MemberId UNIQUEIDENTIFIER NOT NULL,

    WarehouseId INT NOT NULL,

    CONSTRAINT PK_Employee
        PRIMARY KEY (ID),

    CONSTRAINT UQ_Employee_MemberId
        UNIQUE (MemberId)
);
GO
--============================================================

CREATE SCHEMA Catalogue;
GO

CREATE TABLE Catalogue.Category
(
    Code INT NOT NULL,
    ParentCategoryCode INT NULL,

    NameEn NVARCHAR(50) NOT NULL,
    NameAr NVARCHAR(50) NOT NULL,

    Commission DECIMAL(4,2) NOT NULL,

    CONSTRAINT PK_Category
        PRIMARY KEY (Code),

    CONSTRAINT UQ_Category_NameEn
        UNIQUE (NameEn),

    CONSTRAINT CK_Category_CommissionRate
        CHECK (Commission BETWEEN 0 AND 30)
);
GO

CREATE TABLE Catalogue.Item
(
    Code INT IDENTITY(1,1) NOT NULL,

    Title NVARCHAR(150) NOT NULL,
    Description NVARCHAR(MAX) NULL,

    ConditionScore TINYINT NOT NULL,

    Specifications JSON NOT NULL,

    ListedAt DATETIME2(3) NOT NULL
        CONSTRAINT DF_Item_ListedAt
        DEFAULT SYSDATETIME(),

    SellerMemberId UNIQUEIDENTIFIER NOT NULL,
    InspectorEmployeeId INT NOT NULL,

    CategoryCode INT NOT NULL,
    WarehouseId INT NULL,

    CONSTRAINT PK_Item
        PRIMARY KEY (Code),

    CONSTRAINT CK_Item_ConditionScore
        CHECK (ConditionScore BETWEEN 1 AND 10)
);
GO

CREATE TABLE Catalogue.ItemPhoto
(
    ItemCode INT NOT NULL,

    Position TINYINT NOT NULL,

    URL VARCHAR(500) NOT NULL,

    IsMain BIT NOT NULL
        CONSTRAINT DF_ItemPhoto_IsMain
        DEFAULT 0,

    CONSTRAINT PK_ItemPhoto
        PRIMARY KEY (ItemCode, Position),

    CONSTRAINT CK_ItemPhoto_Position
        CHECK (Position BETWEEN 1 AND 20)
);
GO

--============================================================

CREATE SCHEMA Auctions;
GO

CREATE TABLE Auctions.Auction
(
    ID INT IDENTITY(1,1) NOT NULL,

    ItemCode INT NOT NULL,

    StartingPrice DECIMAL(13,2) NOT NULL,

    ReservePrice DECIMAL(13,2) NULL,

    BidIncrement DECIMAL(13,2) NOT NULL
        CONSTRAINT DF_Auction_BidIncrement
        DEFAULT 50.00,

    StartAt DATETIMEOFFSET(3) NOT NULL,

    EndAt DATETIMEOFFSET(3) NOT NULL,

    Status VARCHAR(10) NOT NULL
        CONSTRAINT DF_Auction_Status
        DEFAULT 'Draft',

    CONSTRAINT PK_Auction
        PRIMARY KEY (ID),

    CONSTRAINT CK_Auction_StartingPrice
        CHECK (StartingPrice > 0),

    CONSTRAINT CK_Auction_ReservePrice
        CHECK (ReservePrice IS NULL OR ReservePrice >= StartingPrice),

    CONSTRAINT CK_Auction_BidIncrement
        CHECK (BidIncrement > 0),

    CONSTRAINT CK_Auction_EndAt
        CHECK (EndAt > StartAt),

    CONSTRAINT CK_Auction_Status
        CHECK (Status IN ('Draft', 'Live', 'Ended', 'Cancelled'))
);
GO

CREATE TABLE Auctions.Bid
(
    ID BIGINT IDENTITY(1,1) NOT NULL,

    AuctionId INT NOT NULL,

    MemberId UNIQUEIDENTIFIER NOT NULL,

    Amount DECIMAL(13,2) NOT NULL,

    BidDateTime DATETIME2(3) NOT NULL
        CONSTRAINT DF_Bid_BidDateTime
        DEFAULT SYSDATETIME(),

    IPAddress VARCHAR(45) NOT NULL,

    CONSTRAINT PK_Bid
        PRIMARY KEY (ID),

    CONSTRAINT UQ_Bid_AuctionId_Amount
        UNIQUE (AuctionId, Amount),

    CONSTRAINT CK_Bid_Amount
        CHECK (Amount > 0)
);
GO

CREATE TABLE Auctions.AuctionMember
(
    MemberId UNIQUEIDENTIFIER NOT NULL,

    AuctionId INT NOT NULL,

    FollowedAt DATETIME2(3) NOT NULL
        CONSTRAINT DF_AuctionMember_FollowedAt
        DEFAULT SYSDATETIME(),

    CONSTRAINT PK_AuctionMember
        PRIMARY KEY (MemberId, AuctionId)
);
GO


--============================================================
-- Task 3.1: Add Foreign Keys

-- Members
ALTER TABLE Members.Member
ADD CONSTRAINT FK_Member_City
FOREIGN KEY (CityId)
REFERENCES Members.City(ID)
ON DELETE NO ACTION;
GO

ALTER TABLE Members.Member
ADD CONSTRAINT FK_Member_InvitedByMember
FOREIGN KEY (InvitedByMemberId)
REFERENCES Members.Member(ID)
ON DELETE NO ACTION;
GO

ALTER TABLE Members.Wallet
ADD CONSTRAINT FK_Wallet_Member
FOREIGN KEY (MemberId)
REFERENCES Members.Member(ID)
ON DELETE NO ACTION;
GO

-- Warehouses
ALTER TABLE Warehouses.Warehouse
ADD CONSTRAINT FK_Warehouse_City
FOREIGN KEY (CityId)
REFERENCES Members.City(ID)
ON DELETE NO ACTION;
GO

ALTER TABLE Warehouses.Warehouse
ADD CONSTRAINT FK_Warehouse_Manager
FOREIGN KEY (ManagerId)
REFERENCES Warehouses.Employee(ID)
ON DELETE NO ACTION;
GO

ALTER TABLE Warehouses.Employee
ADD CONSTRAINT FK_Employee_Member
FOREIGN KEY (MemberId)
REFERENCES Members.Member(ID)
ON DELETE NO ACTION;
GO

ALTER TABLE Warehouses.Employee
ADD CONSTRAINT FK_Employee_Warehouse
FOREIGN KEY (WarehouseId)
REFERENCES Warehouses.Warehouse(ID)
ON DELETE NO ACTION;
GO

-- Catalogue
ALTER TABLE Catalogue.Category
ADD CONSTRAINT FK_Category_ParentCategory
FOREIGN KEY (ParentCategoryCode)
REFERENCES Catalogue.Category(Code)
ON DELETE NO ACTION;
GO

ALTER TABLE Catalogue.Item
ADD CONSTRAINT FK_Item_Seller
FOREIGN KEY (SellerMemberId)
REFERENCES Members.Member(ID)
ON DELETE NO ACTION;
GO

ALTER TABLE Catalogue.Item
ADD CONSTRAINT FK_Item_Inspector
FOREIGN KEY (InspectorEmployeeId)
REFERENCES Warehouses.Employee(ID)
ON DELETE NO ACTION;
GO

ALTER TABLE Catalogue.Item
ADD CONSTRAINT FK_Item_Category
FOREIGN KEY (CategoryCode)
REFERENCES Catalogue.Category(Code)
ON DELETE NO ACTION;
GO

ALTER TABLE Catalogue.Item
ADD CONSTRAINT FK_Item_Warehouse
FOREIGN KEY (WarehouseId)
REFERENCES Warehouses.Warehouse(ID)
ON DELETE NO ACTION;
GO

ALTER TABLE Catalogue.ItemPhoto
ADD CONSTRAINT FK_ItemPhoto_Item
FOREIGN KEY (ItemCode)
REFERENCES Catalogue.Item(Code)
ON DELETE CASCADE;
GO

-- Auctions
ALTER TABLE Auctions.Auction
ADD CONSTRAINT FK_Auction_Item
FOREIGN KEY (ItemCode)
REFERENCES Catalogue.Item(Code)
ON DELETE NO ACTION;
GO

ALTER TABLE Auctions.Bid
ADD CONSTRAINT FK_Bid_Auction
FOREIGN KEY (AuctionId)
REFERENCES Auctions.Auction(ID)
ON DELETE NO ACTION;
GO

ALTER TABLE Auctions.Bid
ADD CONSTRAINT FK_Bid_Member
FOREIGN KEY (MemberId)
REFERENCES Members.Member(ID)
ON DELETE NO ACTION;
GO

ALTER TABLE Auctions.AuctionMember
ADD CONSTRAINT FK_AuctionMember_Member
FOREIGN KEY (MemberId)
REFERENCES Members.Member(ID)
ON DELETE NO ACTION;
GO

ALTER TABLE Auctions.AuctionMember
ADD CONSTRAINT FK_AuctionMember_Auction
FOREIGN KEY (AuctionId)
REFERENCES Auctions.Auction(ID)
ON DELETE NO ACTION;
GO
--===============================================================
ALTER TABLE Members.Member
ADD LanguageCode CHAR(2) NOT NULL
    CONSTRAINT DF_Member_LanguageCode DEFAULT 'ar'
    WITH VALUES;
GO

ALTER TABLE Catalogue.Item
ADD IsFeatured BIT NOT NULL
    CONSTRAINT DF_Item_IsFeatured DEFAULT 0
    WITH VALUES;
GO

EXEC sp_rename
    @objname = N'[Auctions].[Bid].[IPAddress]',
    @newname = N'DeviceIp',
    @objtype = N'COLUMN';
GO

ALTER TABLE Warehouses.Warehouse
DROP CONSTRAINT CK_Warehouse_Capacity;
GO

EXEC sp_rename
    'Warehouses.Warehouse.Capacity',
    'MaxItems',
    'COLUMN';
GO

ALTER TABLE Warehouses.Warehouse
ADD CONSTRAINT CK_Warehouse_MaxItems
CHECK (MaxItems > 0);
GO

ALTER TABLE Members.Member
ALTER COLUMN FullName NVARCHAR(150) NOT NULL;
GO

ALTER TABLE Warehouses.Warehouse
DROP CONSTRAINT CK_Warehouse_MaxItems;
GO

-- Change INT to SMALLINT
ALTER TABLE Warehouses.Warehouse
ALTER COLUMN MaxItems SMALLINT NOT NULL;
GO

-- Add the updated CHECK constraint
ALTER TABLE Warehouses.Warehouse
ADD CONSTRAINT CK_Warehouse_MaxItems
CHECK (MaxItems > 0 AND MaxItems <= 30000);
GO


-- Task 3.7

ALTER TABLE Catalogue.Category
DROP CONSTRAINT CK_Category_CommissionRate;
GO

ALTER TABLE Catalogue.Category
ADD CONSTRAINT CK_Category_Commission
CHECK (Commission BETWEEN 0 AND 25);
GO


ALTER TABLE Auctions.Auction
DROP CONSTRAINT CK_Auction_Status;
GO

ALTER TABLE Auctions.Auction
DROP CONSTRAINT DF_Auction_Status;
GO

ALTER TABLE Auctions.Auction
ALTER COLUMN Status VARCHAR(20) NOT NULL;
GO

ALTER TABLE Auctions.Auction
ADD CONSTRAINT DF_Auction_Status
DEFAULT 'PendingReview' FOR Status;
GO

ALTER TABLE Auctions.Auction
ADD CONSTRAINT CK_Auction_Status
CHECK (Status IN ('Draft', 'PendingReview', 'Live', 'Ended', 'Cancelled'));
GO

ALTER TABLE Auctions.Auction
ADD BuyNowPrice DECIMAL(13,2) NULL;
GO

ALTER TABLE Auctions.Auction
WITH CHECK
ADD CONSTRAINT CK_Auction_BuyNowPrice
CHECK (BuyNowPrice IS NULL OR BuyNowPrice > StartingPrice);
GO  
--to review old data if exist

ALTER TABLE Members.Member
ADD VerifiedAt DATETIME2(3) NULL;
GO

ALTER TABLE Members.Member
DROP CONSTRAINT DF_Member_IsVerified
GO

ALTER TABLE Members.Member
DROP COLUMN IsVerified;
GO

CREATE SCHEMA Marketing;
GO


ALTER SCHEMA Marketing
TRANSFER Auctions.AuctionMember;
GO
