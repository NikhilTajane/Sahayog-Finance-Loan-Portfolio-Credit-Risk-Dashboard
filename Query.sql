CREATE DATABASE sahayog_finance;
USE sahayog_finance;
CREATE TABLE borrowers (
    borrower_id VARCHAR(10) PRIMARY KEY,
    age INT,
    gender VARCHAR(10),
    city VARCHAR(50),
    occupation_type VARCHAR(50),
    monthly_income_inr DECIMAL(10,2),
    credit_score INT,
    signup_date DATE
);

CREATE TABLE loans (
    loan_id VARCHAR(15) PRIMARY KEY,
    borrower_id VARCHAR(10),
    loan_type VARCHAR(20),
    loan_amount_inr DECIMAL(12,2),
    interest_rate_pct DECIMAL(5,2),
    tenure_months INT,
    disbursement_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (borrower_id) REFERENCES borrowers(borrower_id)
);

CREATE TABLE payments (
    payment_id VARCHAR(15) PRIMARY KEY,
    loan_id VARCHAR(15),
    installment_no INT,
    due_date DATE,
    amount_due_inr DECIMAL(10,2),
    paid_date DATE,
    amount_paid_inr DECIMAL(10,2),
    payment_status VARCHAR(20),
    days_late INT,
    FOREIGN KEY (loan_id) REFERENCES loans(loan_id)
);
select * from borrowers;
select * from loans;
TRUNCATE TABLE payments;
SET GLOBAL local_infile = 1;
LOAD DATA LOCAL INFILE 'D:/C Drive/Projects/Learning/Loan Portfolio & Credit Risk Analysis/sahayog_payments.csv'
INTO TABLE payments
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n' -- Switched back to \n
IGNORE 1 ROWS
(payment_id, loan_id, installment_no, due_date, amount_due_inr, @paid_date, @amount_paid_inr, payment_status, @days_late)
SET
  paid_date = NULLIF(@paid_date, ''),
  amount_paid_inr = NULLIF(@amount_paid_inr, ''),
  days_late = NULLIF(@days_late, '');

select * from borrowers;
select * from loans;
select * from payments;

-- Cheacking of null values
SELECT
    SUM(borrower_id IS NULL) AS borrower_id_nulls,
    SUM(age IS NULL) AS age_nulls,
    SUM(gender IS NULL) AS gender_nulls,
    SUM(city IS NULL) AS city_nulls,
    SUM(occupation_type IS NULL) AS occupation_nulls,
    SUM(monthly_income_inr IS NULL) AS income_nulls,
    SUM(credit_score IS NULL) AS credit_score_nulls,
    SUM(signup_date IS NULL) AS signup_date_nulls
FROM borrowers;

select 
	  sum(loan_id is null) as loan_id_null,
      sum(loan_type is null) as loan_type_null,
      sum(loan_amount_inr is null) as loan_amount_inr_null,
      sum(interest_rate_pct is null) as interest_rate_pct_null,
      sum(tenure_months is null) as tenure_months_null,
      sum(disbursement_date is null) as disbursement_date_null,
      sum(status is null) as status_null
from loans;

select 
	  sum(payment_id is null) as payment_id_null,
      sum(installment_no is null) as installment_no_null,
      sum(due_date is null) as due_date_null,
      sum(amount_due_inr is null) as amount_due_inr_null,
      sum(paid_date is null) as paid_date_null,
      sum(amount_paid_inr is null) as amount_paid_inr_null,
      sum(payment_status is null) as payment_status_null,
      sum(days_late is null) as days_late_null
from payments;

select payment_status, count(*) as null_amount_count from payments
where amount_paid_inr is null
group by payment_status;

select 
    payment_status,
    count(*) as null_amount_count,
    sum(case when paid_date is null then 1 else 0 end) as null_paid_date_count,
    sum(case when paid_date is not null then 1 else 0 end) as paid_date_available
from payments
where amount_paid_inr is null
group by payment_status;

-- Check duplicates
select borrower_id, count(*) as count
from borrowers
group by borrower_id
having count(*) > 1;

select loan_id, count(*) as count
from loans
group by loan_id
having count(*) > 1;

select payment_id, count(*) as count
from payments
group by payment_id
having count(*) > 1;


-- Q1. How many borrowers are there?
select count(borrower_id) as borrower_count from borrowers;

