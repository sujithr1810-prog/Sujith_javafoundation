package com.hexaware;

import java.io.*;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.time.temporal.ChronoUnit;
import java.util.*;

public class Day1Task3 {

    static class Order {
        String orderId;
        String customerId;
        BigDecimal amount;
        LocalDateTime createdAt;

        Order(String orderId, String customerId,
              BigDecimal amount, LocalDateTime createdAt) {

            this.orderId = orderId;
            this.customerId = customerId;
            this.amount = amount;
            this.createdAt = createdAt;
        }
    }

    static List<Order> orders = new ArrayList<>();

    // Load orders from CSV
    static void loadOrders(String filename) {

        try (BufferedReader br =
                new BufferedReader(new FileReader(filename))) {

            String line;

            while ((line = br.readLine()) != null) {

                if (line.trim().isEmpty()) {
                    continue;
                }

                String[] data = line.split(",");

                if (data.length != 4 ||
                    data[0].trim().equalsIgnoreCase("orderId")) {
                    continue;
                }

                String orderId = data[0].trim();
                String customerId = data[1].trim();

                BigDecimal amount =
                        new BigDecimal(data[2].trim());

                LocalDateTime createdAt =
                        LocalDateTime.parse(data[3].trim());

                orders.add(new Order(
                        orderId, customerId, amount, createdAt
                ));
            }

            System.out.println("Orders loaded: " + orders.size());

        } catch (Exception e) {
            System.out.println("Error loading CSV: " + e.getMessage());
        }
    }

    // Task 3: Duplicate Order Detection
    static void task3() {

        System.out.println("\n===== TASK 3: DUPLICATES =====");

        Set<String> seen = new HashSet<>();

        Set<String> duplicates = new LinkedHashSet<>();

        for (Order order : orders) {

            // Same customer, amount and minute
            String key = order.customerId + "|" +
                    order.amount.stripTrailingZeros().toPlainString()
                    + "|" +
                    order.createdAt.truncatedTo(ChronoUnit.MINUTES);

            if (!seen.add(key)) {
                duplicates.add(key);
            }
        }

        System.out.println("Duplicate Orders:");

        if (duplicates.isEmpty()) {

            System.out.println("No duplicates found");

        } else {

            for (String duplicate : duplicates) {
                System.out.println(duplicate);
            }
        }

        System.out.println("Time Complexity: O(n) expected");
        System.out.println("Space Complexity: O(n)");
    }

    public static void main(String[] args) {

        System.out.println("================================");
        System.out.println("     RETAIL ORDER DESK SYSTEM");
        System.out.println("================================");

        loadOrders("orders.csv");

        if (orders.isEmpty()) {
            System.out.println("Please provide valid order data.");
            return;
        }

        task3();

        System.out.println("\n================================");
        System.out.println("       TASK 3 COMPLETED");
        System.out.println("================================");
    }
}
Output:
================================
     RETAIL ORDER DESK SYSTEM
================================
Orders loaded: 8

===== TASK 3: DUPLICATES =====
Duplicate Orders:
C101|250|2026-12-17T09:10
C102|500|2026-12-17T09:11
Time Complexity: O(n) expected
Space Complexity: O(n)

**EXPLANATION:**

Based on the execution results, the duplicate order detection program successfully loaded 8 orders from the CSV file and identified 2 duplicate entries. The duplicates were C101 with an amount of 250 at 09:10 and C102 with an amount of 500 at 09:11. The program identifies duplicates based on the combination of Customer ID, Order Amount, and Order Creation Time (up to the minute).
A HashSet is used to store previously encountered order details and check for duplicates efficiently. A LinkedHashSet is used to store duplicate entries without repetition while maintaining insertion order. This approach provides an expected time complexity of O(n) and a space complexity of O(n), making it efficient for detecting duplicates in large datasets.
