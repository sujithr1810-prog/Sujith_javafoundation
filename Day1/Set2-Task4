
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
