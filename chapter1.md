# 📘 Chapter 1 — Introduction to Software Engineering

---

## 1.1 What is Software?

**Software** is a collection of **programs, data, and documentation** that performs a specific task on a computer system.

> Software = **Programs** + **Data** + **Documentation**

### Components of Software
| Component | What it is |
|-----------|-----------|
| **Programs** | Set of instructions that tell the computer what to do |
| **Data** | Information processed by the programs (databases, files, configs) |
| **Documentation** | User manuals, design docs, requirement specs |

### Types of Software
| Type | Examples |
|------|---------|
| **System Software** | Operating Systems (Windows, Linux), Compilers, Drivers |
| **Application Software** | MS Word, Photoshop, Banking apps |
| **Engineering/Scientific Software** | MATLAB, AutoCAD, simulation tools |
| **Embedded Software** | Software in washing machines, microwaves, cars |
| **Web Applications** | Amazon, Gmail, Facebook |
| **AI Software** | Robotics software, expert systems, neural networks |
| **Real-time Software** | Air traffic control, stock trading systems |

---

## 1.2 What is Software Engineering?

**Definition:** Software Engineering is the **systematic, disciplined, and quantifiable** approach to the development, operation, and maintenance of software.

> **IEEE Definition:**
> "The application of a systematic, disciplined, quantifiable approach to the development, operation, and maintenance of software; that is, the application of engineering to software."

### Why do we need Software Engineering?

In the 1960s–1970s, the **Software Crisis** happened:
- Projects were **over budget** and **over time**
- Software was **unreliable** and hard to maintain
- There were **no standard practices**
- Many projects were **cancelled** or delivered poor quality

**Software Engineering emerged as a solution** — to apply engineering principles to software development so that software is built **on time, within budget, and with quality**.

| Problem (Without SE) | Solution (With SE) |
|---|---|
| Unplanned, ad-hoc coding | Structured, planned development |
| Budget & time overruns | Proper estimation & scheduling |
| Poor quality, buggy software | Testing & quality assurance |
| Impossible to maintain | Modular, documented code |
| No standard process | Defined SDLC models |
| Team communication problems | Clear roles, documentation, reviews |

---

## 1.3 Characteristics of Software

> [!IMPORTANT]
> These are **very important for exams**. Software is fundamentally different from hardware. Understand each point clearly.

---

### 🔹 1. Software is developed or engineered — it is NOT manufactured in the classical sense

This is a **key difference** between software and hardware.

**Hardware manufacturing:**
- A car is **designed once** → then **manufactured** in a factory on an assembly line
- Manufacturing = making **thousands of identical copies** using machines
- Quality problems come from **manufacturing defects** (bad material, machine error)

**Software development:**
- Software is **engineered** — it is created through **design, coding, and testing**
- There is **NO factory assembly line** for software
- **Copying** software is trivial (just copy the file) — there is no "manufacturing"
- Quality problems come from **design and coding errors**, NOT from copying
- Every copy of software is **identical** — there is no variation between copies

```
Hardware:  Design → Manufacture (factory) → Many copies with possible defects
Software: Design → Develop (code) → Copy (instant, perfect copies)
```

> **Key Point:** In hardware, quality is controlled during manufacturing. In software, quality is controlled during **development** because copying introduces zero defects.

---

### 🔹 2. Software doesn't wear out

This is one of the **most famous characteristics** of software.

**Hardware wears out:**
- A car engine degrades over time due to friction, heat, and use
- Electronic components fail due to dust, corrosion, temperature changes
- Over time, hardware **failure rate increases** — it physically deteriorates

**Software does NOT wear out:**
- Software does not rust, corrode, or degrade with use
- A piece of code written 10 years ago runs **exactly the same** today
- Software **does NOT have spare parts** — you cannot "replace a worn component"

**However, software DOES deteriorate — but for a different reason:**
- When the **environment changes** (new OS, new hardware, new requirements), the software needs to be **updated/modified**
- Each modification **introduces new defects** (side effects)
- Over time, the software becomes **harder to maintain** — this is called **software decay** or **software rot**

