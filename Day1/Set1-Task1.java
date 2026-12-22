package com.hexaware;

import java.io.*;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.*;

public class Day1Task1{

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

        public String toString() {
            return orderId + " | " + customerId + " | "
                    + amount + " | " + createdAt;
        }
    }

    static List<Order> orders = new ArrayList<>();

    // LOAD CSV FILE

static void loadOrders(String filename) {

    try (BufferedReader br =
                 new BufferedReader(new FileReader(filename))) {

        String line;

        while ((line = br.readLine()) != null) {

            if (line.trim().isEmpty()) {
                continue;
            }

            String[] data = line.split(",");

            if (data.length != 4) {
                continue;
            }

            // Skip CSV header
            if (data[0].trim().equalsIgnoreCase("orderId")) {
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


    // LINEAR SEARCH

    static Order linearSearch(List<Order> list, String id) {

        for (Order order : list) {

            if (order.orderId.equals(id)) {
                return order;
            }
        }

        return null;
    }

    // BINARY SEARCH

    static Order binarySearch(List<Order> list, String id) {

        int low = 0;
        int high = list.size() - 1;

        while (low <= high) {

            int mid = low + (high - low) / 2;

            int comparison =
                    list.get(mid).orderId.compareTo(id);

            if (comparison == 0) {
                return list.get(mid);
            }

            else if (comparison < 0) {
                low = mid + 1;
            }

            else {
                high = mid - 1;
            }
        }

        return null;
    }

    // TASK 1: SEARCHING

    static void task1() {

        System.out.println("\n===== TASK 1: SEARCHING =====");

        String searchId = "1005";

        // Linear Search

        long start = System.nanoTime();

        Order result1 = linearSearch(orders, searchId);

        long linearTime = System.nanoTime() - start;

        System.out.println("Linear Search Result: " + result1);

        System.out.println("Linear Search Time: " +
                linearTime + " ns");

        // Sort before Binary Search

        List<Order> sorted = new ArrayList<>(orders);

        sorted.sort(Comparator.comparing(o -> o.orderId));

        // Binary Search

        start = System.nanoTime();

        Order result2 = binarySearch(sorted, searchId);

        long binaryTime = System.nanoTime() - start;

        System.out.println("Binary Search Result: " + result2);

        System.out.println("Binary Search Time: " +
                binaryTime + " ns");

        System.out.println("Linear Search Complexity: O(n)");

        System.out.println("Binary Search Complexity: O(log n)");
    }

    // MAIN METHOD

    public static void main(String[] args) {

        System.out.println("================================");
        System.out.println("     RETAIL ORDER DESK SYSTEM");
        System.out.println("================================");

        loadOrders("orders.csv");

        if (orders.isEmpty()) {
            System.out.println("Please provide valid order data.");
            return;
        }

        task1();

        System.out.println("\n================================");
        System.out.println("       TASK 1 COMPLETED");
        System.out.println("================================");
    }
}
Output:
================================
     RETAIL ORDER DESK SYSTEM
================================
Orders loaded: 8

===== TASK 1: SEARCHING =====
Linear Search Result: 1005 | C104 | 150.00 | 2026-12-17T09:13:30
Linear Search Time: 62900 ns
Binary Search Result: 1005 | C104 | 150.00 | 2026-12-17T09:13:30
Binary Search Time: 12800 ns
Linear Search Complexity: O(n)
Binary Search Complexity: O(log n)


**EXPLANATION:**

Based on the comparison results, binary search performed better than linear search. Linear search took 62,900 ns, while binary search took only 12,800 ns. Both searches successfully found the Order ID (1005) and returned the same order details: Customer ID C104 and Amount 150.00.
Binary search is faster for large, sorted datasets because it eliminates half of the remaining elements in each iteration, whereas linear search checks elements one by one. Linear search has a time complexity of O(n), while binary search has O(log n), making binary search more efficient for large datasets.

