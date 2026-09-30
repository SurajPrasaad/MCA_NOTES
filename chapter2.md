# 📗 Chapter 2 — Software Testing

---

## 2.1 What is Software Testing?

**Simple Definition:** Software Testing is the process of **checking whether the software works correctly or not**. We run the software, give it inputs, and see if it gives the **correct output**.

> **Formal Definition:** Software Testing is the process of evaluating a software application to detect differences between the **expected output** and the **actual output**.

### Why do we Test?
- To **find bugs** before the customer finds them
- To make sure the software **does what it's supposed to do**
- To check that the software **doesn't crash** under different conditions
- To **build confidence** that the software is ready to release

### Real-Life Analogy
> Imagine you built a **chair**. Before selling it, you would:
> - Sit on it → does it hold weight? (**Functional test**)
> - Push it hard → does it break? (**Stress test**)
> - Put it in rain → does it rust? (**Environmental test**)
> - Ask a friend to sit → do they find it comfortable? (**User acceptance test**)
>
> **This is exactly what software testing does — but for code!**

---
---

## 2.2 Fault, Error, and Bug — What's the Difference?

> [!IMPORTANT]
> This is a **very common exam question**. Many students confuse these three terms. Here's the simple explanation:

### The Chain: Human Makes Mistake → Code Has Flaw → Software Breaks

```
👨‍💻 PERSON makes a MISTAKE → this is called an ERROR
        ↓
📝 The mistake creates a FLAW in the code → this is called a FAULT (or DEFECT or BUG)
        ↓
💥 When the software RUNS and behaves WRONG → this is called a FAILURE
```

### Definitions

| Term | Simple Meaning | Who causes it? | Example |
|------|---------------|----------------|---------|
| **Error** | A **human mistake** — the developer made a wrong decision or typo | **Developer** (human) | Developer writes `>` instead of `>=` |
| **Fault / Defect / Bug** | A **flaw in the code** — the wrong code that exists because of the error | **In the code** | The line `if (age > 18)` should be `if (age >= 18)` |
| **Failure** | The software **behaves incorrectly** — the user sees something wrong | **Visible to user** | An 18-year-old is told "You are not eligible" even though they should be |

### Example Walkthrough

**Requirement:** "Users aged 18 and above are eligible to vote."

```
Step 1: Developer is tired and writes:
        if (age > 18)    ← This is the FAULT / BUG
        
        The developer's MISTAKE (writing > instead of >=) is the ERROR.

Step 2: An 18-year-old user tries to register to vote.
        The system says: "You are not eligible"   ← This is the FAILURE
        
        But 18-year-olds ARE eligible! The user sees wrong behavior.
```

### Summary Diagram

```
ERROR (Human Mistake)
   ↓ causes
FAULT / BUG / DEFECT (Flaw in Code)
   ↓ leads to
FAILURE (Wrong Behavior seen by User)
```

> [!TIP]
> **Memory Trick:**
> - **E**rror = **E**veryone makes mistakes (human)
> - **F**ault / **B**ug = **F**law in code / **B**ad code
> - **F**ailure = **F**inal result the user sees (wrong output)

---
---

## 2.3 Verification and Validation (V&V)

### What is Verification?

**Simple Definition:** Verification checks — **"Are we building the product RIGHT?"**

- It checks whether the software is being built **according to the design and requirements**
- It does **NOT run the software** — it's a **static** activity
- It involves **reviewing documents, code, and design** (without executing)

**Activities:**
- Code reviews (reading the code)
- Design reviews
- Walkthroughs (team discusses the document)
- Inspections (formal review meetings)

**Example:**
> You have a blueprint for a house. Verification = checking if the builders are **following the blueprint correctly** (checking the plan, not living in the house).

---

### What is Validation?

**Simple Definition:** Validation checks — **"Are we building the RIGHT product?"**

