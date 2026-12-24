# MTCA23107: All-in-One Short Revision (Units 1–6)

> **Quick Exam Revision:** Simple definitions, phases, advantages, and key differences across all 6 units.

---

## Unit 1: Introduction to Software Engineering (10%)

### 1. Software
**Definition:** Software is a collection of programs, instructions, and related data that tells a computer how to perform specific tasks.
- **Components:** Computer programs, Data structures, Descriptive documents (manuals).
- **Characteristics:** Developed (not manufactured), does not wear out physically (but deteriorates with changes), mostly custom-built.

### 2. Software Engineering
**Definition:** Software Engineering is the systematic, disciplined, and quantifiable approach to designing, developing, testing, and maintaining high-quality software.
- **4 Layers (Bottom to Top):**
  1. **Quality Focus:** Foundation (TQM, Six Sigma).
  2. **Process:** Framework, milestones, and control.
  3. **Methods:** Technical "how-to" (analysis, design, coding, testing).
  4. **Tools (CASE):** Automated/semi-automated support.
- **Advantages:** Produces reliable software, reduces maintenance cost, ensures on-time delivery, and improves scalability.

### 3. Software Development Life Cycle (SDLC)
**Definition:** SDLC is a step-by-step framework followed to plan, design, build, test, and deploy high-quality software within time and budget.
- **6 Phases:**
  1. **Planning:** Requirement analysis and feasibility study (technical, operational, economic).
  2. **Defining Requirements:** Documenting requirements in the **SRS** (Software Requirement Specification).
  3. **Designing Architecture:** Creating system design, database schema, and blueprints.
  4. **Building / Coding:** Writing code using programming languages and tools.
  5. **Testing:** Finding and fixing defects to meet SRS standards.
  6. **Deployment:** Releasing the tested software to live users.
- **Advantages:** Clear structure and milestones, early risk detection, better cost/time estimation, and consistent quality.

### Difference: Software vs. Hardware
| Basis | Software | Hardware |
| :--- | :--- | :--- |
| **Nature** | Logical/intangible (programs, code, data). | Physical/tangible (CPU, RAM, disk, circuits). |
| **Creation** | **Developed / engineered**, not manufactured. | **Manufactured** in factories. |
| **Failure / Wear** | Does **not wear out** physically; deteriorates due to repeated changes/bugs. | **Wears out** over time due to dust, heat, or physical damage. |
| **Replacement** | Fixed by patches/updates (no physical spare parts). | Replaced using physical spare parts. |
| **Cost** | High development cost; low reproduction cost. | High manufacturing cost per unit. |

---

## Unit 2: Testing (17%)

### 1. Software Testing & Quality Assurance (QA)
**Definition:** Software Testing is the process of executing a program to find errors and verify that the software meets expected requirements.
- **3 Core Principles:** Testing shows presence of defects (not 100% bug-free), exhaustive testing is impossible, and early testing saves cost.
- **Quality Assurance (QA):** Proactive, process-oriented activity focused on *preventing* defects before they occur.
- **Advantages:** Detects bugs early, ensures customer satisfaction, improves security/reliability, and lowers long-term maintenance cost.

### 2. Difference: Verification vs. Validation
**Definition:** **Verification** checks *"Are we building the product right?"* (static check of specs/code), while **Validation** checks *"Are we building the right product?"* (dynamic testing of running software).

| Basis | Verification | Validation |
| :--- | :--- | :--- |
| **Core Question** | *"Are we building the product right?"* | *"Are we building the right product?"* |
| **Testing Type** | **Static testing** (no code execution). | **Dynamic testing** (executes the code). |
| **What it Checks** | Documents, SRS, design, and source code. | Actual running software product. |
| **Methods Used** | Reviews, walkthroughs, inspections, desk-checking. | Black-box, White-box, and Non-functional testing. |
| **Goal** | Ensures conformance to specifications. | Ensures software meets customer expectations. |
| **Timing** | Early stage of development. | During/after coding on the actual product. |

### 3. Types of Testing
- **Unit Testing:** Tests the smallest unit (function, loop, method) by developers.
- **Integration Testing:** Combines unit-tested modules to test their interaction (Top-down, Bottom-up, Sandwich, Big-Bang).
- **Smoke Testing:** Quick initial check on a new build to verify basic stability before deep testing.
- **Regression Testing:** Re-testing existing modules after updates/bug fixes to ensure old features still work.
- **System Testing:** End-to-end black-box testing of the complete system across environments.
- **Performance (Load) Testing:** Measures speed and responsiveness under expected user load.
- **Stress Testing:** Tests system limits under extreme/unfavorable load (max memory, heavy traffic).
- **Alpha Testing:** Internal acceptance testing by QA team inside the organization.
- **Beta Testing:** Real-world acceptance testing by limited end-users at customer sites.
- **Object-Oriented Testing:** Tests classes, objects, inheritance, and polymorphism in OOP software.

