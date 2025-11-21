CREATE TABLE Roles(
    RoleID int IDENTITY(1,1) NOT NULL,
    RoleName nvarchar(50) NOT NULL,
    Description nvarchar(200) NULL,
    PRIMARY KEY (RoleID)
);

CREATE TABLE Users(
    UserID varchar(50) NOT NULL,
    FullName nvarchar(100) NOT NULL,
    Username nvarchar(50) NOT NULL,
    PasswordHash nvarchar(255) NOT NULL,
    RoleID int NOT NULL,
    Status nvarchar(20) NULL,
    DateCreated datetime NULL,
    PRIMARY KEY (UserID),
    CONSTRAINT FK_Users_Roles FOREIGN KEY (RoleID)
        REFERENCES Roles(RoleID)
);

CREATE TABLE Products(
    ProductID int IDENTITY(1,1) NOT NULL,
    ProductName nvarchar(100) NOT NULL,
    CategoryID int NULL,
    Price decimal(10,2) NOT NULL,
    Quantity int NULL,
    DateAdded datetime NULL,
    Category nvarchar(100) NOT NULL,
    PRIMARY KEY (ProductID),
    CONSTRAINT FK_Products_CategoryID FOREIGN KEY (CategoryID)
        REFERENCES Roles(RoleID)
);

CREATE TABLE Transactions(
    TransactionID int IDENTITY(1,1) NOT NULL,
    Customer varchar(50) NOT NULL,
    Date datetime NOT NULL,
    TotalAmount decimal(10,2) NOT NULL,
    PaymentMethod nvarchar(50) NULL,
    Status nvarchar(20) NULL,
    PRIMARY KEY (TransactionID)
);