- It checks whether the **final software meets the customer's actual needs**
- It **RUNS the software** — it's a **dynamic** activity
- It involves **actually testing the software** with inputs and checking outputs

**Activities:**
- Unit testing
- Integration testing
- System testing
- User Acceptance Testing (UAT)

**Example:**
> The house is built. Validation = the customer **moves in and checks** — Is this the house I wanted? Does the kitchen work? Is the plumbing correct?

---

### Verification vs Validation — Complete Comparison

| Aspect | Verification ✅ | Validation ✅ |
|--------|-----------------|--------------|
| **Question** | "Are we building the product **RIGHT**?" | "Are we building the **RIGHT** product?" |
| **What it checks** | Does code follow the design/requirements? | Does the software meet user needs? |
| **Type** | **Static** (no code execution) | **Dynamic** (code is executed) |
| **Activities** | Reviews, Inspections, Walkthroughs | Testing (Unit, Integration, System, UAT) |
| **Focus** | **Process** — are we following the correct process? | **Product** — does the final product work? |
| **Done by** | Development team / QA team | Testing team / End users |
| **When** | **During** development (early phases) | **After** coding (later phases) |
| **Finds** | Errors in documents, design, code logic | Bugs in running software |
| **Cost** | Cheaper (catches issues early) | More expensive (catches issues late) |
| **Example** | Reviewing the SRS document for completeness | Running the login feature and checking if it works |

### Easy Memory Trick

```
VERIFICATION                          VALIDATION
═══════════                          ══════════
📝 Check the DOCUMENTS               💻 Run the SOFTWARE
🔍 Review, Inspect, Walkthrough      🧪 Test, Execute, Run
🏗️ During BUILDING                   🏠 After BUILDING
❓ Built RIGHT?                       ❓ RIGHT product?
⚡ STATIC (no running)               ⚡ DYNAMIC (running)
```

---
---

## 2.4 Types of Software Testing

### Overview — All Testing Types at a Glance

```mermaid
graph TD
    A["Software Testing"] --> B["By Level"]
    A --> C["By Purpose"]
    
    B --> B1["Unit Testing"]
    B --> B2["Integration Testing"]
    B --> B3["System Testing"]
    B --> B4["Acceptance Testing<br/>(Alpha & Beta)"]
    
    C --> C1["Regression Testing"]
    C --> C2["Smoke Testing"]
    C --> C3["Stress Testing"]
    C --> C4["Performance Testing"]
    C --> C5["Object-Oriented Testing"]
```

---

### 🔹 1. Unit Testing

**What:** Testing **individual units/functions/modules** of code **in isolation**.

**Who does it:** **Developers** (not testers)

**When:** During **coding phase** (earliest testing)

**Simple Analogy:**
> You're building a car. Unit testing = testing **each part separately** — does the engine work? Does the brake work? Does the steering work? — **before assembling the car**.

**Example:**
```python
# Function to test
def add(a, b):
    return a + b

# Unit Test Cases
Test 1: add(2, 3) → Expected: 5 ✅
Test 2: add(-1, 1) → Expected: 0 ✅
Test 3: add(0, 0) → Expected: 0 ✅
```

| ✅ Advantages | ❌ Disadvantages |
|---|---|
| Finds bugs early (cheapest to fix) | Cannot find integration issues |
| Fast to run | Only tests small pieces |
| Developer knows the code well | May miss big-picture problems |

---

### 🔹 2. Integration Testing

**What:** Testing how **multiple modules work together** when combined.

**Who does it:** Developers / Testers

**When:** After unit testing

**Simple Analogy:**
> Each car part works alone. Integration testing = **assemble the engine + fuel system** → does fuel reach the engine correctly? Do they work **together**?

**Approaches:**

| Approach | How it works |
|----------|-------------|
| **Big Bang** | Combine ALL modules at once → test everything together |
| **Top-Down** | Start from top module → add lower modules one by one (use **stubs** for missing modules) |
| **Bottom-Up** | Start from bottom modules → add upper modules one by one (use **drivers** for missing modules) |
| **Sandwich / Hybrid** | Combine top-down + bottom-up |