### 4. White Box vs. Black Box Testing
**Definition:** **White Box Testing** tests internal code logic and paths, while **Black Box Testing** tests input-output behavior without knowing internal code.
- **White Box Techniques:** Control-flow testing (statements/branches), Data-flow testing (variable usage).
- **White Box Advantages:** Finds hidden code errors, removes dead code, and forces careful logic review.
- **Black Box Techniques:** Equivalence Class Partitioning, Boundary Value Analysis (BVA), Cause-Effect Graphing, Pair-wise Testing, State-Based Testing.
- **Black Box Advantages:** No coding knowledge needed, tests from user's perspective, and works well for large systems.

| Basis | White Box Testing | Black Box Testing |
| :--- | :--- | :--- |
| **Other Names** | Clear box, glass box, structural testing. | Behavioral, functional, opaque-box testing. |
| **Code Knowledge** | Tester **knows** internal code and logic. | Tester **does not know** internal code. |
| **Focus** | *How* output is achieved (paths, loops). | *What* output is produced for inputs. |
| **Performed By** | Developers / programmers. | QA testers / end-users. |

### 5. Quick Testing Differences
- **Alpha vs. Beta:** Alpha is done by **internal QA** in a lab **before** Beta; Beta is done by **real end-users** in production **after** Alpha.
- **Smoke vs. Regression:** Smoke is a **quick stability check** on a new build; Regression is **deep re-testing** after changes to confirm nothing broke.

---

## Unit 3: Agile Development & UML Diagrams (23%)

### 1. Agile & Agile Process Model
**Definition:** Agile is an iterative and incremental development approach that delivers working software in short cycles (1–4 weeks) and adapts quickly to changing requirements.
- **6 Phases / Steps:**
  1. **Requirement Gathering** (goals & feasibility)
  2. **Design Requirements** (wireframes, simple UML)
  3. **Construction / Iteration** (1–4 week coding cycles)
  4. **Testing / QA** (unit, integration, system)
  5. **Deployment** (release increment)
  6. **Feedback** (gather user input for next cycle)
- **Advantages:** Faster time-to-market, welcomes late changes, continuous customer feedback, cleaner code, and higher team collaboration.

### 2. Agile Process Models (Definitions, Phases & Advantages)
- **ASD (Adaptive Software Development):**
  - **Definition:** An Agile method for complex systems focusing on continuous adaptation, decentralized control, and ongoing learning.
  - **3 Phases:** **Speculation** (adaptive planning) → **Collaboration** (trust & teamwork) → **Learning** (focus groups, reviews, post-mortems).
  - **Advantages:** Handles high uncertainty, encourages team ownership, and improves continuously from feedback.
