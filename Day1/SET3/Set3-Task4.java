package com.hexaware;
import java.util.Scanner;

class PatientQueue {
    String[] patients;
    int front;
    int rear;
    int size;
    int capacity;

    PatientQueue(int capacity) {
        this.capacity = capacity;
        patients = new String[capacity];
        front = 0;
        rear = -1;
        size = 0;
    }

    void enqueue(String patient) {
        if (size == capacity) {
            System.out.println("Queue is full.");
            return;
        }

        rear = (rear + 1) % capacity;
        patients[rear] = patient;
        size++;

        System.out.println(patient + " added to token queue.");
    }

    void dequeue() {
        if (size == 0) {
            System.out.println("Queue is empty.");
            return;
        }

        System.out.println("Serving patient: " + patients[front]);
        front = (front + 1) % capacity;
        size--;
    }

    void display() {
        if (size == 0) {
            System.out.println("Queue is empty.");
            return;
        }

        System.out.println("Walk-in Patient Queue:");

        for (int i = 0; i < size; i++) {
            System.out.println(patients[(front + i) % capacity]);
        }
    }
}

class PatientHistoryStack {
    String[] history;
    int top;
    int capacity;

    PatientHistoryStack(int capacity) {
        this.capacity = capacity;
        history = new String[capacity];
        top = -1;
    }

    void push(String patient) {
        if (top == capacity - 1) {
            System.out.println("History stack is full.");
            return;
        }

        history[++top] = patient;
        System.out.println(patient + " added to recent history.");
    }

    void pop() {
        if (top == -1) {
            System.out.println("History stack is empty.");
            return;
        }

        System.out.println("Recently viewed patient: " + history[top--]);
    }

    void display() {
        if (top == -1) {
            System.out.println("History stack is empty.");
            return;
        }

        System.out.println("Recent Patients History:");

        for (int i = top; i >= 0; i--) {
            System.out.println(history[i]);
        }
    }
}

public class HospitalTokenSystem {

    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);

        PatientQueue queue = new PatientQueue(100);
        PatientHistoryStack stack = new PatientHistoryStack(100);

        int choice;

        do {
            System.out.println("\n--- HOSPITAL APPOINTMENT DESK ---");
            System.out.println("1. Add Patient to Token Queue");
            System.out.println("2. Serve Next Patient");
            System.out.println("3. Display Token Queue");
            System.out.println("4. Add Patient to Recent History");
            System.out.println("5. View Most Recent Patient");
            System.out.println("6. Display Patient History");
            System.out.println("7. Exit");

            System.out.print("Enter your choice: ");
            choice = sc.nextInt();
            sc.nextLine();

            switch (choice) {
                case 1:
                    System.out.print("Enter Patient ID: ");
                    String patient = sc.nextLine();
                    queue.enqueue(patient);
                    break;

                case 2:
                    queue.dequeue();
                    break;

                case 3:
                    queue.display();
                    break;

                case 4:
                    System.out.print("Enter Patient ID: ");
                    String historyPatient = sc.nextLine();
                    stack.push(historyPatient);
                    break;

                case 5:
                    stack.pop();
                    break;

                case 6:
                    stack.display();
                    break;

                case 7:
                    System.out.println("Exiting Hospital Token System.");
                    break;

                default:
                    System.out.println("Invalid choice.");
            }

        } while (choice != 7);

        sc.close();
    }
}
OUTPUT:
--- HOSPITAL APPOINTMENT DESK ---
1. Add Patient to Token Queue
2. Serve Next Patient
3. Display Token Queue
4. Add Patient to Recent History
5. View Most Recent Patient
6. Display Patient History
7. Exit

Enter your choice: 1
Enter Patient ID: P101
P101 added to token queue.

Enter your choice: 1
Enter Patient ID: P102
P102 added to token queue.

Enter your choice: 2
Serving patient: P101

Enter your choice: 4
Enter Patient ID: P201
P201 added to recent history.

Enter your choice: 4
Enter Patient ID: P202
P202 added to recent history.

Enter your choice: 5
Recently viewed patient: P202

**EXPLANATION:**

Based on the given output, patients P101 and P102 were successfully added to the token queue. When the serve option was selected, P101 was served first because the queue follows the FIFO (First In, First Out) principle. Patients P201 and P202 were added to recent history. When the most recent patient option was selected, P202 was displayed because the stack follows the LIFO (Last In, First Out) principle.
The program uses a **Queue** to manage walk-in patients and a **Stack** to maintain recently viewed patient history. Both are implemented using arrays. The circular queue uses modulo operation to reuse available spaces efficiently. Enqueue, dequeue, push, and pop operations take O(1) time, while displaying the elements takes O(n) time. The space complexity is O(n) for both data structures.
