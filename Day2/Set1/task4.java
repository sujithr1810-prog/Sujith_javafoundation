package com.hexaware;

import java.util.Arrays;

public class day2set1task4 {

    public static void main(String[] args) {

        int[] requests = new int[1440];

        // Initialize requests for 24 hours
        Arrays.fill(requests, 10);

        // Simulate peak traffic between 10 AM and 1 PM
        for (int i = 600; i < 780; i++) {
            requests[i] = 100;
        }

        int windowSize = 180;
        int currentSum = 0;

        // Calculate requests in the first 3-hour window
        for (int i = 0; i < windowSize; i++) {
            currentSum += requests[i];
        }

        int maxSum = currentSum;
        int busiestStart = 0;

        // Sliding window technique
        for (int i = windowSize; i < requests.length; i++) {

            currentSum += requests[i];
            currentSum -= requests[i - windowSize];

            if (currentSum > maxSum) {
                maxSum = currentSum;
                busiestStart = i - windowSize + 1;
            }
        }

        int startHour = busiestStart / 60;
        int startMinute = busiestStart % 60;

        int endTime = busiestStart + windowSize;
        int endHour = endTime / 60;
        int endMinute = endTime % 60;

        System.out.println("Total Duration: 24 Hours");
        System.out.println("Window Size: 3 Hours");

        System.out.printf("Busiest Window: %02d:%02d to %02d:%02d%n",
                startHour, startMinute, endHour, endMinute);

        System.out.println("Maximum Requests: " + maxSum);
    }
}

Output:
Total Duration: 24 Hours
Window Size: 3 Hours
Busiest Window: 10:00 to 13:00
Maximum Requests: 18000

  **EXPLANATION:**

The program analyzes request data for 24 hours using a 3-hour sliding window. It identifies the busiest window as **10:00 to 13:00**, with a maximum of **18,000 requests**. This happens because the request rate is higher during this period than the rest of the day.
The program uses the **Sliding Window Technique**. It calculates the first 3-hour total and then moves the window minute by minute by adding the new value and removing the old value. This avoids recalculating the entire window each time. The time complexity is **O(n)** and the space complexity is **O(n)** for storing the request data.
