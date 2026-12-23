# Set 2 – Insurance Claims Portal

**Business Scenario:** An insurer is building a self-service portal where customers lodge claims, upload documents and track settlement status.

---

## 1. Product Vision & Waterfall vs Agile

### Product Vision Statement (Geoffrey Moore Format)
> **For** insurance customers  
> **Who** need to make a claim without branch visits, paperwork and repeated phone calls,  
> **The** *ClaimEase* Insurance Claims Portal  
> **Is a** self-service web portal  
> **That** lets them lodge claims, upload documents and track settlement status.  
> **Unlike** manual, form-based claim handling,  
> **Our product** shows the progress of every claim and notifies the customer at each key decision.

### Waterfall vs Agile

| Point | Waterfall | Agile |
|---|---|---|
| Requirements | Fixed at the start | Refined every sprint |
| Delivery | One release at the end | Working increment every sprint |
| Feedback | Late, mainly at acceptance testing | Early, at every Sprint Review |
| Change | Costly | Expected and planned for |
| Risk | Problems surface late | Problems surface early |

**Why Agile suits this programme:** Claim rules and document needs differ by claim type and can change with regulation. Agile lets the insurer release motor claim registration first, learn from customers and claim handlers, and then add health claims, tracking and notifications in later sprints.

---

## 2. Epics & User Stories

### Epics
- **Epic 1:** Claim Registration
- **Epic 2:** Document Upload
- **Epic 3:** Claim Tracking
- **Epic 4:** Settlement Notifications

### Initial 12 User Stories
| ID | Epic | User Story |
|---|---|---|
| **US-01** | Claim Registration | As a **customer**, I want **to view my active policies after signing in**, so that **I can choose the policy to claim on**. |
| **US-02** | Claim Registration | As a **customer**, I want **to register a motor or health claim with all its details**, so that **my claim can be processed**. |
| **US-03** | Claim Registration | As a **customer**, I want **to save an incomplete claim as a draft**, so that **I can finish it later**. |
| **US-04** | Claim Registration | As a **customer**, I want **to receive a claim reference number after submitting**, so that **I have proof of my claim**. |
| **US-05** | Document Upload | As a **customer**, I want **to upload, preview, replace and delete my claim documents**, so that **my evidence is complete and correct**. |
| **US-06** | Document Upload | As a **customer**, I want **to see a checklist of documents needed for my claim type**, so that **I do not miss any**. |
| **US-07** | Document Upload | As a **customer**, I want **to upload an extra document requested by the claim handler**, so that **my claim is not delayed**. |
| **US-08** | Claim Tracking | As a **customer**, I want **to view a list of my claims with their current status**, so that **I know where each one stands**. |
| **US-09** | Claim Tracking | As a **customer**, I want **to view a dated status timeline for a claim**, so that **I can follow its progress**. |
| **US-10** | Settlement Notifications | As a **customer**, I want **to be notified when my claim is approved or rejected**, so that **I know the decision quickly**. |
| **US-11** | Settlement Notifications | As a **customer**, I want **to view the settlement amount and deductions**, so that **I understand what I will be paid**. |
| **US-12** | Settlement Notifications | As a **customer**, I want **to be notified when the settlement payment is released**, so that **I can check my bank account**. |

---

## 3. INVEST Review & Vertical Splitting

*(I = Independent, N = Negotiable, V = Valuable, E = Estimable, S = Small, T = Testable)*

| ID | I | N | V | E | S | T | Result |
|---|---|---|---|---|---|---|---|
| US-01 | Pass | Pass | Pass | Pass | Pass | Pass | Keep |
| US-02 | Pass | Pass | Pass | Fail | Fail | Pass | Too large, split |
| US-03 | Pass | Pass | Pass | Pass | Pass | Pass | Keep |
| US-04 | Pass | Pass | Pass | Pass | Pass | Pass | Keep |
| US-05 | Pass | Pass | Pass | Fail | Fail | Pass | Too large, split |
| US-06 | Pass | Pass | Pass | Pass | Pass | Pass | Keep |
| US-07 | Pass | Pass | Pass | Pass | Pass | Pass | Keep |
| US-08 | Pass | Pass | Pass | Pass | Pass | Pass | Keep |
| US-09 | Pass | Pass | Pass | Pass | Pass | Pass | Keep |
| US-10 | Pass | Pass | Pass | Pass | Pass | Pass | Keep |
| US-11 | Pass | Pass | Pass | Pass | Pass | Pass | Keep |
| US-12 | Pass | Pass | Pass | Pass | Pass | Pass | Keep |

