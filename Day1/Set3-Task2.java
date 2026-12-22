package com.hexaware;

class Appointment {

    String patientId;
    int urgency;
    int arrivalTime;

    Appointment(String patientId, int urgency, int arrivalTime) {
        this.patientId = patientId;
        this.urgency = urgency;
        this.arrivalTime = arrivalTime;
    }

    public String toString() {
        int hour = arrivalTime / 60;
        int minute = arrivalTime % 60;

        return patientId + " | Urgency: " + urgency
                + " | Arrival: "
                + String.format("%02d:%02d", hour, minute);
    }
}

public class Day1Set3Task2{

    static int selectionSwaps = 0;
    static int quickSwaps = 0;

    static boolean isBefore(Appointment a, Appointment b) {

        if (a.urgency != b.urgency) {
            return a.urgency < b.urgency;
        }

        return a.arrivalTime < b.arrivalTime;
    }

    static void selectionSort(Appointment[] arr) {

        selectionSwaps = 0;

        for (int i = 0; i < arr.length - 1; i++) {

            int minIndex = i;

            for (int j = i + 1; j < arr.length; j++) {

                if (isBefore(arr[j], arr[minIndex])) {
                    minIndex = j;
                }
            }

            if (minIndex != i) {

                Appointment temp = arr[i];
                arr[i] = arr[minIndex];
                arr[minIndex] = temp;

                selectionSwaps++;
            }
        }
    }

    static void quickSort(Appointment[] arr, int low, int high) {

        if (low < high) {

            int pivot = partition(arr, low, high);

            quickSort(arr, low, pivot - 1);
            quickSort(arr, pivot + 1, high);
        }
    }

    static int partition(Appointment[] arr, int low, int high) {

        Appointment pivot = arr[high];

        int i = low - 1;

        for (int j = low; j < high; j++) {

            if (isBefore(arr[j], pivot)) {

                i++;

                if (i != j) {
                    swap(arr, i, j);
                }
            }
        }

        if (i + 1 != high) {
            swap(arr, i + 1, high);
        }

        return i + 1;
    }

    static void swap(Appointment[] arr, int i, int j) {

        Appointment temp = arr[i];
        arr[i] = arr[j];
        arr[j] = temp;

        quickSwaps++;
    }

    static void display(Appointment[] arr) {

        for (Appointment a : arr) {
            System.out.println(a);
        }
    }

    public static void main(String[] args) {

        Appointment[] original = {

            new Appointment("P101", 2, 555),
            new Appointment("P102", 1, 600),
            new Appointment("P103", 3, 525),
            new Appointment("P104", 1, 540),
            new Appointment("P105", 2, 510),
            new Appointment("P106", 3, 570),
            new Appointment("P107", 2, 540),
            new Appointment("P108", 1, 570)
        };

        Appointment[] selectionData = original.clone();
        Appointment[] quickData = original.clone();

        System.out.println("===== ORIGINAL APPOINTMENTS =====");
        display(original);

        System.out.println("\n===== SELECTION SORT =====");

        long start = System.nanoTime();

        selectionSort(selectionData);

        long selectionTime = System.nanoTime() - start;

        display(selectionData);

        System.out.println("Selection Sort Swaps: " + selectionSwaps);
        System.out.println("Execution Time: " + selectionTime + " ns");

        System.out.println("\n===== QUICK SORT =====");

        start = System.nanoTime();

        quickSwaps = 0;
        quickSort(quickData, 0, quickData.length - 1);

        long quickTime = System.nanoTime() - start;

        display(quickData);

        System.out.println("Quick Sort Swaps: " + quickSwaps);
        System.out.println("Execution Time: " + quickTime + " ns");

        System.out.println("\n===== COMPLEXITY ANALYSIS =====");

        System.out.println("Selection Sort:");
        System.out.println("Best Case: O(n^2)");
        System.out.println("Average Case: O(n^2)");
        System.out.println("Worst Case: O(n^2)");
        System.out.println("Space Complexity: O(1)");

        System.out.println("\nQuick Sort:");
        System.out.println("Best Case: O(n log n)");
        System.out.println("Average Case: O(n log n)");
        System.out.println("Worst Case: O(n^2)");
        System.out.println("Space Complexity: O(log n) average");

    }
}
Output:
===== ORIGINAL APPOINTMENTS =====
P101 | Urgency: 2 | Arrival: 09:15
P102 | Urgency: 1 | Arrival: 10:00
P103 | Urgency: 3 | Arrival: 08:45
P104 | Urgency: 1 | Arrival: 09:00
P105 | Urgency: 2 | Arrival: 08:30
P106 | Urgency: 3 | Arrival: 09:30
P107 | Urgency: 2 | Arrival: 09:00
P108 | Urgency: 1 | Arrival: 09:30

===== SELECTION SORT =====
P104 | Urgency: 1 | Arrival: 09:00
P108 | Urgency: 1 | Arrival: 09:30
P102 | Urgency: 1 | Arrival: 10:00
P105 | Urgency: 2 | Arrival: 08:30
P107 | Urgency: 2 | Arrival: 09:00
P101 | Urgency: 2 | Arrival: 09:15
P103 | Urgency: 3 | Arrival: 08:45
P106 | Urgency: 3 | Arrival: 09:30
Selection Sort Swaps: 7
Execution Time: 12200 ns

===== QUICK SORT =====
P104 | Urgency: 1 | Arrival: 09:00
P108 | Urgency: 1 | Arrival: 09:30
P102 | Urgency: 1 | Arrival: 10:00
P105 | Urgency: 2 | Arrival: 08:30
P107 | Urgency: 2 | Arrival: 09:00
P101 | Urgency: 2 | Arrival: 09:15
P103 | Urgency: 3 | Arrival: 08:45
P106 | Urgency: 3 | Arrival: 09:30
Quick Sort Swaps: 7
Execution Time: 7100 ns

===== COMPLEXITY ANALYSIS =====
Selection Sort:
Best Case: O(n^2)
Average Case: O(n^2)
Worst Case: O(n^2)
Space Complexity: O(1)

Quick Sort:
Best Case: O(n log n)
Average Case: O(n log n)
Worst Case: O(n^2)
Space Complexity: O(log n) average

**EXPLANATION:**

Based on the comparison results, quick sort performed better than selection sort. Selection sort took 12,200 ns, while quick sort took only 7,100 ns. Both algorithms successfully sorted the 8 appointments based on urgency level and arrival time. Appointments with higher priority (lower urgency number) were arranged first, and appointments with the same urgency were arranged according to their arrival time. Both algorithms performed 7 swaps and produced the same sorted output.
Quick sort is generally faster for large datasets because it selects a pivot element and partitions the array into smaller sections before sorting them recursively. Selection sort repeatedly finds the smallest element and places it in the correct position. Selection sort has a time complexity of O(n²), while quick sort has an average time complexity of O(n log n) and a worst-case complexity of O(n²). Therefore, quick sort is generally more efficient for sorting large appointment datasets.

