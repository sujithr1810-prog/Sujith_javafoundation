package com.hexaware;

public class Day1Set2Task5{

    public static void mergeSort(int[] arr, int left, int right) {

        if (left < right) {

            int mid = (left + right) / 2;

            mergeSort(arr, left, mid);
            mergeSort(arr, mid + 1, right);

            merge(arr, left, mid, right);
        }
    }

    public static void merge(int[] arr, int left, int mid, int right) {

        int n1 = mid - left + 1;
        int n2 = right - mid;

        int[] L = new int[n1];
        int[] R = new int[n2];

        for (int i = 0; i < n1; i++) {
            L[i] = arr[left + i];
        }

        for (int j = 0; j < n2; j++) {
            R[j] = arr[mid + 1 + j];
        }

        int i = 0, j = 0, k = left;

        while (i < n1 && j < n2) {

            if (L[i] <= R[j]) {
                arr[k++] = L[i++];
            } else {
                arr[k++] = R[j++];
            }
        }

        while (i < n1) {
            arr[k++] = L[i++];
        }

        while (j < n2) {
            arr[k++] = R[j++];
        }
    }

    public static int binarySearch(int[] arr, int target) {

        int low = 0;
        int high = arr.length - 1;

        while (low <= high) {

            int mid = low + (high - low) / 2;

            if (arr[mid] == target) {
                return mid;
            }

            if (arr[mid] < target) {
                low = mid + 1;
            } else {
                high = mid - 1;
            }
        }

        return -1;
    }

    public static void main(String[] args) {

        int[] transactions = {
            108, 103, 110, 101, 106, 105, 102, 109, 104, 107
        };

        int target = 106;

        System.out.println("===== ORIGINAL TRANSACTIONS =====");

        for (int id : transactions) {
            System.out.print(id + " ");
        }

        mergeSort(transactions, 0, transactions.length - 1);

        System.out.println("\n\n===== SORTED TRANSACTIONS =====");

        for (int id : transactions) {
            System.out.print(id + " ");
        }

        System.out.println("\n\n===== BINARY SEARCH =====");

        int result = binarySearch(transactions, target);

        if (result != -1) {
            System.out.println("Transaction ID " + target + " found at index " + result);
        } else {
            System.out.println("Transaction ID " + target + " not found");
        }

        System.out.println("\n===== COMPLEXITY ANALYSIS =====");

        System.out.println("Merge Sort: O(n log n)");
        System.out.println("Binary Search: O(log n)");
        System.out.println("Overall Time Complexity: O(n log n)");
        System.out.println("Space Complexity: O(n)");
    }
}
Output:
===== ORIGINAL TRANSACTIONS =====
108 103 110 101 106 105 102 109 104 107 

===== SORTED TRANSACTIONS =====
101 102 103 104 105 106 107 108 109 110 

===== BINARY SEARCH =====
Transaction ID 106 found at index 5

**EXPLANATION:**

Based on the execution results, the program successfully sorted 10 transaction IDs in ascending order using Merge Sort. The original unsorted transactions were arranged from 101 to 110. After sorting, Binary Search was performed to find Transaction ID 106, which was successfully found at index 5. The program also displayed the time and space complexities of both algorithms.
Merge Sort divides the array into smaller parts, sorts them individually, and merges them into a sorted array. Binary Search efficiently finds the target transaction by eliminating half of the remaining elements in each iteration. Merge Sort has a time complexity of O(n log n), while Binary Search has O(log n). The overall time complexity is O(n log n), and the space complexity is O(n) due to the temporary arrays used during merging.

===== COMPLEXITY ANALYSIS =====
Merge Sort: O(n log n)
Binary Search: O(log n)
Overall Time Complexity: O(n log n)
Space Complexity: O(n)
