# Set 1 – Online Grocery Delivery Application (Fresh Cart)

Sujith R A

**Business Scenario:** A regional supermarket chain is launching a grocery ordering and home-delivery application. Management wants an estimated, prioritised backlog before the first sprint begins.

---

## 1. Product vision and Scrum roles

Vision: For busy households in our region who want groceries without visiting the store, Fresh Cart is a grocery ordering and home-delivery app that lets them find products, pay online and track delivery. Unlike phone orders or store visits, it offers chosen delivery slots and live order status.

| **Role** | **Responsibility** | **Anti-pattern** |
| --- | --- | --- |
| Product Owner | Owns and orders the backlog | Changes sprint scope mid-sprint without agreement |
| Scrum Master | Coaches Scrum and removes blockers | Acts as a project manager and assigns tasks |
| Developers | Build a usable increment each sprint | Work in silos and leave testing to the end |

## 2. Epics and user stories

| **ID** | **Epic** | **As a** | **I want** | **So that** |
| --- | --- | --- | --- | --- |
| US01 | Browse and Search | shopper | to browse products by category | I can find items quickly |
| US02 | Browse and Search | shopper | to search by product name | I can go straight to an item |
| US03 | Browse and Search | shopper | to filter results by price and brand | I can narrow my choices |
| US04 | Browse and Search | shopper | to view product details | I can decide before buying |
| US05 | Cart and Checkout | shopper | to add, change and remove cart items | I can control my order |
| US06 | Cart and Checkout | shopper | to choose an address and delivery slot | groceries arrive when I am home |
| US07 | Cart and Checkout | shopper | to pay online by card or UPI | I can confirm my order without cash |
| US08 | Cart and Checkout | shopper | to apply a coupon | I can save money |
| US09 | Delivery Tracking | customer | to see my order status | I know its progress |
| US10 | Delivery Tracking | customer | to see the driver’s location and arrival time once the order is out | I can be ready |
| US11 | Delivery Tracking | customer | to get status notifications | I need not keep checking |
| US12 | Delivery Tracking | customer | to share a tracking link | family can receive the order |

## 3. INVEST check

I = Independent, N = Negotiable, V = Valuable, E = Estimable, S = Small, T = Testable.

| **Story** | **I** | **N** | **V** | **E** | **S** | **T** |
| --- | --- | --- | --- | --- | --- | --- |
| US01 | Pass | Pass | Pass | Pass | Pass | Pass |
| US02 | Pass | Pass | Pass | Pass | Pass | Pass |
| US03 | Pass | Pass | Pass | Pass | Pass | Pass |
| US04 | Pass | Pass | Pass | Pass | Pass | Pass |
| US05 | Pass | Pass | Pass | Pass | Pass | Pass |
| US06 | Pass | Pass | Pass | Pass | Pass | Pass |
| US07 (rewritten) | Pass | Pass | Pass | Pass | Pass | Pass |
| US08 | Pass | Pass | Pass | Pass | Pass | Pass |
| US09 | Pass | Pass | Pass | Pass | Pass | Pass |
| US10 (rewritten) | Pass | Pass | Pass | Pass | Pass | Pass |
| US11 | Pass | Pass | Pass | Pass | Pass | Pass |
| US12 | Pass | Pass | Pass | Pass | Pass | Pass |

### Rewrites

| **Story** | **Before** | **Failed** | **After** |
| --- | --- | --- | --- |
| US07 | As a shopper, I want to pay online by any method so that checkout is easy. | Estimable, Small | As a shopper, I want to pay online by card or UPI, so that I can confirm my order without cash. |
| US10 | As a customer, I want perfect live tracking so that I always know where my order is. | Estimable, Testable | As a customer, I want to see the driver’s location and arrival time once the order is out, so that I can be ready. |

## 4. Acceptance criteria

| **Story** | **Given** | **When** | **Then** |
| --- | --- | --- | --- |
| US02 Search | products are listed | I search “rice” | matching rice products are shown |
| US05 Cart | an item is in my cart | I change its quantity to 2 | the total updates |
| US06 Slot | my cart has items | I pick an address and an open slot | both are saved to the order |
| US07 Payment (negative) | I am at payment | the bank declines the payment | no order is placed, the cart is kept and an error asks me to try another method |
| US09 Status | I have a confirmed order | the store marks it packed | the status shows Packed |

## 5. Backlog, priority and estimates

Jira priority maps to MoSCoW as Highest = Must, High = Should, Medium = Could, Lowest = Won’t (this release).

| **Story** | **MoSCoW** | **Points** |
| --- | --- | --- |
| US01 Browse by category | Must | 3 |
| US02 Search products | Must | 5 |
| US03 Filter results | Should | 3 |
| US04 Product details | Should | 2 |
| US05 Manage cart | Must | 5 |
| US06 Address and delivery slot | Must | 5 |
| US07 Online payment | Must | 8 |
| US08 Apply coupon | Could | 3 |
| US09 Order status | Must | 5 |
| US10 Live driver location | Could | 8 |
| US11 Status notifications | Should | 3 |
| US12 Share tracking link | Won’t | 2 |

Total: 52 points (Must 31, Should 8, Could 11, Won’t 2).

Reference story: US01 Browse by category = 3 points. It is well understood, has no external service and involves a typical amount of screen, data and testing work, so other stories are sized against it. In Planning Poker, each member reveals a card together, the highest and lowest explain, and the team votes again until it agrees.

## 6. Definition of Ready and Definition of Done

### Definition of Ready

- Written in As a / I want / so that format and passes INVEST
- Has clear acceptance criteria
- Has a priority and story point estimate
- Needed dependencies and designs are available
- Understood by the team and fits in one sprint

### Definition of Done

- All acceptance criteria pass
- Code reviewed and merged
- Tests written and passing, no serious bugs open
- Works on the test environment on mobile and desktop
- Documentation updated and Product Owner accepts it

---

## JIRA Board Screenshots

### Epic: Browse and Search
![Epic: Browse and Search](grocery%201.jpg)

### Epic: Cart and Checkout
![Epic: Cart and Checkout](grocery%202.jpg)

### Epic: Delivery Tracking
![Epic: Delivery Tracking](grocery%203.jpg)

### Definition of Ready and Definition of Done (FC-16)
![Definition of Ready and Definition of Done (FC-16)](grocery%204.jpg)

### Summary of work items
![Summary of work items](grocery%205.jpg)

### Backlog
![Backlog](grocery%206.jpg)
