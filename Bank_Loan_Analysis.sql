USE BankLoanDB;

SELECT COUNT(*) AS Total_Application
FROM dbo.loan_train;

--Display first 10 records

USE BankLoanDB;
SELECT TOP 10*
FROM dbo.loan_train

--Analyze loan approval status

SELECT
     Loan_status,
     COUNT(*) AS Total_loans
FROM dbo.loan_train
GROUP BY Loan_status;

--Calculate loan Approval percentage

SELECT
    COUNT(*) AS Total_Application,

    SUM(CASE
        WHEN Loan_status = 'y' THEN 1
        ELSE 0
    END) AS Approved_loans,

    SUM(CASE 
        WHEN Loan_Status = 'N' THEN 1
        ELSE 0
    END) AS Rejected_Loans,

    CAST(
        SUM (CASE WHEN Loan_Status = 'Y' THEN 
1.0 ELSE 0 END)
    *100.0 / COUNT(*)
     AS DECIMAL (5,2)
   ) AS Approval_Percentage

FROM dbo.loan_train;

--Gender-wise Loan Approval Analysis

USE BankLoanDB;

SELECT
     Gender,
     Loan_Status,
     COUNT(*) AS Total_Application
FROM dbo.loan_train
GROUP BY Gender, Loan_Status
ORDER BY Gender, Loan_Status;

--Married vs Unmarried Loan Analysis

USE BankLoanDB

SELECT
     Married,
     Loan_Status,
     COUNT(*) AS Total_Application
FROM dbo.loan_train
GROUP BY Married, Loan_Status
ORDER BY Married, Loan_Status;

--Property Area_wise Loan Analysis

USE BankLoanDB;

SELECT
     Property_Area,
     Loan_status,
     COUNT(*) AS Total_Applications
FROM dbo.loan_train
GROUP BY Property_Area,Loan_Status
ORDER BY Property_Area, Loan_Status;

--Application Income Analysis

Use BankLoanDB
SELECT
    Loan_Status,
    COUNT(*) AS Total_Application,
    AVG(ApplicantIncome) AS Avrrage_Income,
    MIN(ApplicantIncome) AS Minimum_Income,
    MAX(ApplicantIncome) AS Maximum_Income
FROM dbo.loan_train
GROUP BY Loan_Status;

--Loan Amount Analysis

USE BankLoanDB
SELECT
    Loan_Status,
    COUNT(*)AS Total_Application,
    AVG(LoanAmount) AS Avrrage_loan_Amount,
    MIN(LoanAmount) AS Minimum_loan_Amount,
    MAX(LoanAmount) AS Maximum_loan_Amount
FROM dbo.loan_train
GROUP BY Loan_Status;
 
-- Credit History Analysis

USE BankLoanDB;

SELECT
    Credit_History,
    Loan_Status,
    COUNT(*) AS Total_Applications
FROM dbo.loan_train
GROUP BY Credit_History, Loan_Status
ORDER BY Credit_History, Loan_Status;

-- Dependents-wise Loan Analysis

USE BankLoanDB;

SELECT
    Dependents,
    Loan_Status,
    COUNT(*) AS Total_Applications
FROM dbo.loan_train
GROUP BY Dependents, Loan_Status
ORDER BY Dependents, Loan_Status;

-- Education-wise Loan Analysis

USE BankLoanDB;

SELECT
    Education,
    Loan_Status,
    COUNT(*) AS Total_Applications
FROM dbo.loan_train
GROUP BY Education, Loan_Status
ORDER BY Education, Loan_Status;

-- Self-Employed-wise Loan Analysis

USE BankLoanDB;

SELECT
    Self_Employed,
    Loan_Status,
    COUNT(*) AS Total_Applications
FROM dbo.loan_train
GROUP BY Self_Employed, Loan_Status
ORDER BY Self_Employed, Loan_Status;

-- Missing Values Analysis

USE BankLoanDB;

SELECT
    COUNT(*) - COUNT(Gender) AS Missing_Gender,
    COUNT(*) - COUNT(Married) AS Missing_Married,
    COUNT(*) - COUNT(Dependents) AS Missing_Dependents,
    COUNT(*) - COUNT(Self_Employed) AS Missing_Self_Employed,
    COUNT(*) - COUNT(LoanAmount) AS Missing_LoanAmount,
    COUNT(*) - COUNT(Loan_Amount_Term) AS Missing_Loan_Term,
    COUNT(*) - COUNT(Credit_History) AS Missing_Credit_History
FROM dbo.loan_train;

-- Missing Values Analysis

USE BankLoanDB;

SELECT
    COUNT(*) - COUNT(Gender) AS Missing_Gender,
    COUNT(*) - COUNT(Married) AS Missing_Married,
    COUNT(*) - COUNT(Dependents) AS Missing_Dependents,
    COUNT(*) - COUNT(Self_Employed) AS Missing_Self_Employed,
    COUNT(*) - COUNT(LoanAmount) AS Missing_LoanAmount,
    COUNT(*) - COUNT(Loan_Amount_Term) AS Missing_Loan_Term,
    COUNT(*) - COUNT(Credit_History) AS Missing_Credit_History
