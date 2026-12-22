package com.hexaware;

import java.util.*;

public class day2set1task3 {

    static class Graph {

        Map<String, List<String>> adj = new LinkedHashMap<>();

        void addVertex(String vertex) {
            adj.putIfAbsent(vertex, new ArrayList<>());
        }

        void addEdge(String from, String to) {
            addVertex(from);
            addVertex(to);
            adj.get(from).add(to);
        }

        void bfsTopologicalSort() {

            Map<String, Integer> indegree = new HashMap<>();

            for (String vertex : adj.keySet()) {
                indegree.put(vertex, 0);
            }

            for (String vertex : adj.keySet()) {
                for (String neighbor : adj.get(vertex)) {
                    indegree.put(neighbor,
                            indegree.get(neighbor) + 1);
                }
            }

            Queue<String> queue = new LinkedList<>();

            for (String vertex : adj.keySet()) {
                if (indegree.get(vertex) == 0) {
                    queue.add(vertex);
                }
            }

            List<String> order = new ArrayList<>();

            while (!queue.isEmpty()) {

                String current = queue.poll();
                order.add(current);

                for (String neighbor : adj.get(current)) {

                    indegree.put(neighbor,
                            indegree.get(neighbor) - 1);

                    if (indegree.get(neighbor) == 0) {
                        queue.add(neighbor);
                    }
                }
            }

            System.out.println("\nBFS Deployment Order:");

            if (order.size() == adj.size()) {
                System.out.println(order);
            } else {
                System.out.println("Circular dependency detected!");
            }
        }

        void dfsUtil(String vertex, Set<String> visited,
                     Stack<String> stack) {

            visited.add(vertex);

            for (String neighbor : adj.get(vertex)) {
                if (!visited.contains(neighbor)) {
                    dfsUtil(neighbor, visited, stack);
                }
            }

            stack.push(vertex);
        }

        void dfsTopologicalSort() {

            Set<String> visited = new HashSet<>();
            Stack<String> stack = new Stack<>();

            for (String vertex : adj.keySet()) {
                if (!visited.contains(vertex)) {
                    dfsUtil(vertex, visited, stack);
                }
            }

            System.out.println("\nDFS Deployment Order:");

            while (!stack.isEmpty()) {
                System.out.print(stack.pop() + " ");
            }

            System.out.println();
        }

        boolean detectCycleUtil(String vertex,
                                Map<String, Integer> state) {

            state.put(vertex, 1);

            for (String neighbor : adj.get(vertex)) {

                if (state.get(neighbor) == 1) {
                    return true;
                }

                if (state.get(neighbor) == 0) {
                    if (detectCycleUtil(neighbor, state)) {
                        return true;
                    }
                }
            }

            state.put(vertex, 2);

            return false;
        }

        boolean detectCycle() {

            Map<String, Integer> state = new HashMap<>();

            for (String vertex : adj.keySet()) {
                state.put(vertex, 0);
            }

            for (String vertex : adj.keySet()) {

                if (state.get(vertex) == 0) {
                    if (detectCycleUtil(vertex, state)) {
                        return true;
                    }
                }
            }

            return false;
        }
    }

    public static void main(String[] args) {

        Graph graph = new Graph();

        graph.addEdge("Inventory", "Pricing");
        graph.addEdge("Pricing", "Cart");
        graph.addEdge("Payment", "Cart");
        graph.addEdge("Cart", "Shipping");
        graph.addEdge("Shipping", "Notification");

        System.out.println("--- MICROSERVICE DEPENDENCY GRAPH ---");

        for (String vertex : graph.adj.keySet()) {
            System.out.println(vertex + " -> " + graph.adj.get(vertex));
        }

        graph.bfsTopologicalSort();

        graph.dfsTopologicalSort();

        System.out.println("\nCircular Dependency Check:");

        if (graph.detectCycle()) {
            System.out.println("Circular Dependency Detected!");
        } else {
            System.out.println("No Circular Dependency Found.");
        }

        System.out.println("\nAdding a dependency to create a cycle...");

        graph.addEdge("Notification", "Inventory");

        if (graph.detectCycle()) {
            System.out.println("Circular Dependency Detected!");
        } else {
            System.out.println("No Circular Dependency Found.");
        }
    }
}

Output:
--- MICROSERVICE DEPENDENCY GRAPH ---
Inventory -> [Pricing]
Pricing -> [Cart]
Cart -> [Shipping]
Payment -> [Cart]
Shipping -> [Notification]
Notification -> []

BFS Deployment Order:
[Inventory, Payment, Pricing, Cart, Shipping, Notification]

DFS Deployment Order:
Payment Inventory Pricing Cart Shipping Notification 

Circular Dependency Check:
No Circular Dependency Found.

Adding a dependency to create a cycle...
Circular Dependency Detected!

**EXPLANATION:**

Based on the execution results, the program successfully created a dependency graph containing 6 microservices: Inventory, Pricing, Cart, Payment, Shipping, and Notification. The BFS approach generated the deployment order as Inventory, Payment, Pricing, Cart, Shipping, and Notification. The DFS approach also generated a valid deployment order, but displayed the services in a different sequence. Initially, no circular dependency was found. After adding a dependency from Notification to Inventory, the program successfully detected a circular dependency.
The program uses a **Graph data structure** to represent microservices and their dependencies. BFS uses a Queue and indegree values to generate a valid topological order, while DFS uses recursion and a Stack to generate another valid order. Cycle detection uses DFS states to identify circular dependencies. BFS, DFS, and cycle detection each take O(V + E) time, where V represents the number of microservices and E represents the number of dependencies. The space complexity is O(V + E).
