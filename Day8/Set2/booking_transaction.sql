CREATE DATABASE airline_booking;

USE airline_booking;

CREATE TABLE flights (
    flight_id INT PRIMARY KEY AUTO_INCREMENT,
    flight_number VARCHAR(20) NOT NULL UNIQUE,
    source VARCHAR(100) NOT NULL,
    destination VARCHAR(100) NOT NULL,
    flight_date DATE NOT NULL
) ENGINE = InnoDB;

CREATE TABLE passengers (
    passenger_id INT PRIMARY KEY AUTO_INCREMENT,
    passenger_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE
) ENGINE = InnoDB;

CREATE TABLE seats (
    seat_id INT PRIMARY KEY AUTO_INCREMENT,
    flight_id INT NOT NULL,
    seat_number VARCHAR(10) NOT NULL,
    status ENUM('AVAILABLE', 'BOOKED')
        NOT NULL DEFAULT 'AVAILABLE',
    FOREIGN KEY (flight_id)
        REFERENCES flights(flight_id),
    UNIQUE (flight_id, seat_number)
) ENGINE = InnoDB;

CREATE TABLE bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    passenger_id INT NOT NULL,
    seat_id INT NOT NULL UNIQUE,
    fare DECIMAL(10,2) NOT NULL,
    booking_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (passenger_id)
        REFERENCES passengers(passenger_id),
    FOREIGN KEY (seat_id)
        REFERENCES seats(seat_id),
    CHECK (fare > 0)
) ENGINE = InnoDB;

SHOW TABLES;

USE airline_booking;

INSERT INTO flights
(flight_number, source, destination, flight_date)
VALUES
('AI101', 'Chennai', 'Delhi', '2027-01-10'),
('AI102', 'Coimbatore', 'Mumbai', '2027-01-11');


INSERT INTO passengers (passenger_name, email)
VALUES
('Arun', 'arun@gmail.com'),
('Priya', 'priya@gmail.com'),
('Rahul', 'rahul@gmail.com'),
('Divya', 'divya@gmail.com'),
('Karthik', 'karthik@gmail.com'),
('Sneha', 'sneha@gmail.com'),
('Vijay', 'vijay@gmail.com'),
('Meena', 'meena@gmail.com'),
('Ajay', 'ajay@gmail.com'),
('Anitha', 'anitha@gmail.com');

INSERT INTO seats (flight_id, seat_number, status)
VALUES
(1, '1A', 'BOOKED'),
(1, '1B', 'BOOKED'),
(1, '1C', 'BOOKED'),
(1, '1D', 'BOOKED'),
(1, '1E', 'AVAILABLE'),
(1, '1F', 'AVAILABLE'),
(2, '1A', 'BOOKED'),
(2, '1B', 'BOOKED'),
(2, '1C', 'BOOKED'),
(2, '1D', 'BOOKED'),
(2, '1E', 'AVAILABLE'),
(2, '1F', 'AVAILABLE');

INSERT INTO bookings (passenger_id, seat_id, fare)
VALUES
(1, 1, 8000.00),
(2, 2, 8000.00),
(3, 3, 6000.00),
(4, 4, 4000.00),
(5, 7, 9000.00),
(6, 8, 7000.00),
(7, 9, 7000.00),
(8, 10, 5000.00);

SELECT 'flights' AS table_name, COUNT(*) AS total_records
FROM flights

UNION ALL

SELECT 'passengers', COUNT(*)
FROM passengers

UNION ALL

SELECT 'seats', COUNT(*)
FROM seats

UNION ALL

SELECT 'bookings', COUNT(*)
FROM bookings;

USE airline_booking;

DELIMITER $$

CREATE PROCEDURE book_seat(
    IN p_passenger_id INT,
    IN p_seat_id INT,
    IN p_fare DECIMAL(10,2)
)
BEGIN
    DECLARE v_status VARCHAR(20) DEFAULT NULL;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    SELECT status INTO v_status
    FROM seats
    WHERE seat_id = p_seat_id
    FOR UPDATE;

    IF v_status = 'AVAILABLE' THEN

        INSERT INTO bookings
        (passenger_id, seat_id, fare)
        VALUES
        (p_passenger_id, p_seat_id, p_fare);

        UPDATE seats
        SET status = 'BOOKED'
        WHERE seat_id = p_seat_id;

        COMMIT;

        SELECT 'Booking successful' AS message;

    ELSE

        ROLLBACK;

        SELECT 'Seat unavailable or not found' AS message;

    END IF;

END $$

DELIMITER ;

CALL book_seat(9, 5, 6500.00);

SELECT
    b.booking_id,
    p.passenger_name,
    f.flight_number,
    s.seat_number,
    s.status,
    b.fare
FROM bookings b
JOIN passengers p
    ON b.passenger_id = p.passenger_id
JOIN seats s
    ON b.seat_id = s.seat_id
JOIN flights f
    ON s.flight_id = f.flight_id
WHERE s.seat_id = 5;

CALL book_seat(10, 5, 6500.00);

SELECT COUNT(*) AS total_bookings
FROM bookings
WHERE seat_id = 5;

USE airline_booking;

SELECT CONNECTION_ID();

START TRANSACTION;

SELECT *
FROM seats
WHERE seat_id = 6
FOR UPDATE;

INSERT INTO bookings
(passenger_id, seat_id, fare)
VALUES
(9, 6, 5500.00);

UPDATE seats
SET status = 'BOOKED'
WHERE seat_id = 6;

