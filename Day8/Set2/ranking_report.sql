USE airline_booking;

SELECT CONNECTION_ID();

SET SESSION innodb_lock_wait_timeout = 300;

CALL book_seat(10, 6, 5500.00);

USE airline_booking;

SET SESSION innodb_lock_wait_timeout = 300;

CALL book_seat(10, 11, 7500.00);
