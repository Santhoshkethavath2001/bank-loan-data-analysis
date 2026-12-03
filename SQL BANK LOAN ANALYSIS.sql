--BANK LOAN DATA ANALYSIS USING SQL

---DATA BASE : BANK LOAN DATA  BASE
--TABLE : FINANCIAL LOAN
--TOOLS : MICROSOFT SERVER MANAGMENT STUDIO
--PURPOSE: ANALYSE LOAN APPLICATION,FUNDED AMOUNT,REPAYMENTS AND LOAN PERFORMENCE.//

USE [BANK LOAN DB]
GO
SELECT * FROM BANK_LOAN_DATA

--1)Display the first 10 loan records

select top 10
       id,
count(id) as loan_record
from BANK_LOAN_DATA
group by id;

--2) Show the unique loan statuses available in the dataset. 

SELECT DISTINCT loan_status
FROM bank_loan_data
ORDER BY loan_status

--3)List the distinct loan purposes in alphabetical order

SELECT DISTINCT purpose
FROM bank_loan_data
ORDER BY purpose ASC;

--4) Display loan ID, state, loan status, loan amount, and interest rate for every record. Expected output: id, address_state, loan_status, loan_amount, int_rate

 SELECT
    id,
    address_state,
    loan_status,
    loan_amount,
    int_rate
FROM bank_loan_data;

--5)Find all loans with a loan amount greater than 15,000

SELECT 
COUNT(ID) AS LOAN_RECORD
FROM bank_loan_data
WHERE loan_amount > 15000;

--6) Find loans issued to applicants from California (CA).

SELECT
    id,
    address_state,
    loan_amount,
    loan_status
FROM bank_loan_data
WHERE address_state = 'CA';

--7) Show loans with a term of 60 months. 

SELECT
    id,
    loan_status,
    loan_amount
FROM bank_loan_data
WHERE loan_status = 'Fully Paid'
ORDER BY loan_amount DESC;

--8) Find records where annual income is between 40,000 and 70,000. 

SELECT
    id,
    annual_income,
    loan_amount
FROM bank_loan_data
WHERE annual_income BETWEEN 40000 AND 70000;

--9) List loans with a Fully Paid status, ordered by loan amount from highest to lowest. 

SELECT
    id,
    loan_status,
    loan_amount
FROM bank_loan_data
WHERE loan_status = 'Fully Paid'
ORDER BY loan_amount DESC;

--10) Find records where emp_title is missing or NULL. 

SELECT
    id,
    emp_title,
    address_state
FROM bank_loan_data
WHERE emp_title IS NULL;

--11) Count the total number of loan records. 

SELECT COUNT(*) AS total_loan_records
FROM bank_loan_data;

--12) Calculate the total loan amount issued across all records. 

SELECT SUM(loan_amount) AS total_loan_amount
FROM bank_loan_data;

--13) Calculate the average, minimum, and maximum loan amount. 

SELECT
    AVG(loan_amount) AS avg_loan_amount,
    MIN(loan_amount) AS min_loan_amount,
    MAX(loan_amount) AS max_loan_amount
FROM bank_loan_data;

--14) Count loans by loan_status. 

SELECT
    loan_status,
    COUNT(*) AS loan_count
FROM bank_loan_data
GROUP BY loan_status;

--15) Calculate total loan amount by state, highest total first. 

SELECT
    address_state,
    SUM(loan_amount) AS total_loan_amount
FROM bank_loan_data
GROUP BY address_state
ORDER BY total_loan_amount DESC;

--16) Find the average interest rate for each loan grade. 

SELECT
    grade,
    ROUND(AVG(int_rate), 2) AS avg_interest_rate
FROM bank_loan_data
GROUP BY grade
ORDER BY grade;

--17) Show loan purposes with more than 1,000 records. 

SELECT
purpose,
COUNT(*) AS loan_count
FROM bank_loan_data
GROUP BY purpose
HAVING COUNT(*) > 1000
ORDER BY loan_count DESC;

--18) Calculate the average annual income by home ownership category. 

SELECT
    home_ownership,
    ROUND(AVG(annual_income), 2) AS avg_annual_income
FROM bank_loan_data
GROUP BY home_ownership
ORDER BY avg_annual_income DESC;

