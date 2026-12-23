# Set 3 – Hospital Appointment Booking Application

**Business Scenario:** A hospital group wants a mobile application for booking, rescheduling and cancelling doctor appointments, with reminder notifications.

---

## 1. Product Vision Statement & Scrum Roles

### Product Vision Statement (Geoffrey Moore Format)
> **For** patients of the hospital group  
> **Who** find phone and counter booking slow,  
> **The** *CareSlot* Hospital Appointment App  
> **Is a** mobile appointment booking application  
> **That** lets them book, reschedule and cancel doctor appointments in a few taps, with timely reminders.  
> **Unlike** manual booking by phone or at the counter,  
> **Our product** shows live slot availability, which helps reduce double bookings, missed appointments and front-desk workload.

### Stakeholders & Scrum Role Mapping

| Stakeholder | Interest | Scrum role mapping |
| --- | --- | --- |
| Hospital digital product manager | Owns the backlog and priorities | Product Owner |
| Agile project lead | Facilitates events and removes blockers | Scrum Master |
| Mobile and backend developers | Build the app and APIs | Developer |
| UI/UX designer | Designs screens | Developer |
| QA tester | Tests acceptance criteria | Developer |
| IT and integration team | Connects hospital systems and SMS service | Developer |
| Hospital management | Funds the project | Customer |
| Patients | Book and manage appointments | Customer |
| Doctors | Manage availability | Customer |
| Receptionists | Manage daily schedules | Customer |

---

## 2. Epics & User Stories

### Epics
- **Epic 1:** Booking
- **Epic 2:** Rescheduling and Cancellation
- **Epic 3:** Reminders
- **Epic 4:** Doctor Schedule Management

### Initial 14 User Stories (`As a / I want / so that` format)

These first drafts are reviewed in section 3.

| ID | Epic | Draft user story |
| --- | --- | --- |
| **US01** | Booking | As a **patient**, I want to **search doctors by speciality and branch**, so that **I can choose the right doctor**. |
| **US02** | Booking | As a **patient**, I want to **see slots quickly**, so that **booking is easy**. |
| **US03** | Booking | As a **patient**, I want to **book an available slot**, so that **my consultation is confirmed**. |
| **US04** | Booking | As a **patient**, I want to **view my upcoming appointments**, so that **I can keep track of them**. |
| **US05** | Rescheduling and Cancellation | As a **patient**, I want to **cancel my booking from US03 and book again**, so that **I can change the time**. |
| **US06** | Rescheduling and Cancellation | As a **patient**, I want to **cancel or reschedule easily**, so that **I save time**. |
| **US07** | Rescheduling and Cancellation | As a **receptionist**, I want **freed slots to reopen automatically**, so that **other patients can book them**. |
| **US08** | Reminders | As a **patient**, I want **a confirmation notification after booking**, so that **I know it succeeded**. |
| **US09** | Reminders | As a **patient**, I want **reminders at the right time**, so that **I do not miss my visit**. |
| **US10** | Reminders | As a **patient**, I want **reminders the way I like**, so that **I notice them**. |
| **US11** | Doctor Schedule Management | As a **doctor**, I want **a good schedule screen**, so that **I can manage my time**. |
| **US12** | Doctor Schedule Management | As a **doctor**, I want to **block leave dates**, so that **patients cannot book them**. |
| **US13** | Doctor Schedule Management | As a **receptionist**, I want to **view each doctor’s daily schedule**, so that **I can manage arrivals**. |
| **US14** | Doctor Schedule Management | As a **patient**, I want to **be told about leave added in US12**, so that **I can rebook**. |

---

## 3. INVEST Checklist Review & Story Rewrites

INVEST means **I**ndependent, **N**egotiable, **V**aluable, **E**stimable, **S**mall, **T**estable.

### INVEST Evaluation Table