### Vertical Splits
- **US-02** is split by claim type into **US-02A** (motor) and **US-02B** (health).
- **US-05** is split by user action into **US-05A** (upload) and **US-05B** (replace or delete).

Each new story covers screen, validation, service and storage, so it delivers something the customer can use. Splitting into “build the screen”, “build the API” and “create the table” would be a layer split, where no single part is usable.

### Final Backlog (14 Stories)
| ID | Epic | User Story |
|---|---|---|
| **US-01** | Claim Registration | As a **customer**, I want **to view my active policies after signing in**, so that **I can choose the policy to claim on**. |
| **US-02A** | Claim Registration | As a **customer**, I want **to register a motor claim with policy, incident date and description**, so that **my vehicle damage can be assessed**. |
| **US-02B** | Claim Registration | As a **customer**, I want **to register a health claim with hospital name, admission date and bill amount**, so that **my medical expenses can be assessed**. |
| **US-03** | Claim Registration | As a **customer**, I want **to save an incomplete claim as a draft**, so that **I can finish it later**. |
| **US-04** | Claim Registration | As a **customer**, I want **to receive a claim reference number after submitting**, so that **I have proof of my claim**. |
| **US-05A** | Document Upload | As a **customer**, I want **to upload a PDF or JPG document of up to 5 MB and see it listed on my claim**, so that **the handler can review it**. |
| **US-05B** | Document Upload | As a **customer**, I want **to replace or delete a document before review starts**, so that **I can correct a wrong upload**. |
| **US-06** | Document Upload | As a **customer**, I want **to see a checklist of documents needed for my claim type**, so that **I do not miss any**. |
| **US-07** | Document Upload | As a **customer**, I want **to upload an extra document requested by the claim handler**, so that **my claim is not delayed**. |
| **US-08** | Claim Tracking | As a **customer**, I want **to view a list of my claims with their current status**, so that **I know where each one stands**. |
| **US-09** | Claim Tracking | As a **customer**, I want **to view a dated status timeline for a claim**, so that **I can follow its progress**. |
| **US-10** | Settlement Notifications | As a **customer**, I want **to be notified when my claim is approved or rejected**, so that **I know the decision quickly**. |
| **US-11** | Settlement Notifications | As a **customer**, I want **to view the settlement amount and deductions**, so that **I understand what I will be paid**. |
| **US-12** | Settlement Notifications | As a **customer**, I want **to be notified when the settlement payment is released**, so that **I can check my bank account**. |

---

## 4. Acceptance Criteria (Claim Registration Stories)

### US-01: View active policies
**Scenario 1: Policies shown**
- **Given** a signed-in customer with two active policies
- **When** the customer opens New Claim
- **Then** both policies are listed with number and type

**Scenario 2: Validation failure**
- **Given** a customer whose only policy has expired
- **When** the customer tries to start a claim
- **Then** the claim is blocked and the message “No active policy found” is shown

### US-02A: Register a motor claim
**Scenario 1: Successful registration**
- **Given** a customer with an active motor policy
- **When** the customer enters a valid incident date and description and taps Submit
- **Then** the claim is saved with status Registered

**Scenario 2: Validation failure**
- **Given** a customer on the motor claim form
- **When** the incident date is in the future or the description is empty, and the customer taps Submit
- **Then** the claim is not created, the wrong fields are highlighted with messages and the other entries are kept

### US-02B: Register a health claim
**Scenario 1: Successful registration**
- **Given** a customer with an active health policy
- **When** the customer enters hospital name, admission date and bill amount and submits
- **Then** the claim is saved with status Registered