#### The Bathtub Curve (Hardware) vs Software Failure Curve

```
HARDWARE FAILURE RATE (Bathtub Curve):
    |                                        
    |  \                              /      
    |   \                            /       
    |    \________actual curve______/        
    |     Early        Useful       Wear-out  
    |     failures     life         phase     
    |_______________________________________
                    Time →

SOFTWARE FAILURE RATE:
    |                                        
    |  \                                     
    |   \       ↑ Change    ↑ Change         
    |    \     / \         / \               
    |     \   /   \       /   \    ↗ keeps   
    |      \_/     \_____/     \__/  going up
    |   Initial    Each change introduces    
    |   bugs       new bugs (no wear-out)    
    |_______________________________________
                    Time →
```

> **Key Difference:**
> - Hardware fails due to **physical wear** → replace the part
> - Software fails due to **design errors or environmental change** → fix the code (which may introduce more bugs)

---

### 🔹 3. Most software is custom-built, not assembled from existing components

**Hardware:**
- Engineers can use **standard off-the-shelf components** (screws, chips, resistors)
- These standard parts are well-tested and reliable
- Assembly = combining existing components

**Software (traditionally):**
- Most software was **built from scratch** — custom coded
- Reuse was limited
- **Modern trend:** Component-based development, open-source libraries, APIs — but still less standardized than hardware

> **Note:** This is changing with modern software reuse (libraries, frameworks, microservices), but historically this was a major characteristic.

---

### 🔹 4. Software is complex

- Software products have a **very large number of states**
- A small change can have **unpredictable effects**
- Software complexity grows **non-linearly** as the system grows
- Hardware engineers deal with continuous systems; software engineers deal with **discrete systems** with millions of possible paths

---

### 🔹 5. Software is flexible (easy to change, but that's a curse too)

