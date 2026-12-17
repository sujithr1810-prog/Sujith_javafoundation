package com.hexaware;

import java.util.Scanner;

public class Day1Set2Task1{

    static int binaryComparisons = 0;
    static int linearComparisons = 0;

    public static int binarySearch(int[] transactions, int target) {

        int low = 0;
        int high = transactions.length - 1;

        binaryComparisons = 0;

        while (low <= high) {

            int mid = low + (high - low) / 2;

            binaryComparisons++;

            if (transactions[mid] == target) {
                return mid;
            }

            if (transactions[mid] < target) {
                low = mid + 1;
            } else {
                high = mid - 1;
            }
        }

        return -1;
    }

    public static int linearSearch(int[] transactions, int target) {

        linearComparisons = 0;

        for (int i = 0; i < transactions.length; i++) {

            linearComparisons++;

            if (transactions[i] == target) {
                return i;
            }
        }

        return -1;
    }

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        int[] transactions = new int[100000];

        for (int i = 0; i < transactions.length; i++) {
            transactions[i] = 100001 + i;
        }

        System.out.println("===== TRANSACTION SEARCH =====");

        System.out.println("Total Transactions: " + transactions.length);

        System.out.println("Transaction IDs: "
                + transactions[0] + " to "
                + transactions[transactions.length - 1]);

        System.out.print("\nEnter Transaction ID to search: ");

        int target = sc.nextInt();

        int binaryResult = binarySearch(transactions, target);

        System.out.println("\n===== BINARY SEARCH =====");

        if (binaryResult != -1) {
            System.out.println("Transaction Found at Index: " + binaryResult);
        } else {
            System.out.println("Transaction Not Found");
        }

        System.out.println("Comparisons: " + binaryComparisons);

        int linearResult = linearSearch(transactions, target);

        System.out.println("\n===== LINEAR SEARCH =====");

        if (linearResult != -1) {
            System.out.println("Transaction Found at Index: " + linearResult);
        } else {
            System.out.println("Transaction Not Found");
        }

        System.out.println("Comparisons: " + linearComparisons);

        System.out.println("\n===== COMPARISON ANALYSIS =====");

        System.out.println("Binary Search:");
        System.out.println("Best Case: 1 comparison");
        System.out.println("Average Case: Approximately 15.69 comparisons");
        System.out.println("Worst Case: 17 comparisons");

        System.out.println("\nLinear Search:");
        System.out.println("Best Case: 1 comparison");
        System.out.println("Average Case: 50000.5 comparisons");
        System.out.println("Worst Case: 100000 comparisons");

        System.out.println("\n===== COMPLEXITY ANALYSIS =====");

        System.out.println("Binary Search: O(log n)");
        System.out.println("Linear Search: O(n)");
        System.out.println("Space Complexity: O(1)");

        sc.close();
    }
}
Output:
===== TRANSACTION SEARCH =====
Total Transactions: 100000
Transaction IDs: 100001 to 200000

Enter Transaction ID to search: 
