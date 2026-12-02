--  Project Title : Insurance Claims Lifecycle & Operational Intelligence

CREATE DATABASE INSURANCE_OPERATIONS;
USE INSURANCE_OPERATIONS;
-- TABLE 1
CREATE TABLE INSURANCE_CUSTOMERS (
    Customer_ID INT PRIMARY KEY,
    Customer_Name VARCHAR(100),
    Date_Of_Birth DATE,
    Gender VARCHAR(10),
    City VARCHAR(50),
    Region VARCHAR(50),
    Customer_Since DATE,
    Customer_Status VARCHAR(20)
);
INSERT INTO INSURANCE_CUSTOMERS
(Customer_ID, Customer_Name, Date_Of_Birth, Gender, City, Region, Customer_Since, Customer_Status)
VALUES
(1001, 'Arun Kumar', '1988-04-12', 'Male', 'Chennai', 'South', '2019-06-15', 'Active'),
(1002, 'Priya Sharma', '1992-08-25', 'Female', 'Bengaluru', 'South', '2020-02-10', 'Active'),
(1003, 'Rahul Verma', '1985-11-03', 'Male', 'Mumbai', 'West', '2018-09-22', 'Active'),
(1004, 'Sneha Iyer', '1995-01-18', 'Female', 'Chennai', 'South', '2021-04-05', 'Active'),
(1005, 'Vikram Singh', '1982-07-29', 'Male', 'Delhi', 'North', '2017-12-11', 'Active'),
(1006, 'Meena Raj', '1990-03-14', 'Female', 'Coimbatore', 'South', '2020-08-19', 'Active'),
(1007, 'Karthik Rao', '1987-09-07', 'Male', 'Hyderabad', 'South', '2019-11-02', 'Inactive'),
(1008, 'Anjali Mehta', '1993-06-21', 'Female', 'Pune', 'West', '2022-01-14', 'Active'),
(1009, 'Suresh Babu', '1979-12-30', 'Male', 'Kochi', 'South', '2016-05-27', 'Active'),
(1010, 'Divya Nair', '1996-10-09', 'Female', 'Kochi', 'South', '2023-03-18', 'Active'),
(1011, 'Rohan Gupta', '1989-02-16', 'Male', 'Jaipur', 'North', '2020-06-09', 'Active'),
(1012, 'Lakshmi Devi', '1984-05-28', 'Female', 'Madurai', 'South', '2018-03-12', 'Active'),
(1013, 'Amit Patel', '1991-07-11', 'Male', 'Ahmedabad', 'West', '2021-09-25', 'Active'),
(1014, 'Pooja Reddy', '1994-11-19', 'Female', 'Hyderabad', 'South', '2022-05-08', 'Active'),
(1015, 'Manoj Das', '1980-01-24', 'Male', 'Kolkata', 'East', '2017-08-16', 'Inactive'),
(1016, 'Keerthana S', '1997-04-06', 'Female', 'Chennai', 'South', '2023-07-21', 'Active'),
(1017, 'Naveen Kumar', '1986-06-13', 'Male', 'Bengaluru', 'South', '2019-01-30', 'Active'),
(1018, 'Shalini Kapoor', '1990-09-26', 'Female', 'Delhi', 'North', '2020-11-17', 'Active'),
(1019, 'Deepak Joshi', '1983-03-08', 'Male', 'Pune', 'West', '2018-07-04', 'Active'),
(1020, 'Harini Mohan', '1995-12-15', 'Female', 'Coimbatore', 'South', '2022-10-13', 'Active'),
(1021, 'Sanjay Menon', '1978-08-02', 'Male', 'Kochi', 'South', '2016-09-19', 'Active'),
(1022, 'Aishwarya Rao', '1992-02-27', 'Female', 'Mysuru', 'South', '2021-02-23', 'Active'),
(1023, 'Varun Malhotra', '1988-10-17', 'Male', 'Delhi', 'North', '2019-04-11', 'Active'),
(1024, 'Nandhini Kumar', '1996-05-09', 'Female', 'Madurai', 'South', '2023-01-06', 'Active'),
(1025, 'Rajesh Shah', '1981-11-22', 'Male', 'Ahmedabad', 'West', '2017-06-28', 'Active'),
(1026, 'Swetha R', '1993-03-31', 'Female', 'Chennai', 'South', '2020-09-14', 'Active'),
(1027, 'Arvind Krishnan', '1985-07-05', 'Male', 'Mumbai', 'West', '2018-12-03', 'Active'),
(1028, 'Neha Agarwal', '1991-01-12', 'Female', 'Jaipur', 'North', '2021-06-18', 'Inactive'),
(1029, 'Prakash Iyer', '1976-04-23', 'Male', 'Chennai', 'South', '2015-10-07', 'Active'),
(1030, 'Monica Joseph', '1994-08-14', 'Female', 'Bengaluru', 'South', '2022-03-29', 'Active');

