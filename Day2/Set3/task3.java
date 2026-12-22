package com.hexaware;

import java.util.*;

public class day2set3task3 {

    Map<String, List<String>> graph = new LinkedHashMap<>();

    // Add hub
    void addHub(String hub) {
        graph.putIfAbsent(hub, new ArrayList<>());
    }

    // Add direct route
    void addRoute(String from, String to) {
        graph.get(from).add(to);
    }

    // Display adjacency list
    void displayGraph() {

        System.out.println("--- LOGISTICS NETWORK ---");

        for (String hub : graph.keySet()) {
            System.out.println(hub + " -> " + graph.get(hub));
        }
    }

    // BFS to find shortest route
    void shortestRoute(String start, String end) {

        Queue<String> queue = new LinkedList<>();
        Set<String> visited = new HashSet<>();
        Map<String, String> parent = new HashMap<>();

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
            System.out.println("No route available.");
            return;
        }

        List<String> path = new ArrayList<>();

        String current = end;

        while (current != null) {
            path.add(current);
            current = parent.get(current);
        }

        Collections.reverse(path);

        System.out.println("\nShortest Route Using BFS:");
        System.out.println(path);

        System.out.println("Minimum Hops: " + (path.size() - 1));
    }

    // DFS to find reachable hubs
    void dfs(String hub, Set<String> visited) {

        visited.add(hub);

        System.out.print(hub + " ");

        for (String next : graph.get(hub)) {

            if (!visited.contains(next)) {
                dfs(next, visited);
            }
        }
    }

    public static void main(String[] args) {

        day2set3task3 network = new day2set3task3();

        String[] hubs = {
            "HUB-A", "HUB-B", "HUB-C", "HUB-D", "HUB-E",
            "HUB-F", "HUB-G", "HUB-H", "HUB-I", "HUB-J"
        };

        for (String hub : hubs) {
            network.addHub(hub);
        }

        // Direct routes
        network.addRoute("HUB-A", "HUB-B");
        network.addRoute("HUB-A", "HUB-C");

        network.addRoute("HUB-B", "HUB-D");
        network.addRoute("HUB-B", "HUB-E");

        network.addRoute("HUB-C", "HUB-F");

        network.addRoute("HUB-D", "HUB-G");
        network.addRoute("HUB-E", "HUB-G");

        network.addRoute("HUB-F", "HUB-H");

        network.addRoute("HUB-G", "HUB-I");
        network.addRoute("HUB-H", "HUB-I");

        network.addRoute("HUB-I", "HUB-J");

        network.displayGraph();

        network.shortestRoute("HUB-A", "HUB-J");

        System.out.println("\n--- REACHABLE HUBS USING DFS ---");

        Set<String> visited = new LinkedHashSet<>();

        network.dfs("HUB-A", visited);

        System.out.println("\nTotal Reachable Hubs: " + visited.size());
    }
}

Output:
--- LOGISTICS NETWORK ---
HUB-A -> [HUB-B, HUB-C]
HUB-B -> [HUB-D, HUB-E]
HUB-C -> [HUB-F]
HUB-D -> [HUB-G]
HUB-E -> [HUB-G]
HUB-F -> [HUB-H]
HUB-G -> [HUB-I]
HUB-H -> [HUB-I]
HUB-I -> [HUB-J]
HUB-J -> []

Shortest Route Using BFS:
[HUB-A, HUB-B, HUB-D, HUB-G, HUB-I, HUB-J]
Minimum Hops: 5

--- REACHABLE HUBS USING DFS ---
HUB-A HUB-B HUB-D HUB-G HUB-I HUB-J HUB-E HUB-C HUB-F HUB-H 
Total Reachable Hubs: 10

**EXPLANATION:**

The program creates a logistics network containing 10 hubs connected through direct routes. BFS successfully finds the shortest route from HUB-A to HUB-J as HUB-A → HUB-B → HUB-D → HUB-G → HUB-I → HUB-J, requiring only 5 hops. DFS visits all 10 hubs reachable from HUB-A without visiting any hub more than once.
The program uses **Graph, BFS, and DFS**. The adjacency list stores connections between logistics hubs. BFS uses a Queue to explore nearby hubs level by level and find the route with the minimum number of hops. DFS uses recursion to explore connected hubs deeply before moving to another route. Both BFS and DFS have a time complexity of **O(V + E)**, where V represents vertices and E represents edges. The space complexity is **O(V + E)** for graph storage and traversal.
