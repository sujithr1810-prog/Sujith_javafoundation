package com.hexaware;
import java.util.Arrays;
import java.util.Comparator;
import java.util.Scanner;

class DoctorSlot {
    int appointmentId;
    int start;
    int end;

    DoctorSlot(int appointmentId, int start, int end) {
        this.appointmentId = appointmentId;
        this.start = start;
        this.end = end;
    }
}

public class DoctorAppointmentDP {

    static int convertTime(String time) {
        String[] parts = time.split(":");
        return Integer.parseInt(parts[0]) * 60 +
               Integer.parseInt(parts[1]);
    }

    static DoctorSlot[] sortByEndTime(DoctorSlot[] appointments) {
        DoctorSlot[] sorted = appointments.clone();

        Arrays.sort(sorted, Comparator.comparingInt(a -> a.end));

        return sorted;
    }

    static int findPrevious(DoctorSlot[] appointments, int index) {
        int low = 0;
        int high = index - 1;
        int result = -1;

        while (low <= high) {
            int mid = (low + high) / 2;

            if (appointments[mid].end <= appointments[index].start) {
                result = mid;
                low = mid + 1;
            } else {
                high = mid - 1;
            }
        }

        return result;
    }

    static void dynamicProgramming(DoctorSlot[] appointments) {
        int n = appointments.length;

        int[] dp = new int[n];
        int[] previous = new int[n];

        for (int i = 0; i < n; i++) {
            previous[i] = findPrevious(appointments, i);

            int include = 1;

            if (previous[i] != -1) {
                include += dp[previous[i]];
            }

            int exclude = (i == 0) ? 0 : dp[i - 1];

            dp[i] = Math.max(include, exclude);
        }

        System.out.println("\nDynamic Programming Result");
        System.out.println("Maximum appointments: " + dp[n - 1]);

        System.out.print("Selected Appointment IDs: ");

        int i = n - 1;

        while (i >= 0) {
            int include = 1;

            if (previous[i] != -1) {
                include += dp[previous[i]];
            }

            int exclude = (i == 0) ? 0 : dp[i - 1];

            if (include > exclude) {
                System.out.print(appointments[i].appointmentId + " ");
                i = previous[i];
            } else {
                i--;
            }
        }

        System.out.println();
    }

    static void greedyApproach(DoctorSlot[] appointments) {
        int count = 0;
        int lastEnd = -1;

        System.out.println("\nGreedy Approach Result");
        System.out.print("Selected Appointment IDs: ");

        for (DoctorSlot appointment : appointments) {
            if (appointment.start >= lastEnd) {
                System.out.print(appointment.appointmentId + " ");
                lastEnd = appointment.end;
                count++;
            }
        }

        System.out.println();
        System.out.println("Maximum appointments: " + count);
    }

    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);

        System.out.print("Enter number of appointments: ");
        int n = sc.nextInt();
        sc.nextLine();

        if (n <= 0) {
            System.out.println("Invalid number of appointments.");
            sc.close();
            return;
        }

        DoctorSlot[] appointments = new DoctorSlot[n];

        for (int i = 0; i < n; i++) {
            System.out.println("\nEnter Appointment " + (i + 1));

            System.out.print("Appointment ID: ");
            int id = sc.nextInt();
            sc.nextLine();

            System.out.print("Start Time (HH:MM): ");
            String startTime = sc.nextLine();

            System.out.print("End Time (HH:MM): ");
            String endTime = sc.nextLine();

            int start = convertTime(startTime);
            int end = convertTime(endTime);

            if (start < 0 || start >= 1440 || end <= start || end > 1440) {
                System.out.println("Invalid appointment time.");
                sc.close();
                return;
            }

            appointments[i] = new DoctorSlot(id, start, end);
        }

        DoctorSlot[] sorted = sortByEndTime(appointments);

        System.out.println("\nAppointments Sorted by Ending Time:");

        for (DoctorSlot appointment : sorted) {
            System.out.println("Appointment ID: " + appointment.appointmentId +
                    ", Start: " + appointment.start +
                    ", End: " + appointment.end);
        }

        dynamicProgramming(sorted);
        greedyApproach(sorted);

        System.out.println("\nComplexity Comparison");
        System.out.println("Dynamic Programming: O(n log n)");
        System.out.println("Greedy Approach: O(n log n)");
        System.out.println("Both methods find the maximum number of appointments.");

        sc.close();
    }
}
OUTPUT:
Enter number of appointments: 5

Enter Appointment 1
Appointment ID: 101
Start Time (HH:MM): 09:00
End Time (HH:MM): 10:00

Enter Appointment 2
Appointment ID: 102
Start Time (HH:MM): 09:30
End Time (HH:MM): 11:00

Enter Appointment 3
Appointment ID: 103
Start Time (HH:MM): 10:00
End Time (HH:MM): 11:00

Enter Appointment 4
Appointment ID: 104
Start Time (HH:MM): 11:00
End Time (HH:MM): 12:30

Enter Appointment 5
Appointment ID: 105
Start Time (HH:MM): 11:30
End Time (HH:MM): 13:00

Appointments Sorted by Ending Time:
Appointment ID: 101, Start: 540, End: 600
Appointment ID: 103, Start: 600, End: 660
Appointment ID: 102, Start: 570, End: 660
Appointment ID: 104, Start: 660, End: 750
Appointment ID: 105, Start: 690, End: 780

Dynamic Programming Result
Maximum appointments: 3
Selected Appointment IDs: 104 103 101

Greedy Approach Result
Selected Appointment IDs: 101 103 104
Maximum appointments: 3

Complexity Comparison
Dynamic Programming: O(n log n)
Greedy Approach: O(n log n)
Both methods find the maximum number of appointments.

**EXPLANATION:**

Based on the given input, 5 doctor appointments were entered and sorted according to their ending times. The Dynamic Programming approach selected appointments 101, 103, and 104, while the Greedy approach selected the same appointments in the order 101, 103, and 104 (the DP output displays them in reverse order). Both approaches successfully selected a maximum of 3 non-overlapping appointments. For example, appointment 101 ends at 10:00, and appointment 103 starts at 10:00, so both can be scheduled.
The program uses **Dynamic Programming** to compare the maximum number of appointments obtained by including or excluding each appointment. The **Greedy approach** selects the appointment that finishes earliest and then chooses the next compatible appointment. Sorting takes O(n log n) time. The DP approach takes O(n log n) overall because it uses binary search to find previous compatible appointments, while the Greedy approach takes O(n) after sorting. Both approaches use O(n) additional space in this implementation.
