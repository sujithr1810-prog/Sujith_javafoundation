package com.hexaware;

import java.util.HashMap;
import java.util.Map;

public class day2set3task2 {

    public static void main(String[] args) {

        HashMap<String, String> parcelMap = new HashMap<>();

        // Store parcel tracking numbers and their hubs
        parcelMap.put("TRK101", "Chennai");
        parcelMap.put("TRK102", "Coimbatore");
        parcelMap.put("TRK103", "Bangalore");
        parcelMap.put("TRK104", "Chennai");
        parcelMap.put("TRK105", "Mumbai");

        System.out.println("--- PARCEL TRACKING LOOKUP ---");

        for (Map.Entry<String, String> entry : parcelMap.entrySet()) {
            System.out.println(entry.getKey() + " -> " + entry.getValue());
        }

        // Search parcel
        String searchTracking = "TRK103";

        System.out.println("\nSearching Parcel: " + searchTracking);

        if (parcelMap.containsKey(searchTracking)) {
            System.out.println("Parcel Found at Hub: "
                    + parcelMap.get(searchTracking));
        } else {
            System.out.println("Parcel Not Found.");
        }

        // Detect duplicate scans
        HashMap<String, String> scannedParcels = new HashMap<>();

        String[][] scans = {
            {"TRK101", "Chennai"},
            {"TRK102", "Coimbatore"},
            {"TRK101", "Chennai"},
            {"TRK103", "Bangalore"},
            {"TRK102", "Coimbatore"},
            {"TRK101", "Mumbai"},
            {"TRK104", "Chennai"}
        };

        System.out.println("\n--- DUPLICATE SCAN DETECTION ---");

        for (String[] scan : scans) {

            String trackingNumber = scan[0];
            String hub = scan[1];

            if (scannedParcels.containsKey(trackingNumber + "|" + hub)) {

                System.out.println("Duplicate Scan: "
                        + trackingNumber + " at " + hub);

            } else {

                scannedParcels.put(trackingNumber + "|" + hub, hub);

                System.out.println("New Scan: "
                        + trackingNumber + " at " + hub);
            }
        }

        System.out.println("\nTotal Unique Scans: "
                + scannedParcels.size());

        System.out.println("Total Duplicate Scans: "
                + (scans.length - scannedParcels.size()));
    }
}

Output:
--- PARCEL TRACKING LOOKUP ---
TRK105 -> Mumbai
TRK104 -> Chennai
TRK101 -> Chennai
TRK103 -> Bangalore
TRK102 -> Coimbatore

Searching Parcel: TRK103
Parcel Found at Hub: Bangalore

--- DUPLICATE SCAN DETECTION ---
New Scan: TRK101 at Chennai
New Scan: TRK102 at Coimbatore
Duplicate Scan: TRK101 at Chennai
New Scan: TRK103 at Bangalore
Duplicate Scan: TRK102 at Coimbatore
New Scan: TRK101 at Mumbai
New Scan: TRK104 at Chennai

Total Unique Scans: 5
Total Duplicate Scans: 2

**EXPLANATION:**

The program stores 5 parcel tracking numbers with their respective hub locations using a HashMap. It successfully searches for parcel TRK103 and finds it at Bangalore. During duplicate scan detection, the program processes 7 scan records and identifies 5 unique scans and 2 duplicate scans. It also allows the same parcel to be scanned at a different hub without treating it as a duplicate.
The program uses **HashMap and Hashing** for parcel lookup and duplicate detection. The tracking number and hub name are combined to create a unique key. The `containsKey()` method checks whether the same parcel has already been scanned at the same hub. HashMap provides an average time complexity of **O(1)** for insertion and lookup, and the space complexity is **O(n)** for storing scan records.