**Scenario 2: Validation failure**
- **Given** a customer on the health claim form
- **When** the bill amount is zero or negative
- **Then** submission is rejected with the message “Enter a bill amount greater than 0”

### US-03: Save a draft
**Scenario 1: Draft saved**
- **Given** a partly filled claim form
- **When** the customer taps Save Draft
- **Then** the entries are saved and can be reopened

**Scenario 2: Validation failure**
- **Given** a claim form with no policy selected
- **When** the customer taps Save Draft
- **Then** no draft is created and the customer is asked to select a policy

### US-04: Receive a claim reference number
**Scenario 1: Reference issued**
- **Given** a valid claim
- **When** it is submitted successfully
- **Then** a unique reference number is shown on screen and emailed

**Scenario 2: Submission fails validation**
- **Given** a claim with a required field missing
- **When** the customer submits it
- **Then** no reference number is issued and the missing field is highlighted

---

## 5. Planning Poker Estimation

**Cards:** 1, 2, 3, 5, 8, 13. **Reference story:** US-04 = 2 points, as it is small and well understood. The round below is an illustrative sample.

| Story | Dev A | Dev B | Dev C | Final |
|---|---|---|---|---|
| US-01 | 3 | 3 | 3 | **3** |
| US-02A | 5 | 8 | 13 | **8** |
| US-02B | 5 | 5 | 5 | **5** |
| US-03 | 2 | 3 | 3 | **3** |
| US-04 | 2 | 2 | 2 | **2** |
| US-05A | 3 | 5 | 13 | **5** |
| US-05B | 3 | 3 | 2 | **3** |
| US-06 | 2 | 2 | 3 | **2** |
| US-07 | 3 | 3 | 3 | **3** |
| US-08 | 3 | 2 | 3 | **3** |
| US-09 | 5 | 3 | 5 | **5** |
| US-10 | 3 | 3 | 5 | **3** |
| US-11 | 3 | 3 | 3 | **3** |
| US-12 | 2 | 5 | 8 | **5** |

### Discussion on Outliers
- **US-02A (5, 8, 13):** Dev C expected complex checks against the policy system. The team confirmed that a policy lookup service is available, and agreed on 8.
- **US-05A (3, 5, 13):** Dev C included virus scanning and secure storage. The team agreed to use an existing storage and scanning service, and settled on 5.
- **US-12 (2, 5, 8):** Dev A counted only the message, while Dev C counted payment system integration. The team agreed on 5.

**Total backlog size: 53 story points**

| Sprint | Stories | Points |
|---|---|---|
| Sprint 1 | US-01, US-02A, US-04, US-05A, US-08 | 21 |
| Sprint 2 | US-02B, US-03, US-05B, US-06, US-07, US-09 | 21 |
| Sprint 3 | US-10, US-11, US-12 | 11 |

---

## 6. Definition of Ready (DoR) & Definition of Done (DoD)

### Definition of Ready
1. Story is written as “As a…, I want…, so that…”.
2. Story is linked to one of the four epics.
3. Acceptance criteria are written in Given / When / Then format.
4. Story passes INVEST.
5. Story is estimated at 8 points or fewer.
6. Dependencies (policy system, notification service) are identified and unblocked.
7. Screen design and validation rules are available.
8. Product Owner has set the priority.

### Definition of Done
1. Code is peer reviewed and merged.
2. Unit and integration tests pass.
3. All acceptance criteria, including validation failures, pass.
4. Story has moved through In Review and been tested.
5. No critical or high defects remain open.
6. Customer data and uploaded documents pass security checks.
7. Build is deployed to the test environment.
8. Product Owner accepts the story.

---

## 7. JIRA Board

- **Project:** Insurance Claims Portal
- **Epics:** 4, with 14 user stories linked to them
- **Story states:** To Do, In Progress, In Review, Done
- **DoD:** attached to the task “Define DoR and DoD”

![Screenshot 1](insurance%201.jpg)

![Screenshot 2](insurance%202.jpg)

![Screenshot 3](insurance%203.jpg)

![Screenshot 4](insurance%204.jpg)
