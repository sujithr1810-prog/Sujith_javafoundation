USE bank_funds_transfer;

-- TASK 4: Monthly statement using CTE and window functions

WITH monthly_transactions AS (
    SELECT
        t.transaction_id,
        t.account_id,
        a.account_holder,
        t.transaction_type,
        t.amount,
        t.balance_before,
        t.balance_after,
        t.description,
        t.transaction_date
    FROM transactions t
    JOIN accounts a
        ON t.account_id = a.account_id
    WHERE t.transaction_date >=
        DATE_FORMAT(CURRENT_DATE(), '%Y-%m-01')
    AND t.transaction_date <
        DATE_FORMAT(
            CURRENT_DATE() + INTERVAL 1 MONTH,
            '%Y-%m-01'
        )
),

statement_details AS (
    SELECT
        ROW_NUMBER() OVER (
            PARTITION BY account_id
            ORDER BY transaction_date, transaction_id
        ) AS transaction_no,

        transaction_id,
        account_id,
        account_holder,
        transaction_type,
        amount,

        COALESCE(
            LAG(balance_after) OVER (
                PARTITION BY account_id
                ORDER BY transaction_date, transaction_id
            ),
            balance_before
        ) AS previous_balance,

        balance_after AS current_balance,
        description,
        transaction_date

    FROM monthly_transactions
)

SELECT *
FROM statement_details
ORDER BY account_id, transaction_no;



