# MTCA23107: Agile Methodologies — Simple Definitions, Key Points & Complete Diagrams

> Based on the **MTCA23107** College Syllabus & Lecture Notes (Units 1–6).

---

## Table of Contents
1. [Unit 1: Introduction to Software Engineering (10%)](#unit-1-introduction-to-software-engineering-10)
2. [Unit 2: Testing (17%)](#unit-2-testing-17)
3. [Unit 3: Agile Development & UML Diagrams (23%)](#unit-3-agile-development--uml-diagrams-23)
4. [Unit 4: Scrum and Extreme Programming (XP) (17%)](#unit-4-scrum-and-extreme-programming-xp-17)
5. [Unit 5: Agile Project Management & Tools (23%)](#unit-5-agile-project-management--tools-23)
6. [Unit 6: Introduction to Git and GitHub (10%)](#unit-6-introduction-to-git-and-github-10)

---

## Unit 1: Introduction to Software Engineering (10%)

### 1.1 Introduction to Software Engineering
**Definition (Software):**  
Software is a collection of programs, instructions, and related data that tells a computer how to perform specific tasks.

**Definition (Software Engineering):**  
Software Engineering is the systematic, disciplined, and quantifiable application of engineering principles to design, develop, test, and maintain high-quality software.

**Key Points:**
- **Software** consists of:
  1. Computer programs (instructions that provide desired features and performance).
  2. Data structures (enable programs to manipulate information).
  3. Descriptive documents (user manuals, virtual/hard-copy guides).
- **Characteristics of Software:**
  - Software is **developed/engineered**, not manufactured like hardware.
  - Software **does not wear out** physically, but it **deteriorates** over time due to repeated changes and bug fixes.
  - Most software is **custom-built**, though component-based reuse is growing.
- **Layered Technology of Software Engineering (4 Layers):**
  1. **A Quality Focus:** The foundation (e.g., Total Quality Management, Six Sigma).
  2. **Process:** The glue holding layers together; defines framework and milestones.
  3. **Methods:** Technical "how-to" (analysis, design, coding, testing).
  4. **Tools (CASE):** Automated/semi-automated support for process and methods.
- **Applications:** Business-process re-engineering, communication networks, computer graphics, e-commerce, education, embedded systems.

**Diagram: Software Engineering Layered Technology**
```mermaid
flowchart TB
    T["Tools (CASE - Automated Support)"] --> M["Methods (Analysis, Design, Coding, Testing)"]
    M --> P["Process (Framework, Milestones, Control)"]
    P --> Q["A Quality Focus (Foundation - TQM / Six Sigma)"]
```

---

### 1.2 Software Development Life Cycle (SDLC)
**Simple Definition:**  
SDLC (Software Development Life Cycle) is a step-by-step framework followed by the software industry to plan, design, build, test, and deploy high-quality software within time and cost estimates.

**Key Points:**
- Also called **Software Development Process** (standardized by **ISO/IEC 12207**).
- **6 Phases of SDLC:**
  1. **Planning:** Requirement analysis with customer/domain experts; technical, operational, and economic feasibility study.
  2. **Defining Requirements:** Documenting and approving requirements in the **SRS (Software Requirement Specification)**.
  3. **Designing Product Architecture:** Creating system architecture, models, and blueprints based on SRS.
  4. **Building / Developing:** Actual coding using languages (C, C++, Java, PHP, etc.) and tools (compilers, debuggers).
  5. **Testing:** Finding, tracking, and fixing defects until quality meets SRS standards.
  6. **Deployment:** Releasing the tested product to the live market/users (often in stages).
- **Example (College Attendance App):** Planning (check budget/tech) -> Requirements (SRS for login & attendance) -> Design (DB schema & UI screens) -> Coding (Java/React) -> Testing (fix login bugs) -> Deployment (launch on college portal).

**Diagram: SDLC Workflow**
```mermaid
flowchart LR
    P["1. Planning & Feasibility"] --> R["2. Defining Requirements (SRS)"]
    R --> D["3. Designing Architecture"]
    D --> B["4. Building / Coding"]
    B --> T["5. Testing & Bug Fixing"]
    T --> Dep["6. Deployment"]
    Dep -.->|"Maintenance & Updates"| P
```

---

## Unit 2: Testing (17%)

### 2.1 Introduction & Principles of Software Testing
**Simple Definition:**  
Software Testing is the process of executing a program with the aim of finding errors and verifying that the actual software matches expected requirements.

**Key Points:**
- **3 Core Principles:**
  1. **Testing shows the presence of defects:** It proves bugs exist, not that software is 100% bug-free.
  2. **Exhaustive testing is not possible:** Testing all possible inputs/combinations is impossible; we test a smart subset.
  3. **Early testing:** Starting testing early in SDLC (e.g., requirement stage) saves cost and prevents complex bugs.
- **3 Main Categories:** Functional Testing, Non-Functional (Performance) Testing, and Maintenance (Regression) Testing.
- **Quality Assurance (QA):** Proactive, process-oriented activity focused on *preventing* defects before they occur.
- **Example:** In a login form, testing that valid credentials log the user in and invalid passwords show an error message. Exhaustive testing is impossible because testing *every* possible string of 1–20 characters would take trillions of combinations.

---

### 2.2 Verification & Validation
**Simple Definition:**  
- **Verification** checks *"Are we building the product right?"* (static checking of documents/code against specifications).  
- **Validation** checks *"Are we building the right product?"* (dynamic testing of the actual running software against user needs).

**Key Points:**
| Aspect | Verification | Validation |
| :--- | :--- | :--- |
| **Type** | Static testing (no code execution) | Dynamic testing (executes code) |
| **Checks** | Documents, design, code, specs | Actual working software product |
| **Methods** | Reviews, walkthroughs, inspections, desk-checking | Black-box, White-box, Non-functional testing |
| **Goal** | Conformance to specifications | Meets customer expectations |
| **Timing** | Early stage of development | After/during coding on actual product |

**Example:**  
- *Verification:* Reviewing the SRS document and login flowchart to confirm all requirements are listed.  
- *Validation:* Running the actual app and entering a username/password to verify login works for the user.

**Diagram: Verification vs Validation**
```mermaid
flowchart LR
    subgraph V1["Verification (Static - No Execution)"]
        Req["Requirements & Design"] --> Rev["Reviews / Walkthroughs / Inspections"]
        Rev --> Spec["Matches Specification?"]
    end
    subgraph V2["Validation (Dynamic - Code Execution)"]
        Code["Executable Software"] --> Test["Black-Box / White-Box / System Tests"]
        Test --> User["Meets Customer Needs?"]
    end
    V1 --> V2
```

---

### 2.3 Types of Testing
**Simple Definition:**  
Types of testing are distinct levels and approaches used to verify individual units, integrated modules, full system behavior, performance, and user acceptance.

**Key Points & Examples:**
1. **Unit Testing:** Tests the smallest unit (function, loop, method) by the programmer.  
   *Example:* Testing a single `calculateDiscount(price)` function or checking if a `for` loop and variable initialization work properly.
2. **Integration Testing:** Combines unit-tested modules and tests their interaction (Top-down, Bottom-up, Sandwich, Big-Bang).  
   *Example:* Combining the *Login* module and *Dashboard* module to verify that logging in redirects to the user's dashboard.
3. **Regression Testing:** Re-tests existing modules after adding new modules/changes to ensure nothing broke.  
   *Example:* In a school system (*Staff*, *Students*, *Finance*), after adding a new *Library* module, re-testing *Staff* and *Students* to confirm they still work properly.
4. **Smoke Testing:** Initial quick check to verify basic stability before deeper testing ("did it catch fire?").  
   *Example:* Checking if the app launches and basic login/navigation works before starting full QA on a new build.
5. **Alpha Testing:** Internal acceptance testing by QA team before customer release.  
   *Example:* Software company's internal QA testers testing a new e-commerce app inside the office before public release.
6. **Beta Testing:** Real-world acceptance testing by limited end-users at customer sites.  
   *Example:* Releasing an early version of a mobile game or app to 500 real users to collect feedback and crash reports.
7. **System Testing:** Black-box testing of the complete integrated system across OS/environments.  
   *Example:* Testing a complete banking website end-to-end on Windows, macOS, Chrome, and Android.
8. **Stress Testing:** Tests system under extreme/unfavorable conditions (max memory, heavy disk, thrashing).  
   *Example:* Simulating 50,000 simultaneous users or filling up server memory/disk to see if the system crashes or recovers safely.
9. **Performance (Load) Testing:** Measures speed, responsiveness, and processor cycles under expected load.  
   *Example:* Checking if an exam portal loads pages in under 2 seconds when 1,000 students log in together.
10. **Object-Oriented Testing:** Combines requirement, design, code, integration, system, and user testing for OOP software.  
    *Example:* Testing classes, objects, inheritance, and polymorphism in a Java `BankAccount` / `SavingsAccount` hierarchy.

**Diagram: Testing Levels & Flow**
```mermaid
flowchart LR
    U["1. Unit Testing"] --> I["2. Integration Testing"]
    I --> Sm["3. Smoke Testing"]
    Sm --> Sy["4. System / Performance / Stress"]
    Sy --> R["5. Regression Testing"]
    R --> A["6. Alpha Testing (Internal QA)"]
    A --> B["7. Beta Testing (End Users)"]
```

---

### 2.4 White Box Testing vs Black Box Testing
**Simple Definition:**  
- **White Box Testing** (Clear/Structural Testing) tests the internal code logic, paths, and data structures of the program.  
- **Black Box Testing** (Behavioral/Functional Testing) tests input-output functionality without looking at internal code.

**Key Points:**
- **White Box Testing:**
  - *Techniques:*
    1. **Control-Flow Testing:** Covers all statements and branch conditions (True/False).
    2. **Data-Flow Testing:** Tracks variable declaration, definition, usage, and modification.
  - *Advantages:* Reveals hidden code errors, spots dead code, forces careful reasoning.
  - *Disadvantages:* Expensive, requires deep programming knowledge, easy to miss lines.
  - *Example:* Checking an `if (age >= 18)` branch in code for both `true` (`age = 20`) and `false` (`age = 15`) paths, and tracking where `age` is declared and modified.
- **Black Box Testing:**
  - *Finds errors in:* Missing functions, interface errors, DB/data structure errors, performance, initialization/termination.
  - *Techniques:*
    1. **Equivalence Class Partitioning:** Divides inputs into valid/invalid classes; testing one represents the class. *(Example: For marks 0–100, test `-5` [invalid], `50` [valid], `110` [invalid].)*
    2. **Boundary Value Analysis (BVA):** Tests extreme lower and upper boundary values. *(Example: For age 18–60, test `17, 18, 19` and `59, 60, 61`.)*
    3. **Cause-Effect Graphing:** Tests systematic combinations of inputs (causes) and outputs (effects).
    4. **Pair-wise Testing:** Tests pairs of multiple input parameters. *(Example: Testing OS [Windows/Mac] paired with Browser [Chrome/Edge].)*
    5. **State-Based Testing:** Tests system behavior based on state transitions and inputs. *(Example: ATM card states: Inserted -> PIN Verified -> Cash Dispensed -> Blocked after 3 wrong PINs.)*

**Diagram: White Box vs Black Box Testing**
```mermaid
flowchart TB
    subgraph WB["White Box Testing (Internal Logic Known)"]
        WIn["Test Inputs"] --> Code["Code Paths, Loops & Variables"] --> WOut["Verify Execution & Branches"]
    end
    subgraph BB["Black Box Testing (Internal Logic Hidden)"]
        BIn["Inputs (Equivalence / Boundary)"] --> Box["Software System (Opaque Box)"] --> BOut["Compare Actual vs Expected Output"]
    end
```

---

## Unit 3: Agile Development & UML Diagrams (23%)

### 3.1 Agile, Agility & Agile Process Model
**Simple Definition:**  
**Agile** is an iterative and incremental software development approach that divides work into small time-boxes to deliver working software quickly and adapt to changing customer requirements.  
**Agility** is the ability to move quickly, lightly, and respond rapidly to sudden market or requirement changes through intense customer interaction.

**Key Points:**
- **Core Agile Principles:**
  - Satisfy customer through early & continuous delivery.
  - Welcome changing requirements even late in development.
  - Deliver working software frequently (every 1–4 weeks).
  - Business people and developers work together daily.
  - Emphasize face-to-face communication, motivated individuals, simplicity, and self-organizing teams.
  - Working software is the primary measure of progress.
- **6 Steps in the Agile Model:**
  1. **Requirement Gathering:** Understand customer needs, goals, and feasibility.
  2. **Design Requirements:** Create wireframes, user flows, and high-level UML diagrams/prototypes.
  3. **Construction / Iteration:** Code and integrate features in 1–4 week cycles.
  4. **Testing / QA:** Perform Unit, Integration, and System testing.
  5. **Deployment:** Release working increment to live/test environment.
  6. **Feedback:** Gather user feedback, fix bugs, and plan next iteration.
- **Benefits of Agile Model:**
  - Pair programming yields cleaner code with fewer errors.
  - Reduces total project development time.
  - Better team collaboration via face-to-face communication.
  - Customers see working updates after every iteration and can easily request changes.
- **Example:** Building a food-delivery app in sprints: Sprint 1 delivers *Login & Restaurant List*; Sprint 2 adds *Cart & Checkout*; Sprint 3 adds *Live Order Tracking* based on user feedback.

**Diagram: Agile Iterative & Incremental Process**
```mermaid
flowchart LR
    RG["1. Requirement Gathering"] --> DR["2. Design (UML & Wireframes)"]
    DR --> CI["3. Construction / Iteration (1-4 Weeks)"]
    CI --> QA["4. Testing / QA"]
    QA --> Dep["5. Deployment"]
    Dep --> FB["6. Customer Feedback"]
    FB -.->|"Next Iteration"| RG
```

---

### 3.2 Agile Process Models (ASD, DSDM, Crystal, FDD, Agile Modeling)

#### A. Adaptive Software Development (ASD)
**Simple Definition:**  
ASD (developed by Jim Highsmith) is an Agile method designed for building complex, unpredictable systems by emphasizing **continuous adaptation**, **decentralized team control**, and **ongoing learning**.

**Key Points:**
- **Core Characteristics / Principles of ASD:**
  1. **Adaptability:** High-level adaptive planning instead of rigid, fixed plans.
  2. **Collaborative Environment:** Open communication and trust among team members.
  3. **Continuous Learning:** Learning from each iteration and using feedback to improve.
  4. **Iterative Development:** Breaking work into small, functional increments.
  5. **Responsive to Change:** Quickly adapting to changing requirements, technology, or market needs.
  6. **Risk Management:** Identifying and addressing project risks early.
  7. **Empowerment & Ownership:** Decentralized decision-making at the team level.
- **3 Phases of ASD Lifecycle:**
  1. **Speculation:** Project initiation and adaptive planning using customer mission statement, user needs, and release cycles (replaces rigid "planning").
  2. **Collaboration:** Motivated teamwork where members trust each other to criticize without animosity, assist without resentment, and communicate problems openly.
  3. **Learning:** Team increases technical and domain understanding in 3 ways: **Focus groups**, **Technical reviews**, and **Project post-mortems**.
- **Example:** Developing an AI recommendation engine where user behavior keeps changing—the team speculates initial features, collaborates in 2-week cycles, and learns from live user click data to adapt the next cycle.

**Diagram: ASD 3-Phase Lifecycle**
```mermaid
flowchart LR
    S["1. Speculation (Adaptive Planning)"] --> C["2. Collaboration (Trust & Teamwork)"]
    C --> L["3. Learning (Focus Groups, Reviews, Post-Mortem)"]
    L -.->|"Adapt Next Cycle"| S
```

#### B. Dynamic Systems Development Method (DSDM)
**Simple Definition:**  
DSDM is an Agile framework that fixes **time, cost, and quality** at the start while varying **features** using **MoSCoW prioritization** to deliver business value strictly on schedule.

**Key Points:**
- **MoSCoW Prioritization Rules:**
  - **M — Must have:** Critical requirements without which the system fails (e.g., *Student Login & Exam Submission*).
  - **S — Should have:** Important features, not vital for day-1 launch (e.g., *Countdown Timer*).
  - **C — Could have:** Nice-to-have features if time permits (e.g., *Dark Mode*).
  - **W — Won't have (this time):** Deferred to a future release (e.g., *AI Proctoring*).
- **8 Core Principles of DSDM:** Focus on business need, Deliver on time, Collaborate, Never compromise quality, Build incrementally from firm foundations, Develop iteratively, Communicate continuously, Demonstrate control.
- **5 Phases of DSDM:**
  1. **Feasibility Study:** Check if project is technically and economically viable.
  2. **Business Study:** Analyze business processes, users, and high-level architecture.
  3. **Functional Model Iteration:** Build prototypes and gather user feedback.
  4. **Design & Build Iteration:** Refine prototypes into tested, working software.
  5. **Implementation:** Deploy the tested system to end-users and train them.

**Diagram: DSDM 5-Phase Workflow**
```mermaid
flowchart LR
    F["1. Feasibility Study"] --> B["2. Business Study"]
    B --> FM["3. Functional Model Iteration"]
    FM --> DB["4. Design & Build Iteration"]
    DB --> Imp["5. Implementation"]
```

#### C. Crystal
**Simple Definition:**  
Crystal (created by Alistair Cockburn) is a family of lightweight Agile methodologies tailored to **team size** and **system criticality**, prioritizing **people and communication** over rigid tools and processes.

**Key Points:**
- **Why Crystal Uses Colors (Family of Methods):**
  - *Crystal Clear:* Small teams (**1–6 people**), low criticality (e.g., internal college tool).
  - *Crystal Yellow:* Small-medium teams (**7–20 people**).
  - *Crystal Orange:* Medium-large teams (**21–40 people**).
  - *Crystal Red:* Large teams (**41–80+ people**), high criticality.
- **7 Core Properties of Crystal:**
  1. **Frequent Delivery:** Release working code to users regularly.
  2. **Reflective Improvement:** Team holds regular retrospectives to improve process.
  3. **Osmotic Communication:** Team sits together so information flows naturally.
  4. **Personal Safety:** Members can speak up about problems without fear.
  5. **Focus:** Clear priorities and uninterrupted time to work.
  6. **Easy Access to Expert Users:** Direct contact with real users for fast answers.
  7. **Technical Environment:** Automated tests, configuration management, and frequent integration.
- **Example:** A 4-person startup building a campus event app uses **Crystal Clear**—sitting at one table (osmotic communication) and releasing updates every week with minimal paperwork.

#### D. Feature Driven Development (FDD)
**Simple Definition:**  
FDD is a client-centric, iterative Agile model that organizes software development around designing and building small, tangible, client-valued **features** (each taking **2 weeks or less**).

**Key Points:**
- **Feature Naming Pattern:** `<action> <result> <object>` (e.g., *"Calculate the total of a sale"*, *"Verify the password of a user"*).
- **5 Processes of FDD:**
  1. **Develop an Overall Model:** Domain experts and architects create a high-level object model.
  2. **Build a Feature List:** Break the domain into a list of small client-valued features.
  3. **Plan by Feature:** Sequence features by priority, dependencies, and assign to Chief Programmers.
  4. **Design by Feature:** Create sequence diagrams and class designs for a small group of features.
  5. **Build by Feature:** Write code, unit test, inspect code, and promote to the main build.
- **Best Used When:** Working with larger teams that need predictable, feature-by-feature progress tracking.

**Diagram: FDD 5-Process Lifecycle**
```mermaid
flowchart LR
    M["1. Develop Overall Model"] --> FL["2. Build Feature List"]
    FL --> P["3. Plan by Feature"]
    P --> D["4. Design by Feature"]
    D --> B["5. Build by Feature"]
    B -.->|"Next Feature Set"| D
```

#### E. Agile Modeling (AM)
**Simple Definition:**  
Agile Modeling (developed by Scott Ambler) is a practice-based methodology for **lightweight, just-enough modeling and documentation** (whiteboard sketches, simple UML diagrams) that supports Agile coding without heavy bureaucracy.

**Key Points:**
- **5 Core Values:** **Communication**, **Simplicity**, **Feedback**, **Courage**, **Humility**.
- **Key Practices:**
  - **Model with a Purpose:** Know *why* and *for whom* you are drawing a diagram.
  - **Travel Light:** Keep only essential models; discard temporary whiteboard sketches.
  - **Use Multiple Models:** Combine simple Use Case, Class, or UI sketches as needed.
  - **Depict Models Simply:** Avoid unnecessary UML details; focus on clarity.
  - **Prove It with Code:** Validate models immediately by writing working code.
- **Example:** Instead of writing a 100-page design document, developers spend 20 minutes sketching a Use Case & Database table on a whiteboard, take a photo, and start coding.

**Diagram: Overview of Agile Process Models**
```mermaid
flowchart TB
    Agile["Agile Process Models"]
    Agile --> ASD["ASD (Speculate -> Collaborate -> Learn)"]
    Agile --> DSDM["DSDM (Fixed Time/Cost + MoSCoW)"]
    Agile --> Cry["Crystal (Tailored by Team Size & Criticality)"]
    Agile --> FDD["FDD (5 Steps: Model -> Feature List -> Plan -> Design -> Build)"]
    Agile --> AM["Agile Modeling (Lightweight 'Just-Enough' Diagrams)"]
```

---

### 3.3 UML Diagrams (Use Case & Deployment Diagrams)

**Simple Definition of UML:**  
UML (Unified Modeling Language) is a standardized visual modeling language (not a programming language) used to visualize, design, and document the structure and behavior of a software system.

**Need for UML:**
- **Simplifies Complex Systems:** Makes large architectures easy to understand visually.
- **Improves Communication:** Gives developers, designers, and clients a common visual language.
- **Supports Planning:** Helps teams spot design flaws before writing code.
- **Helps Documentation:** Serves as a clear reference for future maintenance.

#### A. Use Case Diagram
**Simple Definition:**  
A Use Case Diagram is a behavioral UML diagram that shows how external users (**actors**) interact with a system and what functions (**use cases**) the system provides—without showing internal code details.

**Key Points:**
- **4 Main Elements:**
  1. **Actor:** A person or external system (e.g., Student, Admin, Payment Gateway) interacting with the software—drawn as a stick figure **outside** the boundary.
  2. **Use Case:** A specific function or service provided by the system—drawn as an **oval inside** the boundary.
  3. **System Boundary:** A **rectangle** enclosing all use cases to define system scope.
  4. **Association:** A **solid line** connecting an actor to a use case.
- **2 Important Relationships:**
  - `<<include>>`: **Mandatory** sub-function always executed as part of the base use case (dashed arrow from Base -> Included). *Example:* **Generate Report** `<<include>>` **Print Report**.
  - `<<extend>>`: **Optional / Conditional** behavior triggered only under specific conditions (dashed arrow from Extending -> Base). *Example:* **Publish Results** `<<extend>>` **Manage Exam Schedule**.
- **Real-World Example (Online Exam Registration System):**
  - *Actors:* Student, Payment Gateway.
  - *Use Cases:* Login/Register, Select Exam, Manage Profile, Pay Exam Fee (`<<include>>` Verify Payment), View Result, Download Scorecard.

**Diagram: Use Case Diagram Example (Student Management System)**
```mermaid
flowchart LR
    Stu(["Student (Actor)"])
    Adm(["Admin (Actor)"])
    subgraph SMS["Student Management System"]
        UC1(("View Results"))
        UC2(("View Attendance"))
        UC3(("Manage Records"))
        UC4(("Generate Report"))
        UC5(("Print Report"))
    end
    Stu --- UC1
    Stu --- UC2
    Adm --- UC3
    Adm --- UC4
    UC4 -.->|"<<include>>"| UC5
```

#### B. Deployment Diagram
**Simple Definition:**  
A Deployment Diagram is a structural UML diagram that shows the physical hardware **nodes** (servers, mobile devices, workstations) and how software **components and artifacts** are deployed and communicate across them.

**Key Points:**
- **5 Main Elements & Notations:**
  1. **Node:** Physical hardware or execution environment (e.g., Server, Android Phone, PC)—drawn as a **3D cube/box**.
  2. **Component:** Modular, reusable software unit running on a node (e.g., Banking App, Transaction API)—drawn as a **rectangle with two small tabs**.
  3. **Artifact:** Physical file deployed on a node (e.g., `.apk`, `.jar`, `config.json`, Database)—drawn as a **rectangle with a folded corner**.
  4. **Interface:** Contract defining provided (`+`) or required (`-`) services between components.
  5. **Communication Path:** **Solid line** showing network link (e.g., HTTPS, TCP/IP) between nodes; **dashed line** shows dependency between components/artifacts.
- **Example (Mobile Banking System):**
  - *Android Device Node* hosts the **Banking App** component and `app-config.json` artifact.
  - *Banking Server Node* hosts the **Transaction API** component and **Accounts Database** artifact.
  - Both nodes communicate via an **HTTPS / Web Connection** communication path.

**Diagram: Deployment Diagram Example (Mobile Banking App)**
```mermaid
flowchart LR
    subgraph Mobile["<<device>> Android Device (Node)"]
        App["<<component>> Banking App"]
        Cfg["<<artifact>> app-config.json"]
    end
    subgraph Server["<<server>> Banking Server (Node)"]
        API["<<component>> Transaction API"]
        DB[("<<artifact>> Accounts Database")]
    end
    Mobile -- "HTTPS / Web Connection" --- Server
    App -.-> API
    API -.-> DB
```

---

## Unit 4: Scrum and Extreme Programming (XP) (17%)

### 4.1 Scrum & Self-Organizing Teams
**Simple Definition:**  
**Scrum** is a lightweight Agile framework (created by Ken Schwaber & Jeff Sutherland) that breaks complex work into fixed-length iterations called **Sprints** to deliver value incrementally.  
A **Self-Organizing Team** is a cross-functional team that manages its own work, responsibilities, and timelines without waiting for a manager to assign tasks.

**Key Points:**
- **Principles of Self-Organizing Teams:**
  - Collaboration & teamwork (open communication).
  - Competency (confidence in own and teammates' skills).
  - Regular growth & improvement.
  - Trust & respect (no micromanagement).
  - Continuity & shared ownership/commitment.

---

### 4.2 Scrum Planning, Collective Commitment & Scrum Roles
**Simple Definition:**  
**Collective Commitment** means the entire Scrum Team jointly decides how much work to take into a Sprint and shares total responsibility for achieving the Sprint Goal.

**Key Points:**
- **Collective Commitment Principles:** Team-driven planning (based on capacity & velocity), shared ownership (win or fail together), focus on Sprint Goal, fluid task distribution.
- **3 Scrum Roles:**
  1. **Product Owner (PO):** Manages and prioritizes the Product Backlog to maximize business value.
  2. **Scrum Master (SM):** Ensures Scrum practices are followed and removes blockers/impediments for the team.
  3. **Development Team:** Cross-functional professionals who design, build, test, and deliver the Increment.
- **Scrum Events (Ceremonies):**
  - **Sprint:** Time-boxed iteration (1–4 weeks) to build a usable increment.
  - **Sprint Planning:** Defines Sprint Goal and selects items for Sprint Backlog.
  - **Daily Scrum:** 15-minute daily stand-up to sync progress and spot blockers.
  - **Sprint Review:** Demonstrates completed Increment to stakeholders for feedback.
  - **Sprint Retrospective:** Team reflects on *how* they worked (what went well, what slipped, and 1–2 process improvements for next sprint).

**Diagram: Complete Scrum Workflow**
```mermaid
flowchart LR
    PB["Product Backlog (Owned by PO)"] --> SP["Sprint Planning"]
    SP --> SB["Sprint Backlog (Team Commitment)"]
    SB --> Sprint["Sprint (1-4 Weeks)"]
    Sprint --> DS["Daily Scrum (15 min)"]
    DS --> Sprint
    Sprint --> Inc["Usable Product Increment"]
    Inc --> SR["Sprint Review (Stakeholder Feedback)"]
    SR --> Retro["Sprint Retrospective (Process Improvement)"]
    Retro -.->|"Next Sprint"| SP
```

---

### 4.3 Extreme Programming (XP), Embracing Change & Incremental Design
**Simple Definition:**  
**Extreme Programming (XP)** is an Agile methodology focused on engineering excellence, **embracing change**, **simplicity**, **incremental design**, and frequent releases with continuous testing.

**Key Points:**
- **4 Phases / Activities of XP:**
  1. **Planning:** Customers write **User Stories**; team estimates effort and schedules small releases.
  2. **Design (Simplicity & Incremental Design):** Keep design as simple as possible for *current* stories (avoid over-engineering); refactor continuously as requirements evolve.
  3. **Coding:** Uses **Pair Programming** (two developers at one workstation), **Test-Driven Development (TDD)** (write tests before code), and **Continuous Integration**.
  4. **Testing:** Automated **Unit Tests** + customer-driven **Acceptance Tests** ensure quality.
- **Embracing Change:** Short iterations and continuous customer feedback allow requirements to change safely at any stage.
- **Example:** Two developers sit at one PC (Pair Programming): one writes unit test `testAddToCart()` first (TDD), then writes minimal code to pass it, and commits to GitHub (Continuous Integration).

**Diagram: Extreme Programming (XP) Workflow**
```mermaid
flowchart LR
    US["User Stories"] --> RP["Release Planning"]
    RP --> Iter["Short Iteration (Simple Design + Pair Programming + TDD)"]
    Iter --> AT["Unit & Acceptance Testing"]
    AT --> Rel["Small Frequent Release"]
    Rel -.->|"Customer Feedback / Change Request"| US
```

---

### 4.4 Kanban & Story Grooming
**Simple Definition:**  
- **Kanban** is a visual workflow management method that optimizes continuous delivery by visualizing tasks on a board and **limiting Work-In-Progress (WIP)**.  
- **Story Grooming (Backlog Refinement)** is the ongoing practice of reviewing, clarifying, splitting, estimating, and reprioritizing user stories in the Product Backlog so they are ready for Sprint Planning.

**Key Points:**
- **Kanban Principles & Board:**
  - Columns represent workflow stages (e.g., *Backlog / Received -> In Progress -> UAT / Review -> Done*).
  - **WIP Limits** prevent bottlenecks and keep work flowing steadily.
  - Continuous flow (no fixed-length sprints required); can be physical sticky notes or digital (Jira/Rally).
- **Story Grooming Activities:**
  - Clarifying details & acceptance criteria.
  - Splitting large stories into smaller ones.
  - Estimating effort (story points).
  - Reprioritizing by business value and removing outdated items.

**Diagram: Kanban Board with WIP Limits**
```mermaid
flowchart LR
    subgraph B1["Backlog"]
        T1["Story A"]
        T2["Story B"]
    end
    subgraph B2["In Progress (WIP Limit: 2)"]
        T3["Story C"]
        T4["Story D"]
    end
    subgraph B3["UAT / Testing (WIP Limit: 2)"]
        T5["Story E"]
    end
    subgraph B4["Done"]
        T6["Story F"]
    end
    B1 --> B2 --> B3 --> B4
```

---

## Unit 5: Agile Project Management & Tools (23%)

### 5.1 User Stories, Product Backlog, Sprint Backlog & Increment
**Simple Definition:**  
- **User Story:** An informal, short description of a feature written from the end-user's perspective (*"As a [user], I want [feature], so that [benefit]"*).
- **Product Backlog:** A prioritized, evolving list of all product features, bugs, and tasks managed by the Product Owner.
- **Sprint Backlog:** The subset of Product Backlog items selected for the current Sprint, plus the team's plan to deliver them.
- **Increment:** The sum of all completed Product Backlog items from current and previous sprints—integrated, tested, and ready to release.
- **Example:**  
  - *User Story:* "As a student, I want to download my exam hall ticket as a PDF so that I can bring it to the exam hall."  
  - *Product Backlog:* 20 stories (Login, Hall Ticket, Results, Fee Receipt, etc.).  
  - *Sprint Backlog:* Top 4 stories selected for Sprint 1.  
  - *Increment:* Working, tested Login + Hall Ticket module ready at the end of Sprint 1.

**Diagram: Backlog Hierarchy & Increment**
```mermaid
flowchart LR
    US["User Stories + Bugs + Tasks"] --> PB["Product Backlog (Prioritized by PO)"]
    PB -->|"Selected in Sprint Planning"| SB["Sprint Backlog (Owned by Dev Team)"]
    SB -->|"Completed & Tested"| Inc["Potentially Releasable Increment"]
```

---

### 5.2 Sprint Planning, Sprint Execution & Sprint Review
**Simple Definition:**  
- **Sprint Planning:** Sets the Sprint Goal and Sprint Backlog before work begins (max 8 hours for a 1-month sprint).
- **Sprint Execution:** Builds, integrates, and tests the Increment within the fixed 1–4 week window while protecting scope.
- **Sprint Review:** Inspects the completed Increment with stakeholders to gather feedback and update the Product Backlog.

**Key Points:**
- **Sprint Planning Inputs:** Refined Product Backlog, Definition of Done (DoD), team capacity, past velocity.
- **Sprint Execution Practices:** Daily Scrum (15-min sync), build to "Done" (code + QA + bug fixes inside sprint), Scrum Master removes blockers, scope changes negotiated with PO.
- **Sprint Review vs Retrospective:** Review inspects the **product** with stakeholders; Retrospective inspects the **team process** internally.

---

### 5.3 Agile Metrics: Burndown Charts & Velocity Tracking
**Simple Definition:**  
- **Burndown Chart:** A line graph showing **remaining work** (Y-axis) vs **time/days** (X-axis) in a sprint to track if the team is on schedule.
- **Velocity Tracking:** Measuring the total **story points** completed per sprint to predict how much work the team can handle in future sprints.

**Key Points:**
- **Reading a Burndown Chart:**
  - *Ideal Line:* Straight diagonal line from total work down to zero.
  - *Actual Line above Ideal Line:* Team is **behind schedule**.
  - *Actual Line below Ideal Line:* Team is **ahead of schedule**.
- **How Velocity Works:** Sum story points of *fully completed* stories at sprint end -> average across sprints to plan future capacity.
- **Example:** If a team completes `20` points in Sprint 1, `25` in Sprint 2, and `30` in Sprint 3, their **average velocity** is `(20 + 25 + 30) / 3 = 25` story points per sprint.

**Diagram: Sample 10-Day Sprint Burndown Chart (100 Story Points)**
```mermaid
xychart-beta
    title "Sprint Burndown Chart (Remaining Story Points)"
    x-axis ["Day 0", "Day 2", "Day 4", "Day 6", "Day 8", "Day 10"]
    y-axis "Remaining Story Points" 0 --> 100
    line [100, 80, 60, 40, 20, 0]
    line [100, 85, 70, 45, 18, 0]
```

---

### 5.4 Introduction to Agile Development Tools & Atlassian Jira
**Simple Definition:**  
**Agile Development Tools** are software platforms that help teams plan backlogs, track sprints, manage code/CI-CD, and collaborate visually.  
**Atlassian Jira** is a widely used Agile project management, issue tracking, and workflow tool built around three core concepts: **Project, Issue, and Workflow**.

**Key Points:**
- **Overview of Agile Web Development Tools:**
  - *Project & Sprint Tracking:* **Jira**, Trello, Asana, Azure Boards, Rally.
  - *Version Control & Collaboration:* **GitHub**, GitLab, Bitbucket.
  - *CI/CD & Testing:* Jenkins, GitHub Actions, Selenium.
  - *Team Communication & Docs:* Slack, Microsoft Teams, Confluence.
- **Atlassian Jira Core Concepts:**
  - **Creating a Project:** Admin goes to *Project -> Create Project* -> chooses template (e.g., Scrum / Kanban / Basic Software) -> enters Project Name & Key -> Submit.
  - **Adding Tasks & Subtasks:** Click **Create** -> select Project & Issue Type (Story, Task, Bug, Subtask) -> enter Summary & Description -> Create.
  - **Managing Sprints:** Create Sprint in Backlog -> drag prioritized tasks/stories into Sprint -> Start Sprint -> track on Agile/Scrum Board -> Complete Sprint.
  - **Jira Issue Workflow (Lifecycle):** `Open` -> `In Progress` -> `Resolved` -> `Closed` (or `Reopened` if verification fails).

**Diagram: Jira Issue Workflow Lifecycle**
```mermaid
flowchart LR
    O["Open Issue"] -->|"Start Work"| IP["In Progress"]
    IP -->|"Subtasks Done"| R["Resolved (Pending Verification)"]
    R -->|"Verified OK"| C["Closed"]
    R -->|"Fix Incomplete"| RO["Reopened"]
    RO -->|"Re-assign"| IP
```

---

## Unit 6: Introduction to Git and GitHub (10%)

### 6.1 Overview of Git, GitHub & Repository Structure
**Simple Definition:**  
- **Git** is a free, fast **Distributed Version Control System (DVCS)** created by Linus Torvalds (2005) to track code changes and support team collaboration.
- **GitHub** is a web-based hosting platform for Git repositories that adds a graphical interface, pull requests, issue tracking, and SDLC workflows.

**Key Points:**
- **CVCS vs DVCS:** In CVCS, a central server failure stops everyone (single point of failure). In **DVCS (Git)**, every developer's clone is a full backup of the entire repository and history, allowing offline commits and branching.
- **Advantages of Git:** Fast & small (C-based, compressed), implicit backup, SHA-1 security/checksums, no heavy server hardware needed, easy/instant branching.
- **Git Architecture (3 Areas):**
  1. **Working Directory:** Local folder where you edit files.
  2. **Staging Area (Index):** Holding area for changes selected (`git add`) for the next commit.
  3. **Local Repository (`.git`):** Stores permanent snapshots (`git commit`).
- **Git Internal Objects:** **Blobs** (file data), **Trees** (directories), **Commits** (snapshots with SHA-1 hash & parent pointer), **Branches** (movable pointers; default `main`/`master`), **Tags** (immutable release markers), **HEAD** (pointer to current branch/commit).

| Git | GitHub |
| :--- | :--- |
| Local software (CLI tool) | Web-hosted cloud service (GUI) |
| Manages local version history | Hosts remote repositories online |
| Works offline | Requires internet for web collaboration |

**Diagram: Git 3-Stage Architecture & Remote Sync**
```mermaid
flowchart LR
    WD["Working Directory (Edit Files)"] -->|"git add"| SA["Staging Area / Index"]
    SA -->|"git commit"| LR["Local Repository (.git)"]
    LR -->|"git push"| RR["Remote Repository (GitHub)"]
    RR -->|"git pull / clone"| WD
```

---

### 6.2 Version Control with Git (Adding Code, Branching, Merging & Conflicts)
**Simple Definition:**  
Git version control tracks code snapshots via **staging and committing**, isolates new features using **branches**, combines work via **merging**, and resolves overlapping edits through **conflict resolution**.

**Key Points:**
- **Adding Code to a Repository:**
  - `git init` — Initialize a new local Git repository.
  - `git clone <url>` — Copy a remote repository locally.
  - `git status` — Check untracked, modified, or staged files.
  - `git add <file>` (or `git add .`) — Stage changes.
  - `git commit -m "message"` — Save staged snapshot to repository history.
  - `git push` / `git pull` — Sync commits with GitHub.
- **Creating & Merging Branches:**
  - `git branch` — List branches.
  - `git branch <name>` / `git checkout -b <name>` — Create (and switch to) a new feature branch.
  - `git checkout main` -> `git merge <feature-branch>` — Combine feature branch changes into `main`.
- **Resolving Merge Conflicts:**
  1. **When it happens:** Two branches modify the **same lines** of the same file differently and are merged.
  2. **How to resolve:**
     - Git pauses the merge and marks conflicts with `<<<<<<<`, `=======`, `>>>>>>>`.
     - Open the file, choose/combine the correct code, and remove the conflict markers.
     - Run `git add <file>` to mark as resolved, then `git commit` to complete the merge.
     - *Example:* If `main` sets `title = "Home"` and `feature` sets `title = "Dashboard"` on line 5, Git pauses and shows `<<<<<<< HEAD ... ======= ... >>>>>>> feature`. You edit line 5 to `title = "Main Dashboard"`, remove the markers, and run `git add` + `git commit`.

**Diagram: Git Branching, Merging & Conflict Resolution**
```mermaid
flowchart LR
    C1["Initial Commit (main)"] --> C2["Commit on main"]
    C1 -->|"git checkout -b feature"| F1["Feature Commit 1"]
    F1 --> F2["Feature Commit 2"]
    C2 --> M["git merge feature"]
    F2 --> M
    M -->|"No Overlap"| Clean["Clean Merge Commit"]
    M -->|"Same Lines Edited"| Conf["Merge Conflict!"]
    Conf -->|"Edit File -> git add -> git commit"| Clean
```
