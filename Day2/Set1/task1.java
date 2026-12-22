package com.hexaware;

class Node {
    String category;
    Node left, right;

    Node(String category) {
        this.category = category;
        left = right = null;
    }
}

public class day2set1task1 {

    Node root;

    void insert(String category) {
        root = insertNode(root, category);
    }

    Node insertNode(Node root, String category) {

        if (root == null) {
            return new Node(category);
        }

        if (category.compareToIgnoreCase(root.category) < 0) {
            root.left = insertNode(root.left, category);
        } else if (category.compareToIgnoreCase(root.category) > 0) {
            root.right = insertNode(root.right, category);
        }

        return root;
    }

    boolean search(String category) {
        return searchNode(root, category);
    }

    boolean searchNode(Node root, String category) {

        if (root == null) {
            return false;
        }

        if (root.category.equalsIgnoreCase(category)) {
            return true;
        }

        if (category.compareToIgnoreCase(root.category) < 0) {
            return searchNode(root.left, category);
        }

        return searchNode(root.right, category);
    }

    void inorder(Node root) {
        if (root != null) {
            inorder(root.left);
            System.out.print(root.category + " ");
            inorder(root.right);
        }
    }

    void preorder(Node root) {
        if (root != null) {
            System.out.print(root.category + " ");
            preorder(root.left);
            preorder(root.right);
        }
    }

    void postorder(Node root) {
        if (root != null) {
            postorder(root.left);
            postorder(root.right);
            System.out.print(root.category + " ");
        }
    }

    public static void main(String[] args) {

        day2set1task1 bst = new day2set1task1();

        String[] categories = {
            "Electronics",
            "Clothing",
            "Books",
            "Furniture",
            "Mobiles",
            "Laptops",
            "Shoes",
            "Sports",
            "Home",
            "Kitchen",
            "Watches",
            "Toys",
            "Beauty",
            "Gaming",
            "Accessories"
        };

        System.out.println("Inserting 15 Product Categories:");

        for (String category : categories) {
            bst.insert(category);
            System.out.println(category + " inserted.");
        }

        System.out.println("\nInorder Traversal:");
        bst.inorder(bst.root);

        System.out.println("\n\nPreorder Traversal:");
        bst.preorder(bst.root);

        System.out.println("\n\nPostorder Traversal:");
        bst.postorder(bst.root);

        String searchCategory = "Electronics";

        System.out.println("\n\nSearching for: " + searchCategory);

        if (bst.search(searchCategory)) {
            System.out.println("Category Found.");
        } else {
            System.out.println("Category Not Found.");
        }

        System.out.println("\nTime Complexity:");
        System.out.println("Insertion: O(log n) average");
        System.out.println("Search: O(log n) average");
        System.out.println("Traversal: O(n)");
    }
}

Output:

Inserting 15 Product Categories:
Electronics inserted.
Clothing inserted.
Books inserted.
Furniture inserted.
Mobiles inserted.
Laptops inserted.
Shoes inserted.
Sports inserted.
Home inserted.
Kitchen inserted.
Watches inserted.
Toys inserted.
Beauty inserted.
Gaming inserted.
Accessories inserted.

Inorder Traversal:
Accessories Beauty Books Clothing Electronics Furniture Gaming Home Kitchen Laptops Mobiles Shoes Sports Toys Watches 

Preorder Traversal:
Electronics Clothing Books Beauty Accessories Furniture Mobiles Laptops Home Gaming Kitchen Shoes Sports Watches Toys 

Postorder Traversal:
Accessories Beauty Books Clothing Gaming Kitchen Home Laptops Toys Watches Sports Shoes Mobiles Furniture Electronics 

Searching for: Electronics
Category Found.

Time Complexity:
Insertion: O(log n) average
Search: O(log n) average
Traversal: O(n)

**EXPLANATION:**

Based on the program, 15 product categories were inserted into a Binary Search Tree (BST). The program displays three types of tree traversals: Inorder, Preorder, and Postorder. Inorder traversal displays the categories in alphabetical order, while Preorder and Postorder display them based on different node-visiting sequences. The program also searches for the category "Electronics" and displays "Category Found" because the category is present in the tree.
The program uses a **Binary Search Tree** to store and search product categories efficiently. During insertion, categories smaller alphabetically are placed on the left, and larger categories are placed on the right. The search operation follows the same rule to locate a category. In a balanced BST, insertion and searching take O(log n) time, while all three traversals take O(n) time because every node is visited once. In the worst case, insertion and searching can take O(n) time if the tree becomes unbalanced.