**Example:**
> In a shopping app:
> - Login Module ✅ works alone
> - Cart Module ✅ works alone
> - Payment Module ✅ works alone
> - **Integration Test:** User logs in → adds item to cart → proceeds to payment → **Does the cart data reach payment correctly?**

| ✅ Advantages | ❌ Disadvantages |
|---|---|
| Finds interface/communication bugs | More complex than unit testing |
| Tests data flow between modules | Difficult to isolate which module caused the bug |
| Catches issues unit testing misses | Time-consuming |

---

### 🔹 3. System Testing

**What:** Testing the **complete, fully integrated system** as a whole.

**Who does it:** **Independent testing team** (not developers)

**When:** After integration testing

**Simple Analogy:**
> The entire car is assembled. System testing = **take the car for a full test drive** — does everything work together as a complete car?

**What is tested:**
- Does the system meet ALL functional requirements?
- Does the system meet ALL non-functional requirements (speed, security, usability)?
- End-to-end testing of complete workflows

**Example:**
> Library Management System — System Testing:
> - Student registers → logs in → searches book → issues book → returns book → fine is calculated → receipt generated
> - **Test the ENTIRE flow from start to end**

| ✅ Advantages | ❌ Disadvantages |
|---|---|
| Tests the complete product | Expensive and time-consuming |
| Closest to real-world usage | Requires complete system to be ready |
| Finds system-level defects | Difficult to trace bug to specific module |

---

### 🔹 4. Acceptance Testing (Alpha & Beta)

**What:** Testing to determine if the software is **ready for delivery**. Does the customer **accept** it?

**Two Types:**

#### 🅰️ Alpha Testing
| Aspect | Detail |
|--------|--------|
| **Where** | At the **developer's site** |
| **Who** | Internal employees or selected users (NOT the general public) |
| **When** | Before beta testing |
| **Purpose** | Find bugs in a **controlled environment** |
| **Example** | Google employees testing a new Gmail feature before public release |

#### 🅱️ Beta Testing
| Aspect | Detail |
|--------|--------|
| **Where** | At the **customer's site** (real environment) |
| **Who** | **Real end-users** from the public |
| **When** | After alpha testing, before final release |
| **Purpose** | Get **real-world feedback** from actual users |
| **Example** | WhatsApp releasing a "Beta version" to selected users for feedback |

#### Alpha vs Beta — Comparison

| Aspect | Alpha Testing | Beta Testing |
|--------|--------------|-------------|
| **Location** | Developer's site | Customer's site |
| **Testers** | Internal team | Real end-users |
| **Environment** | Controlled | Real-world, uncontrolled |
| **Focus** | Find bugs | Get user feedback |
| **When** | Before Beta | After Alpha, before release |

---

### 🔹 5. Regression Testing

**What:** Re-testing the software **after a change** (bug fix, new feature, update) to make sure the change **didn't break anything** that was working before.

**Simple Analogy:**
> You fix the brakes of your car. Regression testing = checking if the **engine, steering, and lights still work** after the brake repair. Fixing one thing shouldn't break another!

**When is it needed?**
- After a bug fix
- After adding a new feature
- After code refactoring
- After any modification

**Example:**
> In a banking app:
> - Developer fixes a bug in the **transfer** feature
> - Regression test: Check if **balance display, transaction history, and login** still work correctly

| ✅ Advantages | ❌ Disadvantages |
|---|---|
| Ensures no new bugs from changes | Very time-consuming (re-run many tests) |
| Catches side effects early | Can be expensive (large test suite) |
| Essential for software quality | Often automated to save time |

---

### 🔹 6. Smoke Testing

**What:** A **quick, basic test** to check if the software is **stable enough** for further testing. Like a "sanity check."

