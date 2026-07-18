-- =====================================================================
-- POSTFAYM · Product Management Intern Assignment
-- SQL Answers

-- ---------------------------------------------------------------------
-- Q1.  7th HIGHEST DEBIT AMOUNT THROUGH IMPS
-- ---------------------------------------------------------------------
--
-- Answer on given dataset: 9525
-- ---------------------------------------------------------------------
SELECT DISTINCT txn_amt AS debit_amount
FROM   transactions
WHERE  narration = 'IMPS'
  AND  txn_type  = 'DEBIT'
ORDER  BY txn_amt DESC
LIMIT  1 OFFSET 6;

-- ---------------------------------------------------------------------
-- Q2.  NUMBER OF TRANSACTIONS CATEGORY-WISE (UPI / IMPS / RTGS / NEFT)
-- ---------------------------------------------------------------------
-- Answer on given dataset:
--   IMPS : 272 | UPI : 86 | NEFT : 33 | RTGS : 21
-- ---------------------------------------------------------------------
SELECT narration           AS category,
       COUNT(*)            AS num_txns
FROM   transactions
WHERE  narration IN ('UPI','IMPS','RTGS','NEFT')
GROUP  BY narration
ORDER  BY num_txns DESC;


-- ---------------------------------------------------------------------
-- Q3.  STATISTICAL SUMMARY OF LOAD AMOUNT
--      (load = money coming IN  =>  txn_type = 'CREDIT')
--      The bell curve + box plot are produced in Python; this SQL
--      returns the numeric summary that backs those charts.
-- ---------------------------------------------------------------------
SELECT COUNT(*)                                  AS n,
       ROUND(AVG(txn_amt), 2)                    AS mean_amt,
       ROUND(MIN(txn_amt), 2)                    AS min_amt,
       ROUND(MAX(txn_amt), 2)                    AS max_amt,
       -- population std-dev (works in MySQL & Postgres; SQLite: compute in code)
       ROUND(STDDEV_SAMP(txn_amt), 2)            AS std_dev
FROM   transactions
WHERE  txn_type = 'CREDIT';

-- Percentiles (PostgreSQL syntax):
-- SELECT
--   PERCENTILE_CONT(0.25) WITHIN GROUP (ORDER BY txn_amt) AS p25,
--   PERCENTILE_CONT(0.50) WITHIN GROUP (ORDER BY txn_amt) AS p50,
--   PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY txn_amt) AS p75,
--   PERCENTILE_CONT(0.90) WITHIN GROUP (ORDER BY txn_amt) AS p90
-- FROM transactions WHERE txn_type='CREDIT';


-- ---------------------------------------------------------------------
-- Q4.  MONTHLY COHORT — ACTIVE USERS (users doing DEBIT txns)
--      Cohort = user's first DEBIT month.
--      Cell   = # distinct users from that cohort still active
--               (doing a DEBIT) in the given calendar month.
-- ---------------------------------------------------------------------
WITH debits AS (
    SELECT user_id,
           txn_time,
           DATE_FORMAT(txn_time, '%Y-%m') AS active_month   -- MySQL
        -- TO_CHAR(txn_time, 'YYYY-MM') AS active_month     -- PostgreSQL
    FROM   transactions
    WHERE  txn_type = 'DEBIT'
),
cohort AS (
    SELECT user_id,
           MIN(active_month) AS cohort_month
    FROM   debits
    GROUP  BY user_id
)
SELECT c.cohort_month,
       d.active_month,
       COUNT(DISTINCT d.user_id) AS active_users
FROM   debits d
JOIN   cohort c USING (user_id)
GROUP  BY c.cohort_month, d.active_month
ORDER  BY c.cohort_month, d.active_month;

-- Pivoted cohort view (the classic triangular table) is built in Python
-- because MySQL/SQLite don't support native PIVOT.


-- ---------------------------------------------------------------------
-- Q5.  TOP 10 PERCENTILE USERS BY NET AMOUNT (DEBIT − CREDIT)
-- ---------------------------------------------------------------------
WITH net AS (
    SELECT user_id,
           SUM(CASE WHEN txn_type='DEBIT'  THEN txn_amt ELSE 0 END) -
           SUM(CASE WHEN txn_type='CREDIT' THEN txn_amt ELSE 0 END) AS net_amount
    FROM   transactions
    GROUP  BY user_id
),
ranked AS (
    SELECT user_id,
           net_amount,
           PERCENT_RANK() OVER (ORDER BY net_amount) AS pct_rank
    FROM   net
)
SELECT user_id, net_amount
FROM   ranked
WHERE  pct_rank >= 0.90        -- top 10-percentile bucket
ORDER  BY net_amount DESC;

-- Result on given dataset: user_id = 8, net_amount = -35804
-- (all 10 users have negative net because credits >> debits in this data)