| ID | I | N | V | E | S | T | Result |
| --- | --- | --- | --- | --- | --- | --- | --- |
| US01 | Pass | Pass | Pass | Pass | Pass | Pass | Keep |
| US02 | Pass | Pass | Pass | Pass | Pass | Fail | Rewrite |
| US03 | Pass | Pass | Pass | Pass | Pass | Pass | Keep |
| US04 | Pass | Pass | Pass | Pass | Pass | Pass | Keep |
| US05 | Fail | Pass | Pass | Pass | Pass | Pass | Rewrite |
| US06 | Fail | Pass | Pass | Pass | Pass | Fail | Rewrite |
| US07 | Pass | Pass | Pass | Pass | Pass | Pass | Keep |
| US08 | Pass | Pass | Pass | Pass | Pass | Pass | Keep |
| US09 | Pass | Pass | Pass | Pass | Pass | Fail | Rewrite |
| US10 | Pass | Pass | Pass | Pass | Pass | Fail | Rewrite |
| US11 | Pass | Pass | Pass | Fail | Fail | Fail | Rewrite |
| US12 | Pass | Pass | Pass | Pass | Pass | Pass | Keep |
| US13 | Pass | Pass | Pass | Pass | Pass | Pass | Keep |
| US14 | Fail | Pass | Pass | Pass | Pass | Pass | Rewrite |

### Rewritten Stories

| ID | New story | What was fixed |
| --- | --- | --- |
| US02 | As a patient, I want to see a doctor’s free slots for a chosen date within 3 seconds, so that I can pick a time. | Measurable |
| US05 | As a patient, I want to move a confirmed appointment to another free slot in one step, so that I keep my old slot until the new one is confirmed. | No longer tied to US03 |
| US06 | As a patient, I want to cancel a confirmed appointment up to 2 hours before it starts, so that I am not marked as a no-show. | One function with a clear rule |
| US09 | As a patient, I want a reminder 24 hours and 2 hours before my appointment, so that I do not miss it. | Exact timing |
| US10 | As a patient, I want to choose push, SMS or both for reminders, so that I receive them on my preferred channel. | Clear options |
| US11 | As a doctor, I want to set my weekly working hours and slot length, so that patients see only times I am available. | Small and specific |
| US14 | As a patient, I want a notification when my doctor becomes unavailable for my appointment, so that I can rebook. | No longer tied to US12 |

Stories still share data, but each can now be built and tested on its own using sample appointments.

---

## 4. Acceptance Criteria (Given / When / Then)

Assumption: cancellation is allowed up to 2 hours before the appointment.

### US03: Book an appointment

**Scenario 1: Successful booking**

- **Given** a logged-in patient and a free 10:00 slot with Dr. Priya
- **When** the patient selects the slot and taps Confirm
- **Then** the appointment is saved, the slot shows as booked and an appointment ID is displayed

**Scenario 2: Slot already taken**

- **Given** patient A is viewing the 10:00 slot as free, and patient B has just booked it
- **When** patient A taps Confirm
- **Then** no appointment is created for A, the message “This slot has just been taken” appears and the slot list refreshes

**Scenario 3: Past slot**

- **Given** a slot whose start time has passed
- **When** the patient tries to book it
- **Then** the booking is rejected with a message to choose a future slot

### US06: Cancel an appointment

**Scenario 1: Successful cancellation**

- **Given** a confirmed appointment more than 2 hours away
- **When** the patient taps Cancel and confirms
- **Then** the status changes to Cancelled and the patient sees a confirmation

**Scenario 2: Too late to cancel**

- **Given** a confirmed appointment less than 2 hours away
- **When** the patient tries to cancel
- **Then** the appointment stays confirmed and the app asks the patient to call the front desk

**Scenario 3: Already cancelled**

- **Given** an appointment already cancelled on another device
- **When** the patient taps Cancel
- **Then** the app shows “Already cancelled” and refreshes the list

### US07: Reopen a cancelled slot

- **Given** a future booked slot on a day the doctor is available
- **When** its appointment is cancelled
- **Then** the slot appears as free to other patients and the receptionist’s schedule updates

---

## 5. Backlog Prioritisation (Value vs Effort) & Planning Poker Estimation

### Reference Story Justification
- **Reference Story:** **US04 (View my appointments)** = **2 Story Points**
- **Justification:** It is well understood, mainly needs a simple list screen and a read-only API, and has no external dependency, so other stories can be compared against it.

### Business value versus effort

Value is scored 1–10. Effort is in story points.

