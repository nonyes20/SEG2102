EXPLAIN PLAN FOR

/*Q1*/
SELECT job, AVG(balance)
FROM bank
GROUP BY job;
-- EAQO = CREATE INDEX idx_job ON BANK(job);

/*Q2*/
SELECT marital, COUNT(*)
FROM BANK
WHERE balance > 1000
GROUP BY marital;
-- EAQO = CREATE INDEX idx_balance ON BANK(balance);

/*Q3*/
SELECT education, AVG(duration)
FROM BANK
WHERE loan = 'yes'
GROUP BY education;
--EAQO = CREATE INDEX idx_loan ON BANK(loan);

/
SELECT *
FROM TABLE(DBMS_XPLAN.DISPLAY);
