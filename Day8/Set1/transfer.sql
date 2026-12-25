USE bank_funds_transfer;

DELIMITER $$

CREATE PROCEDURE transfer_funds(
    IN p_sender INT,
    IN p_receiver INT,
    IN p_amount DECIMAL(15,2)
)
BEGIN
    DECLARE v_sender_balance DECIMAL(15,2);
    DECLARE v_receiver_balance DECIMAL(15,2);
    DECLARE v_sender_status VARCHAR(20);
    DECLARE v_receiver_status VARCHAR(20);

    -- Rollback automatically if an error occurs
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    -- Validate transfer amount
    IF p_amount IS NULL OR p_amount <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid transfer amount';
    END IF;

    -- Prevent transfer to the same account
    IF p_sender = p_receiver THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Sender and receiver cannot be the same';
    END IF;

    -- Retrieve and lock sender account
    SELECT balance, account_status
    INTO v_sender_balance, v_sender_status
    FROM accounts
    WHERE account_id = p_sender
    FOR UPDATE;

    -- Retrieve and lock receiver account
    SELECT balance, account_status
    INTO v_receiver_balance, v_receiver_status
    FROM accounts
    WHERE account_id = p_receiver
    FOR UPDATE;

    -- Validate account existence
    IF v_sender_status IS NULL
       OR v_receiver_status IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Account does not exist';
    END IF;

    -- Validate sender status
    IF v_sender_status <> 'ACTIVE' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Sender account is not active';
    END IF;

    -- Validate receiver status
    IF v_receiver_status <> 'ACTIVE' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Receiver account is not active';
    END IF;

    -- Validate available balance
    IF v_sender_balance < p_amount THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient balance';
    END IF;

    -- Debit sender
    UPDATE accounts
    SET balance = balance - p_amount
    WHERE account_id = p_sender;

    -- Credit receiver
    UPDATE accounts
    SET balance = balance + p_amount
    WHERE account_id = p_receiver;

    -- Record debit transaction
    INSERT INTO transactions
    (account_id, transaction_type, amount,
     balance_before, balance_after, description)
    VALUES
    (p_sender, 'DEBIT', p_amount,
     v_sender_balance,
     v_sender_balance - p_amount,
     'Funds transferred');

    -- Record credit transaction
    INSERT INTO transactions
    (account_id, transaction_type, amount,
     balance_before, balance_after, description)
    VALUES
    (p_receiver, 'CREDIT', p_amount,
     v_receiver_balance,
     v_receiver_balance + p_amount,
     'Funds received');

    COMMIT;

    SELECT 'Transfer successful' AS message;

END $$

DELIMITER ;

SELECT * FROM accounts;

CALL transfer_funds(1, 2, 5000);

SELECT * FROM accounts;

SELECT * FROM transactions;

CALL transfer_funds(3, 2, 1000);

CALL transfer_funds(4, 2, 1000);

CALL transfer_funds(5, 2, 1000);

CALL transfer_funds(1, 4, 1000);

CALL transfer_funds(99, 2, 1000);

CALL transfer_funds(1, 2, -500);

CALL transfer_funds(1, 1, 1000);

SELECT * FROM accounts;

SELECT * FROM transactions;

SELECT SUM(balance) AS total_bank_balance
FROM accounts;

-- TASK 2: Deliberate failure and rollback

SELECT account_id, account_holder, balance
FROM accounts
WHERE account_id IN (1, 2);



CALL simulate_transfer_failure();

SELECT account_id, account_holder, balance

FROM accounts
WHERE account_id IN (1, 2);

SELECT * FROM transactions;

SELECT COUNT(*) AS total_transactions
FROM transactions;

SELECT SUM(balance) AS total_bank_balance
FROM accounts;

-- TASK 3: SAVEPOINT and partial rollback

SELECT account_id, account_holder, balance
FROM accounts
WHERE account_id IN (1, 2);

DELIMITER $$

CREATE PROCEDURE transfer_with_savepoint()
BEGIN
    DECLARE v_sender_balance DECIMAL(15,2);
    DECLARE v_receiver_balance DECIMAL(15,2);
    DECLARE v_sender_status VARCHAR(20);
    DECLARE v_receiver_status VARCHAR(20);
    DECLARE v_amount DECIMAL(15,2) DEFAULT 3000;
    DECLARE v_fee DECIMAL(15,2) DEFAULT 100;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    -- Retrieve and lock sender account
    SELECT balance, account_status
    INTO v_sender_balance, v_sender_status
    FROM accounts
    WHERE account_id = 1
    FOR UPDATE;

    -- Retrieve and lock receiver account
    SELECT balance, account_status
    INTO v_receiver_balance, v_receiver_status
    FROM accounts
    WHERE account_id = 2
    FOR UPDATE;

    -- Validate accounts
    IF v_sender_status IS NULL
       OR v_receiver_status IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Account does not exist';
    END IF;

    IF v_sender_status <> 'ACTIVE'
       OR v_receiver_status <> 'ACTIVE' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Account is not active';
    END IF;

    -- Validate balance
    IF v_sender_balance < v_amount + v_fee THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient balance';
    END IF;

    -- Debit sender
    UPDATE accounts
    SET balance = balance - v_amount
    WHERE account_id = 1;

    -- Credit receiver
    UPDATE accounts
    SET balance = balance + v_amount
    WHERE account_id = 2;

    -- Record debit
    INSERT INTO transactions
    (account_id, transaction_type, amount,
     balance_before, balance_after, description)
    VALUES
    (1, 'DEBIT', v_amount,
     v_sender_balance,
     v_sender_balance - v_amount,
     'SAVEPOINT transfer debit');

    -- Record credit
    INSERT INTO transactions
    (account_id, transaction_type, amount,
     balance_before, balance_after, description)
    VALUES
    (2, 'CREDIT', v_amount,
     v_receiver_balance,
     v_receiver_balance + v_amount,
     'SAVEPOINT transfer credit');

    -- Create savepoint after successful transfer
    SAVEPOINT before_fee;

    -- Deduct transaction fee
    UPDATE accounts
    SET balance = balance - v_fee
    WHERE account_id = 1;

    -- Record transaction fee
    INSERT INTO transactions
    (account_id, transaction_type, amount,
     balance_before, balance_after, description)
    VALUES
    (1, 'FEE', v_fee,
     v_sender_balance - v_amount,
     v_sender_balance - v_amount - v_fee,
     'Transaction processing fee');

    -- Display balance after fee deduction
    SELECT 'After fee deduction' AS stage,
           account_id, account_holder, balance
    FROM accounts
    WHERE account_id IN (1, 2);

    -- Undo only the fee
    ROLLBACK TO SAVEPOINT before_fee;

    -- Remove savepoint
    RELEASE SAVEPOINT before_fee;

    -- Retain the original transfer
    COMMIT;

    SELECT 'Transfer successful. Fee reversed.'
    AS message;

END $$

DELIMITER ;

CALL transfer_with_savepoint();

SELECT account_id, account_holder, balance

FROM accounts;

SELECT * FROM transactions;

SELECT COUNT(*) AS total_transactions
FROM transactions;

SELECT COUNT(*) AS fee_transactions
FROM transactions
WHERE transaction_type = 'FEE';

SELECT SUM(balance) AS total_bank_balance
FROM accounts;
