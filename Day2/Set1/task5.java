package com.hexaware;

public class day2set1task5 {

    public static void main(String[] args) {

        int[] orderValues = {10, 20, 30, 40, 50, 60, 70, 80};
        int giftCardValue = 90;

        int left = 0;
        int right = orderValues.length - 1;

        System.out.println("Order Values:");

        for (int value : orderValues) {
            System.out.print(value + " ");
        }

        System.out.println("\n\nGift Card Value: " + giftCardValue);

        System.out.println("\nMatching Pairs:");

        boolean found = false;

        while (left < right) {

            int sum = orderValues[left] + orderValues[right];

            if (sum == giftCardValue) {

                System.out.println(orderValues[left] + " + "
                        + orderValues[right] + " = " + giftCardValue);

                found = true;
                left++;
                right--;

            } else if (sum < giftCardValue) {

                left++;

            } else {

                right--;
            }
        }

        if (!found) {
            System.out.println("No matching pairs found.");
        }
    }
}

output:
Order Values:
10 20 30 40 50 60 70 80 

Gift Card Value: 90

Matching Pairs:
10 + 80 = 90
20 + 70 = 90
30 + 60 = 90
40 + 50 = 90

  **EXPLANATION:**

The program checks 8 sorted order values against the gift-card value of 90. It successfully identifies 4 matching pairs: (10, 80), (20, 70), (30, 60), and (40, 50). All four pairs add up to the target value of 90.
The program uses the **Two Pointer Technique**. The left pointer starts from the beginning, and the right pointer starts from the end. If their sum is smaller than the target, the left pointer moves forward. If the sum is greater, the right pointer moves backward. If the sum matches, the pair is printed and both pointers move. The time complexity is **O(n)** and the space complexity is **O(1)**.
