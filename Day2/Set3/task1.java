package com.hexaware;

class HubNode {
    String hubCode;
    HubNode left, right;

    HubNode(String hubCode) {
        this.hubCode = hubCode;
        left = right = null;
    }
}

public class day2set3task1 {

    HubNode root;

    // Insert hub code
    HubNode insert(HubNode root, String code) {

        if (root == null) {
            return new HubNode(code);
        }

        if (code.compareTo(root.hubCode) < 0) {
            root.left = insert(root.left, code);
        } else if (code.compareTo(root.hubCode) > 0) {
            root.right = insert(root.right, code);
        }

        return root;
    }

    // Search hub code
    boolean search(HubNode root, String code) {

        if (root == null) {
            return false;
        }

        if (root.hubCode.equals(code)) {
            return true;
        }

        if (code.compareTo(root.hubCode) < 0) {
            return search(root.left, code);
        }

        return search(root.right, code);
    }

    // Inorder traversal
    void inorder(HubNode root) {

        if (root != null) {
            inorder(root.left);
            System.out.print(root.hubCode + " ");
            inorder(root.right);
        }
    }

    // Calculate tree height in levels
    int height(HubNode root) {

        if (root == null) {
            return 0;
        }

        return 1 + Math.max(height(root.left), height(root.right));
    }

    public static void main(String[] args) {

        day2set3task1 bst = new day2set3task1();

        String[] hubs = {
            "HUB50", "HUB30", "HUB70",
            "HUB20", "HUB40", "HUB60", "HUB80"
        };

        System.out.println("--- LOGISTICS HUB BST ---");

        for (String hub : hubs) {
            bst.root = bst.insert(bst.root, hub);
        }

        System.out.println("Inserted Hub Codes: " + hubs.length);

        System.out.println("\nInorder Traversal:");
        bst.inorder(bst.root);

        String searchHub = "HUB60";

        System.out.println("\n\nSearching Hub: " + searchHub);

        if (bst.search(bst.root, searchHub)) {
            System.out.println("Hub Found.");
        } else {
            System.out.println("Hub Not Found.");
        }

        System.out.println("\nBST Height: " + bst.height(bst.root));

        // Sorted input demonstration
        day2set3task1 sortedBST = new day2set3task1();

        String[] sortedHubs = {
            "HUB10", "HUB20", "HUB30",
            "HUB40", "HUB50"
        };

        for (String hub : sortedHubs) {
            sortedBST.root = sortedBST.insert(sortedBST.root, hub);
        }

        System.out.println("\n--- SORTED INPUT DEMONSTRATION ---");

        System.out.println("Sorted Hub Codes: ");

        for (String hub : sortedHubs) {
            System.out.print(hub + " ");
        }

        System.out.println("\nHeight of Sorted BST: "
                + sortedBST.height(sortedBST.root));

        System.out.println("\nEffect of Sorted Input:");
        System.out.println("Sorted input creates an unbalanced BST.");
    }
}

Output:

--- LOGISTICS HUB BST ---
Inserted Hub Codes: 7

Inorder Traversal:
HUB20 HUB30 HUB40 HUB50 HUB60 HUB70 HUB80 

Searching Hub: HUB60
Hub Found.

BST Height: 3

--- SORTED INPUT DEMONSTRATION ---
Sorted Hub Codes: 
HUB10 HUB20 HUB30 HUB40 HUB50 
Height of Sorted BST: 5

Effect of Sorted Input:
Sorted input creates an unbalanced BST.

  **EXPLANATION:**

The program inserts 7 hub codes into a Binary Search Tree (BST). The inorder traversal displays all hub codes in ascending order from HUB20 to HUB80. The search operation successfully finds HUB60. The height of the first BST is 3 levels. When 5 hub codes are inserted in sorted order, the tree height becomes 5, showing that sorted input creates an unbalanced BST.
The program uses a **Binary Search Tree (BST)** for hub storage and searching. Smaller hub codes are placed in the left subtree, and larger hub codes are placed in the right subtree. Inorder traversal produces sorted output. When input is sorted, each new node is added to the right side, making the tree unbalanced and increasing search time. Average insertion and search complexity is **O(log n)**, while worst-case complexity is **O(n)**.