**Simple Analogy:**
> You get a new phone. Smoke testing = **turn it on** → does the screen light up? Can you make a call? Can you open an app? If YES → proceed with detailed testing. If NO → send it back, don't waste time.

**Also called:** "Build Verification Testing" — verifies that the new build is stable.

**Example:**
> New build of an e-commerce website is deployed:
> - Can the homepage load? ✅
> - Can a user log in? ✅
> - Can a user search for products? ✅
> - Can a user add to cart? ✅
> → **Smoke test PASSED** — proceed with detailed testing

> If homepage doesn't load → **Smoke test FAILED** — reject the build, send back to developers

| ✅ Advantages | ❌ Disadvantages |
|---|---|
| Very fast (takes minutes) | Only catches major/obvious issues |
| Saves time — no detailed testing on broken builds | Does NOT find deep bugs |
| First line of defense | Very shallow coverage |

---

### 🔹 7. Stress Testing

**What:** Testing the software **beyond its normal limits** to see when and how it **breaks/crashes**.

**Simple Analogy:**
> You test a bridge designed for 100 cars. Stress testing = put **200, 300, 500 cars** on it → at what point does it collapse? How does it behave under extreme pressure?

**Purpose:**
- Find the **breaking point** of the system
- Check how the system **recovers** after failure
- Identify **bottlenecks** under extreme conditions

**Example:**
> A website is designed for 10,000 concurrent users:
> - Send **20,000** users → does it slow down?
> - Send **50,000** users → does it crash?
> - Send **100,000** users → does it lose data?
> - After crash → does it **recover** automatically?

| ✅ Advantages | ❌ Disadvantages |
|---|---|
| Finds breaking point | Requires special tools |
| Tests crash recovery | Difficult to set up realistic stress |
| Identifies bottlenecks | May damage test environment |

---

### 🔹 8. Performance Testing

**What:** Testing **how fast, responsive, and stable** the software is under a given workload. Not about IF it works, but about **HOW WELL** it works.

**Measures:**
| Metric | What it measures | Example |
|--------|-----------------|---------|
| **Response Time** | How long to get a result | Login takes 0.5 seconds |
| **Throughput** | How many requests per second | Server handles 5000 requests/sec |
| **Scalability** | How well it handles growing load | Works fine from 100 to 10,000 users |
| **Resource Usage** | How much CPU/RAM is used | App uses 200MB RAM at peak |

**Types of Performance Testing:**

| Sub-Type | What it does |
|----------|-------------|
| **Load Testing** | Test with **expected** number of users (normal load) |
| **Stress Testing** | Test with **more than expected** users (extreme load) |
| **Spike Testing** | Test with **sudden burst** of users |
| **Endurance Testing** | Test with normal load for a **very long time** (hours/days) |

**Example:**
> Testing a food delivery app:
> - **Load Test:** 50,000 users order food at dinner time → response time < 2 sec?
> - **Stress Test:** 200,000 users during a festival sale → does it crash?
> - **Spike Test:** 100,000 users suddenly log in when a coupon is released → how does it handle the spike?
> - **Endurance Test:** Run with 50,000 users for 24 hours → any memory leaks?

---

### 🔹 9. Object-Oriented Testing

**What:** Testing specifically designed for **Object-Oriented (OO) software** — software built using classes, objects, inheritance, polymorphism, etc.

**Why is it different?**
- In OO software, behavior is spread across **multiple classes** through inheritance and polymorphism
- A bug in a **parent class** can affect ALL child classes
- Traditional testing methods may not be enough

**Levels of OO Testing:**

| Level | What is tested | Example |
|-------|---------------|---------|
| **Unit Testing (Class Testing)** | Test individual **class methods** | Test all methods of `Student` class |
| **Integration Testing** | Test **interaction between classes** | Test if `Student` class works correctly with `Library` class |
| **System Testing** | Test the **complete OO system** | Test the full application with all classes working together |

