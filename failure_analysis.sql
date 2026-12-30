-- Payment failure analysis (fictional sample data, table: payments)

-- 1. Success vs failure (880 / 120)
SELECT status, COUNT(*) AS total FROM payments GROUP BY status;

-- 2. Failure rate by payment method
SELECT method, COUNT(*) AS total, SUM(status = 'FAILED') AS failed,
       ROUND(SUM(status = 'FAILED') * 100.0 / COUNT(*), 1) AS failure_pct
FROM payments GROUP BY method ORDER BY failure_pct DESC;

-- 3. UPI failure rate by bank (Bank C: 24.7%)
SELECT bank, COUNT(*) AS total, SUM(status = 'FAILED') AS failed,
       ROUND(SUM(status = 'FAILED') * 100.0 / COUNT(*), 1) AS failure_pct
FROM payments WHERE method = 'UPI'
GROUP BY bank ORDER BY failure_pct DESC;

-- 4. Why UPI fails at Bank C (bank timeout: 31)
SELECT failure_reason, COUNT(*) AS failed FROM payments
WHERE method = 'UPI' AND bank = 'Bank C' AND status = 'FAILED'
GROUP BY failure_reason ORDER BY failed DESC;