FROM dbo.loan_train;

-- Loan Amount by Property Area

USE BankLoanDB;

SELECT
    Property_Area,
    COUNT(*) AS Total_Applications,
    AVG(LoanAmount) AS Average_Loan_Amount,
    MIN(LoanAmount) AS Minimum_Loan_Amount,
    MAX(LoanAmount) AS Maximum_Loan_Amount
FROM dbo.loan_train
GROUP BY Property_Area
ORDER BY Property_Area;

-- Gender-wise Loan Approval Percentage

USE BankLoanDB;

SELECT
    Gender,
    COUNT(*) AS Total_Applications,
    SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) AS Approved_Loans,
    CAST(
        SUM(CASE WHEN Loan_Status = 'Y' THEN 1.0 ELSE 0 END)
        * 100.0 / COUNT(*) AS DECIMAL(5,2)
    ) AS Approval_Percentage
FROM dbo.loan_train
GROUP BY Gender;

-- Property Area-wise Loan Approval Percentage

USE BankLoanDB;

SELECT
    Property_Area,
    COUNT(*) AS Total_Applications,
    SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) AS Approved_Loans,
    SUM(CASE WHEN Loan_Status = 'N' THEN 1 ELSE 0 END) AS Rejected_Loans,
    CAST(
        SUM(CASE WHEN Loan_Status = 'Y' THEN 1.0 ELSE 0 END)
        * 100.0 / COUNT(*) AS DECIMAL(5,2)
    ) AS Approval_Percentage
FROM dbo.loan_train
GROUP BY Property_Area
ORDER BY Property_Area;

-- Average Income by Education

USE BankLoanDB;

SELECT
    Education,
    COUNT(*) AS Total_Applications,
    AVG(ApplicantIncome) AS Average_Income
FROM dbo.loan_train
GROUP BY Education
ORDER BY Education;

-- Co-applicant Income Analysis

USE BankLoanDB;

SELECT
    Loan_Status,
    COUNT(*) AS Total_Applications,
    AVG(CoapplicantIncome) AS Average_Coapplicant_Income,
    MIN(CoapplicantIncome) AS Minimum_Income,
    MAX(CoapplicantIncome) AS Maximum_Income
FROM dbo.loan_train
GROUP BY Loan_Status;

-- Loan Term Analysis

USE BankLoanDB;

SELECT
    Loan_Amount_Term,
    Loan_Status,
    COUNT(*) AS Total_Applications
FROM dbo.loan_train
GROUP BY Loan_Amount_Term, Loan_Status
ORDER BY Loan_Amount_Term;

-- Overall Loan Approval Summary

USE BankLoanDB;

SELECT
    COUNT(*) AS Total_Applications,
    SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) AS Approved_Loans,
    SUM(CASE WHEN Loan_Status = 'N' THEN 1 ELSE 0 END) AS Rejected_Loans,
    CAST(
        SUM(CASE WHEN Loan_Status = 'Y' THEN 1.0 ELSE 0 END)
        * 100.0 / COUNT(*) AS DECIMAL(5,2)
    ) AS Approval_Percentage,
    CAST(
        SUM(CASE WHEN Loan_Status = 'N' THEN 1.0 ELSE 0 END)
        * 100.0 / COUNT(*) AS DECIMAL(5,2)
    ) AS Rejection_Percentage
FROM dbo.loan_train;

-- Final Data Quality Check

USE BankLoanDB;

SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT Loan_ID) AS Unique_Loan_IDs,
    COUNT(*) - COUNT(DISTINCT Loan_ID) AS Duplicate_ID_Count
FROM dbo.loan_train;

-- Missing Values Detailed Report

USE BankLoanDB;

SELECT
    COUNT(*) AS Total_Rows,
    COUNT(Gender) AS Available_Gender,
    COUNT(Married) AS Available_Married,
    COUNT(Dependents) AS Available_Dependents,
    COUNT(Self_Employed) AS Available_Self_Employed,
    COUNT(LoanAmount) AS Available_LoanAmount,
    COUNT(Loan_Amount_Term) AS Available_Loan_Term,
    COUNT(Credit_History) AS Available_Credit_History
FROM dbo.loan_train;

-- Missing Values Percentage Analysis

USE BankLoanDB;

SELECT
    'Gender' AS Column_Name,
    COUNT(*) - COUNT(Gender) AS Missing_Values,
    CAST((COUNT(*) - COUNT(Gender)) * 100.0 / COUNT(*) AS DECIMAL(5,2)) AS Missing_Percentage
FROM dbo.loan_train

UNION ALL

SELECT
    'Married',
    COUNT(*) - COUNT(Married),
    CAST((COUNT(*) - COUNT(Married)) * 100.0 / COUNT(*) AS DECIMAL(5,2))
FROM dbo.loan_train

UNION ALL

SELECT
    'LoanAmount',
    COUNT(*) - COUNT(LoanAmount),
    CAST((COUNT(*) - COUNT(LoanAmount)) * 100.0 / COUNT(*) AS DECIMAL(5,2))