-- Q2. How many loans were issued?
select count(loan_id) as loan_issued from loans;

-- Q3. What is the total portfolio value?
select sum(loan_amount_inr) as total_portfolio from loans;

-- Q4. What is the average loan amount?
select avg(loan_amount_inr) as Avg_loan_amt from loans;

-- Q5. How many loans exist for each loan type?
select loan_type, count(loan_id) as count_of_loan from loans
group by loan_type;

-- Q6. Which loan type has the largest portfolio value?
select loan_type, sum(loan_amount_inr) as portfolio_value from loans
group by loan_type
order by portfolio_value desc
limit 1;

-- Q7. Which city has the most borrowers?
select city, count(borrower_id) as borrowers_count from borrowers
group by city order by borrowers_count desc limit 1;

-- Q8. What is the average credit score by city?
select city, avg(credit_score) as Avg_credit_score from borrowers
group by city;

-- Q9. What percentage of loans are currently active?
select round((sum(status = 'Active') / count(*)) * 100, 2) as active_percentage from loans;

-- Q10. Which loan types have the highest average interest rate?
select loan_type, avg(interest_rate_pct) Avg_interest from loans
group by loan_type order by Avg_interest desc limit 1;

-- Q11. Which loan type has the highest default rate?
select loan_type, sum(case when status = 'default' then 1 else 0 end) * 100.0 / count(*) as default_rate
from loans
group by loan_type order by default_rate desc limit 1;

-- Which cities have the highest default rate?
select city, sum(case when status = 'default' then 1 else 0 end) * 100.0 / count(*) as default_rate
from loans l join borrowers b on l.borrower_id = b.borrower_id
group by city order by default_rate desc limit 1;

-- Which credit-score segment has the highest default rate?
select 
		case
			when credit_score >= 800 then 'Exceptional'
            when credit_score >= 700 then 'Very Good'
            when credit_score >= 500 then 'Good'
            when credit_score >= 400 then 'Fair'
            else 'Poor'
		end as credit_segment,
        sum(case when status = 'default' then 1 else 0 end) * 100.0/ count(*) as default_rate
from loans l join borrowers b on l.borrower_id = b.borrower_id 
group by 1 order by default_rate desc;

-- What is the average interest rate for each loan type
select loan_type, avg(interest_rate_pct) from loans
group by loan_type ;

-- Which cities have the highest total portfolio exposure?
select city, sum(loan_amount_inr) as portfolio from loans l
join borrowers b on l.borrower_id = b.borrower_id
group by city
order by portfolio desc;

-- What percentage of all payments are late or missed?
select  round(
		100 * count(case when payment_status in ('Late', 'Missed') then 1 end) / count(*), 2) as late_or_missed_percentage
        from payments;

-- Which loan types have the highest average days late?
select loan_type, avg(days_late) as average_days_late from loans l
join payments p on l.loan_id = p.loan_id
group by loan_type;

-- Which borrowers have the highest number of problematic payments (Late + Missed)?
select l.borrower_id, count(case when lower(payment_status) in ('Late', 'Missed') then 1 end) as problematic_payment_count
from payments p join loans l on p.loan_id = l.loan_id
group by l.borrower_id
order by problematic_payment_count desc;

-- Rank cities by default rate using a window function
select city, sum(case when status = 'default' then 1 else 0 end) * 100.0 / count(*) as default_rate, 
dense_rank() over (order by sum(case when status = 'default' then 1 else 0 end) * 100.0 / count(*) desc ) as rank_of_city
from loans l join borrowers b on l.borrower_id = b.borrower_id
group by city;

-- Compare monthly loan disbursement amount with the number of loans disbursed each month. 
-- Use a CTE and a window function to rank the months by total disbursement amount.
with monthly_di as (
	select date_format(disbursement_date, '%Y-%m') as month, sum(loan_amount_inr) as Total, count(loan_id) as total_loan
    from loans
    group by month
)
select month, Total, total_loan, dense_rank() over(order by Total desc) as month_rank from monthly_di;
 
-- Proper vintage analysis — For each disbursement month cohort, what % of loans eventually defaulted? 
SELECT 
    DATE_FORMAT(disbursement_date, '%Y-%m') AS cohort_month,
    COUNT(*) AS total_matured_loans,
    COUNT(CASE WHEN LOWER(payment_status) IN ('late', 'missed', 'default') THEN 1 END) AS defaulted_loans,
    ROUND(
        (COUNT(CASE WHEN LOWER(payment_status) IN ('late', 'missed', 'default') THEN 1 END) 
        / COUNT(*)) * 100.0, 
        2
    ) AS default_rate_percentage
