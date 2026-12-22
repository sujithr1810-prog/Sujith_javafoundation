
package com.hexaware;

import java.io.*;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.*;

public class Day1Task4 {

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

    // Custom Stack Implementation
    static class MyStack<T> {

        private Node<T> top;

        static class Node<T> {
            T data;
            Node<T> next;

            Node(T data) {
                this.data = data;
            }
        }

        public void push(T value) {
            Node<T> node = new Node<>(value);
            node.next = top;
            top = node;
        }

        public T pop() {

            if (top == null) {
                return null;
            }

            T value = top.data;
            top = top.next;

            return value;
        }

        public boolean isEmpty() {
            return top == null;
        }
    }

    // Custom Queue Implementation
    static class MyQueue<T> {

        private Object[] queue;
        private int front = 0;
        private int rear = 0;
        private int size = 0;

        MyQueue(int capacity) {
            queue = new Object[capacity];
        }

        public void enqueue(T value) {

            if (size == queue.length) {
                System.out.println("Queue is full");
                return;
            }

            queue[rear] = value;
            rear = (rear + 1) % queue.length;
            size++;
        }

        @SuppressWarnings("unchecked")
        public T dequeue() {

            if (size == 0) {
                return null;
            }

            T value = (T) queue[front];

            front = (front + 1) % queue.length;
            size--;

            return value;
        }

        public boolean isEmpty() {
            return size == 0;
        }
    }

    // Edit History Class
    static class Edit {
        Order order;
        BigDecimal oldAmount;

        Edit(Order order, BigDecimal oldAmount) {
            this.order = order;
            this.oldAmount = oldAmount;
        }
    }

    static List<Order> orders = new ArrayList<>();

    // Load CSV File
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

    // Task 4: Stack and Queue
    static void task4() {

        System.out.println("\n===== TASK 4: STACK AND QUEUE =====");

        MyStack<Edit> undoStack = new MyStack<>();

        if (orders.isEmpty()) {
            System.out.println("No orders available");
            return;
        }

        Order order = orders.get(0);

        System.out.println("Original Amount: " + order.amount);

        // Save previous value in Stack
        undoStack.push(new Edit(order, order.amount));

        // Edit order amount
        order.amount = new BigDecimal("999.00");

        System.out.println("Updated Amount: " + order.amount);

        // Undo last edit
        if (!undoStack.isEmpty()) {

            Edit lastEdit = undoStack.pop();

            lastEdit.order.amount = lastEdit.oldAmount;
        }

        System.out.println("After Undo: " + order.amount);

        // Queue - Dispatch Line
        MyQueue<Order> dispatchQueue =
                new MyQueue<>(orders.size() + 1);

        // Add orders to Queue
        for (Order o : orders) {
            dispatchQueue.enqueue(o);
        }

        System.out.println("\nDispatch Order:");

        while (!dispatchQueue.isEmpty()) {

            Order dispatched = dispatchQueue.dequeue();

            System.out.println("Dispatching: " +
                    dispatched.orderId);
        }

        System.out.println("\nStack Push/Pop: O(1)");
        System.out.println("Queue Enqueue/Dequeue: O(1)");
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

        task4();

        System.out.println("\n================================");
        System.out.println("       TASK 4 COMPLETED");
        System.out.println("================================");
    }
}
Output:
================================
     RETAIL ORDER DESK SYSTEM
================================
Orders loaded: 8

===== TASK 4: STACK AND QUEUE =====
Original Amount: 250.00
Updated Amount: 999.00
After Undo: 250.00

Dispatch Order:
Dispatching: 1001
Dispatching: 1002
Dispatching: 1003
Dispatching: 1004
Dispatching: 1005
Dispatching: 1006
Dispatching: 1007
Dispatching: 1008

Stack Push/Pop: O(1)
Queue Enqueue/Dequeue: O(1)

**EXPLANATION:**

Based on the execution results, the Stack and Queue operations were performed successfully. The program loaded 8 orders from the CSV file. The original order amount was 250.00, which was updated to 999.00. Using the Stack's undo operation, the previous amount was successfully restored to 250.00. The Queue operation also successfully dispatched all 8 orders in their insertion order, from Order ID 1001 to 1008.
A Stack follows the LIFO (Last In, First Out) principle, which is useful for undo operations because the most recent edit is reversed first. A Queue follows the FIFO (First In, First Out) principle, which is useful for processing orders in the order they are received. Both Stack push/pop and Queue enqueue/dequeue operations have a time complexity of O(1), making them efficient for order management.