--19) For each loan status, calculate the average loan amount and average total payment. 

SELECT
    loan_status,
    ROUND(AVG(loan_amount), 2) AS avg_loan_amount,
    ROUND(AVG(total_payment), 2) AS avg_total_payment
FROM bank_loan_data
GROUP BY loan_status
ORDER BY loan_status;

--20) Find states where the total loan amount is greater than 10 million. 

SELECT
    address_state,
    SUM(loan_amount) AS total_loan_amount
FROM bank_loan_data
GROUP BY address_state
HAVING SUM(loan_amount) > 10000000
ORDER BY total_loan_amount DESC;

--21) Create a loan_size_category using CASE: Small (below 5,000), Medium (5,000–15,000), and Large (above 15,000). Count loans in each category. 

 SELECT
    CASE
        WHEN loan_amount < 5000 THEN 'Small'
        WHEN loan_amount BETWEEN 5000 AND 15000 THEN 'Medium'
        ELSE 'Large'
    END AS loan_size_category,
    COUNT(*) AS loan_count
FROM bank_loan_data
GROUP BY
    CASE
        WHEN loan_amount < 5000 THEN 'Small'
        WHEN loan_amount BETWEEN 5000 AND 15000 THEN 'Medium'
        ELSE 'Large'
    END
ORDER BY loan_count DESC;

--22)Classify interest rates as Low (below 10%), Medium (10%–15%), and High (above 15%). Count records in each band

 SELECT
    CASE
        WHEN loan_amount < 5000 THEN 'Small'
        WHEN loan_amount BETWEEN 5000 AND 15000 THEN 'Medium'
        ELSE 'Large'
    END AS loan_size_category,
    COUNT(*) AS loan_count
FROM bank_loan_data
GROUP BY
    CASE
        WHEN loan_amount < 5000 THEN 'Small'
        WHEN loan_amount BETWEEN 5000 AND 15000 THEN 'Medium'
        ELSE 'Large'
    END
ORDER BY loan_count DESC;

--23) Calculate the percentage of total loan amount contributed by each state

SELECT
    address_state,
    SUM(loan_amount) AS total_loan_amount,
    ROUND(
        SUM(loan_amount) * 100.0/
        (SELECT SUM(loan_amount) FROM bank_loan_data),
        2
    ) AS percentage_of_total
FROM bank_loan_data
GROUP BY address_state
ORDER BY percentage_of_total DESC;

--24)Convert issue_date from its stored text format into a date and display the earliest and latest issue dates. 

SELECT
MIN(CAST(issue_date AS DATE)) AS earliest_issue_date,
MAX(CAST(issue_date AS DATE)) AS latest_issue_date
FROM bank_loan_data;

--25)Find loans whose loan_amount is greater than the overall average loan amount using a scalar subquery. 

SELECT
    id,
    loan_amount
FROM bank_loan_data
WHERE loan_amount >
(
    SELECT AVG(loan_amount)
    FROM bank_loan_data
);

--26) Find applicants whose annual_income is greater than the average annual income for their home_ownership category. 

SELECT
    id,
    home_ownership,
    annual_income
FROM bank_loan_data b1
WHERE annual_income >
(
    SELECT AVG(annual_income)
    FROM bank_loan_data b2
    WHERE b1.home_ownership = b2.home_ownership
);

--27) Find the loan(s) with the highest loan amount in the entire dataset using a subquery. 

SELECT
    id,
    loan_amount
FROM bank_loan_data
WHERE loan_amount = (
    SELECT MAX(loan_amount)
    FROM bank_loan_data
);

--28) Use a self-join on the dataset to find pairs of different loan records from the same state with the same loan_status. Avoid pairing a record with itself and avoid duplicate pair order. 

SELECT
    b1.id AS loan_id_1,
    b2.id AS loan_id_2,
    b1.address_state,
    b1.loan_status
FROM bank_loan_data b1
JOIN bank_loan_data b2
    ON b1.address_state = b2.address_state
    AND b1.loan_status = b2.loan_status
    AND b1.id < b2.id;

--29) Use EXISTS to return states that have at least one Charged Off loan. 

SELECT DISTINCT b1.address_state
FROM bank_loan_data b1
WHERE EXISTS (
    SELECT 1
    FROM bank_loan_data b2
    WHERE b2.address_state = b1.address_state
      AND b2.loan_status = 'Charged Off'
      );

