
package com.hexaware;

import java.util.Arrays;

public class Day1Set3Task1{

    public static int linearSearch(int[] patients, int target) {

        for (int i = 0; i < patients.length; i++) {

            if (patients[i] == target) {
                return i;
            }
        }

        return -1;
    }

    public static int binarySearch(int[] patients, int target) {

        int low = 0;
        int high = patients.length - 1;

        while (low <= high) {

            int mid = low + (high - low) / 2;

            if (patients[mid] == target) {
                return mid;
            }

            if (patients[mid] < target) {
                low = mid + 1;
            } else {
                high = mid - 1;
            }
        }

        return -1;
    }

    public static void main(String[] args) {

        int[] patients = new int[20000];

        for (int i = 0; i < patients.length; i++) {
            patients[i] = 100001 + i;
        }

        int[] targets = new int[1000];

        for (int i = 0; i < targets.length; i++) {
            targets[i] = patients[(i * 19) % patients.length];
        }

        long start = System.nanoTime();

        for (int target : targets) {
            linearSearch(patients, target);
        }

        long linearTime = System.nanoTime() - start;

        start = System.nanoTime();

        for (int target : targets) {
            binarySearch(patients, target);
        }

        long binaryTime = System.nanoTime() - start;

        System.out.println("===== HOSPITAL PATIENT SEARCH =====");

        System.out.println("Total Patient Records: " + patients.length);

        System.out.println("Total Lookups: " + targets.length);

        System.out.println("\n===== SEARCH RESULTS =====");

        System.out.println("Sample Patient ID: " + targets[0]);

        System.out.println("Linear Search Index: "
                + linearSearch(patients, targets[0]));

        System.out.println("Binary Search Index: "
                + binarySearch(patients, targets[0]));

        System.out.println("\n===== EXECUTION TIME =====");

        System.out.println("Linear Search: " + linearTime + " ns");

        System.out.println("Binary Search: " + binaryTime + " ns");

        System.out.println("\n===== COMPLEXITY ANALYSIS =====");

        System.out.println("Linear Search: O(n)");

        System.out.println("Binary Search: O(log n)");

        System.out.println("Space Complexity: O(1)");

        System.out.println("\nBinary Search is more efficient for sorted patient records.");
    }
}
Output:
===== HOSPITAL PATIENT SEARCH =====
Total Patient Records: 20000
Total Lookups: 1000

===== SEARCH RESULTS =====
Sample Patient ID: 100001
Linear Search Index: 0
Binary Search Index: 0

===== EXECUTION TIME =====
Linear Search: 10351900 ns
Binary Search: 335500 ns

===== COMPLEXITY ANALYSIS =====
Linear Search: O(n)
Binary Search: O(log n)
Space Complexity: O(1)

Binary Search is more efficient for sorted patient records.

**EXPLANATION:**

Based on the comparison results, binary search performed better than linear search. Linear search took 10,351,900 ns, while binary search took only 335,500 ns to search 1,000 patient records in a dataset containing 20,000 patients. Both search methods returned the same index (0) for the sample Patient ID (100001), confirming that the patient record was found successfully.
Binary search is faster for large, sorted datasets because it eliminates half of the remaining elements in each iteration, whereas linear search checks patient records one by one. Linear search has a time complexity of O(n), while binary search has O(log n). Both algorithms use O(1) auxiliary space, making binary search more efficient for handling multiple patient searches in large hospital databases.

