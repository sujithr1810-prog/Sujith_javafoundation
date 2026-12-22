package com.hexaware;

public class day2set3task5 {

    public static boolean isPalindrome(String route) {

        String[] hubs = route.split("\\s*(?:->|,)\\s*");

        int left = 0;
        int right = hubs.length - 1;

        while (left < right) {

            String first = hubs[left]
                    .replaceAll("[^a-zA-Z0-9]", "")
                    .toUpperCase();

            String last = hubs[right]
                    .replaceAll("[^a-zA-Z0-9]", "")
                    .toUpperCase();

            if (!first.equals(last)) {
                return false;
            }

            left++;
            right--;
        }

        return true;
    }

    public static void main(String[] args) {

        String route1 = "HUB-A -> HUB-B -> HUB-C -> HUB-B -> HUB-A";
        String route2 = "HUB-A -> HUB-B -> HUB-C -> HUB-D";

        System.out.println("--- DELIVERY ROUTE PALINDROME CHECK ---");

        System.out.println("Route 1: " + route1);

        if (isPalindrome(route1)) {
            System.out.println("Result: Palindrome Route");
        } else {
            System.out.println("Result: Not a Palindrome Route");
        }

        System.out.println();

        System.out.println("Route 2: " + route2);

        if (isPalindrome(route2)) {
            System.out.println("Result: Palindrome Route");
        } else {
            System.out.println("Result: Not a Palindrome Route");
        }
    }
}

Output:
--- DELIVERY ROUTE PALINDROME CHECK ---
Route 1: HUB-A -> HUB-B -> HUB-C -> HUB-B -> HUB-A
Result: Palindrome Route

Route 2: HUB-A -> HUB-B -> HUB-C -> HUB-D
Result: Not a Palindrome Route

  **EXPLANATION:**

The program checks whether a delivery route is a palindrome using the Two Pointer technique. Route 1 (HUB-A → HUB-B → HUB-C → HUB-B → HUB-A) is identified as a palindrome because the hub codes are the same in forward and reverse order. Route 2 (HUB-A → HUB-B → HUB-C → HUB-D) is not a palindrome because the first and last hub codes do not match.
The Two Pointer algorithm uses one pointer at the beginning and another at the end of the route. It compares both hub codes and moves towards the center. It ignores case differences and separators while comparing. The time complexity is **O(n)** and the space complexity is **O(n)** because the route is split into an array of hub codes.
