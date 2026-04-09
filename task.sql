USE db_hw_03;

-- p1
SELECT
    od.*,
    (SELECT customer_id FROM orders o WHERE o.id = od.order_id) AS customer_id
FROM
    order_details od;

-- p2
SELECT
    * FROM
    order_details
WHERE
    order_id IN (SELECT id FROM orders WHERE shipper_id = 3);

-- p3
SELECT
    order_id,
    AVG(quantity) AS avg_quantity
FROM
    (SELECT * FROM order_details WHERE quantity > 10) AS filtered_details
GROUP BY
    order_id;

-- p4
WITH temp AS (
    SELECT * FROM order_details
    WHERE quantity > 10
)
SELECT
    order_id,
    AVG(quantity) AS avg_quantity
FROM
    temp
GROUP BY
    order_id;

-- p5
DROP FUNCTION IF EXISTS DivideFloat;


DELIMITER //

CREATE FUNCTION DivideFloat(val1 FLOAT, val2 FLOAT)
    RETURNS FLOAT
    DETERMINISTIC
BEGIN
    IF val2 = 0 THEN
        RETURN NULL;
    ELSE
        RETURN val1 / val2;
    END IF;
END //

DELIMITER ;

-- p5
SELECT
    id,
    order_id,
    product_id,
    quantity,
    DivideFloat(quantity, 2.5) AS divided_quantity
FROM
    order_details;