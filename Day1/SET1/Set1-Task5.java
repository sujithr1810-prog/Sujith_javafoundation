package com.hexaware;

import java.io.*;
import java.util.*;

public class Day1Task5 {

    // Load order count from CSV
    static int loadOrders(String fileName) {
        int count = 0;

        try (BufferedReader br = new BufferedReader(
                new FileReader(fileName))) {

            String line;
            br.readLine(); // Skip header

            while ((line = br.readLine()) != null) {
                if (!line.trim().isEmpty()) {
                    count++;
                }
            }

        } catch (IOException e) {
            System.out.println("Error reading CSV: " + e.getMessage());
        }

        return count;
    }

    // GREEDY APPROACH
    static List<Integer> greedyChange(int amount, int[] coins) {

        List<Integer> result = new ArrayList<>();

        for (int coin : coins) {

            while (amount >= coin) {
                result.add(coin);
                amount -= coin;
            }
        }

        if (amount != 0) {
            System.out.println("Greedy cannot make exact change");
            return new ArrayList<>();
        }

        return result;
    }

    // DYNAMIC PROGRAMMING APPROACH
    static List<Integer> dpChange(int amount, int[] coins) {

        int[] dp = new int[amount + 1];

        int[] selectedCoin = new int[amount + 1];

        Arrays.fill(dp, Integer.MAX_VALUE);

        dp[0] = 0;

        for (int i = 1; i <= amount; i++) {

            for (int coin : coins) {

                if (coin <= i &&
                        dp[i - coin] != Integer.MAX_VALUE) {

                    if (dp[i - coin] + 1 < dp[i]) {

                        dp[i] = dp[i - coin] + 1;

                        selectedCoin[i] = coin;
                    }
                }
            }
        }

        if (dp[amount] == Integer.MAX_VALUE) {
            return new ArrayList<>();
        }

        List<Integer> result = new ArrayList<>();

        int current = amount;

        while (current > 0) {

            int coin = selectedCoin[current];

            result.add(coin);

            current -= coin;
        }

        return result;
    }

    // TASK 5
    static void task5() {

        System.out.println("\n===== TASK 5: GREEDY AND DP =====");

        // Greedy failure example
        int[] denominations = {4, 3, 1};

        int amount = 6;

        List<Integer> greedy =
                greedyChange(amount, denominations);

        System.out.println("Amount: " + amount);

        System.out.println("Greedy Result: " + greedy);

        List<Integer> optimal =
                dpChange(amount, denominations);

        System.out.println("DP Optimal Result: " + optimal);

        System.out.println("Greedy Coins Count: " +
                greedy.size());

        System.out.println("DP Coins Count: " +
                optimal.size());

        System.out.println("Greedy Complexity: O(amount * coins)");

        System.out.println("DP Complexity: O(amount * coins)");

        System.out.println("DP Space Complexity: O(amount)");
    }

    // MAIN METHOD
    public static void main(String[] args) {

        System.out.println("================================");
        System.out.println("     RETAIL ORDER DESK SYSTEM");
        System.out.println("================================");

        int ordersLoaded = loadOrders("orders.csv");

        System.out.println("Orders loaded: " + ordersLoaded);

        if (ordersLoaded == 0) {
            System.out.println("Please provide valid order data.");
            return;
        }

        task5();

        System.out.println("\n================================");
        System.out.println("       TASK 5 COMPLETED");
        System.out.println("================================");
    }
}
Output:
================================
     RETAIL ORDER DESK SYSTEM
================================
Orders loaded: 8

===== TASK 5: GREEDY AND DP =====
Amount: 6
Greedy Result: [4, 1, 1]
DP Optimal Result: [3, 3]
Greedy Coins Count: 3
DP Coins Count: 2
Greedy Complexity: O(amount * coins)
DP Complexity: O(amount * coins)
DP Space Complexity: O(amount)

**EXPLANATION:**

Based on the comparison results, Dynamic Programming performed better than the Greedy approach for the given example. The program successfully loaded 8 orders from the CSV file. For the amount 6 and coin denominations 4, 3, and 1, the Greedy approach selected [4, 1, 1], requiring 3 coins, whereas Dynamic Programming selected [3, 3], requiring only 2 coins. Therefore, Dynamic Programming provided the optimal solution with the minimum number of coins.
The Greedy approach selects the largest possible coin at each step without considering future choices, whereas Dynamic Programming checks different combinations to find the minimum number of coins. Both approaches have a time complexity of O(amount × coins), while Dynamic Programming requires O(amount) space to store intermediate results. This makes Dynamic Programming more reliable when the Greedy approach does not produce an optimal solution.