**Special Considerations:**
- **Inheritance Testing:** If `Dog` extends `Animal`, test that `Dog` correctly inherits `Animal` behavior
- **Polymorphism Testing:** If multiple classes implement the same method differently, test each version
- **Encapsulation Testing:** Test that private data cannot be accessed directly from outside the class

**Example:**
```
Class: BankAccount
├── deposit(amount) → test with valid/invalid amounts
├── withdraw(amount) → test with sufficient/insufficient balance
├── getBalance() → test after deposits and withdrawals
└── Subclass: SavingsAccount (inherits BankAccount)
    └── calculateInterest() → test interest calculation
    └── Also test that deposit() and withdraw() still work correctly (inherited)
```

---

### Quick Summary — All Testing Types

| Type | What? | Who? | When? | One-Line Summary |
|------|-------|------|-------|-----------------|
| **Unit** | Single function/module | Developer | During coding | Test each piece alone |
| **Integration** | Modules together | Dev/Tester | After unit testing | Test pieces work together |
| **System** | Complete system | Test team | After integration | Test the whole product |
| **Acceptance** | Customer approval | Customer/Users | Before release | Does customer accept it? |
| **Alpha** | Internal pre-release | Internal team | Before beta | Test at developer's site |
| **Beta** | Public pre-release | Real users | Before final release | Test at customer's site |
| **Regression** | After changes | Testers | After any change | Did the change break anything? |
| **Smoke** | Basic stability | Testers | After new build | Is the build stable enough to test? |
| **Stress** | Beyond limits | Testers | After system testing | When does it break? |
| **Performance** | Speed & stability | Testers | After system testing | How fast and responsive is it? |
| **OO Testing** | Classes & objects | Dev/Tester | During OO development | Test inheritance, polymorphism, etc. |

---
---

## 2.5 White Box Testing (Structural / Glass Box / Clear Box Testing)

### What is White Box Testing?

**Simple Definition:** The tester **can see inside the code**. They know the internal structure, logic, and flow of the program. They write test cases based on the **code itself**.

**Analogy:**
> You're testing a **transparent/glass machine**. You can see all the gears, wires, and pipes inside. You test whether each internal part is working correctly.

```
┌──────────────────────────────────┐
│  White Box Testing               │
│  ┌────────────────────────────┐  │
│  │  You CAN SEE the code:     │  │
│  │                            │  │
│  │  if (age >= 18)            │  │
│  │      print("Eligible")    │  │
│  │  else                      │  │
│  │      print("Not Eligible")│  │
│  └────────────────────────────┘  │
│  Test based on CODE STRUCTURE    │
└──────────────────────────────────┘
```

### Who does it?
**Developers** — because they need to understand the code

### Techniques of White Box Testing

---

#### 🔹 a) Statement Coverage

**Goal:** Make sure **every single line of code** is executed at least once.

**Formula:**
```
Statement Coverage = (Number of statements executed / Total statements) × 100%
```

**Example:**
```python
1.  def check(a, b):
2.      result = a + b          # Statement 1
3.      if result > 10:         # Statement 2
4.          print("Big")        # Statement 3
5.      print("Done")           # Statement 4
```

| Test Case | a | b | Statements Executed | Coverage |
|-----------|---|---|-------------------|----------|
| TC1 | 3 | 2 | Lines 2, 3, 5 (skip line 4) | 3/4 = 75% |
| TC1 + TC2(8, 5) | 8 | 5 | Lines 2, 3, 4, 5 | 4/4 = **100%** ✅ |

---

#### 🔹 b) Branch / Decision Coverage

**Goal:** Make sure **every branch** (every TRUE and FALSE path of every decision) is executed.

**Formula:**
```
Branch Coverage = (Branches executed / Total branches) × 100%
```

**Example:**
```python
if (x > 0):          # Decision 1: TRUE branch and FALSE branch
    print("Positive")
else:
    print("Non-positive")
```