SELECT * FROM INSURANCE_CUSTOMERS;
SELECT Region, COUNT(*) AS Total_Customers FROM INSURANCE_CUSTOMERS GROUP BY Region;
SELECT Customer_Status AS Status, COUNT(*) AS Total_Customers FROM INSURANCE_CUSTOMERS GROUP BY Customer_Status;
SELECT City, COUNT(*) AS Customer_Count FROM INSURANCE_CUSTOMERS GROUP BY City HAVING COUNT(*) > 2;
SELECT 
    Customer_Name AS Customer_Details,
    Gender AS Customer_Gender, Customer_Status AS Current_Status
    FROM INSURANCE_CUSTOMERS WHERE Customer_Since > '2021-12-31';
SELECT Customer_Name, City FROM INSURANCE_CUSTOMERS WHERE Customer_Status = 'Active'  AND City IN ('Chennai', 'Bengaluru');
SELECT 
    Customer_Name AS Customer_Name,
    Customer_Since AS Customer_Registration_Date
FROM INSURANCE_CUSTOMERS
WHERE Customer_Since < '2020-01-01';

-- Table 2

CREATE TABLE INSURANCE_POLICIES (
    Policy_ID INT PRIMARY KEY,
    Customer_ID INT,
    Policy_Type VARCHAR(50),
    Policy_Start_Date DATE,
    Policy_End_Date DATE,
    Premium_Amount DECIMAL(10,2),
    Coverage_Amount DECIMAL(12,2),
    Policy_Term_Years INT,
    Policy_Status VARCHAR(20),
    FOREIGN KEY (Customer_ID) REFERENCES INSURANCE_CUSTOMERS(Customer_ID)
);

INSERT INTO INSURANCE_POLICIES
(Policy_ID, Customer_ID, Policy_Type, Policy_Start_Date, Policy_End_Date,
 Premium_Amount, Coverage_Amount, Policy_Term_Years, Policy_Status)
VALUES
(5001, 1001, 'Vehicle', '2021-06-15', '2026-06-14', 18500.00, 800000.00, 5, 'Active'),
(5002, 1001, 'Life', '2020-03-10', '2030-03-09', 32000.00, 2500000.00, 10, 'Active'),
(5003, 1002, 'Health', '2022-01-20', '2027-01-19', 24000.00, 1000000.00, 5, 'Active'),
(5004, 1003, 'Vehicle', '2019-08-05', '2024-08-04', 16000.00, 600000.00, 5, 'Expired'),
(5005, 1004, 'Home', '2023-04-12', '2033-04-11', 28000.00, 3500000.00, 10, 'Active'),
(5006, 1005, 'Life', '2018-12-01', '2028-11-30', 45000.00, 4000000.00, 10, 'Active'),
(5007, 1006, 'Health', '2021-09-18', '2026-09-17', 21000.00, 1200000.00, 5, 'Active'),
(5008, 1007, 'Vehicle', '2020-11-25', '2025-11-24', 17500.00, 750000.00, 5, 'Expired'),
(5009, 1008, 'Life', '2022-02-14', '2032-02-13', 38000.00, 3000000.00, 10, 'Active'),
(5010, 1009, 'Home', '2019-05-20', '2029-05-19', 31000.00, 2800000.00, 10, 'Active'),
(5011, 1010, 'Health', '2023-03-18', '2028-03-17', 26000.00, 1500000.00, 5, 'Active'),
(5012, 1011, 'Vehicle', '2021-07-10', '2026-07-09', 19000.00, 900000.00, 5, 'Active'),
(5013, 1012, 'Life', '2018-04-15', '2028-04-14', 42000.00, 3500000.00, 10, 'Active'),
(5014, 1013, 'Home', '2022-09-01', '2032-08-31', 29500.00, 4000000.00, 10, 'Active'),
(5015, 1014, 'Health', '2021-10-22', '2026-10-21', 23000.00, 1100000.00, 5, 'Active'),
(5016, 1015, 'Vehicle', '2017-08-16', '2022-08-15', 15000.00, 550000.00, 5, 'Expired'),
(5017, 1016, 'Life', '2023-07-21', '2033-07-20', 35000.00, 3000000.00, 10, 'Active'),
(5018, 1017, 'Health', '2020-02-05', '2025-02-04', 22000.00, 1000000.00, 5, 'Expired'),
(5019, 1018, 'Vehicle', '2022-11-12', '2027-11-11', 20000.00, 850000.00, 5, 'Active'),
(5020, 1019, 'Home', '2020-06-30', '2030-06-29', 33000.00, 3200000.00, 10, 'Active'),
(5021, 1020, 'Health', '2022-10-13', '2027-10-12', 25000.00, 1300000.00, 5, 'Active'),
(5022, 1021, 'Life', '2017-09-19', '2027-09-18', 48000.00, 4500000.00, 10, 'Active'),
(5023, 1022, 'Vehicle', '2021-03-15', '2026-03-14', 18000.00, 700000.00, 5, 'Expired'),
(5024, 1023, 'Health', '2023-05-08', '2028-05-07', 27000.00, 1600000.00, 5, 'Active'),
(5025, 1024, 'Life', '2023-01-06', '2033-01-05', 36000.00, 2800000.00, 10, 'Active'),
(5026, 1025, 'Home', '2019-07-01', '2029-06-30', 30000.00, 3000000.00, 10, 'Active'),
(5027, 1026, 'Vehicle', '2020-09-14', '2025-09-13', 16500.00, 650000.00, 5, 'Expired'),
(5028, 1027, 'Life', '2018-12-03', '2028-12-02', 44000.00, 3800000.00, 10, 'Active'),
(5029, 1029, 'Health', '2019-10-07', '2024-10-06', 20000.00, 1000000.00, 5, 'Expired'),
(5030, 1030, 'Vehicle', '2022-03-29', '2027-03-28', 19500.00, 800000.00, 5, 'Active');

