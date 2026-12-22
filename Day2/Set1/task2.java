package com.hexaware;

import java.util.*;

class SKUHashTable {

    LinkedList<String>[] table;
    int capacity;

    @SuppressWarnings("unchecked")
    SKUHashTable(int capacity) {
        this.capacity = capacity;
        table = new LinkedList[capacity];

        for (int i = 0; i < capacity; i++) {
            table[i] = new LinkedList<>();
        }
    }

    int hashFunction(String key) {
        return Math.floorMod(key.hashCode(), capacity);
    }

    void insert(String sku) {
        int index = hashFunction(sku);

        if (!table[index].contains(sku)) {
            table[index].add(sku);
        }
    }

    boolean search(String sku) {
        int index = hashFunction(sku);
        return table[index].contains(sku);
    }

    void display() {
        for (int i = 0; i < capacity; i++) {
            if (!table[i].isEmpty()) {
                System.out.println("Index " + i + ": " + table[i]);
            }
        }
    }
}

public class day2set1task2 {

    public static void main(String[] args) {

        System.out.println("--- HASH TABLE WITH CHAINING ---");

        SKUHashTable smallTable = new SKUHashTable(5);

        smallTable.insert("SKU101");
        smallTable.insert("SKU106");
        smallTable.insert("SKU102");

        System.out.println("Inserted SKUs:");
        smallTable.display();

        System.out.println("\nCollision Demonstration:");

        int index1 = smallTable.hashFunction("SKU101");
        int index2 = smallTable.hashFunction("SKU106");

        if (index1 == index2) {
            System.out.println("Collision Detected!");
            System.out.println("SKU101 and SKU106 are stored at index " + index1);
            System.out.println("Collision handled using LinkedList chaining.");
        }

        System.out.println("\nSearching SKU101:");

        if (smallTable.search("SKU101")) {
            System.out.println("SKU101 Found.");
        } else {
            System.out.println("SKU101 Not Found.");
        }

        System.out.println("\n--- PERFORMANCE COMPARISON ---");

        int n = 100000;

        SKUHashTable customTable = new SKUHashTable(200003);
        HashMap<String, Integer> hashMap = new HashMap<>();

        for (int i = 0; i < n; i++) {
            String sku = "SKU" + i;

            customTable.insert(sku);
            hashMap.put(sku, i);
        }

        long start1 = System.nanoTime();

        for (int i = 0; i < n; i++) {
            customTable.search("SKU" + i);
        }

        long end1 = System.nanoTime();

        long customTime = end1 - start1;

        long start2 = System.nanoTime();

        for (int i = 0; i < n; i++) {
            hashMap.containsKey("SKU" + i);
        }

        long end2 = System.nanoTime();

        long hashMapTime = end2 - start2;

        System.out.println("Total SKUs: " + n);

        System.out.println("Custom Hash Table Lookup Time: "
                + customTime + " ns");

        System.out.println("HashMap Lookup Time: "
                + hashMapTime + " ns");

        System.out.println("\nAverage Time Complexity:");
        System.out.println("Custom Hash Table: O(1)");
        System.out.println("HashMap: O(1)");

        System.out.println("\nBoth structures support efficient SKU lookup.");

    }
}

Output:
--- HASH TABLE WITH CHAINING ---
Inserted SKUs:
Index 3: [SKU101, SKU106]
Index 4: [SKU102]

Collision Demonstration:
Collision Detected!
SKU101 and SKU106 are stored at index 3
Collision handled using LinkedList chaining.

Searching SKU101:
SKU101 Found.

--- PERFORMANCE COMPARISON ---
Total SKUs: 100000
Custom Hash Table Lookup Time: 16359000 ns
HashMap Lookup Time: 12046800 ns

Average Time Complexity:
Custom Hash Table: O(1)
HashMap: O(1)

Both structures support efficient SKU lookup.

**EXPLANATION:**

Based on the execution results, the custom hash table successfully stored the SKUs and demonstrated a collision between SKU101 and SKU106 at index 3. The collision was handled using LinkedList chaining. The search operation successfully found SKU101. For the performance comparison, 100,000 SKUs were searched. The custom hash table took 16,359,000 ns, while Java's built-in HashMap took 12,046,800 ns. HashMap performed faster than the custom hash table in this execution.
The program uses a **Hash Table with Chaining** and Java's built-in **HashMap** for SKU storage and lookup. Both use hashing to locate elements quickly, with an average lookup time complexity of O(1). Chaining handles collisions by storing multiple SKUs in the same index using a LinkedList. HashMap performed better in this test because it uses Java's optimized internal implementation. The space complexity of both structures is O(n).