| Test Case | x | Branch Taken | 
|-----------|---|-------------|
| TC1 | 5 | TRUE branch ✅ |
| TC2 | -3 | FALSE branch ✅ |

Both branches covered = **100% Branch Coverage** ✅

---

#### 🔹 c) Path Coverage

**Goal:** Test **ALL possible paths** through the entire program from start to end.

**Most thorough** but also **most expensive** — number of paths can explode with loops and conditions.

**Example:**
```python
if (a > 0):        # Decision 1
    doX()
else:
    doY()
    
if (b > 0):        # Decision 2
    doP()
else:
    doQ()
```

**Possible Paths:**
| Path | Decision 1 | Decision 2 | Sequence |
|------|-----------|-----------|----------|
| Path 1 | TRUE | TRUE | doX → doP |
| Path 2 | TRUE | FALSE | doX → doQ |
| Path 3 | FALSE | TRUE | doY → doP |
| Path 4 | FALSE | FALSE | doY → doQ |

Need **4 test cases** for 100% path coverage.

---

#### 🔹 d) Condition Coverage

**Goal:** Each **individual boolean condition** inside a decision is tested for both TRUE and FALSE.

**Example:**
```python
if (a > 0 AND b > 0):    # Two conditions: (a > 0) and (b > 0)
    print("Both positive")
```

| Test Case | a > 0 | b > 0 | Overall Result |
|-----------|-------|-------|----------------|
| TC1 (a=5, b=3) | TRUE | TRUE | TRUE |
| TC2 (a=-1, b=-2) | FALSE | FALSE | FALSE |

Both conditions tested for TRUE and FALSE ✅

---

#### 🔹 e) Loop Testing

**Goal:** Test loops for edge cases — loops are common sources of bugs.

**Test these scenarios:**
| Scenario | What to test | Why |
|----------|-------------|-----|
| **Zero iterations** | Skip the loop entirely | Off-by-one errors |
| **One iteration** | Loop runs exactly once | Initialization bugs |
| **Two iterations** | Loop runs twice | First-pass vs second-pass logic |
| **Typical iterations** | Normal number of runs | General correctness |
| **Maximum iterations** | Upper boundary | Performance & boundary bugs |
| **Max + 1** | One more than allowed | Overflow / boundary errors |

---

### White Box Testing — Summary

| ✅ Advantages | ❌ Disadvantages |
|---|---|
| Very thorough testing of logic | Requires knowledge of code |
| Finds hidden bugs in code paths | Very time-consuming |
| Can optimize code | Cannot test for missing features |
| Tests internal security | Expensive for large programs |
| Good for critical algorithms | Tests are tied to code — if code changes, tests must change |

---
---

## 2.6 Black Box Testing (Functional / Behavioral / Opaque Box Testing)

### What is Black Box Testing?

**Simple Definition:** The tester **CANNOT see the code**. They only know **what goes IN (input)** and **what comes OUT (output)**. They test based on **requirements**, not code.

**Analogy:**
> You're testing a **sealed black box machine**. You can't see inside. You put things in and check what comes out. You don't care HOW it works — only WHETHER it gives the right output.

```
┌──────────────────────────────────┐
│  Black Box Testing               │
│  ┌────────────────────────────┐  │
│  │  ██████████████████████████ │  │
│  │  ██ CODE IS HIDDEN ██████ │  │
│  │  ██████████████████████████ │  │
│  └────────────────────────────┘  │
│                                  │
│  INPUT ──→ [BLACK BOX] ──→ OUTPUT│
│  You only test Input vs Output   │
└──────────────────────────────────┘
```

### Who does it?
**Testers** — they don't need to know the code

### Techniques of Black Box Testing

---

#### 🔹 a) Equivalence Partitioning (EP)

**Idea:** Divide ALL possible inputs into **groups (partitions)** where inputs in the same group behave the **same way**. Then test **ONE value from each group** — no need to test every single value.