SELECT * FROM INSURANCE_POLICIES;
SELECT Policy_Type, COUNT(*) AS Number_Of_Policies FROM INSURANCE_POLICIES GROUP BY Policy_Type;
SELECT Policy_ID, Customer_ID, Premium_Amount FROM INSURANCE_POLICIES WHERE Policy_Status = 'Active'AND Premium_Amount > 20000;
SELECT Policy_Type, AVG(Premium_Amount) AS Average_Premium FROM INSURANCE_POLICIES
GROUP BY Policy_Type HAVING AVG(Premium_Amount) > 20000;
SELECT 
    ROW_NUMBER() OVER (ORDER BY p.Policy_ID) AS S_No,
    c.Customer_Name,
    p.Policy_Type,
    p.Policy_Status
FROM INSURANCE_CUSTOMERS c INNER JOIN INSURANCE_POLICIES p ON c.Customer_ID = p.Customer_ID;
SELECT Customer_ID, COUNT(*) AS Total_Policies FROM INSURANCE_POLICIES GROUP BY Customer_ID HAVING COUNT(*) > 1;
SELECT Policy_ID, Customer_ID, Policy_Type, Coverage_Amount
FROM INSURANCE_POLICIES
WHERE Coverage_Amount > (SELECT AVG(Coverage_Amount) FROM INSURANCE_POLICIES);

-- Table 3
CREATE TABLE INSURANCE_CLAIMS (
    Claim_ID INT PRIMARY KEY,
    Policy_ID INT,
    Claim_Date DATE,
    Claim_Type VARCHAR(50),
    Claim_Amount DECIMAL(12,2),
    Claim_Status VARCHAR(20),
    Claim_Description VARCHAR(200),
    Claim_Closed_Date DATE,
    FOREIGN KEY (Policy_ID) REFERENCES INSURANCE_POLICIES(Policy_ID)
);

