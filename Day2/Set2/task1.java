package com.hexaware;

class ClaimNode {
    int claimId;
    ClaimNode left, right;

    ClaimNode(int claimId) {
        this.claimId = claimId;
        left = right = null;
    }
}

public class day2set2task1 {

    ClaimNode root;

    // Insert claim ID
    ClaimNode insert(ClaimNode root, int claimId) {

        if (root == null) {
            return new ClaimNode(claimId);
        }

        if (claimId < root.claimId) {
            root.left = insert(root.left, claimId);
        } else if (claimId > root.claimId) {
            root.right = insert(root.right, claimId);
        } else {
            System.out.println("Duplicate Claim ID: " + claimId);
        }

        return root;
    }

    // Search claim ID
    boolean search(ClaimNode root, int claimId) {

        if (root == null) {
            return false;
        }

        if (root.claimId == claimId) {
            return true;
        }

        if (claimId < root.claimId) {
            return search(root.left, claimId);
        }

        return search(root.right, claimId);
    }

    // Inorder traversal
    void inorder(ClaimNode root) {
        if (root != null) {
            inorder(root.left);
            System.out.print(root.claimId + " ");
            inorder(root.right);
        }
    }

    // Preorder traversal
    void preorder(ClaimNode root) {
        if (root != null) {
            System.out.print(root.claimId + " ");
            preorder(root.left);
            preorder(root.right);
        }
    }

    // Postorder traversal
    void postorder(ClaimNode root) {
        if (root != null) {
            postorder(root.left);
            postorder(root.right);
            System.out.print(root.claimId + " ");
        }
    }

    public static void main(String[] args) {

        day2set2task1 bst = new day2set2task1();

        int[] claims = {105, 102, 108, 101, 104, 107, 110, 103, 106, 109};

        System.out.println("--- INSURANCE CLAIM BST ---");

        for (int id : claims) {
            bst.root = bst.insert(bst.root, id);
        }

        // Duplicate test
        bst.root = bst.insert(bst.root, 105);

        System.out.println("\nInorder Traversal:");
        bst.inorder(bst.root);

        System.out.println("\n\nPreorder Traversal:");
        bst.preorder(bst.root);

        System.out.println("\n\nPostorder Traversal:");
        bst.postorder(bst.root);

        // Search test
        int searchId = 107;

        System.out.println("\n\nSearching Claim ID: " + searchId);

        if (bst.search(bst.root, searchId)) {
            System.out.println("Claim ID Found.");
        } else {
            System.out.println("Claim ID Not Found.");
        }

        // Empty tree test
        day2set2task1 emptyBST = new day2set2task1();

        System.out.println("\nSearching in Empty BST:");

        if (!emptyBST.search(emptyBST.root, 101)) {
            System.out.println("Claim ID Not Found.");
        }

        System.out.println("\nInorder Traversal of Empty BST:");
        emptyBST.inorder(emptyBST.root);
    }
}

Output:
--- INSURANCE CLAIM BST ---
Duplicate Claim ID: 105

Inorder Traversal:
101 102 103 104 105 106 107 108 109 110 

Preorder Traversal:
105 102 101 104 103 108 107 106 110 109 

Postorder Traversal:
101 103 104 102 106 107 109 110 108 105 

Searching Claim ID: 107
Claim ID Found.

Searching in Empty BST:
Claim ID Not Found.

Inorder Traversal of Empty BST:

**EXPLANATION:**

The program inserts 10 unique claim IDs into a Binary Search Tree (BST). When claim ID 105 is inserted again, the program detects the duplicate and rejects it. The inorder traversal displays claim IDs in ascending order from 101 to 110. Preorder and postorder display the claims in different traversal sequences. The search operation successfully finds claim ID 107, while searching an empty BST returns "Claim ID Not Found."
The program uses a **Binary Search Tree (BST)**. Smaller claim IDs are stored in the left subtree, and larger claim IDs are stored in the right subtree. Inorder traversal visits left, root, and right, producing sorted claim IDs. Preorder visits root, left, and right, while postorder visits left, right, and root. Average insertion and search complexity is **O(log n)**, while all three traversals take **O(n)** time.
