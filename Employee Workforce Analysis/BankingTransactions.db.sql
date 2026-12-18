BEGIN TRANSACTION;
CREATE TABLE IF NOT EXISTS "BankingTransactions" (
	"TransactionID"	INTEGER,
	"CustomerID"	TEXT,
	"TransactionDate"	TEXT,
	"TransactionType"	TEXT,
	"AccountType"	TEXT,
	"TransactionAmount"	REAL,
	"Branch"	TEXT,
	"PaymentMethod"	TEXT,
	"TransactionStatus"	TEXT,
	PRIMARY KEY("TransactionID")
);
INSERT INTO "BankingTransactions" VALUES (1001,'C001','2026-01-05','Deposit','Savings',5000.0,'Johannesburg','Cash','Completed');
INSERT INTO "BankingTransactions" VALUES (1002,'C002','2026-01-06','Withdrawal','Cheque',2500.0,'Pretoria','ATM','Completed');
INSERT INTO "BankingTransactions" VALUES (1003,'C003','2026-01-07','Transfer','Savings',3500.0,'Cape Town','Mobile App','Completed');
INSERT INTO "BankingTransactions" VALUES (1004,'C004','2026-01-08','Card Payment','Cheque',1200.0,'Durban','Debit Card','Completed');
INSERT INTO "BankingTransactions" VALUES (1005,'C005','2026-01-09','Deposit','Business',15000.0,'Johannesburg','EFT','Completed');
INSERT INTO "BankingTransactions" VALUES (1006,'C001','2026-01-10','Withdrawal','Savings',800.0,'Polokwane','ATM','Completed');
INSERT INTO "BankingTransactions" VALUES (1007,'C006','2026-01-11','Transfer','Cheque',4200.0,'Pretoria','Mobile App','Pending');
INSERT INTO "BankingTransactions" VALUES (1008,'C007','2026-01-12','Deposit','Savings',7000.0,'Durban','Cash','Completed');
INSERT INTO "BankingTransactions" VALUES (1009,'C008','2026-01-13','Card Payment','Cheque',950.0,'Cape Town','Debit Card','Completed');
INSERT INTO "BankingTransactions" VALUES (1010,'C009','2026-01-14','Withdrawal','Business',6000.0,'Johannesburg','ATM','Failed');
CREATE VIEW Banking_Overview AS
SELECT
    COUNT(*) AS Total_Transactions,
    SUM(TransactionAmount) AS Total_Transaction_Value,
    AVG(TransactionAmount) AS Average_Transaction_Value,
    MAX(TransactionAmount) AS Highest_Transaction,
    MIN(TransactionAmount) AS Lowest_Transaction
FROM BankingTransactions;
CREATE VIEW Branch_Performance_Analysis AS
SELECT
    Branch,
    COUNT(*) AS Transaction_Count,
    SUM(TransactionAmount) AS Total_Transaction_Value,
    AVG(TransactionAmount) AS Average_Transaction_Value
FROM BankingTransactions
GROUP BY Branch;
CREATE VIEW Customer_Transaction_Analysis AS
SELECT
    CustomerID,
    COUNT(*) AS Transaction_Count,
    SUM(TransactionAmount) AS Total_Transaction_Value
FROM BankingTransactions
GROUP BY CustomerID;
CREATE VIEW Payment_Method_Analysis AS
SELECT
    PaymentMethod,
    COUNT(*) AS Transaction_Count,
    SUM(TransactionAmount) AS Total_Transaction_Value
FROM BankingTransactions
GROUP BY PaymentMethod;
CREATE VIEW Transaction_Status_Analysis AS
SELECT
    TransactionStatus,
    COUNT(*) AS Transaction_Count,
    SUM(TransactionAmount) AS Total_Amount
FROM BankingTransactions
GROUP BY TransactionStatus;
CREATE VIEW Transaction_Type_Analysis AS
SELECT
    TransactionType,
    COUNT(*) AS Transaction_Count,
    SUM(TransactionAmount) AS Total_Amount,
    AVG(TransactionAmount) AS Average_Amount
FROM BankingTransactions
GROUP BY TransactionType;
COMMIT;
