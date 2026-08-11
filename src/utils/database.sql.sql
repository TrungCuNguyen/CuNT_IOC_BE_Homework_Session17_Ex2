CREATE TABLE IF NOT EXISTS customers
(

    customer_id    SERIAL PRIMARY KEY,
    full_name      VARCHAR(100)        NOT NULL,
    email          VARCHAR(100) UNIQUE NOT NULL,
    loyalty_points INT     DEFAULT 0,
    is_active      BOOLEAN DEFAULT TRUE

);

INSERT INTO customers (full_name, email, loyalty_points, is_active)
VALUES ('John Doe', 'test@gmail.com', 100, TRUE);
INSERT INTO customers (full_name, email, loyalty_points, is_active)
VALUES ('Andy', 'test2@gmail.com', 200, TRUE);
INSERT INTO customers (full_name, email, loyalty_points, is_active)
VALUES ('X Doe', 'test3@gmail.com', 500, TRUE);
INSERT INTO customers (full_name, email, loyalty_points, is_active)
VALUES ('Jane Smith', 'test4@gmail.com', 750, TRUE);
INSERT INTO customers (full_name, email, loyalty_points, is_active)
VALUES ('Mike', 'mike@gmail.com', 300, TRUE);
INSERT INTO customers (full_name, email, loyalty_points, is_active)
VALUES ('D Smith', 'test5@gmail.com', 1200, TRUE);
INSERT INTO customers (full_name, email, loyalty_points, is_active)
VALUES ('E Doe', 'test6@gmail.com', 450, TRUE);
INSERT INTO customers (full_name, email, loyalty_points, is_active)
VALUES ('F Smith', 'test7@gmail.com', 200, TRUE);
INSERT INTO customers (full_name, email, loyalty_points, is_active)
VALUES ('H Doe', 'test8@gmail.com', 100, TRUE);
INSERT INTO customers (full_name, email, loyalty_points, is_active)
VALUES ('G Smith', 'test9@gmail.com', 200, TRUE);
