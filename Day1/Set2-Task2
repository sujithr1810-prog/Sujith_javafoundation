
package com.hexaware;

import java.util.Arrays;

public class Day1Set2Task2{

    static class Transaction {
        int id;
        String date;

        Transaction(int id, String date) {
            this.id = id;
            this.date = date;
        }

        public String toString() {
            return "Transaction ID: " + id + " | Date: " + date;
        }
    }

    public static void insertionSort(Transaction[] arr) {

        for (int i = 1; i < arr.length; i++) {

            Transaction key = arr[i];
            int j = i - 1;

            while (j >= 0 && arr[j].date.compareTo(key.date) > 0) {

                arr[j + 1] = arr[j];
                j--;
            }

            arr[j + 1] = key;
        }
    }

    public static void mergeSort(Transaction[] arr, int left, int right) {

        if (left < right) {

            int mid = left + (right - left) / 2;

            mergeSort(arr, left, mid);
            mergeSort(arr, mid + 1, right);

            merge(arr, left, mid, right);
        }
    }

    public static void merge(Transaction[] arr, int left, int mid, int right) {

        Transaction[] temp = new Transaction[right - left + 1];

        int i = left;
        int j = mid + 1;
        int k = 0;

        while (i <= mid && j <= right) {

            if (arr[i].date.compareTo(arr[j].date) <= 0) {
                temp[k++] = arr[i++];
            } else {
                temp[k++] = arr[j++];
            }
        }

        while (i <= mid) {
            temp[k++] = arr[i++];
        }

        while (j <= right) {
            temp[k++] = arr[j++];
        }

        for (int x = 0; x < temp.length; x++) {
            arr[left + x] = temp[x];
        }
    }

    public static void display(Transaction[] arr) {

        for (Transaction t : arr) {
            System.out.println(t);
        }
    }

    public static void main(String[] args) {

        Transaction[] transactions = {

            new Transaction(101, "2026-12-17 10:15:00"),
            new Transaction(102, "2026-12-17 09:30:00"),
            new Transaction(103, "2026-12-17 10:15:00"),
            new Transaction(104, "2026-12-17 08:45:00"),
            new Transaction(105, "2026-12-17 09:30:00")

        };

        Transaction[] insertionArray = transactions.clone();
        Transaction[] mergeArray = transactions.clone();

        System.out.println("===== ORIGINAL TRANSACTIONS =====");
        display(transactions);

        insertionSort(insertionArray);

        System.out.println("\n===== INSERTION SORT =====");
        display(insertionArray);

        mergeSort(mergeArray, 0, mergeArray.length - 1);

        System.out.println("\n===== MERGE SORT =====");
        display(mergeArray);

        System.out.println("\n===== STABILITY =====");
        System.out.println("Both algorithms are stable.");
        System.out.println("Transactions with the same timestamp");
        System.out.println("maintain their original relative order.");
    }
}
Output:
===== ORIGINAL TRANSACTIONS =====
Transaction ID: 101 | Date: 2026-12-17 10:15:00
Transaction ID: 102 | Date: 2026-12-17 09:30:00
Transaction ID: 103 | Date: 2026-12-17 10:15:00
Transaction ID: 104 | Date: 2026-12-17 08:45:00
Transaction ID: 105 | Date: 2026-12-17 09:30:00

===== INSERTION SORT =====
Transaction ID: 104 | Date: 2026-12-17 08:45:00
Transaction ID: 102 | Date: 2026-12-17 09:30:00
Transaction ID: 105 | Date: 2026-12-17 09:30:00
Transaction ID: 101 | Date: 2026-12-17 10:15:00
Transaction ID: 103 | Date: 2026-12-17 10:15:00

===== MERGE SORT =====
Transaction ID: 104 | Date: 2026-12-17 08:45:00
Transaction ID: 102 | Date: 2026-12-17 09:30:00
Transaction ID: 105 | Date: 2026-12-17 09:30:00
Transaction ID: 101 | Date: 2026-12-17 10:15:00
Transaction ID: 103 | Date: 2026-12-17 10:15:00

===== STABILITY =====
Both algorithms are stable.
Transactions with the same timestamp
maintain their original relative order.
