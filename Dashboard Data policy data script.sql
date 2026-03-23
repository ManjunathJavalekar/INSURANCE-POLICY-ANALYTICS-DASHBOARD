USE insurancedb;

load data infile '' into table policies 
fields terminated by ','
ignore 1 lines ;

select * from policies;

USE insurance_analytics;

SELECT COUNT(*) FROM policydata;

SELECT * FROM policydata LIMIT 5;

USE insurance_analytics;
SHOW TABLES;


SELECT COUNT(*) FROM policydetails;


SELECT COUNT(*) FROM policydata;

SELECT COUNT(*) FROM policy_details;
DROP TABLE vw_total_policy;
DROP TABLE customer_information;
SHOW TABLES;

DROP TABLE claims;

DROP TABLE policy_details;
DROP TABLE policy_details;
DROP TABLE payment_history;
DROP TABLE policy_details;
RENAME TABLE policydetails TO policy_details;
DROP TABLE payment_history;
SHOW TABLES;
DROP TABLE `payment history`;
DROP TABLE policy_details;
RENAME TABLE policydetails TO policy_details;

SELECT COUNT(*) FROM policy_details;

SELECT COUNT(*) FROM policydata;
SELECT COUNT(*) FROM customer_information;

DROP TABLE customer_information;
SELECT COUNT(*) FROM policydata;
SELECT * FROM policydata LIMIT 5;
SHOW TABLES;

DESCRIBE policydata;
DESCRIBE policy_details;
DESCRIBE claims;
DESCRIBE payment_history;

SELECT 
    p.PolicyID,
    p.CustomerID,
    c.CustomerID,
    cl.ClaimID,
    ph.PaymentID
FROM policy_details p
LEFT JOIN policydata c ON p.CustomerID = c.CustomerID
LEFT JOIN claims cl ON p.PolicyID = cl.PolicyID
LEFT JOIN payment_history ph ON p.PolicyID = ph.PolicyID
LIMIT 10;

DESCRIBE policy_details;

SELECT COUNT(*) FROM policy_details;

SELECT 
    p.`Policy ID`,
    p.`Customer ID`,
    c.`Customer ID`,
    cl.`Claim ID`,
    ph.`Payment ID`
FROM policy_details p
LEFT JOIN policydata c 
    ON p.`Customer ID` = c.`Customer ID`
LEFT JOIN claims cl 
    ON p.`Policy ID` = cl.`Policy ID`
LEFT JOIN payment_history ph 
    ON p.`Policy ID` = ph.`Policy ID`
LIMIT 10;

SELECT * FROM policydata LIMIT 5;

SELECT COUNT(*) FROM policy_details;
SELECT COUNT(*) FROM payment_history;
SELECT COUNT(*) FROM claims;

SELECT 
    p.`Policy ID`,
    COUNT(DISTINCT cl.`Claim ID`) AS total_claims,
    COUNT(DISTINCT ph.`Payment ID`) AS total_payments
FROM policy_details p
LEFT JOIN claims cl 
    ON p.`Policy ID` = cl.`Policy ID`
LEFT JOIN payment_history ph 
    ON p.`Policy ID` = ph.`Policy ID`
GROUP BY p.`Policy ID`
LIMIT 10;
# DASHBOARD 

#  1️ Total Policy

SELECT COUNT(*) AS Total_Policies
FROM policy_details;

# 2️ Total Customers

SELECT COUNT(DISTINCT `Customer ID`) AS Total_Customers
FROM policy_details;

DESCRIBE policydata;
show tables;

#  3️ Age Bucket Wise Policy Count
SELECT 
CASE 
    WHEN c.Age BETWEEN 18 AND 25 THEN '18-25'
    WHEN c.Age BETWEEN 26 AND 35 THEN '26-35'
    WHEN c.Age BETWEEN 36 AND 45 THEN '36-45'
	WHEN c.Age BETWEEN 46 AND 60 THEN '46-60'
    ELSE '60+'
END AS Age_Bucket,
COUNT(distinct(p.`Policy ID`))AS Policy_Count
FROM policy_details p
JOIN policydata c
ON p.`Customer ID` = c.`Customer ID`
GROUP BY Age_Bucket;

# 4️ Gender Wise Policy Count

SELECT 
c.Gender,
COUNT(distinct(p.`Policy ID`))AS Policy_Count
FROM policy_details p
JOIN policydata c
ON p.`Customer ID` = c.`Customer ID`
GROUP BY c.Gender;

# 5️ Policy Type Wise Count

SELECT 
`Policy Type`,
COUNT(*) AS Policy_Count
FROM policy_details
GROUP BY `Policy Type`;

# 6️ Policy Expire This Year


SELECT COUNT(*) AS Expiring_This_Year
FROM policy_details
WHERE YEAR(`Policy End Date`) = YEAR(CURDATE());


# 7️ Premium Growth Rate

SELECT 
YEAR(STR_TO_DATE(`Policy Start Date`, '%d-%m-%Y')) AS Year,
SUM(`Premium Amount`) AS Total_Premium
FROM policy_details
GROUP BY Year
ORDER BY Year;

# 8️ Claim Status Wise Count

SELECT 
`Claim Status`,
COUNT(*) AS Policy_Count
FROM claims
GROUP BY `Claim Status`;

# 9️ Payment Status Wise Count

SELECT 
`Payment Status`,
COUNT(*) AS Policy_Count
FROM payment_history
GROUP BY `Payment Status`;


# 10 Total Claim Amount

SELECT 
SUM(`Claim Amount`) AS Total_Claim_Amount
FROM claims;


CREATE VIEW vw_total_policy AS
SELECT COUNT(*) AS Total_Policies
FROM policy_details;



CREATE VIEW vw_policy_type_count AS
SELECT 
`Policy Type`,
COUNT(*) AS Policy_Count
FROM policy_details
GROUP BY `Policy Type`;




