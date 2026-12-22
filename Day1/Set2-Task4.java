
package com.hexaware;

import java.util.Stack;
import java.util.Queue;
import java.util.LinkedList;

public class Day1Set2Task4{

    public static void main(String[] args) {

        Stack<String> transactionStack = new Stack<>();
        Queue<String> transactionQueue = new LinkedList<>();

        transactionStack.push("TXN101");
        transactionStack.push("TXN102");
        transactionStack.push("TXN103");
        transactionStack.push("TXN104");

        transactionQueue.add("TXN101");
        transactionQueue.add("TXN102");
        transactionQueue.add("TXN103");
        transactionQueue.add("TXN104");

        System.out.println("===== STACK OPERATIONS =====");

        System.out.println("Stack: " + transactionStack);

        System.out.println("Top Transaction: " + transactionStack.peek());

        System.out.println("Undo Transaction: " + transactionStack.pop());

        System.out.println("Stack After Undo: " + transactionStack);

        System.out.println("\n===== QUEUE OPERATIONS =====");

        System.out.println("Queue: " + transactionQueue);

        System.out.println("Next Transaction: " + transactionQueue.peek());

        System.out.println("Processed Transaction: " + transactionQueue.poll());

        System.out.println("Queue After Processing: " + transactionQueue);
    }
}
Output:
===== STACK OPERATIONS =====
Stack: [TXN101, TXN102, TXN103, TXN104]
Top Transaction: TXN104
Undo Transaction: TXN104
Stack After Undo: [TXN101, TXN102, TXN103]

===== QUEUE OPERATIONS =====
Queue: [TXN101, TXN102, TXN103, TXN104]
Next Transaction: TXN101
Processed Transaction: TXN101
Queue After Processing: [TXN102, TXN103, TXN104]

**EXPLANATION:**

Based on the execution results, both Stack and Queue operations were performed successfully using four transaction IDs (TXN101, TXN102, TXN103, and TXN104). In the Stack operation, TXN104 was displayed as the top transaction and successfully removed using the pop() method as an undo operation. In the Queue operation, TXN101 was displayed as the next transaction and successfully processed using the poll() method. Both operations updated their respective collections correctly.
A Stack follows the LIFO (Last In, First Out) principle, where the last inserted transaction is removed first. A Queue follows the FIFO (First In, First Out) principle, where the first inserted transaction is processed first. Stack operations like push(), pop(), and peek(), and Queue operations like add(), poll(), and peek() generally take O(1) time, making them efficient for transaction management.