- Software **can be changed** at any point — unlike hardware (you can't easily reshape a bridge)
- But this flexibility leads to **constant change requests** from customers
- Uncontrolled changes = **scope creep** → project failure

---

### 🔹 6. Software development is still largely dependent on humans

- Software quality depends heavily on the **skill and experience** of developers
- Unlike hardware, there's no machine that "manufactures" software automatically
- Human errors → software defects

---

### Summary Table — All Characteristics

| # | Characteristic | Key Point |
|---|---------------|-----------|
| 1 | Developed, not manufactured | Quality is in design, not factory. Copying is trivial. |
| 2 | Doesn't wear out | No physical degradation. Fails due to design errors. Changes introduce new bugs. |
| 3 | Custom-built (mostly) | Less component reuse than hardware (changing with modern frameworks) |
| 4 | Complex | Millions of states, non-linear complexity growth |
| 5 | Flexible | Easy to change, but leads to scope creep |
| 6 | Human-dependent | Quality depends on developer skill |

---
---

## 1.4 Software Development Life Cycle (SDLC) — In Depth

**Definition:** SDLC is a **structured framework** that defines the complete process for planning, creating, testing, deploying, and maintaining software. It provides a **step-by-step approach** that ensures quality and correctness of the software.

> **SDLC = a roadmap for building software from idea to delivery and beyond.**

---

### 1.4.1 Why do we need SDLC?

Without SDLC:
- Developers start coding without planning → chaos
- No clear requirements → wrong product built
- No testing plan → buggy software
- No maintenance plan → software becomes unusable

With SDLC:
- ✅ Clear phases with defined deliverables
- ✅ Everyone knows what to do and when
- ✅ Quality checkpoints at each phase
- ✅ Predictable timelines and budgets

---

### 1.4.2 Phases of SDLC (Detailed)

```mermaid
graph TD
    A["📋 Phase 1: Planning & Feasibility Study"] --> B["📝 Phase 2: Requirement Analysis"]
    B --> C["🏗️ Phase 3: System Design"]
    C --> D["💻 Phase 4: Implementation / Coding"]
    D --> E["🧪 Phase 5: Testing"]
    E --> F["🚀 Phase 6: Deployment"]
    F --> G["🔧 Phase 7: Maintenance"]
```

---

#### 📋 Phase 1: Planning & Feasibility Study

**Purpose:** Decide WHETHER to build the software and HOW to approach it.

**Activities:**
- Define the **scope** of the project
- Estimate **cost, time, and resources**
- Conduct **feasibility study**:
  - **Technical Feasibility** — Can we build it with current technology?
  - **Economic Feasibility** — Is it cost-effective? Will benefits > costs?
  - **Operational Feasibility** — Will users actually use it?
  - **Legal Feasibility** — Any legal/compliance issues?
  - **Schedule Feasibility** — Can we finish in the given time?
- Create a **Project Plan**

**Output:** ✅ Project Plan, Feasibility Report

**Example (Library Management System):**
> The college wants a Library Management System. In the planning phase:
> - Technical: Yes, we can use Java + MySQL
> - Economic: Development cost ₹2 lakh vs manual cost ₹5 lakh/year → feasible
> - Operational: Librarian and students will use it → training needed
> - Schedule: 4 months is enough
> → **Decision: Go ahead with the project**

---

#### 📝 Phase 2: Requirement Analysis

**Purpose:** Understand WHAT the software should do. Gather all requirements from the customer/stakeholders.

**Activities:**
- Interview stakeholders (customers, users, managers)
- Document **functional requirements** (what the system should do)
- Document **non-functional requirements** (performance, security, usability)
- Create the **Software Requirements Specification (SRS)** document
- Get **sign-off** from the customer

**Output:** ✅ SRS Document (Software Requirements Specification)

**Example (Library Management System):**

| Requirement Type | Example Requirements |
|-----------------|---------------------|
| **Functional** | User can search for a book by title/author |
| **Functional** | Librarian can issue/return books |
| **Functional** | System sends overdue reminders |
| **Non-functional** | System should handle 500 concurrent users |
| **Non-functional** | Page load time < 2 seconds |
| **Non-functional** | Data must be encrypted |

---

### 📄 SRS — Software Requirements Specification (In Detail)

**Definition:** The SRS document is a **complete, detailed description** of what the software should do. It is the **most important document** produced during the Requirements phase.

> **Simple Analogy:**
> If you're building a house, the SRS is like the **complete blueprint + wish list** — it tells the builder exactly what the owner wants: how many rooms, where the kitchen should be, what material to use, how strong the foundation should be, etc.

---

#### Why is SRS Important?

| Without SRS | With SRS |
|-------------|----------|
| Developer guesses what to build | Developer knows **exactly** what to build |
| Customer and developer have **different expectations** | Both agree on the **same document** |
| No way to verify if the software is correct | SRS is the **benchmark** for testing |
| Disputes and confusion during development | Clear **contract** between customer and development team |
| Scope creep — features keep getting added | Scope is **defined and agreed upon** |

---

#### Who Writes the SRS?

- Written by: **System Analyst / Business Analyst / Requirements Engineer**
- Reviewed by: **Customer, Developers, Testers, Project Manager**
- Approved by: **Customer (sign-off)**

---

#### Structure / Contents of an SRS Document

> [!IMPORTANT]
> Know the sections of an SRS document — frequently asked in exams!

| Section | What it contains |
|---------|-----------------|
| **1. Introduction** | Purpose of the document, scope of the software, definitions, abbreviations, references |
| **2. Overall Description** | Product perspective, product features (high-level), user characteristics, constraints, assumptions |
| **3. Specific Requirements** | **Detailed** functional and non-functional requirements |
| **4. External Interface Requirements** | User interfaces, hardware interfaces, software interfaces, communication interfaces |
| **5. Non-Functional Requirements** | Performance, security, reliability, availability, maintainability |
| **6. Appendix** | Supporting diagrams, glossary, index |

---

#### Types of Requirements in SRS

##### 🔹 Functional Requirements
**What the system SHOULD DO** — the features and functions.

| Example (Library System) |
|--------------------------|
| The system shall allow students to **search books** by title, author, or ISBN |
| The system shall allow librarians to **issue and return** books |
| The system shall **calculate fines** automatically for overdue books |
| The system shall send **email reminders** 2 days before the due date |
| The system shall generate **monthly reports** of issued/returned books |

##### 🔹 Non-Functional Requirements
**HOW WELL the system should perform** — quality attributes.

| Type | Example |
|------|---------|
| **Performance** | The system shall respond to search queries within **2 seconds** |
| **Security** | All passwords shall be stored using **SHA-256 encryption** |
| **Reliability** | The system shall be available **99.9%** of the time (uptime) |
| **Scalability** | The system shall support up to **10,000 concurrent users** |
| **Usability** | A new user shall be able to learn the system in **less than 1 hour** |
| **Portability** | The system shall run on **Windows, Linux, and macOS** |
| **Maintainability** | Any module shall be modifiable within **2 days** of effort |

---

#### Characteristics of a Good SRS

A good SRS document should be:

| Characteristic | Meaning | Example |
|---------------|---------|---------|
| **Correct** | Every requirement is accurate and true | "System calculates fine at ₹5/day" — must match what customer actually wants |
| **Complete** | Nothing is missing — all requirements are documented | No "we'll figure this out later" — everything is specified |
| **Unambiguous** | Each requirement has only ONE possible interpretation | ❌ "The system should be fast" → ✅ "The system shall respond in < 2 seconds" |
| **Consistent** | No two requirements contradict each other | ❌ Req 1: "Use MySQL" + Req 2: "Use MongoDB" → contradiction! |
| **Verifiable / Testable** | Each requirement can be tested | ❌ "System should be user-friendly" (how to test?) → ✅ "User can complete registration in < 3 minutes" |
| **Modifiable** | Easy to change if requirements change | Well-organized, numbered sections, not a wall of text |
| **Traceable** | Each requirement can be traced back to its origin and forward to design/test | Req #5 → came from customer meeting on 15 Jan → tested by Test Case TC005 |
| **Ranked for importance** | Requirements are prioritized (must-have vs nice-to-have) | Priority 1 (Must): Book search | Priority 3 (Optional): Book recommendation |

> [!TIP]
> **Memory Trick for SRS Characteristics:**
> **C-C-U-C-V-M-T-R** → **C**orrect, **C**omplete, **U**nambiguous, **C**onsistent, **V**erifiable, **M**odifiable, **T**raceable, **R**anked

---

#### Example SRS — Library Management System (Shortened)

```
SOFTWARE REQUIREMENTS SPECIFICATION
=====================================
Project: Library Management System
Version: 1.0
Date: 30 September 2026

1. INTRODUCTION
   1.1 Purpose: This document describes the requirements for an 
       online Library Management System for ABC College.
   1.2 Scope: The system will manage book cataloging, issuing, 
       returning, fine calculation, and report generation.

2. OVERALL DESCRIPTION
   2.1 Users: Students, Librarians, Admin
   2.2 Constraints: Must work on college's existing servers
   2.3 Assumptions: All users have internet access

3. FUNCTIONAL REQUIREMENTS
   FR-01: Students can search books by title/author/ISBN
   FR-02: Librarian can add/edit/delete book records
   FR-03: Librarian can issue books to students (max 3 per student)
   FR-04: System calculates fine at ₹5/day for overdue books
   FR-05: System sends email reminder 2 days before due date
   FR-06: Admin can generate monthly reports

4. NON-FUNCTIONAL REQUIREMENTS
   NFR-01: Search results displayed within 2 seconds
   NFR-02: System available 99.5% uptime
   NFR-03: Passwords encrypted using SHA-256
   NFR-04: Supports 500 concurrent users
   NFR-05: Compatible with Chrome, Firefox, Edge

5. EXTERNAL INTERFACES
   UI-01: Web-based interface accessible via browser
   HW-01: Runs on college server (8GB RAM, Linux)
   SW-01: Backend: Java, Database: MySQL
```

---

#### 🏗️ Phase 3: System Design

**Purpose:** Define HOW the system will be built. Convert requirements into a blueprint.

**Activities:**
- **High-Level Design (HLD):**
  - System architecture (client-server? microservices?)
  - Technology stack selection
  - Module breakdown
  - Database design (ER diagrams)
  
- **Low-Level Design (LLD):**
  - Detailed design of each module
  - Class diagrams, sequence diagrams
  - Data structures, algorithms
  - Interface design (UI mockups)

**Output:** ✅ Design Document (SDD — Software Design Description)

**Example (Library Management System):**

```
High-Level Architecture:
┌─────────────┐     ┌─────────────┐     ┌─────────────┐
│   Frontend   │────▶│   Backend   │────▶│  Database   │
│  (HTML/CSS)  │     │   (Java)    │     │  (MySQL)    │
└─────────────┘     └─────────────┘     └─────────────┘

Modules:
├── User Management (Login, Register, Roles)
├── Book Management (Add, Search, Update, Delete)
├── Issue/Return Management
├── Fine Calculation
└── Reports & Analytics

Database Tables:
├── students (id, name, email, phone)
├── books (id, title, author, isbn, available_copies)
├── transactions (id, student_id, book_id, issue_date, return_date)
└── fines (id, transaction_id, amount, paid)
```

---

#### 💻 Phase 4: Implementation / Coding

**Purpose:** Actually BUILD the software by writing code based on the design.

**Activities:**
- Developers write code following the design document
- Follow **coding standards** and guidelines
- Use **version control** (Git)
- Perform **code reviews**
- Write **unit tests** along with code

**Output:** ✅ Source Code, Unit Test Results

**Example (Library Management System):**
```java
// Book Search Function — based on the design
public List<Book> searchBooks(String keyword) {
    String query = "SELECT * FROM books WHERE title LIKE ? OR author LIKE ?";
    // Connect to database
    // Execute query with keyword
    // Return list of matching books
    return bookList;
}
```

**Best Practices:**
- Write **clean, readable** code
- Use **meaningful variable names**
- Add **comments** where necessary
- Follow **modular design** — each function does one thing

---

#### 🧪 Phase 5: Testing

**Purpose:** Find and fix DEFECTS. Ensure the software works correctly and meets requirements.

**Activities:**
- **Unit Testing** — Test individual functions/modules
- **Integration Testing** — Test how modules work together
- **System Testing** — Test the complete system
- **User Acceptance Testing (UAT)** — Customer tests the software
- Log bugs → Fix → Re-test (**Bug Life Cycle**)

**Output:** ✅ Test Plans, Test Cases, Bug Reports, Test Summary Report

**Example (Library Management System):**

| Test Case ID | Test Scenario | Input | Expected Output | Result |
|-------------|--------------|-------|-----------------|--------|
| TC001 | Search existing book | "Data Structures" | Show book details | ✅ Pass |
| TC002 | Search non-existing book | "XYZ123" | "No books found" | ✅ Pass |
| TC003 | Issue book with 0 copies | Book with 0 available | "Book not available" | ✅ Pass |
| TC004 | Return book after due date | Return after 14 days | Fine calculated | ✅ Pass |
| TC005 | Login with wrong password | wrong@123 | "Invalid credentials" | ✅ Pass |

---

#### 🚀 Phase 6: Deployment

**Purpose:** Release the software to the users / production environment.

**Deployment Strategies:**

| Strategy | Description | When to use |
|----------|-------------|-------------|
| **Big Bang** | Replace old system with new system at once | Small systems, low risk |
| **Phased / Incremental** | Deploy in stages (one module at a time) | Large systems |
| **Parallel** | Run old and new system together for a period | Critical systems (banks) |
| **Pilot** | Deploy to a small group first, then roll out to all | When testing with real users first |

**Output:** ✅ Deployed Software, Deployment Guide, Release Notes

**Example (Library Management System):**
> Phase 1: Deploy to the **CS department** library (pilot)
> Phase 2: After 2 weeks of successful use, deploy to **all departments**
> Phase 3: Full college rollout

---

#### 🔧 Phase 7: Maintenance

**Purpose:** Keep the software running, fix bugs, and make enhancements after deployment.

> **Note:** Maintenance is the **LONGEST** and **MOST EXPENSIVE** phase — it accounts for **60–70%** of total software cost!

**Types of Maintenance:**

| Type | What it does | Example |
|------|-------------|---------|
| **Corrective** | Fix bugs found after deployment | Fix: search not returning results for special characters |
| **Adaptive** | Adapt to new environment (OS, hardware, regulations) | Update software to work with Windows 11 |
| **Perfective** | Add new features or improve existing ones | Add "Book Recommendation" feature |
| **Preventive** | Improve code to prevent future problems | Refactor old code, improve documentation |

**Output:** ✅ Updated Software, Maintenance Logs, Change Requests

---

### 1.4.3 Complete SDLC Flow — Summary Diagram

```mermaid
graph TD
    A["📋 PLANNING<br/>Feasibility Study<br/>Project Plan"] 
    B["📝 REQUIREMENTS<br/>Gather & Document<br/>SRS Document"]
    C["🏗️ DESIGN<br/>HLD + LLD<br/>Architecture, DB, UI"]
    D["💻 CODING<br/>Write Code<br/>Follow Design Docs"]
    E["🧪 TESTING<br/>Unit → Integration → System → UAT<br/>Find & Fix Bugs"]
    F["🚀 DEPLOYMENT<br/>Release to Users<br/>Big Bang / Phased / Pilot"]
    G["🔧 MAINTENANCE<br/>Corrective, Adaptive<br/>Perfective, Preventive"]

    A --> B --> C --> D --> E --> F --> G
    G -.->|"Feedback & Changes"| B
```

---

### 1.4.4 SDLC Models (Overview)

Different projects need different approaches. SDLC **models** define HOW to go through the phases.

---

#### 🔹 1. Waterfall Model

The **simplest and oldest** model. Phases flow **sequentially** like a waterfall — once a phase is done, you move to the next. **No going back.**

```mermaid
graph TD
    A["Requirements"] --> B["Design"]
    B --> C["Implementation"]
    C --> D["Testing"]
    D --> E["Deployment"]
    E --> F["Maintenance"]
```

**How it works:**
1. Complete ALL requirements first → sign-off
2. Complete ALL design → sign-off
3. Complete ALL coding → sign-off
4. Complete ALL testing → sign-off
5. Deploy
6. Maintain

**Example:**
> Building a **payroll system** for a small company with 50 employees. Requirements are clear: calculate salary, tax, generate payslips. Requirements won't change. → **Waterfall is perfect.**

| ✅ Advantages | ❌ Disadvantages |
|---|---|
| Simple & easy to understand | Cannot go back to previous phase |
| Well-documented at each stage | Working software only at the end |
| Easy to manage (rigid phases) | High risk for complex/long projects |
| Good when requirements are clear | Customer sees product only at the end |
| Works well for small projects | Not suitable for changing requirements |

**Best for:** Small projects, clear/fixed requirements, well-understood technology.

---

#### 🔹 2. Iterative Model

Build the software in **repeated cycles (iterations)**. Each iteration produces a **working version** with more features.

**Example:**
> Building an **e-commerce website**:
> - Iteration 1: User registration + login
> - Iteration 2: Product catalog + search
> - Iteration 3: Shopping cart + checkout
> - Iteration 4: Payment integration
> - Iteration 5: Order tracking + reviews

| ✅ Advantages | ❌ Disadvantages |
|---|---|
| Early working software | Architecture may need rework |
| Flexible to changes | More management complexity |
| Risk identified early | Requires experienced team |
| Customer feedback after each iteration | Not suitable for very small projects |

---

#### 🔹 3. Spiral Model (Boehm, 1986)

Combines **iterative development + risk analysis**. The project goes through **multiple spirals** (loops), each with 4 quadrants.

```mermaid
graph TD
    A["1️⃣ Planning<br/>Define objectives,<br/>alternatives, constraints"] --> B["2️⃣ Risk Analysis<br/>Identify risks,<br/>evaluate alternatives,<br/>build prototype"]
    B --> C["3️⃣ Engineering<br/>Develop & test<br/>the product"]
    C --> D["4️⃣ Evaluation<br/>Customer reviews<br/>the product"]
    D --> A
```

Each spiral = one complete cycle. With each spiral, the software becomes more complete.

**Example:**
> Building a **banking application** (high risk, complex):
> - Spiral 1: Build prototype of account management → analyze security risks
> - Spiral 2: Build transaction module → analyze performance risks
> - Spiral 3: Build loan module → analyze compliance risks
> - Spiral 4: Integration + final testing

| ✅ Advantages | ❌ Disadvantages |
|---|---|
| Best for large, high-risk projects | Expensive model |
| Strong risk management | Complex process |
| Customer feedback in each spiral | Requires risk analysis expertise |
| Flexible to changes | Not suitable for small/low-risk projects |

**Best for:** Large, expensive, high-risk projects (military, banking, healthcare).

---

#### 🔹 4. V-Model (Verification & Validation Model)

Extension of Waterfall. Each **development phase** has a **corresponding testing phase** directly opposite to it.

```
     Requirements Analysis  ←————————→  Acceptance Testing
           ↓                                     ↑
     System Design  ←———————————→  System Testing
           ↓                                ↑
     Module Design  ←——————→  Integration Testing
           ↓                         ↑
           └——→   Coding   →——→  Unit Testing
```

**Key Idea:** Testing is **planned in parallel** with development, not as an afterthought.

**Example:**
> Building **medical device software** (safety-critical):
> - While writing requirements → plan acceptance test cases
> - While designing system → plan system test cases
> - While designing modules → plan integration test cases
> - While coding → write unit tests

| ✅ Advantages | ❌ Disadvantages |
|---|---|
| Testing planned early | Rigid — no flexibility |
| Defects caught early (cheaper to fix) | No working software until coding is done |
| Clear & disciplined | Not suitable for changing requirements |
| Good for safety-critical systems | No prototypes for customer feedback |

**Best for:** Safety-critical systems (medical, aviation, defense) where quality is paramount.

---

#### 🔹 5. Prototype Model

Build a **quick, rough version** (prototype) first → show to customer → get feedback → refine or rebuild.

```mermaid
graph TD
    A["Gather Initial Requirements"] --> B["Build Quick Prototype"]
    B --> C["Customer Reviews Prototype"]
    C --> D{"Customer Satisfied?"}
    D -->|"No — give feedback"| E["Refine Prototype"]
    E --> C
    D -->|"Yes"| F["Build Actual System"]
```

**Types of Prototyping:**
| Type | Description |
|------|-------------|
| **Throwaway** | Build prototype → get feedback → throw it away → build real system from scratch |
| **Evolutionary** | Build prototype → keep improving it → prototype evolves into the final system |

**Example:**
> Building a **mobile app for food delivery**:
> - Customer says: "I want an app like Swiggy"
> - Requirements are vague → build a prototype with basic screens
> - Show to customer: "Is this what you want?"
> - Customer: "Change the color, move the cart here, add filters"
> - Refine → show again → repeat until customer approves
> - Build the final app

| ✅ Advantages | ❌ Disadvantages |
|---|---|
| Customer involved from the start | Prototype may become the final product (poor quality) |
| Requirements clarified early | Customer may think prototype IS the final product |
| Reduces risk of building wrong product | Can lead to scope creep |
| Good when requirements are unclear | Time spent on prototype may be wasted |

**Best for:** Projects where requirements are unclear or vague.

---

#### 🔹 6. RAD Model (Rapid Application Development)

Focuses on **fast delivery** using **component-based construction** and **parallel development**.

**Phases:**
1. **Business Modeling** — What data drives the business?
2. **Data Modeling** — What data objects are needed?
3. **Process Modeling** — How are data objects transformed?
4. **Application Generation** — Use automated tools & reusable components
5. **Testing & Turnover** — Test integrated system

**Key Feature:** Multiple teams work on different modules **in parallel** → fast delivery (60–90 days).

**Example:**
> A company needs an **HR management system** in 2 months:
> - Team 1: Employee module (in parallel)
> - Team 2: Payroll module (in parallel)
> - Team 3: Leave management module (in parallel)
> - All teams use reusable UI components and code generators
> - Integrate all modules → test → deliver in 60 days

| ✅ Advantages | ❌ Disadvantages |
|---|---|
| Very fast delivery (60–90 days) | Needs highly skilled developers |
| Reusable components | Not suitable for large systems |
| Customer feedback throughout | Requires modularizable system |
| Parallel development saves time | High dependency on reusable components |

**Best for:** Projects with tight deadlines and modular requirements.

---

#### 🔹 7. Incremental Model

Divide the system into **small increments**. Each increment delivers a **functional part** of the system. First increment = **core product**.

```mermaid
graph LR
    A["Increment 1<br/>Core Features"] --> B["Increment 2<br/>+ More Features"]
    B --> C["Increment 3<br/>+ More Features"]
    C --> D["Increment N<br/>Complete Product"]
```

**Example:**
> Building a **word processor** (like MS Word):
> - Increment 1: Basic text editing (type, delete, save, open)
> - Increment 2: Formatting (bold, italic, fonts, colors)
> - Increment 3: Spell check + grammar check
> - Increment 4: Tables, images, headers/footers
> - Increment 5: Mail merge, macros, collaboration

| ✅ Advantages | ❌ Disadvantages |
|---|---|
| Early delivery of partial product | Needs good planning of increments |
| Customer gets core features first | Total cost may be higher than waterfall |
| Easy to test (small increments) | Requires clear interface between increments |
| Flexible — later increments can change | Integration issues between increments |
| Lower initial investment | May need architecture rework |

**Best for:** Large projects where core features are needed early.

---

### 1.4.5 SDLC Models — Final Comparison Table

| Model | Approach | Flexibility | Risk Handling | Customer Involvement | Best For |
|-------|----------|-------------|---------------|---------------------|----------|
| **Waterfall** | Linear, sequential | ❌ Low | ❌ Poor | Only at start & end | Small, clear requirements |
| **Iterative** | Repeated cycles | ✅ High | ✅ Good | After each iteration | Evolving requirements |
| **Spiral** | Iterative + risk-driven | ✅ High | ✅✅ Best | Each spiral | Large, high-risk projects |
| **V-Model** | Sequential + parallel testing | ❌ Low | ⚠️ Medium | Start & end | Safety-critical systems |
| **Prototype** | Build-demo-refine | ✅ High | ✅ Good | Throughout | Unclear requirements |
| **RAD** | Parallel, component-based | ✅ High | ⚠️ Medium | Throughout | Fast delivery, modular systems |
| **Incremental** | Build in pieces | ✅ High | ✅ Good | After each increment | Large projects, early delivery |

---

> [!TIP]
> **Exam Tips for Chapter 1:**
> - Know the **IEEE definition** of Software Engineering
> - **"Software doesn't wear out"** — explain with failure curve diagram (hardware bathtub curve vs software stepped curve)
> - **"Software is developed, not manufactured"** — explain hardware factory vs software engineering difference
> - Know **all 7 SDLC phases** with activities & outputs for each
> - Be able to compare at least **3–4 SDLC models** with pros/cons
> - **Waterfall vs Spiral vs V-Model** — very common comparison question
