package com.hexaware;

public class day2set2task4 {

    static void findLongestRun(int[] claims) {

        if (claims.length == 0) {
            System.out.println("No claim data available.");
            return;
        }

        int left = 0;
        int maxLength = 0;
        int startDay = -1;
        int endDay = -1;

        for (int right = 0; right < claims.length; right++) {

            if (claims[right] > 100) {

                int currentLength = right - left + 1;

                if (currentLength > maxLength) {
                    maxLength = currentLength;
                    startDay = left + 1;
                    endDay = right + 1;
                }

            } else {

                left = right + 1;
            }
        }

        System.out.println("Longest Consecutive Run: " + maxLength + " days");

        if (maxLength > 0) {
            System.out.println("Starting Day: " + startDay);
            System.out.println("Ending Day: " + endDay);
        } else {
            System.out.println("No day exceeded 100 claims.");
        }
    }

    public static void main(String[] args) {

        int[] dailyClaims = {
            80, 120, 150, 130, 90, 110,
            125, 140, 160, 70, 105, 115
        };

        System.out.println("--- INSURANCE CLAIM SPIKE ANALYSIS ---");

        System.out.println("Daily Claims:");

        for (int claim : dailyClaims) {
            System.out.print(claim + " ");
        }

        System.out.println("\n\nThreshold: 100 Claims");

        findLongestRun(dailyClaims);

        System.out.println("\nEmpty Input Test:");

        int[] emptyClaims = {};

        findLongestRun(emptyClaims);
    }
}

Output:
--- INSURANCE CLAIM SPIKE ANALYSIS ---
Daily Claims:
80 120 150 130 90 110 125 140 160 70 105 115 

Threshold: 100 Claims
Longest Consecutive Run: 4 days
Starting Day: 6
Ending Day: 9

Empty Input Test:
No claim data available.

  **EXPLANATION:**

The program analyzes daily insurance claims and identifies the longest consecutive period in which claims exceeded 100. It finds a maximum run of **4 consecutive days**, starting from Day 6 and ending on Day 9. The program also handles empty input and displays "No claim data available."
The program uses the **Sliding Window Technique with Two Pointers**. The right pointer moves through the daily claim values, while the left pointer tracks the beginning of the current consecutive run. When claims are 100 or below, the window resets. The time complexity is **O(n)** because each element is checked once, and the space complexity is **O(1)** because no additional data structure is required.