--30) Use a CTE to calculate total loans and total loan amount by loan_status, then return only statuses with more than 5,000 loans. 

WITH LoanStatusSummary AS (
    SELECT
        loan_status,
        COUNT(*) AS loan_count,
        SUM(loan_amount) AS total_loan_amount
    FROM bank_loan_data
    GROUP BY loan_status
)
SELECT
    loan_status,
    loan_count,
    total_loan_amount
FROM LoanStatusSummary
WHERE loan_count > 5000;

--31) Use a CTE to calculate average annual income by state; return states with an average above 75,000. 

WITH StateIncome AS (
    SELECT
        address_state,
        AVG(annual_income) AS avg_annual_income
    FROM bank_loan_data
    GROUP BY address_state
)
SELECT
    address_state,
    ROUND(avg_annual_income, 2) AS avg_annual_income
FROM StateIncome
WHERE avg_annual_income > 75000
ORDER BY avg_annual_income DESC;

--32) Use two CTEs: one for grade-level loan counts and one for grade-level average interest rates. Combine them in the final result. 

WITH GradeLoanCount AS (
    SELECT
        grade,
        COUNT(*) AS loan_count
    FROM bank_loan_data
    GROUP BY grade
),
GradeInterestRate AS (
    SELECT
        grade,
        ROUND(AVG(int_rate), 2) AS avg_interest_rate
    FROM bank_loan_data
    GROUP BY grade
)
SELECT
    c.grade,
    c.loan_count,
    r.avg_interest_rate
FROM GradeLoanCount c
JOIN GradeInterestRate r
    ON c.grade = r.grade
ORDER BY c.grade;

--33)Use a CTE to calculate payment-to-loan ratio (total_payment / loan_amount) and find the 20 highest ratios. Handle zero loan amounts safely. 

WITH PaymentRatio AS (
    SELECT
        id,
        ROUND(
            total_payment * 1.0 / NULLIF(loan_amount, 0),
            4
        ) AS payment_to_loan_ratio
    FROM bank_loan_data
)
SELECT TOP 20
    id,
    payment_to_loan_ratio
FROM PaymentRatio
WHERE payment_to_loan_ratio IS NOT NULL
ORDER BY payment_to_loan_ratio DESC;

--34) Create a CTE-based summary by verification_status showing loan count, total loan amount, average annual income, and average interest rate. 

WITH VerificationSummary AS (
    SELECT
        verification_status,
        COUNT(*) AS loan_count,
        SUM(loan_amount) AS total_loan_amount,
        ROUND(AVG(annual_income), 2) AS avg_annual_income,
        ROUND(AVG(int_rate), 2) AS avg_interest_rate
    FROM bank_loan_data
    GROUP BY verification_status
)
SELECT
    verification_status,
    loan_count,
    total_loan_amount,
    avg_annual_income,
    avg_interest_rate
FROM VerificationSummary
ORDER BY loan_count DESC;

--35) Rank loans by loan_amount from highest to lowest using RANK(). 

SELECT
    id,
    loan_amount,
    RANK() OVER (ORDER BY loan_amount DESC) AS loan_rank
FROM bank_loan_data;

--36) Rank loans within each state by loan_amount using DENSE_RANK(). 

SELECT
    id,
    address_state,
    loan_amount,
    DENSE_RANK() OVER (
        PARTITION BY address_state
        ORDER BY loan_amount DESC
    ) AS state_rank
FROM bank_loan_data;

--37) Assign ROW_NUMBER to loans within each loan_status, ordered by total_payment descending. 

SELECT
    id,
    loan_status,
    total_payment,
    ROW_NUMBER() OVER (
        PARTITION BY loan_status
        ORDER BY total_payment DESC
    ) AS row_num
FROM bank_loan_data;

--38) Use LAG() to show the previous record's loan_amount when records are ordered by issue_date and id. 

SELECT
    id,
    issue_date,
    loan_amount,
    LAG(loan_amount) OVER (
        ORDER BY issue_date, id
    ) AS previous_loan_amount
FROM bank_loan_data;

--39) Use LEAD() to show the next record's issue_date within each loan_status, ordered by issue_date and id.