FROM dbo.loan_train;

-- Income Data Quality Analysis

USE BankLoanDB;

SELECT
    COUNT(*) AS Total_Applications,
    COUNT(ApplicantIncome) AS Available_Applicant_Income,
    COUNT(CoapplicantIncome) AS Available_Coapplicant_Income,
    AVG(ApplicantIncome) AS Average_Applicant_Income,
    AVG(CoapplicantIncome) AS Average_Coapplicant_Income
FROM dbo.loan_train;

-- Applicant Income Range Analysis

USE BankLoanDB;

SELECT
    CASE
        WHEN ApplicantIncome < 2500 THEN 'Low Income'
        WHEN ApplicantIncome BETWEEN 2500 AND 5000 THEN 'Medium Income'
        ELSE 'High Income'
    END AS Income_Category,
    Loan_Status,
    COUNT(*) AS Total_Applications
FROM dbo.loan_train
GROUP BY
    CASE
        WHEN ApplicantIncome < 2500 THEN 'Low Income'
        WHEN ApplicantIncome BETWEEN 2500 AND 5000 THEN 'Medium Income'
        ELSE 'High Income'
    END,
    Loan_Status
ORDER BY Income_Category, Loan_Status;

-- Loan Amount Category Analysis

USE BankLoanDB;

SELECT
    CASE
        WHEN LoanAmount < 100 THEN 'Small Loan'
        WHEN LoanAmount BETWEEN 100 AND 200 THEN 'Medium Loan'
        ELSE 'Large Loan'
    END AS Loan_Category,
    Loan_Status,
    COUNT(*) AS Total_Applications
FROM dbo.loan_train
WHERE LoanAmount IS NOT NULL
GROUP BY
    CASE
        WHEN LoanAmount < 100 THEN 'Small Loan'
        WHEN LoanAmount BETWEEN 100 AND 200 THEN 'Medium Loan'
        ELSE 'Large Loan'
    END,
    Loan_Status
ORDER BY Loan_Category, Loan_Status;

-- Dependents-wise Loan Approval Percentage

USE BankLoanDB;

SELECT
    Dependents,
    COUNT(*) AS Total_Applications,
    SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) AS Approved_Loans,
    CAST(
        SUM(CASE WHEN Loan_Status = 'Y' THEN 1.0 ELSE 0 END)
        * 100.0 / COUNT(*) AS DECIMAL(5,2)
    ) AS Approval_Percentage
FROM dbo.loan_train
GROUP BY Dependents
ORDER BY Dependents;

-- Income Category-wise Approval Percentage

USE BankLoanDB;

SELECT
    CASE
        WHEN ApplicantIncome < 2500 THEN 'Low Income'
        WHEN ApplicantIncome BETWEEN 2500 AND 5000 THEN 'Medium Income'
        ELSE 'High Income'
    END AS Income_Category,
    COUNT(*) AS Total_Applications,
    SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) AS Approved_Loans,
    CAST(
        SUM(CASE WHEN Loan_Status = 'Y' THEN 1.0 ELSE 0 END)
        * 100.0 / COUNT(*) AS DECIMAL(5,2)
    ) AS Approval_Percentage
FROM dbo.loan_train
GROUP BY
    CASE
        WHEN ApplicantIncome < 2500 THEN 'Low Income'
        WHEN ApplicantIncome BETWEEN 2500 AND 5000 THEN 'Medium Income'
        ELSE 'High Income'
    END
ORDER BY Income_Category;

-- Married Status-wise Approval Percentage

USE BankLoanDB;

SELECT
    Married,
    COUNT(*) AS Total_Applications,
    SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) AS Approved_Loans,
    CAST(
        SUM(CASE WHEN Loan_Status = 'Y' THEN 1.0 ELSE 0 END)
        * 100.0 / COUNT(*) AS DECIMAL(5,2)
    ) AS Approval_Percentage
FROM dbo.loan_train
GROUP BY Married;

-- Education-wise Loan Approval Percentage

USE BankLoanDB;

SELECT
    Education,
    COUNT(*) AS Total_Applications,
    SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) AS Approved_Loans,
    SUM(CASE WHEN Loan_Status = 'N' THEN 1 ELSE 0 END) AS Rejected_Loans,
    CAST(
        SUM(CASE WHEN Loan_Status = 'Y' THEN 1.0 ELSE 0 END)
        * 100.0 / COUNT(*) AS DECIMAL(5,2)
    ) AS Approval_Percentage
FROM dbo.loan_train
GROUP BY Education;

-- Education-wise Loan Approval Percentage

USE BankLoanDB;

SELECT
    Education,
    COUNT(*) AS Total_Applications,
    SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) AS Approved_Loans,
    SUM(CASE WHEN Loan_Status = 'N' THEN 1 ELSE 0 END) AS Rejected_Loans,
    CAST(
        SUM(CASE WHEN Loan_Status = 'Y' THEN 1.0 ELSE 0 END)
        * 100.0 / COUNT(*) AS DECIMAL(5,2)
    ) AS Approval_Percentage
FROM dbo.loan_train
GROUP BY Education;

