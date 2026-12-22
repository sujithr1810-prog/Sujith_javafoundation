package com.hexaware;

import java.util.HashSet;

public class day2set2task2 {

    static class Claim {
        String policyNumber;
        String incidentDate;

        Claim(String policyNumber, String incidentDate) {
            this.policyNumber = policyNumber;
            this.incidentDate = incidentDate;
        }
    }

    // Normalize case and remove spaces
    static String normalize(String value) {
        return value.replaceAll("\\s+", "").toUpperCase();
    }

    public static void main(String[] args) {

        Claim[] claims = {
            new Claim("POL-1001", "2026-12-01"),
            new Claim("POL-1002", "2026-12-02"),
            new Claim("pol-1001", "2026-12-01"),
            new Claim(" POL-1003 ", "2026-12-03"),
            new Claim("POL - 1001", "2026 - 12 - 01"),
            new Claim("pol-1002", "2026-12-02"),
            new Claim("POL-1004", "2026-12-04")
        };

        HashSet<String> claimSet = new HashSet<>();

        int duplicateCount = 0;

        System.out.println("--- INSURANCE CLAIM DUPLICATE DETECTION ---");

        for (Claim claim : claims) {

            String policy = normalize(claim.policyNumber);
            String date = normalize(claim.incidentDate);

            String key = policy + "|" + date;

            if (claimSet.add(key)) {

                System.out.println("Unique Claim: "
                        + claim.policyNumber + " | "
                        + claim.incidentDate);

            } else {

                System.out.println("Duplicate Claim: "
                        + claim.policyNumber + " | "
                        + claim.incidentDate);

                duplicateCount++;
            }
        }

        System.out.println("\nTotal Claims: " + claims.length);
        System.out.println("Unique Claims: " + claimSet.size());
        System.out.println("Duplicate Claims: " + duplicateCount);

        System.out.println("\nCollision Handling:");
        System.out.println("HashSet handles hash collisions using equals().");
    }
}

Output:
--- INSURANCE CLAIM DUPLICATE DETECTION ---
Unique Claim: POL-1001 | 2026-12-01
Unique Claim: POL-1002 | 2026-12-02
Duplicate Claim: pol-1001 | 2026-12-01
Unique Claim:  POL-1003  | 2026-12-03
Duplicate Claim: POL - 1001 | 2026 - 12 - 01
Duplicate Claim: pol-1002 | 2026-12-02
Unique Claim: POL-1004 | 2026-12-04

Total Claims: 7
Unique Claims: 4
Duplicate Claims: 3

Collision Handling:
HashSet handles hash collisions using equals().

**EXPLANATION:**

The program processes 7 insurance claims and identifies 4 unique claims and 3 duplicate claims. It detects duplicates even when policy numbers or incident dates contain different letter cases or extra spaces. For example, `POL-1001` and `pol-1001` are treated as the same policy number. The program successfully identifies all duplicate submissions.
The program uses **HashSet and Hashing** for duplicate detection. Before storing claims, it normalizes the policy number and incident date by removing spaces and converting letters to uppercase. HashSet stores only unique keys and uses `hashCode()` and `equals()` to handle hash collisions. The average time complexity is **O(n)** for processing all claims, and the space complexity is **O(n)**.
