package com.hexaware;

import java.io.*;
import java.math.BigDecimal;
import java.util.*;

public class Day1Task2 {

    static class Order {
        String orderId;
        String customerId;
        BigDecimal amount;
        String createdAt;

        Order(String orderId, String customerId,
              BigDecimal amount, String createdAt) {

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
                String createdAt = data[3].trim();

                orders.add(new Order(
                        orderId, customerId, amount, createdAt
                ));
            }

            System.out.println("Orders loaded: " + orders.size());

        } catch (Exception e) {
            System.out.println("Error loading CSV: " + e.getMessage());
        }
    }

    // Bubble Sort - Descending order
    static void bubbleSort(List<Order> list) {

        int n = list.size();

        for (int i = 0; i < n - 1; i++) {

            for (int j = 0; j < n - i - 1; j++) {

                if (list.get(j).amount.compareTo(
                        list.get(j + 1).amount) < 0) {

                    Order temp = list.get(j);

                    list.set(j, list.get(j + 1));
                    list.set(j + 1, temp);
                }
            }
        }
    }

    // Merge Sort
    static void mergeSort(List<Order> list) {

        if (list.size() <= 1) {
            return;
        }

        int mid = list.size() / 2;

        List<Order> left =
                new ArrayList<>(list.subList(0, mid));

        List<Order> right =
                new ArrayList<>(list.subList(mid, list.size()));

        mergeSort(left);
        mergeSort(right);

        merge(list, left, right);
    }

    // Merge two sorted lists
    static void merge(List<Order> list,
                      List<Order> left,
                      List<Order> right) {

        int i = 0, j = 0, k = 0;

        while (i < left.size() && j < right.size()) {

            if (left.get(i).amount.compareTo(
                    right.get(j).amount) >= 0) {

                list.set(k++, left.get(i++));

            } else {

                list.set(k++, right.get(j++));
            }
        }

        while (i < left.size()) {
            list.set(k++, left.get(i++));
        }

        while (j < right.size()) {
            list.set(k++, right.get(j++));
        }
    }

    // Task 2
    static void task2() {

        System.out.println("\n===== TASK 2: SORTING =====");

        List<Order> original =
                new ArrayList<>(orders);

        // Bubble Sort
        List<Order> bubble =
                new ArrayList<>(original);

        long start = System.nanoTime();

        bubbleSort(bubble);

        long bubbleTime = System.nanoTime() - start;

        // Merge Sort
        List<Order> merge =
                new ArrayList<>(original);

        start = System.nanoTime();

        mergeSort(merge);

        long mergeTime = System.nanoTime() - start;

        // Built-in Sort
        List<Order> builtIn =
                new ArrayList<>(original);

        start = System.nanoTime();

        builtIn.sort(
                (a, b) -> b.amount.compareTo(a.amount)
        );

        long builtInTime = System.nanoTime() - start;

        // Display execution times
        System.out.println("Bubble Sort Time: "
                + bubbleTime + " ns");

        System.out.println("Merge Sort Time: "
                + mergeTime + " ns");

        System.out.println("Built-in Sort Time: "
                + builtInTime + " ns");

        // Display top 5 orders
        System.out.println("\nTop 5 Orders:");

        for (int i = 0; i < Math.min(5, merge.size()); i++) {
            System.out.println(merge.get(i));
        }

        // Display complexities
        System.out.println("\nBubble Sort: O(n^2)");
        System.out.println("Merge Sort: O(n log n)");
        System.out.println("Built-in Sort: O(n log n) guaranteed");

    }

    public static void main(String[] args) {

        System.out.println("================================");
        System.out.println("     RETAIL ORDER DESK SYSTEM");
        System.out.println("================================");

        loadOrders("orders.csv");

        task2();

        System.out.println("\n================================");
        System.out.println("       TASK 2 COMPLETED");
        System.out.println("================================");
    }
}
Output:
================================
     RETAIL ORDER DESK SYSTEM
================================
Orders loaded: 8

===== TASK 2: SORTING =====
Bubble Sort Time: 48000 ns
Merge Sort Time: 129800 ns
Built-in Sort Time: 1061500 ns

Top 5 Orders:
1006 | C105 | 900.00 | 2026-12-17T09:14:20
1004 | C103 | 750.00 | 2026-12-17T09:12:10
1002 | C102 | 500.00 | 2026-12-17T09:11:20
1007 | C102 | 500.00 | 2026-12-17T09:11:50
1008 | C106 | 300.00 | 2026-12-17T09:15:10

Bubble Sort: O(n^2)
Merge Sort: O(n log n)
Built-in Sort: O(n log n) guaranteed
    
**EXPLANATION:**

Based on the comparison results, bubble sort performed better than merge sort and built-in sort for the given dataset. Bubble sort took 48,000 ns, merge sort took 129,800 ns, while built-in sort took 1,061,500 ns. All three sorting methods arranged the orders in descending order based on the amount. The top 5 orders were displayed successfully, with the highest order amount of 900.00 appearing first.
Bubble sort performed faster because the dataset contained only 8 orders. However, merge sort is more efficient for large datasets because it divides the list into smaller parts, sorts them, and merges them. Bubble sort has a time complexity of O(n²), whereas merge sort and built-in sort have a time complexity of O(n log n).
