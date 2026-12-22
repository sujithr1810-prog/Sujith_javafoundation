package com.hexaware;

public class day2set3task4 {

    public static void main(String[] args) {

        int[] parcels = {120, 150, 180, 200, 250, 300,
                         280, 260, 220, 190, 160, 140};

        int windowSize = 4;

        if (parcels.length < windowSize) {
            System.out.println("Not enough data for 4-hour window.");
            return;
        }

        int windowSum = 0;

        for (int i = 0; i < windowSize; i++) {
            windowSum += parcels[i];
        }

        int maxSum = windowSum;
        int maxIndex = 0;

        for (int i = windowSize; i < parcels.length; i++) {

            windowSum = windowSum + parcels[i]
                        - parcels[i - windowSize];

            if (windowSum > maxSum) {
                maxSum = windowSum;
                maxIndex = i - windowSize + 1;
            }
        }

        double average = (double) maxSum / windowSize;

        System.out.println("--- PARCEL COUNTS ---");

        for (int i = 0; i < parcels.length; i++) {
            System.out.println("Hour " + (i + 1) + ": " + parcels[i]);
        }

        System.out.println("\n--- HIGHEST 4-HOUR WINDOW ---");
        System.out.println("Starting Hour: " + (maxIndex + 1));
        System.out.println("Ending Hour: " + (maxIndex + 4));
        System.out.println("Total Parcels: " + maxSum);
        System.out.println("Highest Average: " + average);
    }
}

Output:
--- PARCEL COUNTS ---
Hour 1: 120
Hour 2: 150
Hour 3: 180
Hour 4: 200
Hour 5: 250
Hour 6: 300
Hour 7: 280
Hour 8: 260
Hour 9: 220
Hour 10: 190
Hour 11: 160
Hour 12: 140

--- HIGHEST 4-HOUR WINDOW ---
Starting Hour: 5
Ending Hour: 8
Total Parcels: 1090
Highest Average: 272.5

  **EXPLANATION:**

The program finds the 4-hour delivery window with the highest average parcel count using the Sliding Window technique. The highest parcel count was found between Hour 5 and Hour 8, with a total of 1090 parcels and an average of 272.5 parcels per hour.
The Sliding Window algorithm calculates the first 4-hour total and then moves the window one hour at a time by adding the next hour's parcel count and removing the previous hour's count. This avoids recalculating the entire sum each time. The time complexity is **O(n)** and the space complexity is **O(1)**.