INSERT INTO INSURANCE_CLAIMS
(Claim_ID, Policy_ID, Claim_Date, Claim_Type, Claim_Amount, Claim_Status, Claim_Description, Claim_Closed_Date)
VALUES
(7001, 5001, '2022-03-15', 'Vehicle Damage', 45000.00, 'Settled', 'Accident-related vehicle repair claim', '2022-04-05'),
(7002, 5002, '2022-07-22', 'Life', 250000.00, 'Approved', 'Life insurance benefit claim', '2022-08-10'),
(7003, 5003, '2022-09-18', 'Medical', 35000.00, 'Settled', 'Medical treatment reimbursement claim', '2022-10-02'),
(7004, 5004, '2023-01-12', 'Home Damage', 85000.00, 'Approved', 'Property damage due to water leakage', '2023-02-15'),
(7005, 5005, '2023-02-28', 'Vehicle Damage', 62000.00, 'Rejected', 'Vehicle repair claim outside coverage', '2023-03-20'),
(7006, 5006, '2023-04-16', 'Life', 300000.00, 'Settled', 'Life policy benefit claim', '2023-05-08'),
(7007, 5007, '2023-05-21', 'Medical', 42000.00, 'Approved', 'Hospital treatment reimbursement', '2023-06-12'),
(7008, 5008, '2023-06-30', 'Home Damage', 95000.00, 'Settled', 'Fire-related property damage', '2023-07-25'),
(7009, 5009, '2023-08-14', 'Vehicle Damage', 38000.00, 'Pending', 'Minor accident damage assessment', NULL),
(7010, 5010, '2023-09-05', 'Medical', 27000.00, 'Settled', 'Medical expense reimbursement', '2023-09-28'),
(7011, 5011, '2023-10-19', 'Life', 450000.00, 'Approved', 'Life benefit claim', '2023-11-15'),
(7012, 5012, '2023-11-07', 'Home Damage', 120000.00, 'Settled', 'Property damage due to storm', '2023-12-05'),
(7013, 5013, '2024-01-25', 'Vehicle Damage', 75000.00, 'Approved', 'Major vehicle accident claim', '2024-02-20'),
(7014, 5014, '2024-02-11', 'Medical', 31000.00, 'Rejected', 'Claim documents were incomplete', '2024-03-01'),
(7015, 5015, '2024-03-18', 'Home Damage', 68000.00, 'Pending', 'Structural damage assessment pending', NULL),
(7016, 5016, '2024-04-09', 'Life', 275000.00, 'Settled', 'Life insurance benefit claim', '2024-05-02'),
(7017, 5017, '2024-05-26', 'Vehicle Damage', 54000.00, 'Approved', 'Accident repair reimbursement', '2024-06-18'),
(7018, 5018, '2024-06-15', 'Medical', 46000.00, 'Settled', 'Medical treatment reimbursement', '2024-07-05'),
(7019, 5019, '2024-07-29', 'Home Damage', 110000.00, 'Approved', 'Fire damage compensation claim', '2024-08-22'),
(7020, 5020, '2024-08-17', 'Vehicle Damage', 29000.00, 'Rejected', 'Claim exceeded policy conditions', '2024-09-10'),
(7021, 5021, '2024-09-23', 'Life', 380000.00, 'Settled', 'Life benefit settlement claim', '2024-10-18'),
(7022, 5022, '2024-10-14', 'Medical', 52000.00, 'Approved', 'Medical hospitalization reimbursement', '2024-11-06'),
(7023, 5023, '2024-11-28', 'Home Damage', 78000.00, 'Pending', 'Property inspection in progress', NULL),
(7024, 5024, '2025-01-08', 'Vehicle Damage', 91000.00, 'Approved', 'Major accident repair claim', '2025-02-03'),
(7025, 5025, '2025-02-19', 'Medical', 36000.00, 'Settled', 'Medical expense reimbursement', '2025-03-12'),
(7026, 5026, '2025-03-27', 'Life', 500000.00, 'Approved', 'Life insurance benefit claim', '2025-04-20'),
(7027, 5027, '2025-05-13', 'Home Damage', 135000.00, 'Settled', 'Property damage compensation', '2025-06-08'),
(7028, 5028, '2025-06-24', 'Vehicle Damage', 47000.00, 'Pending', 'Vehicle damage inspection pending', NULL),
(7029, 5029, '2025-08-02', 'Medical', 58000.00, 'Approved', 'Medical treatment reimbursement', '2025-08-25'),
(7030, 5030, '2025-09-16', 'Home Damage', 102000.00, 'Rejected', 'Damage not covered under policy terms', '2025-10-05');

 select * from INSURANCE_CLAIMS;
 SELECT Claim_Status, COUNT(*) AS Number_Of_Claims FROM INSURANCE_CLAIMS GROUP BY Claim_Status;
SELECT Claim_Type,SUM(Claim_Amount) AS Total_Claim_Amount FROM INSURANCE_CLAIMS GROUP BY Claim_Type;
SELECT *FROM INSURANCE_CLAIMS WHERE Claim_Amount > 50000 AND Claim_Status IN ('Approved', 'Pending');
 SELECT Claim_Type, AVG(Claim_Amount) AS Average_Claim_Amount FROM INSURANCE_CLAIMS GROUP BY Claim_Type HAVING AVG(Claim_Amount) > 30000;
 SELECT 
    c.Customer_Name,
    p.Policy_Type,
    cm.Claim_Type,
    cm.Claim_Amount,
    cm.Claim_Status
