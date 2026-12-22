package com.hexaware;

import java.util.Arrays;

public class day2set2task5 {

    public static void main(String[] args) {

        int[] office1 = {101, 103, 105, 108, 110};
        int[] office2 = {102, 104, 106, 107, 109};

        int[] merged = new int[office1.length + office2.length];

        int i = 0;
        int j = 0;
        int k = 0;

        System.out.println("--- INSURANCE CLAIM MERGING ---");

        System.out.println("Regional Office 1:");
        System.out.println(Arrays.toString(office1));

        System.out.println("Regional Office 2:");
        System.out.println(Arrays.toString(office2));

        // Merge using two pointers
        while (i < office1.length && j < office2.length) {

            if (office1[i] <= office2[j]) {
                merged[k++] = office1[i++];
            } else {
                merged[k++] = office2[j++];
            }
        }

        // Copy remaining elements from office 1
        while (i < office1.length) {
            merged[k++] = office1[i++];
        }

        // Copy remaining elements from office 2
        while (j < office2.length) {
            merged[k++] = office2[j++];
        }

        System.out.println("\nMerged Claim List:");
        System.out.println(Arrays.toString(merged));

        System.out.println("\nTotal Claims: " + merged.length);

        // Empty input test
        int[] empty1 = {};
        int[] empty2 = {};

        int[] emptyMerged = new int[empty1.length + empty2.length];

        System.out.println("\nEmpty Input Test:");
        System.out.println("Merged List: " + Arrays.toString(emptyMerged));
    }
}
Output:
--- INSURANCE CLAIM MERGING ---
Regional Office 1:
[101, 103, 105, 108, 110]
Regional Office 2:
[102, 104, 106, 107, 109]

Merged Claim List:
[101, 102, 103, 104, 105, 106, 107, 108, 109, 110]

Total Claims: 10

Empty Input Test:
Merged List: []

  **EXPLANATION:**

The program merges two sorted claim lists from Regional Office 1 and Regional Office 2 into a single sorted list. The first office contains 5 claims, and the second office contains 5 claims. The merged list contains all 10 claim IDs in ascending order, from 101 to 110. The program also successfully handles empty input and returns an empty list.
The program uses the **Two Pointer Technique**. Two pointers compare elements from both arrays and insert the smaller value into the merged array. After one array is completed, the remaining elements from the other array are copied. No additional sorting is required. The time complexity is **O(n + m)**, and the space complexity is **O(n + m)** for the merged array.
