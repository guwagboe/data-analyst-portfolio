DROP DATABASE IF EXISTS northstar_retail;
CREATE DATABASE northstar_retail;
USE northstar_retail;

-- Portfolio SQL project dataset for Orobs (fictional Canadian e-commerce orders, CAD).
-- Each row represents one order for one product; order_amount is the total for that order.
-- WARNING: Running this file again resets the entire northstar_retail database.

CREATE TABLE orders_raw (
    order_id       INT,
    customer_name  VARCHAR(100),
    city           VARCHAR(60),
    province       VARCHAR(40),
    category       VARCHAR(60),
    product_name   VARCHAR(100),
    order_date     VARCHAR(20),
    quantity       INT,
    order_amount   DECIMAL(10,2),
    status         VARCHAR(30)
) DEFAULT CHARSET = utf8mb4;

INSERT INTO orders_raw
    (order_id, customer_name, city, province, category, product_name, order_date, quantity, order_amount, status)
VALUES
(1001, 'Amara Okafor', 'Toronto', 'ON', 'Electronic', 'Smart Watch', '01/12/2024', 2, 498.00, 'Completed'),
(1002, 'Chloe Martin ', ' Vancouver', '', 'Home & Kitchen', 'Coffee Maker', '01/27/2024', 1, 94.99, 'Completed'),
(1003, 'Sophie Tremblay', 'Montreal', NULL, 'Apparel', 'Winter Jacket', '02/08/2024', 1, 159.00, 'Returned'),
(1004, 'Maya Singh', 'Calgary', 'AB', 'Electronics', 'Wireless Headphones', '02/21/2024', 1, 119.99, 'Completed'),
(1005, ' Amara Okafor', 'Toronto', 'Ontario', 'Electronics.', 'Wireless Headphones', '03/15/2024', 1, 119.99, 'Returned'),
(1006, 'Noah Gagnon', 'Montreal', 'QC', 'Home and Kitchen', 'Air Fryer', '03/29/2024', 1, 149.00, 'Completed'),
(1007, 'Ethan Brooks', 'Vancouver', 'BC', 'Fitness.', 'Dumbbell Set', '05/10/2024', 2, 258.00, 'Completed'),
(1008, 'Daniel Rossi', 'Ottawa  ', 'Ontario', 'Office', 'Ergonomic Chair', '05/24/2024', 1, 229.00, 'Completed'),
(1009, 'Liam Chen', 'Toronto', 'Ontario', 'Apparels', 'Winter Jacket', '06/14/2024', 1, 159.00, 'Returned'),
(1010, 'Grace Kim', 'Edmonton', 'Alberta', 'Electronics', 'Smart Watch', '06/30/2024', 1, 249.00, 'Canceled'),
(1011, 'Sophie Tremblay', 'Montreal', 'Quebec.', 'Home & Kitchen', 'Cookware Set', '09/07/2024', 2, 358.00, 'Completed'),
(1012, 'Chloe Martin', 'Vancouver', 'British Columbia', 'Electronics', 'Bluetooth Speaker', '11/18/2024', 2, 159.00, 'Completed'),
(1013, 'Owen Wilson', 'Victoria', 'British Columbia.', 'Fitness', 'Yoga Mat', '11/29/2024', 2, 89.00, 'Completed'),
(1014, 'Maya Singh', 'Calgary', 'Alberta', 'Apparel.', 'Running Shoes', '12/12/2024', 1, 109.95, 'Returned'),
(1015, 'Ethan Brooks', 'Vancouver', NULL, 'Fitness', 'Exercise Bike', '01/09/2025', 1, 399.00, 'Completed'),
(1016, 'Amara Okafor', 'Toronto', 'Ontario.', 'Electronics', 'Wireless Headphones', '01/23/2025', 1, 119.99, 'Returned'),
(1017, '  Noah Gagnon  ', 'Montreal', 'Quebec', 'Fitness', 'Dumbbell Set', '02/11/2025', 1, 129.00, 'Completed'),
(1018, 'Sophie Tremblay', 'Montreal', 'Quebec', 'Electronic', 'Smart Watch', '03/15/2025', 1, 249.00, 'Completed'),
(1019, 'Daniel Rossi', ' Ottawa ', 'Ontario', 'Electronics', 'Wireless Headphones', '03/28/2025', 2, 239.98, 'Completed'),
(1020, 'Maya Singh', 'Calgary', '', 'Home & Kitchen.', 'Air Fryer', '04/16/2025', 2, 298.00, 'Completed'),
(1021, 'Chloe Martin', 'Vancouver', 'British Columbia', 'Apparel', 'Winter Jacket', '04/30/2025', 1, 159.00, 'Returned'),
(1022, 'Liam Chen', 'Toronto', 'ON', 'office supplies', 'Ergonomic Chair', '06/05/2025', 2, 458.00, 'Completed'),
(1023, 'Grace Kim', 'Edmonton', 'Alberta', 'Fitness', 'Exercise Bike', '06/21/2025', 1, 399.00, 'Completed'),
(1024, 'Owen Wilson ', 'Victoria', 'British Columbia', 'Apparel', 'Raincoat', '08/13/2025', 1, 89.00, 'Canceled'),
(1025, 'Sophie Tremblay', 'Montreal', 'Quebec', 'Home Kitchen', 'Coffee Maker', '08/25/2025', 1, 94.99, 'Returned'),
(1026, 'Ethan Brooks', 'Vancouver', NULL, 'Fitness', 'Dumbbell Set', '10/04/2025', 1, 129.00, 'Completed'),
(1027, 'Amara Okafor ', 'Toronto ', 'Ontario', 'Electronics', 'Bluetooth Speaker', '10/19/2025', 1, 79.50, 'Completed'),
(1028, 'Daniel Rossi', 'Ottawa', 'Ontario', 'Office.', 'Desk Lamp', '12/03/2025', NULL, 164.97, 'Completed'),
(1029, 'Chloe Martin', 'Vancouver', 'British Columbia', 'Electronics', 'Smart Watch', '12/18/2025', 1, 249.00, 'Returned'),
(1030, 'Liam Chen', 'Toronto', 'Ontario', 'Office', 'Ergonomic Chair', '01/14/2026', 2, 458.00, 'Completed'),
(1031, 'Noah Gagnon', 'Montreal', 'QC', 'Office Supplies', 'Ergonomic Chair', '01/30/2026', 1, 229.00, 'Completed'),
(1032, 'Maya Singh', 'Calgary', 'Alberta.', 'Home & Kitchen', 'Air Fryer', '02/06/2026', 1, 149.00, 'Returned'),
(1033, 'Amara Okafor', ' Toronto ', '', 'Home and Kitchen', 'Air Fryer', '02/20/2026', 2, 298.00, 'Completed'),
(1034, 'Daniel Rossi', 'Ottawa', 'Ontario', 'Office', 'Laptop Stand', '03/04/2026', 3, 177.00, 'Completed'),
(1035, 'Sophie Tremblay', 'Montreal', NULL, 'Home & Kitchen', 'Cookware Set', '03/19/2026', 1, 179.00, 'Completed'),
(1036, 'Chloe Martin', 'Vancouver', 'British Columbia', 'Electronics', 'Wireless Headphones', '04/08/2026', 1, 119.99, 'Returned'),
(1037, 'Grace Kim', 'Edmonton', 'Alberta', 'Office Supplies', 'Ergonomic Chair', '04/22/2026', 1, 229.00, 'Canceled'),
(1038, ' Owen Wilson', 'Victoria', 'BC', 'Fitnes', 'Exercise Bike', '05/11/2026', 1, 399.00, 'Completed'),
(1039, 'Ethan Brooks', 'Vancouver', '', 'Apparel.', 'Running Shoes', '05/26/2026', 1, 109.95, 'Completed'),
(1040, 'Liam Chen', 'Toronto ', 'ON', 'Home & Kitchen', 'Coffee Maker', '06/09/2026', 1, 94.99, 'Completed'),
(1041, 'Sophie Tremblay', 'Montreal', 'Quebec', 'Apparel', 'Winter Jacket', '06/24/2026', 1, 159.00, 'Returned'),
(1042, 'Noah Gagnon', 'Montreal', 'Quebec', 'Electronics.', 'Smart Watch', '09/02/2026', 1, 249.00, 'Completed'),
(1043, 'Maya Singh', 'Calgary', NULL, 'Office', 'Desk Lamp', NULL, 1, 54.99, 'Completed'),
(1044, 'Chloe Martin', 'Vancouver', 'British Columbia', 'Fitness', 'Yoga Mat', NULL, 1, 44.50, 'Completed'),
(1045, 'Amara Okafor', 'Toronto', 'Ontario', 'Electronics', 'Wireless Headphones', '03/15/2024', 2, 239.98, 'Completed'),
(1046, 'Liam Chen', 'Toronto', 'Ontario', 'Electronics', 'Smart Watch', '07/03/2025', NULL, NULL, 'Completed'),
(1047, 'Sophie Tremblay', 'Montreal', 'Quebec', 'Apparel', 'Raincoat', '11/09/2025', NULL, NULL, 'Returned'),
(1048, 'Maya Singh', 'Calgary', 'Alberta', 'Office', 'Desk Lamp', '07/01/2026', NULL, NULL, 'Canceled'),
(1001, 'Amara Okafor', 'Toronto', 'ON', 'Electronic', 'Smart Watch', '01/12/2024', 2, 498.00, 'Completed'),
(1016, 'Amara Okafor', 'Toronto', 'Ontario.', 'Electronics', 'Wireless Headphones', '01/23/2025', 1, 119.99, 'Returned'),
(1022, 'Liam Chen', 'Toronto', 'ON', 'office supplies', 'Ergonomic Chair', '06/05/2025', 2, 458.00, 'Completed'),
(1033, 'Amara Okafor', ' Toronto ', '', 'Home and Kitchen', 'Air Fryer', '02/20/2026', 2, 298.00, 'Completed'),
(1042, 'Noah Gagnon', 'Montreal', 'Quebec', 'Electronics.', 'Smart Watch', '09/02/2026', 1, 249.00, 'Completed');
