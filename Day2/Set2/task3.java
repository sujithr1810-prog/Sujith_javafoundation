package com.hexaware;

import java.util.*;

public class day2set2task3 {

    Map<String, List<String>> graph = new LinkedHashMap<>();

    // Add approval stages
    void addStage(String stage) {
        graph.putIfAbsent(stage, new ArrayList<>());
    }

    // Add directed dependency
    void addDependency(String from, String to) {
        graph.get(from).add(to);
    }

    // Display graph
    void displayGraph() {
        System.out.println("--- CLAIM APPROVAL GRAPH ---");

        for (String stage : graph.keySet()) {
            System.out.println(stage + " -> " + graph.get(stage));
        }
    }

    // BFS shortest path
    void shortestPath(String start, String end) {

        Queue<String> queue = new LinkedList<>();
        Map<String, String> parent = new HashMap<>();
        Set<String> visited = new HashSet<>();

        queue.add(start);
        visited.add(start);
        parent.put(start, null);

        while (!queue.isEmpty()) {

            String current = queue.poll();

            if (current.equals(end)) {
                break;
            }

            for (String next : graph.get(current)) {

                if (!visited.contains(next)) {
                    visited.add(next);
                    parent.put(next, current);
                    queue.add(next);
                }
            }
        }

        if (!visited.contains(end)) {
            System.out.println("No path found.");
            return;
        }

        List<String> path = new ArrayList<>();

        String current = end;

        while (current != null) {
            path.add(current);
            current = parent.get(current);
        }

        Collections.reverse(path);

        System.out.println("\nShortest Approval Path:");
        System.out.println(path);
        System.out.println("Number of Steps: " + (path.size() - 1));
    }

    // DFS cycle detection
    boolean detectCycle(String stage, Set<String> visited,
                        Set<String> recursionStack) {

        visited.add(stage);
        recursionStack.add(stage);

        for (String next : graph.get(stage)) {

            if (!visited.contains(next)) {

                if (detectCycle(next, visited, recursionStack)) {
                    return true;
                }

            } else if (recursionStack.contains(next)) {
                return true;
            }
        }

        recursionStack.remove(stage);
        return false;
    }

    boolean hasCycle() {

        Set<String> visited = new HashSet<>();
        Set<String> recursionStack = new HashSet<>();

        for (String stage : graph.keySet()) {

            if (!visited.contains(stage)) {

                if (detectCycle(stage, visited, recursionStack)) {
                    return true;
                }
            }
        }

        return false;
    }

    public static void main(String[] args) {

        day2set2task3 approval = new day2set2task3();

        approval.addStage("Registration");
        approval.addStage("Assessment");
        approval.addStage("Surveyor");
        approval.addStage("Settlement");

        approval.addDependency("Registration", "Assessment");
        approval.addDependency("Assessment", "Surveyor");
        approval.addDependency("Surveyor", "Settlement");

        approval.displayGraph();

        approval.shortestPath("Registration", "Settlement");

        System.out.println("\nCircular Dependency Check:");

        if (approval.hasCycle()) {
            System.out.println("Circular Dependency Detected!");
        } else {
            System.out.println("No Circular Dependency Found.");
        }

        System.out.println("\nAdding a dependency to create a loop...");

        approval.addDependency("Settlement", "Assessment");

        if (approval.hasCycle()) {
            System.out.println("Circular Dependency Detected!");
        } else {
            System.out.println("No Circular Dependency Found.");
        }
    }
}

Output:
--- CLAIM APPROVAL GRAPH ---
Registration -> [Assessment]
Assessment -> [Surveyor]
Surveyor -> [Settlement]
Settlement -> []

Shortest Approval Path:
[Registration, Assessment, Surveyor, Settlement]
Number of Steps: 3

Circular Dependency Check:
No Circular Dependency Found.

Adding a dependency to create a loop...
Circular Dependency Detected!

**EXPLANATION:**

The program creates a directed graph with 4 insurance claim approval stages: Registration, Assessment, Surveyor, and Settlement. BFS successfully finds the shortest approval path as Registration → Assessment → Surveyor → Settlement, requiring 3 steps. Initially, no circular dependency is found. After adding a dependency from Settlement back to Assessment, the program detects a circular dependency successfully.
The program uses **Graph, BFS, and DFS**. BFS uses a Queue to find the shortest path between approval stages. DFS uses recursion and a recursion stack to detect cycles in the graph. Both BFS and DFS have a time complexity of **O(V + E)**, where V represents vertices and E represents edges. The space complexity is **O(V + E)** for graph storage and traversal.
