
package com.hexaware;

import java.util.HashSet;

public class Day1Set2Task3{

    public static void main(String[] args) {

        int[] transactions = {
            101, 102, 103, 104, 102, 105, 106, 103, 107, 101
        };

        HashSet<Integer> uniqueTransactions = new HashSet<>();
        HashSet<Integer> duplicateTransactions = new HashSet<>();

        for (int id : transactions) {

            if (!uniqueTransactions.add(id)) {
                duplicateTransactions.add(id);
            }
        }

        System.out.println("Total Transactions: " + transactions.length);

        System.out.println("Unique Transactions: " + uniqueTransactions);

        System.out.println("Duplicate Transactions: " + duplicateTransactions);

        System.out.println("Total Duplicate IDs: " + duplicateTransactions.size());
    }
}
Output:
Total Transactions: 10
Unique Transactions: [101, 102, 103, 104, 105, 106, 107]
Duplicate Transactions: [101, 102, 103]
Total Duplicate IDs: 3

**EXPLANATION:**

Based on the execution results, the duplicate transaction detection program successfully processed 10 transaction records and identified 7 unique transaction IDs and 3 duplicate transaction IDs. The duplicate transactions were 101, 102, and 103, which appeared more than once in the given array. The program successfully separated unique and duplicate transaction IDs using HashSet.
HashSet is used to store unique transaction IDs because it does not allow duplicate elements. Whenever an already existing transaction ID is added, the add() method returns false, indicating a duplicate. This approach provides an expected time complexity of O(n) and a space complexity of O(n), making it efficient for detecting duplicate transactions in large datasets.
