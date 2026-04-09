SELECT user_id, room_no
FROM bookings b
WHERE booking_date = (
    SELECT MAX(booking_date)
    FROM bookings
    WHERE user_id = b.user_id
);

SELECT b.booking_id,
SUM(bc.item_quantity * i.item_rate) AS total_bill
FROM bookings b
JOIN booking_commercials bc 
    ON b.booking_id = bc.booking_id
JOIN items i 
    ON bc.item_id = i.item_id
WHERE strftime('%m', b.booking_date) = '11'
AND strftime('%Y', b.booking_date) = '2021'
GROUP BY b.booking_id;

SELECT bc.bill_id,
SUM(bc.item_quantity * i.item_rate) AS total_bill
FROM booking_commercials bc
JOIN items i 
    ON bc.item_id = i.item_id
WHERE strftime('%m', bc.bill_date) = '10'
AND strftime('%Y', bc.bill_date) = '2021'
GROUP BY bc.bill_id
HAVING total_bill > 1000;

SELECT *
FROM (
    SELECT 
        strftime('%m', bc.bill_date) AS month,
        i.item_name,
        SUM(bc.item_quantity) AS total_qty,

        RANK() OVER (
            PARTITION BY strftime('%m', bc.bill_date)
            ORDER BY SUM(bc.item_quantity) DESC
        ) AS rnk_max,

        RANK() OVER (
            PARTITION BY strftime('%m', bc.bill_date)
            ORDER BY SUM(bc.item_quantity) ASC
        ) AS rnk_min

    FROM booking_commercials bc
    JOIN items i 
        ON bc.item_id = i.item_id
    WHERE strftime('%Y', bc.bill_date) = '2021'
    GROUP BY month, i.item_name
) t
WHERE rnk_max = 1 OR rnk_min = 1;

SELECT *
FROM (
    SELECT 
        strftime('%m', bc.bill_date) AS month,
        b.user_id,
        SUM(bc.item_quantity * i.item_rate) AS total_bill,

        DENSE_RANK() OVER (
            PARTITION BY strftime('%m', bc.bill_date)
            ORDER BY SUM(bc.item_quantity * i.item_rate) DESC
        ) AS rnk

    FROM booking_commercials bc
    JOIN bookings b 
        ON bc.booking_id = b.booking_id
    JOIN items i 
        ON bc.item_id = i.item_id

    WHERE strftime('%Y', bc.bill_date) = '2021'
    GROUP BY month, b.user_id
) t
WHERE rnk = 2;