**Why?** If one value in a group works, all values in that group will work (they're "equivalent").

**Example:** A form accepts **age between 18 and 60**.

```
All possible inputs:
← Invalid →│← Valid →│← Invalid →
   < 18     │  18-60  │   > 60
```

| Partition | Range | Test Value | Expected Result |
|-----------|-------|------------|-----------------|
| **Invalid (low)** | age < 18 | **10** | ❌ Rejected |
| **Valid** | 18 ≤ age ≤ 60 | **35** | ✅ Accepted |
| **Invalid (high)** | age > 60 | **75** | ❌ Rejected |

**Only 3 test cases instead of testing every age from 0 to 200!** 🎯

---

#### 🔹 b) Boundary Value Analysis (BVA)

**Idea:** Most bugs happen at the **edges/boundaries** of input ranges. So test the values **at, just below, and just above** each boundary.

**Rule:** For a range [min, max], test these 6 values:
```
min - 1,  min,  min + 1  ...  max - 1,  max,  max + 1
```

**Example:** Age accepted: **18 to 60**

| Test Value | Position | Expected Result |
|------------|----------|-----------------|
| **17** | min - 1 | ❌ Rejected (just below boundary) |
| **18** | min (boundary) | ✅ Accepted |
| **19** | min + 1 | ✅ Accepted (just above boundary) |
| **59** | max - 1 | ✅ Accepted (just below boundary) |
| **60** | max (boundary) | ✅ Accepted |
| **61** | max + 1 | ❌ Rejected (just above boundary) |

**Why BVA works:** Developers often make mistakes like writing `>` instead of `>=`, which causes bugs **exactly at the boundary**.

---

#### 🔹 c) Decision Table Testing

**Idea:** When the system has **multiple conditions** that combine to produce different results, create a **table of all combinations**.

**Example:** A bank gives a loan based on two conditions:
- Is salary > ₹50,000?
- Is credit score > 700?

| Rule | Salary > 50K | Credit > 700 | Loan Approved? |
|------|-------------|--------------|----------------|
| R1 | YES | YES | ✅ YES |
| R2 | YES | NO | ⚠️ MAYBE (review needed) |
| R3 | NO | YES | ⚠️ MAYBE (review needed) |
| R4 | NO | NO | ❌ NO |

**4 conditions combinations = 4 test cases**. Each rule becomes one test case.

---

#### 🔹 d) State Transition Testing

**Idea:** Test the system based on **how it changes states** when events occur.

**Example:** ATM Machine States

```mermaid
graph LR
    A["Idle"] -->|"Insert Card"| B["Card Inserted"]
    B -->|"Enter correct PIN"| C["Authenticated"]
    B -->|"Enter wrong PIN 3 times"| D["Card Blocked"]
    C -->|"Select Withdraw"| E["Transaction"]
    E -->|"Complete"| A
    C -->|"Cancel"| A
```

**Test Cases:**
| Test Case | Start State | Event | Expected End State |
|-----------|------------|-------|-------------------|
| TC1 | Idle | Insert card | Card Inserted |
| TC2 | Card Inserted | Correct PIN | Authenticated |
| TC3 | Card Inserted | Wrong PIN × 3 | Card Blocked |
| TC4 | Authenticated | Withdraw | Transaction |
| TC5 | Transaction | Complete | Idle |

---

#### 🔹 e) Error Guessing

**Idea:** The tester uses their **experience and intuition** to guess where bugs might hide.

**Common guesses:**
- What if the input is **empty/blank**?
- What if the input is **null**?
- What if we enter **very large numbers**?
- What if we enter **special characters** (!@#$%)?
- What if we enter **negative numbers** where only positive are expected?
- What if we **press Submit twice quickly**?
- What if the **network disconnects** during submission?

**Example:**
> Testing a **username field**:
> - Enter nothing → should show "Username required"
> - Enter spaces only → should show error
> - Enter 1000 characters → should show "Too long"
> - Enter `<script>alert('hack')</script>` → should NOT execute (security test)

---

### Black Box Testing — Summary

| ✅ Advantages | ❌ Disadvantages |
|---|---|
| No code knowledge needed | Cannot test all internal paths |
| Tests from **user's perspective** | May miss internal logic bugs |
| Can be done by **non-programmers** | Can have redundant test cases |
| Applicable at all testing levels | Hard to design tests without clear requirements |
| Unbiased — tester has no code influence | Difficult for complex logic |

---
---

## 2.7 White Box vs Black Box Testing — Complete Comparison

| Aspect | ⬜ White Box Testing | ⬛ Black Box Testing |
|--------|---------------------|---------------------|
| **Code Knowledge** | Tester **knows** the code | Tester **doesn't know** the code |
| **Focus** | Internal **structure & logic** | External **functionality & behavior** |
| **Also Called** | Glass Box, Clear Box, Structural, Open Box | Functional, Behavioral, Opaque Box, Closed Box |
| **Done By** | **Developers** | **Testers** (can be non-technical) |
| **Based On** | Source code | Requirements / Specifications |
| **Testing Type** | **Structural** testing | **Functional** testing |
| **Techniques** | Statement, Branch, Path, Condition, Loop Coverage | EP, BVA, Decision Table, State Transition, Error Guessing |
| **Level** | Usually **Unit Testing** | Usually **System / Acceptance Testing** |
| **Granularity** | **Low-level** (individual code lines) | **High-level** (features, workflows) |
| **What it finds** | Logic errors, code errors, dead code | Missing features, UI bugs, requirement mismatches |
| **Automation** | Easy to automate | Can be automated but harder |
| **Time** | Time-consuming (code analysis) | Less time-consuming |
| **Example** | Test that the `if` condition in login handles both true/false correctly | Test that login works with correct/incorrect password |

---

### Visual Comparison

```
WHITE BOX                              BLACK BOX
════════                              ═════════

  Developer looks at CODE:              Tester looks at FEATURES:
  ┌──────────────────────┐              ┌──────────────────────┐
  │ if (user == "admin") │              │                      │
  │   grantAccess()      │              │  Username: [______]  │
  │ else                 │              │  Password: [______]  │
  │   denyAccess()       │              │  [LOGIN BUTTON]      │
  │                      │              │                      │
  └──────────────────────┘              └──────────────────────┘
  Tests: code paths, branches           Tests: correct/wrong login
```

---
---

## 2.8 Verification vs Validation — Quick Recap & Comparison

| Aspect | Verification | Validation |
|--------|-------------|------------|
| **Question** | Are we building the product **RIGHT**? | Are we building the **RIGHT** product? |
| **Type** | **Static** (no execution) | **Dynamic** (execute code) |
| **Focus** | **Process** — checking documents & design | **Product** — checking the software works |
| **Activities** | Reviews, Walkthroughs, Inspections | Unit, Integration, System, UAT |
| **Done by** | Developers / QA | Testers / End users |
| **When** | During development (early) | After coding (later) |
| **Cost to fix bugs** | **Cheap** (found early) | **Expensive** (found late) |
| **Catches** | Errors in design, documents, process | Bugs in the running software |
| **Execution** | Code is NOT run | Code IS run |

---

> [!TIP]
> **Final Exam Tips for Chapter 2:**
> - **Error → Fault/Bug → Failure** — know the chain with an example
> - **Verification vs Validation** — memorize the two questions ("built RIGHT?" vs "RIGHT product?")
> - Know **all testing types** with one-line definitions
> - **White Box techniques** — at least know Statement Coverage and Branch Coverage with examples
> - **Black Box techniques** — know EP and BVA with numerical examples (most frequently asked!)
> - **White Box vs Black Box comparison table** — very common exam question
> - **Alpha vs Beta** — location and who tests is the key difference