FROM INSURANCE_CUSTOMERS c
INNER JOIN INSURANCE_POLICIES p ON c.Customer_ID = p.Customer_ID INNER JOIN INSURANCE_CLAIMS cm ON p.Policy_ID = cm.Policy_ID;
SELECT *FROM INSURANCE_CLAIMS WHERE Claim_Status = 'Pending' AND Claim_Closed_Date IS NULL;
SELECT Policy_ID,Claim_ID,Claim_Date,Claim_Amount,Claim_Status
FROM (SELECT Policy_ID,Claim_ID,Claim_Date,Claim_Amount,Claim_Status,
        ROW_NUMBER() OVER (
            PARTITION BY Policy_ID ORDER BY Claim_Date DESC) AS Row_Num 
            FROM INSURANCE_CLAIMS) AS Claim_Data WHERE Row_Num = 1;
            
-- Table 4 
CREATE TABLE CLAIM_SETTLEMENTS (
    Settlement_ID INT PRIMARY KEY,
    Claim_ID INT,
    Settlement_Date DATE,
    Settlement_Amount DECIMAL(12,2),
    Settlement_Mode VARCHAR(30),
    Settlement_Status VARCHAR(20),
    FOREIGN KEY (Claim_ID) REFERENCES INSURANCE_CLAIMS(Claim_ID)
);

INSERT INTO CLAIM_SETTLEMENTS
(Settlement_ID, Claim_ID, Settlement_Date, Settlement_Amount, Settlement_Mode, Settlement_Status)
VALUES
(9001, 7001, '2024-02-15', 45000.00, 'Bank Transfer', 'Completed'),
(9002, 7002, '2024-03-20', 78000.00, 'Online', 'Completed'),
(9003, 7003, '2024-04-12', 25000.00, 'Cheque', 'Completed'),
(9004, 7004, '2024-05-08', 62000.00, 'Bank Transfer', 'Completed'),
(9005, 7005, '2024-06-18', 35000.00, 'Online', 'Completed'),
(9006, 7006, '2024-07-22', 90000.00, 'Bank Transfer', 'Completed'),
(9007, 7007, '2024-08-14', 28000.00, 'Cheque', 'Completed'),
(9008, 7008, '2024-09-10', 55000.00, 'Online', 'Completed'),
(9009, 7009, '2024-10-05', 42000.00, 'Bank Transfer', 'Completed'),
(9010, 7010, '2024-11-16', 68000.00, 'Online', 'Completed'),

(9011, 7011, '2024-12-04', 31000.00, 'Cheque', 'Completed'),
(9012, 7012, '2025-01-19', 85000.00, 'Bank Transfer', 'Completed'),
(9013, 7013, '2025-02-11', 47000.00, 'Online', 'Completed'),
(9014, 7014, '2025-03-25', 72000.00, 'Bank Transfer', 'Completed'),
(9015, 7015, '2025-04-09', 39000.00, 'Cheque', 'Completed'),
(9016, 7016, '2025-05-17', 95000.00, 'Online', 'Completed'),
(9017, 7017, '2025-06-21', 52000.00, 'Bank Transfer', 'Completed'),
(9018, 7018, '2025-07-13', 27000.00, 'Cheque', 'Processing'),
(9019, 7019, '2025-08-06', 61000.00, 'Online', 'Completed'),
(9020, 7020, '2025-09-18', 88000.00, 'Bank Transfer', 'Completed'),

(9021, 7021, '2025-10-07', 33000.00, 'Cheque', 'Completed'),
(9022, 7022, '2025-11-14', 76000.00, 'Online', 'Completed'),
(9023, 7023, '2025-12-03', 41000.00, 'Bank Transfer', 'Completed'),
(9024, 7024, '2026-01-16', 69000.00, 'Online', 'Completed'),
(9025, 7025, '2026-02-12', 58000.00, 'Bank Transfer', 'Completed'),
(9026, 7026, '2026-03-08', 24000.00, 'Cheque', 'Failed'),
(9027, 7027, '2026-04-19', 82000.00, 'Online', 'Completed'),
(9028, 7028, '2026-05-11', 36000.00, 'Bank Transfer', 'Completed'),
(9029, 7029, '2026-06-15', 67000.00, 'Cheque', 'Completed'),
(9030, 7030, '2026-07-23', 93000.00, 'Online', 'Processing');

select * from CLAIM_SETTLEMENTS;
SELECT 
    Settlement_Mode,
    COUNT(*) AS Number_Of_Settlements
FROM CLAIM_SETTLEMENTS
GROUP BY Settlement_Mode;


    


