SELECT sales_channel, SUM(amount) AS revenue
FROM clinic_sales
WHERE strftime('%Y', datetime) = '2021'
GROUP BY sales_channel;

SELECT uid, SUM(amount) AS total_spent
FROM clinic_sales
WHERE strftime('%Y', datetime) = '2021'
GROUP BY uid
ORDER BY total_spent DESC
LIMIT 10;

SELECT 
    strftime('%m', s.datetime) AS month,
    SUM(s.amount) AS revenue,
    SUM(e.amount) AS expense,
    (SUM(s.amount) - SUM(e.amount)) AS profit,

    CASE 
        WHEN (SUM(s.amount) - SUM(e.amount)) > 0 
        THEN 'Profitable'
        ELSE 'Not Profitable'
    END AS status

FROM clinic_sales s
JOIN expenses e 
    ON s.cid = e.cid 
    AND strftime('%m', s.datetime) = strftime('%m', e.datetime)

GROUP BY month;

SELECT *
FROM (
    SELECT 
        c.city,
        c.clinic_name,
        SUM(s.amount) - SUM(e.amount) AS profit,

        RANK() OVER (
            PARTITION BY c.city
            ORDER BY (SUM(s.amount) - SUM(e.amount)) DESC
        ) AS rnk

    FROM clinics c
    JOIN clinic_sales s ON c.cid = s.cid
    JOIN expenses e ON c.cid = e.cid
        AND strftime('%m', s.datetime) = strftime('%m', e.datetime)

    WHERE strftime('%m', s.datetime) = '01'
    GROUP BY c.city, c.clinic_name
) t
WHERE rnk = 1;

SELECT *
FROM (
    SELECT 
        c.state,
        c.clinic_name,
        SUM(s.amount) - SUM(e.amount) AS profit,

        DENSE_RANK() OVER (
            PARTITION BY c.state
            ORDER BY (SUM(s.amount) - SUM(e.amount)) ASC
        ) AS rnk

    FROM clinics c
    JOIN clinic_sales s ON c.cid = s.cid
    JOIN expenses e ON c.cid = e.cid
        AND strftime('%m', s.datetime) = strftime('%m', e.datetime)

    WHERE strftime('%m', s.datetime) = '01'
    GROUP BY c.state, c.clinic_name
) t
WHERE rnk = 2;