- **DSDM (Dynamic Systems Development Method):**
  - **Definition:** An Agile framework that fixes time, cost, and quality while prioritizing features using **MoSCoW** (*Must, Should, Could, Won't*).
  - **5 Phases:** **Feasibility Study** → **Business Study** → **Functional Model Iteration** → **Design & Build Iteration** → **Implementation**.
  - **Advantages:** Guarantees on-time delivery, strict budget control, and clear business focus.
- **Crystal:**
  - **Definition:** A family of lightweight Agile methods tailored by team size and criticality (*Clear* 1–6, *Yellow* 7–20, *Orange* 21–40, *Red* 41–80+).
  - **Key Properties:** Frequent delivery, reflective improvement, osmotic communication, personal safety, focus, expert user access, automated technical environment.
  - **Advantages:** Flexible to team size, minimal bureaucracy, and strong face-to-face communication.
- **FDD (Feature Driven Development):**
  - **Definition:** A client-centric Agile model organized around building small, tangible client-valued features (2 weeks or less).
  - **5 Phases (Processes):** **Develop Overall Model** → **Build Feature List** → **Plan by Feature** → **Design by Feature** → **Build by Feature**.
  - **Advantages:** Scales well to larger teams, predictable progress tracking, and clear feature ownership.
- **Agile Modeling (AM):**
  - **Definition:** A practice for lightweight, "just-enough" modeling (whiteboard sketches, simple UML) without heavy documentation.
  - **Core Values:** Communication, Simplicity, Feedback, Courage, Humility.
  - **Advantages:** Saves time, avoids outdated docs, and keeps focus on working code.

### 3. UML Diagrams (Use Case & Deployment)
**Definition:** UML (Unified Modeling Language) is a standardized visual language used to model, design, and document software structure and behavior.
- **Advantages of UML:** Simplifies complex systems, improves team/client communication, catches design flaws early, and aids documentation.
- **Use Case Diagram:**
  - **Definition:** A behavioral UML diagram showing how external **actors** interact with system functions (**use cases**).
  - **4 Elements:** Actor (stick figure), Use Case (oval), System Boundary (rectangle), Association (solid line).
  - **Relationships:** `<<include>>` (mandatory sub-function) vs. `<<extend>>` (optional/conditional behavior).
- **Deployment Diagram:**
  - **Definition:** A structural UML diagram showing physical hardware **nodes** (servers, devices) and how software **components/artifacts** run on them.
  - **Elements:** Node (3D box), Component (rectangle with tabs), Artifact (folded-corner file), Interface, Communication Path (solid line).

### 4. Key Differences (Unit 1 & Unit 3)
- **Traditional SDLC (Waterfall) vs. Agile:** Waterfall is linear/rigid with single final delivery and late testing; Agile is iterative/flexible with frequent releases and continuous testing.
- **Use Case vs. Deployment Diagram:** Use Case is **behavioral** (actors & functions); Deployment is **structural** (hardware nodes & deployed software).
- **`<<include>>` vs. `<<extend>>`:** `<<include>>` is **mandatory** (always runs); `<<extend>>` is **optional** (runs only if a condition is met).

---

## Unit 4: Scrum and Extreme Programming (XP) (17%)

### 1. Scrum
**Definition:** Scrum is a lightweight Agile framework that divides work into fixed time-boxed iterations called **Sprints** (1–4 weeks) to deliver incremental value.
- **3 Roles:** **Product Owner** (prioritizes backlog), **Scrum Master** (removes blockers, enforces Scrum), **Development Team** (self-organizing builders).
- **5 Events (Phases):** **Sprint** (1–4 weeks) → **Sprint Planning** → **Daily Scrum** (15-min stand-up) → **Sprint Review** (demo to stakeholders) → **Sprint Retrospective** (team process improvement).
- **Self-Organizing Team & Collective Commitment:** Team manages its own work without micromanagement and shares total responsibility for the Sprint Goal.
- **Advantages:** Fast delivery of high-value features, high transparency, adaptable priorities, and continuous team improvement.

### 2. Extreme Programming (XP)
**Definition:** XP is an Agile methodology focused on engineering excellence, embracing change, simple incremental design, and continuous testing.
- **4 Phases:**
  1. **Planning:** Write User Stories and plan small releases.
  2. **Design:** Keep design simple for current stories; refactor continuously.
  3. **Coding:** Use **Pair Programming** (2 devs, 1 PC), **TDD** (tests before code), and **Continuous Integration**.
  4. **Testing:** Automated Unit Tests + customer Acceptance Tests.
- **Advantages:** Very high code quality, fewer bugs (via TDD & Pair Programming), and safe handling of late requirement changes.

### 3. Kanban & Story Grooming
- **Kanban:**
  - **Definition:** A visual workflow method that optimizes continuous delivery by showing tasks on a board and limiting **Work-In-Progress (WIP)**.
  - **Advantages:** Prevents bottlenecks, supports continuous flow (no fixed sprints needed), and easy to adopt.
- **Story Grooming (Backlog Refinement):**
  - **Definition:** The ongoing process of reviewing, splitting, estimating, and reprioritizing user stories so they are ready for Sprint Planning.

### 4. Key Differences (Unit 4)
| Comparison | Key Difference |
| :--- | :--- |
| **Scrum vs. XP** | Scrum focuses on **project management** (1–4 week sprints, no coding rules); XP focuses on **engineering practices** (1–2 week iterations, TDD, Pair Programming). |
| **Scrum vs. Kanban** | Scrum uses **fixed Sprints** & defined roles; Kanban uses **continuous flow**, **WIP limits**, and no mandatory roles. |
| **Sprint Review vs. Retrospective** | Review inspects the **Product** with **stakeholders**; Retrospective inspects the **Team Process** internally (**Scrum team only**). |

---

## Unit 5: Agile Project Management & Tools (23%)

### 1. Core Scrum Artifacts
- **User Story:** A short, user-focused feature description (*"As a [user], I want [feature], so that [benefit]"*).
- **Product Backlog:** A prioritized, evolving list of all product features, bugs, and tasks owned by the **Product Owner**.
- **Sprint Backlog:** The subset of Product Backlog items selected for the current Sprint, owned by the **Dev Team**.
- **Increment:** The sum of all completed, tested, and potentially releasable work at the end of a Sprint.

### 2. Sprint Lifecycle Phases
1. **Sprint Planning:** Sets the Sprint Goal and Sprint Backlog using capacity, past velocity, and Definition of Done (DoD).
2. **Sprint Execution:** Builds, integrates, and tests the Increment while holding 15-min Daily Scrums and protecting Sprint scope.
3. **Sprint Review:** Demonstrates the Increment to stakeholders, collects feedback, and updates the Product Backlog.

### 3. Agile Metrics
- **Burndown Chart:**
  - **Definition:** A line graph tracking **remaining work** (Y-axis) vs. **days** (X-axis) in a Sprint.
  - **Reading:** Actual line above ideal = behind schedule; below ideal = ahead of schedule.
- **Velocity Tracking:**
  - **Definition:** Measuring total **story points** completed per Sprint to predict future Sprint capacity.
- **Advantages of Metrics:** Gives real-time progress visibility, improves future estimation accuracy, and spots bottlenecks early.

### 4. Agile Tools & Atlassian Jira
**Definition:** Atlassian Jira is an Agile project management and issue-tracking tool built around three core concepts: **Project, Issue, and Workflow**.
- **Common Agile Tools:** Jira, Trello, Asana (tracking); GitHub, GitLab (code); Jenkins, GitHub Actions (CI/CD); Slack, Confluence (comms/docs).
- **Jira Issue Workflow Phases:** `Open` → `In Progress` → `Resolved` → `Closed` (or `Reopened` if verification fails).
- **Advantages:** Centralizes backlog/sprint tracking, automates workflows, and improves team visibility.

### 5. Key Differences (Unit 5)
- **Product Backlog vs. Sprint Backlog:** Product Backlog covers the **entire product** (owned by PO, constantly evolving); Sprint Backlog covers **one Sprint** (owned by Dev Team, fixed during Sprint).
- **Burndown Chart vs. Velocity:** Burndown measures **remaining work daily** inside a Sprint; Velocity measures **completed story points per Sprint** for future planning.

---

## Unit 6: Introduction to Git and GitHub (10%)

### 1. Git & GitHub
- **Git:**
  - **Definition:** A free, fast **Distributed Version Control System (DVCS)** used locally to track code changes and manage version history.
- **GitHub:**
  - **Definition:** A cloud-based hosting platform for Git repositories that adds a web GUI, Pull Requests, Issues, and CI/CD workflows.
- **3 Areas (Phases) of Git Architecture:**
  1. **Working Directory:** Local folder where files are edited.
  2. **Staging Area (Index):** Holding area for changes selected via `git add`.
  3. **Local Repository (`.git`):** Permanent snapshot history saved via `git commit`.
- **Advantages of Git:** Works offline, fast local branching/merging, every clone is a full backup (no single point of failure), and SHA-1 data integrity.

### 2. Essential Git Operations (Phases)
- **Setup & Sync:** `git init` (new repo), `git clone <url>` (copy remote), `git push` (upload), `git pull` (download & merge).
- **Saving Changes:** `git status` (check state) → `git add .` (stage) → `git commit -m "msg"` (save snapshot).
- **Branching & Merging:** `git checkout -b <branch>` (create & switch) → `git checkout main` → `git merge <branch>`.
- **Merge Conflict Resolution:** Happens when two branches edit the same lines differently. Fix by editing markers (`<<<<<<<`, `=======`, `>>>>>>>`), then run `git add <file>` and `git commit`.

### 3. Key Differences (Unit 6)
| Comparison | Key Difference |
| :--- | :--- |
| **Git vs. GitHub** | Git is **local CLI software** that works **offline** to track versions; GitHub is a **cloud web GUI** requiring **internet** for remote hosting and collaboration. |
| **CVCS vs. DVCS (Git)** | CVCS stores history **only on a central server** (single point of failure, needs internet); DVCS gives **every developer a full local backup** (offline commits, fast branching). |
