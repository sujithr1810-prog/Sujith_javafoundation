package com.hexaware;
import java.util.HashSet;
import java.util.Objects;
import java.util.Scanner;

public class DoubleBookingDetection {

    static class AppointmentKey {
        String patientId;
        String slot;

        AppointmentKey(String patientId, String slot) {
            this.patientId = patientId;
            this.slot = slot;
        }

        @Override
        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }

            if (!(obj instanceof AppointmentKey)) {
                return false;
            }

            AppointmentKey other = (AppointmentKey) obj;

            return patientId.equals(other.patientId)
                    && slot.equals(other.slot);
        }

        @Override
        public int hashCode() {
            return Objects.hash(patientId, slot);
        }
    }

    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);

        HashSet<AppointmentKey> appointments = new HashSet<>();

        System.out.print("Enter number of appointments: ");
        int n = sc.nextInt();
        sc.nextLine();

        boolean duplicateFound = false;

        for (int i = 0; i < n; i++) {
            System.out.println("\nEnter appointment " + (i + 1) + " details:");

            System.out.print("Patient ID: ");
            String patientId = sc.nextLine();

            System.out.print("Appointment Slot (HH:MM): ");
            String slot = sc.nextLine();

            AppointmentKey key = new AppointmentKey(patientId, slot);

            if (appointments.contains(key)) {
                System.out.println("Double Booking Detected!");
                System.out.println("Patient ID: " + patientId);
                System.out.println("Appointment Slot: " + slot);
                duplicateFound = true;
            } else {
                appointments.add(key);
                System.out.println("Appointment Added Successfully.");
            }
        }

        if (!duplicateFound) {
            System.out.println("\nNo Double Bookings Found.");
        }

        System.out.println("\nData Structure Used: HashSet");
        System.out.println("Average Time Complexity: O(1) per lookup");
        System.out.println("Overall Average Time Complexity: O(n)");
        System.out.println("Space Complexity: O(n)");

        sc.close();
    }
}
OUTPUT:
Enter number of appointments: 4

Patient ID: P101
Appointment Slot (HH:MM): 09:00

Patient ID: P102
Appointment Slot (HH:MM): 10:00

Patient ID: P101
Appointment Slot (HH:MM): 09:00

Patient ID: P103
Appointment Slot (HH:MM): 11:00

**EXPLANATION:**

Based on the given input, 4 appointments were entered. The first appointment for patient P101 at 09:00 was added successfully. The second appointment for P102 at 10:00 was also added successfully. When P101 was entered again for the same 09:00 slot, the program detected a double booking and displayed "Double Booking Detected!". The appointment for P103 at 11:00 was added successfully.
The program uses a **HashSet** to detect duplicate appointments based on both Patient ID and Appointment Slot. The `equals()` method compares these two values, while `hashCode()` helps the HashSet identify matching entries. HashSet provides O(1) average-time lookup, making the overall average time complexity O(n) for n appointments. The space complexity is O(n).