FROM payments p join loans l on p.loan_id = l.loan_id
WHERE status = 'Active' 
GROUP BY DATE_FORMAT(disbursement_date, '%Y-%m')
ORDER BY cohort_month ASC;

-- Running/cumulative default rate trend over time
WITH cohort AS (
  SELECT DATE_FORMAT(disbursement_date, '%Y-%m') AS cohort_month,
         COUNT(*) AS loans_disbursed,
         SUM(CASE WHEN status IN ('Default','Written-off') THEN 1 ELSE 0 END) AS defaults
  FROM loans
  WHERE status IN ('Closed', 'Default', 'Written-off')
  GROUP BY cohort_month
)
SELECT cohort_month, loans_disbursed, defaults,
       ROUND(100.0 * SUM(defaults) OVER (ORDER BY cohort_month ROWS UNBOUNDED PRECEDING)
             / SUM(loans_disbursed) OVER (ORDER BY cohort_month ROWS UNBOUNDED PRECEDING), 2) AS running_default_rate_pct
FROM cohort
ORDER BY cohort_month;

-- Risk tier combining credit score + occupation
SELECT
  CASE
    WHEN b.credit_score >= 700 AND b.occupation_type <> 'Daily Wage' THEN 'Low Risk'
    WHEN b.credit_score BETWEEN 550 AND 699 THEN 'Medium Risk'
    ELSE 'High Risk'
  END AS risk_tier,
  COUNT(*) AS total_loans,
  SUM(CASE WHEN l.status IN ('Default','Written-off') THEN 1 ELSE 0 END) AS defaults,
  ROUND(100.0 * SUM(CASE WHEN l.status IN ('Default','Written-off') THEN 1 ELSE 0 END) / COUNT(*), 2) AS default_rate_pct
FROM loans l
JOIN borrowers b ON l.borrower_id = b.borrower_id
WHERE l.status IN ('Closed', 'Default', 'Written-off')
GROUP BY risk_tier
ORDER BY default_rate_pct DESC;

-- Do multi-loan borrowers default more?
WITH loan_counts AS (
  SELECT borrower_id, COUNT(*) AS num_loans FROM loans GROUP BY borrower_id
),
borrower_outcome AS (
  SELECT borrower_id, MAX(CASE WHEN status IN ('Default','Written-off') THEN 1 ELSE 0 END) AS ever_defaulted
  FROM loans
  WHERE status IN ('Closed','Default','Written-off')
  GROUP BY borrower_id
)
SELECT
  CASE WHEN lc.num_loans = 1 THEN '1 loan' ELSE '2+ loans' END AS loan_count_group,
  COUNT(*) AS borrowers,
  SUM(bo.ever_defaulted) AS defaulted_borrowers,
  ROUND(100.0 * SUM(bo.ever_defaulted) / COUNT(*), 2) AS default_rate_pct
FROM loan_counts lc
JOIN borrower_outcome bo ON lc.borrower_id = bo.borrower_id
GROUP BY loan_count_group;

-- Active loans already showing 2+ problem payments (your "at risk" list)
SELECT l.loan_id, l.borrower_id, l.loan_type,
       COUNT(CASE WHEN p.payment_status IN ('Late','Missed') THEN 1 END) AS problem_payments
FROM loans l
JOIN payments p ON l.loan_id = p.loan_id
WHERE l.status = 'Active'
GROUP BY l.loan_id, l.borrower_id, l.loan_type
HAVING problem_payments >= 2
ORDER BY problem_payments DESC;

-- EMI as % of income by occupation
WITH loan_emi AS (
  SELECT loan_id, AVG(amount_due_inr) AS emi
  FROM payments
  GROUP BY loan_id
)
SELECT b.occupation_type,
       ROUND(AVG(le.emi / b.monthly_income_inr * 100), 2) AS avg_emi_to_income_pct
FROM loan_emi le
JOIN loans l ON le.loan_id = l.loan_id
JOIN borrowers b ON l.borrower_id = b.borrower_id
WHERE b.monthly_income_inr IS NOT NULL
GROUP BY b.occupation_type
ORDER BY avg_emi_to_income_pct DESC;

commit;