| Group | Rule | Stories |
| --- | --- | --- |
| Quick wins | Value 7 or more, 3 points or fewer | US01, US04, US06, US07, US08, US12 |
| Major items | Value 7 or more, 5 points or more | US02, US03, US05, US09, US11 |
| Fill-ins | Value 6 or less, 3 points or fewer | US10, US13 |
| Do later | Value 6 or less, 5 points or more | US14 |

### Prioritised backlog

The order follows value and effort, adjusted for dependencies. For example, doctors’ hours must exist before real slots can be booked.

| Rank | ID | Short title | Value | Points | Priority | Sprint |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | US11 | Set working hours | 9 | 5 | Highest | 1 |
| 2 | US01 | Search doctors | 8 | 3 | Highest | 1 |
| 3 | US02 | View free slots | 9 | 5 | Highest | 1 |
| 4 | US03 | Book appointment | 10 | 8 | Highest | 1 |
| 5 | US06 | Cancel appointment | 9 | 3 | High | 2 |
| 6 | US07 | Reopen freed slot | 8 | 2 | High | 2 |
| 7 | US05 | Reschedule appointment | 8 | 5 | High | 2 |
| 8 | US09 | Send reminders | 8 | 5 | High | 2 |
| 9 | US08 | Booking confirmation | 7 | 2 | High | 2 |
| 10 | US04 | View my appointments | 7 | 2 | High | 2 |
| 11 | US12 | Block leave | 7 | 3 | Medium | 3 |
| 12 | US13 | Daily schedule view | 6 | 3 | Medium | 3 |
| 13 | US14 | Unavailability alert | 6 | 5 | Medium | 3 |
| 14 | US10 | Choose reminder channel | 4 | 3 | Low | 3 |

Total: 54 points. Sprint 1 has 21, Sprint 2 has 19 and Sprint 3 has 14.

### Planning Poker round

Each developer picks a card (1, 2, 3, 5, 8, 13) in secret, and all reveal together. The highest and lowest voters explain, then everyone votes again. The reference story is US04 = 2 points. The round below is an illustrative sample.

| Story | Dev A | Dev B | Dev C | Discussion | Final |
| --- | --- | --- | --- | --- | --- |
| US03 Book | 5 | 8 | 13 | C raised double-booking protection; A had counted only the screen | 8 |
| US06 Cancel | 3 | 3 | 2 | Cut-off rule needs testing | 3 |
| US09 Reminders | 3 | 8 | 5 | B raised scheduling and failed messages; team agreed to reuse a notification service | 5 |

### Story point versus hour

| Story point | Hour |
| --- | --- |
| Relative size compared with other stories | Actual clock time |
| Covers effort, complexity and uncertainty | Covers duration only |
| Agreed by the whole team | Varies with the person doing the work |
| Used for sprint forecasting through velocity | Used for time tracking and schedules |

An 8-point story is expected to be much bigger than a 2-point story, but it does not mean 8 hours.

---

## 6. Definition of Ready (DoR) & Definition of Done (DoD)

### Definition of Ready (DoR)
Before a user story is pulled into a Sprint, it must meet all of the following:
1. Story is written as “As a…, I want…, so that…”.
2. Story is linked to an epic.
3. Acceptance criteria are written and understood.
4. Story passes INVEST.
5. Story is estimated at 8 points or fewer.
6. Dependencies are identified and not blocking.
7. Screen design and data needs are available.
8. Product Owner has set the priority.

### Definition of Done (DoD)
A user story is considered **Done** only when all of the following are complete:
1. Code is peer reviewed and merged.
2. Unit and integration tests pass.
3. All acceptance criteria pass.
4. App is tested on Android and iOS.
5. No critical or high defects remain open.
6. Patient data security checks pass.
7. Build is deployed to the test environment.
8. Product Owner accepts the story.

---

## 7. JIRA Board

### Backlog published in JIRA

The space **Hospital Appointment App** (key HAB) holds 4 epics and 14 user stories. HAB Sprint 1 contains US11, US01, US02 and US03 (21 points), and the other 10 stories are in the backlog in priority order.

![Screenshot 1](hospital%201.jpg)

![Screenshot 2](hospital%202.jpg)

![Screenshot 3](hospital%203.jpg)

![Screenshot 4](hospital%204.jpg)
