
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