SELECT
    id,
    loan_status,
    issue_date,
    LEAD(issue_date) OVER (
        PARTITION BY loan_status
        ORDER BY issue_date, id
    ) AS next_issue_date
FROM bank_loan_data;

--40) For each state, show the highest loan amount and the difference between each loan and that state maximum. 

SELECT
    id,
    address_state,
    loan_amount,
    MAX(loan_amount) OVER (
        PARTITION BY address_state
    ) AS state_max,
    MAX(loan_amount) OVER (
        PARTITION BY address_state
    ) - loan_amount AS difference_from_max
FROM bank_loan_data;

--41) Create a monthly loan issuance report using issue_date: loan count, total loan amount, average loan amount, and month-over-month change in total loan amount using LAG(). 

WITH MonthlySummary AS (
    SELECT
        FORMAT(issue_date, 'yyyy-MM') AS year_month,
        COUNT(*) AS loan_count,
        SUM(loan_amount) AS total_amount,
        AVG(loan_amount) AS avg_loan_amount
    FROM bank_loan_data
    GROUP BY FORMAT(issue_date, 'yyyy-MM')
)
SELECT
    year_month,
    loan_count,
    total_amount,
    LAG(total_amount) OVER (
        ORDER BY year_month
    ) AS previous_month_amount,
    total_amount -
    LAG(total_amount) OVER (
        ORDER BY year_month
    ) AS change_amount
FROM MonthlySummary
ORDER BY year_month;

--42) For each state, calculate Fully Paid and Charged Off counts and the Charged Off percentage. Sort by the highest percentage

SELECT
    address_state,
    SUM(CASE 
            WHEN loan_status = 'Fully Paid' THEN 1 
            ELSE 0 
        END) AS fully_paid_count,
    SUM(CASE 
            WHEN loan_status = 'Charged Off' THEN 1 
            ELSE 0 
        END) AS charged_off_count,
    ROUND(
        SUM(CASE 
                WHEN loan_status = 'Charged Off' THEN 1 
                ELSE 0 
            END) * 100.0
        / COUNT(*),
        2
    ) AS charged_off_rate
FROM bank_loan_data
GROUP BY address_state
ORDER BY charged_off_rate DESC;

--43)Build a state-level risk score using Charged Off rate and average DTI. Define and document a reasonable scoring formula, then rank states from highest risk to lowest risk. 

WITH StateMetrics AS
(
    SELECT
        address_state,
        SUM(CASE WHEN loan_status = 'Charged Off' THEN 1 ELSE 0 END) * 100.0 / COUNT(*) AS charged_off_rate,
        AVG(dti) AS avg_dti
    FROM bank_loan_data
    GROUP BY address_state
),
RiskScore AS
(
    SELECT
        address_state,
        ROUND(charged_off_rate, 2) AS charged_off_rate,
        ROUND(avg_dti, 2) AS avg_dti,
        ROUND((charged_off_rate * 0.7) + (avg_dti * 0.3), 2) AS risk_score
    FROM StateMetrics
)
SELECT
    address_state,
    charged_off_rate,
    avg_dti,
    risk_score,
    RANK() OVER (ORDER BY risk_score DESC) AS risk_rank
FROM RiskScore
ORDER BY risk_rank;

--44)Create an executive loan portfolio summary with total loans, total loan amount, average loan amount, average interest rate, average DTI, total payments, Fully Paid rate, and Charged Off rate. 

 SELECT
    COUNT(*) AS total_loans,
    SUM(loan_amount) AS total_loan_amount,
    ROUND(AVG(loan_amount), 2) AS avg_loan_amount,
    ROUND(AVG(int_rate), 2) AS avg_interest_rate,
    ROUND(AVG(dti), 2) AS avg_dti,
    SUM(total_payment) AS total_payments,
    ROUND(
        SUM(CASE
                WHEN loan_status = 'Fully Paid' THEN 1
                ELSE 0
            END) * 100.0 / COUNT(*),
        2
    ) AS fully_paid_rate,
    ROUND(
        SUM(CASE
                WHEN loan_status = 'Charged Off' THEN 1
                ELSE 0
            END) * 100.0 / COUNT(*),
        2
    ) AS charged_off_rate
FROM bank_loan_data;


