COMMIT;

ROLLBACK;

USE airline_booking;

SELECT *
FROM seats
WHERE seat_id = 6;

SELECT *
FROM bookings
WHERE seat_id = 6;

USE airline_booking;

START TRANSACTION;

SELECT *
FROM seats
WHERE seat_id = 11
FOR UPDATE;

INSERT INTO bookings
(passenger_id, seat_id, fare)
VALUES
(9, 11, 7500.00);

UPDATE seats
SET status = 'BOOKED'
WHERE seat_id = 11;

COMMIT;

USE airline_booking;

SELECT
    b.booking_id,
    s.seat_id,
    s.seat_number,
    s.status,
    p.passenger_name,
    b.fare
FROM bookings b
JOIN seats s
    ON b.seat_id = s.seat_id
JOIN passengers p
    ON b.passenger_id = p.passenger_id
WHERE s.seat_id = 11;

SELECT COUNT(*) AS total_bookings
FROM bookings
WHERE seat_id = 11;

CALL book_seat(9, 11, 7500.00);

USE airline_booking;

SELECT
    f.flight_number,
    p.passenger_name,
    s.seat_number,
    b.fare,

    RANK() OVER (
        PARTITION BY f.flight_id
        ORDER BY b.fare DESC
    ) AS fare_rank,

    DENSE_RANK() OVER (
        PARTITION BY f.flight_id
        ORDER BY b.fare DESC
    ) AS dense_fare_rank

FROM bookings b
JOIN passengers p
    ON b.passenger_id = p.passenger_id
JOIN seats s
    ON b.seat_id = s.seat_id
JOIN flights f
    ON s.flight_id = f.flight_id

ORDER BY f.flight_number, b.fare DESC, b.booking_id;

USE airline_booking;

WITH ranked_passengers AS (
    SELECT
        b.booking_id,
        f.flight_id,
        f.flight_number,
        p.passenger_name,
        s.seat_number,
        b.fare,

        RANK() OVER (
            PARTITION BY f.flight_id
            ORDER BY b.fare DESC
        ) AS fare_rank,

        DENSE_RANK() OVER (
            PARTITION BY f.flight_id
            ORDER BY b.fare DESC
        ) AS dense_fare_rank

    FROM bookings b
    JOIN passengers p
        ON b.passenger_id = p.passenger_id
    JOIN seats s
        ON b.seat_id = s.seat_id
    JOIN flights f
        ON s.flight_id = f.flight_id
)

SELECT
    flight_number,
    passenger_name,
    seat_number,
    fare,
    fare_rank,
    dense_fare_rank,

    SUM(fare) OVER (
        PARTITION BY flight_id
        ORDER BY fare DESC, booking_id
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS running_revenue

FROM ranked_passengers

ORDER BY flight_number, fare DESC, booking_id;


SELECT
    f.flight_number,
    COUNT(b.booking_id) AS total_bookings,
    SUM(b.fare) AS total_revenue
FROM bookings b
JOIN seats s
    ON b.seat_id = s.seat_id
JOIN flights f
    ON s.flight_id = f.flight_id
GROUP BY f.flight_id, f.flight_number
ORDER BY f.flight_number;

USE airline_booking;

SELECT
    f.flight_number,
    p.passenger_name,
    s.seat_number,
    b.fare,

    (
        SELECT ROUND(AVG(b2.fare), 2)
        FROM bookings b2
        JOIN seats s2
            ON b2.seat_id = s2.seat_id
        WHERE s2.flight_id = s.flight_id
    ) AS average_fare

FROM bookings b
JOIN passengers p
    ON b.passenger_id = p.passenger_id
JOIN seats s
    ON b.seat_id = s.seat_id
JOIN flights f
    ON s.flight_id = f.flight_id

WHERE b.fare > (
    SELECT AVG(b2.fare)
    FROM bookings b2
    JOIN seats s2
        ON b2.seat_id = s2.seat_id
    WHERE s2.flight_id = s.flight_id
)

ORDER BY f.flight_number, b.fare DESC, b.booking_id;

SELECT
    f.flight_number,
    ROUND(AVG(b.fare), 2) AS average_fare
FROM bookings b
JOIN seats s
    ON b.seat_id = s.seat_id
JOIN flights f
    ON s.flight_id = f.flight_id
GROUP BY f.flight_id, f.flight_number
ORDER BY f.flight_number;

USE airline_booking;

SHOW TABLES;

SELECT 'flights' AS table_name, COUNT(*) AS total_records
FROM flights
UNION ALL
SELECT 'passengers', COUNT(*) FROM passengers
UNION ALL
SELECT 'seats', COUNT(*) FROM seats
UNION ALL
SELECT 'bookings', COUNT(*) FROM bookings;

SELECT
    b.booking_id,
    p.passenger_name,
    f.flight_number,
    s.seat_number,
    s.status,
    b.fare
FROM bookings b
JOIN passengers p ON b.passenger_id = p.passenger_id
JOIN seats s ON b.seat_id = s.seat_id
JOIN flights f ON s.flight_id = f.flight_id
WHERE s.seat_id = 5;

CALL book_seat(10, 5, 6500.00);

SELECT
    s.seat_id,
    s.seat_number,
    s.status,
    p.passenger_name,
    b.fare
FROM seats s
JOIN bookings b ON s.seat_id = b.seat_id
JOIN passengers p ON b.passenger_id = p.passenger_id
WHERE s.seat_id = 11;
