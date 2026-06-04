--  Stock Portfolio Management System
--  CS420 - Database Management
DROP DATABASE IF EXISTS stock_portfolio;
CREATE DATABASE stock_portfolio;
USE stock_portfolio;

--  TABLE DEFINITIONS

CREATE TABLE Investor (
    InvestorID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) NOT NULL,
    Country VARCHAR(50) NOT NULL,
    Phone VARCHAR(20)
);

CREATE TABLE BrokerageAccount (
    AccountID INT AUTO_INCREMENT PRIMARY KEY,
    AccountType VARCHAR(50) NOT NULL,
    BrokerName VARCHAR(100) NOT NULL,
    Balance DECIMAL(12,2) NOT NULL,
    InvestorID INT NOT NULL
);

CREATE TABLE Company (
    CompanyID INT AUTO_INCREMENT PRIMARY KEY,
    CompanyName VARCHAR(100) NOT NULL,
    Industry VARCHAR(50) NOT NULL,
    Country VARCHAR(50) NOT NULL,
    FoundedYear INT
);

CREATE TABLE Stock (
    StockID INT AUTO_INCREMENT PRIMARY KEY,
    TickerSymbol VARCHAR(20) NOT NULL,
    ExchangeName VARCHAR(50) NOT NULL,
    CurrentPrice DECIMAL(10,2) NOT NULL,
    CompanyID INT NOT NULL
);

CREATE TABLE TradeTransaction (
    TransactionID INT AUTO_INCREMENT PRIMARY KEY,
    TradeDate DATE NOT NULL,
    TradeType VARCHAR(10) NOT NULL,
    Quantity INT NOT NULL,
    PricePerShare DECIMAL(10,2) NOT NULL,
    AccountID INT NOT NULL,
    StockID INT NOT NULL
);

-- ALTER TABLE
ALTER TABLE BrokerageAccount
ADD CONSTRAINT FK_Account_Investor
FOREIGN KEY (InvestorID)
REFERENCES Investor(InvestorID)
ON DELETE CASCADE
ON UPDATE CASCADE;

ALTER TABLE Stock
ADD CONSTRAINT FK_Stock_Company
FOREIGN KEY (CompanyID)
REFERENCES Company(CompanyID)
ON DELETE CASCADE
ON UPDATE CASCADE;

ALTER TABLE TradeTransaction
ADD CONSTRAINT FK_Transaction_Account
FOREIGN KEY (AccountID)
REFERENCES BrokerageAccount(AccountID)
ON DELETE CASCADE
ON UPDATE CASCADE;

ALTER TABLE TradeTransaction
ADD CONSTRAINT FK_Transaction_Stock
FOREIGN KEY (StockID)
REFERENCES Stock(StockID)
ON DELETE CASCADE
ON UPDATE CASCADE;

--  SAMPLE DATA
--  Investor
INSERT INTO Investor (FirstName, LastName, Email, Country, Phone) VALUES
('Jace', 'Beleren', 'jace@planeswalker.com', 'Dominaria', '206-184-2731'),
('Chandra', 'Nalaar', 'chandra@planeswalker.com', 'Kaladesh', '602-731-9845'),
('Liliana', 'Vess', 'liliana@planeswalker.com', 'Innistrad', '410-882-4637');

--  BrokerageAccount
INSERT INTO BrokerageAccount (AccountType, BrokerName, Balance, InvestorID) VALUES
('Collector', 'Card Kingdom', 80000.00, 1),
('Trader', 'TCGPlayer', 40000.00, 2),
('Investor', 'Star City Games', 60000.00, 3);

-- Company
INSERT INTO Company (CompanyName, Industry, Country, FoundedYear) VALUES
('Wizards of the Coast', 'Trading Cards', 'USA', 1990),
('Hasbro', 'Gaming', 'USA', 1923),
('TCGPlayer', 'Marketplace', 'USA', 1998);

-- Stock
INSERT INTO Stock (TickerSymbol, ExchangeName, CurrentPrice, CompanyID) VALUES
('BLACKLOTUS', 'ReservedList', 25000.00, 1),
('MOXPEARL', 'ReservedList', 5500.00, 1),
('TIMETWIST', 'ReservedList', 7000.00, 1),
('HAS', 'NASDAQ', 68.50, 2),
('TCG', 'Marketplace', 125.75, 3);

-- TradeTransactions
INSERT INTO TradeTransaction (TradeDate, TradeType, Quantity, PricePerShare, AccountID, StockID) VALUES
('2026-01-15','BUY',1,25000.00,1,1),
('2026-01-20','BUY',2,5200.00,2,2),
('2026-02-05','SELL',1,5500.00,2,2),
('2026-02-15','BUY',3,5400.00,1,2),
('2026-03-01','BUY',2,7000.00,3,3),
('2026-03-18','BUY',1,7200.00,1,3),
('2026-04-01','BUY',100,68.50,1,4),
('2026-04-12','SELL',40,72.00,1,4),
('2026-04-20','BUY',75,69.25,2,4),
('2026-05-01','BUY',30,125.75,3,5),
('2026-05-08','BUY',20,128.00,2,5),
('2026-05-20','SELL',10,132.00,3,5);