# Model Question Paper with Complete Solutions — Agile Methodologies (`MTCA23107`)

> **University:** Sarvajanik University (SCET) — MCA I Semester 1
> **Exam Type:** Term End Examination (TEE — External) | **Max Marks:** **60** | **Time:** 2.5 / 3 Hours
> **Coverage:** All 6 Units (`10% + 17% + 23% + 17% + 23% + 10% = 100%`)

---

## Marks Distribution Summary

| Section | Question Type | Marks per Q | No. of Qs | Total Marks |
|---|---|---|---|---|
| **A** | Multiple Choice Questions (MCQs) | 1 | 6 | **6** |
| **B** | Very Short Answer Questions | 1 | 4 | **4** |
| **C** | Short Answer Questions | 2 | 5 | **10** |
| **D** | Medium Answer Questions | 3 | 4 | **12** |
| **E** | Long Answer Questions | 4 | 2 | **8** |
| **F** | Comprehensive Questions | 5 | 4 | **20** |
| — | **Grand Total** | — | **25** | **60 Marks** |

---

## Section A: Multiple Choice Questions (1 $\times$ 6 = 6 Marks)

1. *(Unit 1)* Which international standard defines software life-cycle processes?
   a) ISO 9001 &nbsp; b) **ISO/IEC 12207** &nbsp; c) IEEE 802 &nbsp; d) ISO 27001
   > **Answer:** **b) ISO/IEC 12207**

2. *(Unit 2)* Verification is ______ testing, while Validation is ______ testing.
   a) Dynamic, Static &nbsp; b) **Static, Dynamic** &nbsp; c) Black-box, White-box &nbsp; d) Unit, Smoke
   > **Answer:** **b) Static, Dynamic**

3. *(Unit 3)* Which of the following is **NOT** one of the 3 phases of Adaptive Software Development (ASD)?
   a) Speculation &nbsp; b) Collaboration &nbsp; c) Learning &nbsp; d) **Waterfall**
   > **Answer:** **d) Waterfall**

4. *(Unit 4)* Who is responsible for removing impediments (blockers) in a Scrum Team?
   a) Product Owner &nbsp; b) **Scrum Master** &nbsp; c) Stakeholder &nbsp; d) Tester
   > **Answer:** **b) Scrum Master**

5. *(Unit 5)* Which chart plots remaining Story Points against days in a Sprint?
   a) Pie Chart &nbsp; b) Gantt Chart &nbsp; c) **Burndown Chart** &nbsp; d) Flow Chart
   > **Answer:** **c) Burndown Chart**

6. *(Unit 6)* Which Git command moves changes from the Working Directory to the Staging Area?
   a) `git commit` &nbsp; b) **`git add`** &nbsp; c) `git push` &nbsp; d) `git init`
   > **Answer:** **b) `git add`**

---

## Section B: 1 Mark Questions (1 $\times$ 4 = 4 Marks)

**Q1. *(Unit 1)* What is the foundation layer of Software Engineering as a layered technology?**
> **Answer:** **A Quality Focus** (e.g., TQM, Six Sigma).

**Q2. *(Unit 2)* Define Smoke Testing.**
> **Answer:** An initial sanity test performed to verify that a software build is stable enough for further detailed testing.

**Q3. *(Unit 4)* What is the typical timebox of a Daily Scrum?**
> **Answer:** **15 minutes** per day.

**Q4. *(Unit 6)* What is the difference between `git push` and `git pull`?**
> **Answer:** `git push` uploads local commits to a remote repository (GitHub), whereas `git pull` fetches and merges remote changes into the local repository.

---

## Section C: 2 Marks Questions (2 $\times$ 5 = 10 Marks)

**Q1. *(Unit 1)* Explain why software does not "wear out" but deteriorates.**
> **Answer:** Software is unaffected by physical environmental maladies and has no spare parts. However, implementing change requests over time introduces side effects and new defects, causing failure rates to rise (**deterioration**).

**Q2. *(Unit 2)* Differentiate between Alpha Testing and Beta Testing.**
> **Answer:** **Alpha testing** is internal acceptance testing done by QA staff at the developer's site before release. **Beta testing** is external acceptance testing done by a limited number of real end-users at customer sites.

**Q3. *(Unit 3)* What is MoSCoW prioritization in DSDM?**
> **Answer:** **M**ust have, **S**hould have, **C**ould have, **W**on't have — used to prioritize requirements within fixed time and budget.

**Q4. *(Unit 5)* Write a User Story in standard format for an e-commerce login feature.**
> **Answer:** *"As a **registered customer**, I want **to log in with my email and password**, so that **I can view my order history and checkout faster**."*

**Q5. *(Unit 6)* Differentiate between Git and GitHub.**
> **Answer:** **Git** is a local distributed version control tool that tracks file history, whereas **GitHub** is a cloud-based hosting platform for Git repositories enabling Pull Requests, Issues, and team collaboration.

---

## Section D: 3 Marks Questions (3 $\times$ 4 = 12 Marks)

**Q1. *(Unit 1)* Explain the 3 areas of Feasibility Study in SDLC Planning.**
> **Answer:** (1) **Economical Feasibility:** Cost-benefit justification; (2) **Technical Feasibility:** Availability of technology, tools, and skills; (3) **Operational Feasibility:** Whether the system fits smoothly into the user's operational environment.

**Q2. *(Unit 2)* Explain any 3 Black-Box Testing techniques.**
> **Answer:**
> 1. **Equivalence Class Partitioning:** Divides inputs into equivalent classes; one test represents the whole class.
> 2. **Boundary Value Analysis:** Tests lower and upper boundary edges (e.g., `0, 1, 100, 101` for `1–100`).
> 3. **Cause-Effect Graphing:** Tests combinations of input conditions (`Cause`) and expected outputs (`Effect`).

**Q3. *(Unit 4)* Explain the 3 core roles in Scrum.**
> **Answer:** (1) **Product Owner:** Defines vision and prioritizes Product Backlog; (2) **Scrum Master:** Servant-leader who coaches the team and removes blockers; (3) **Development Team:** Cross-functional, self-organizing team that delivers the Increment.

**Q4. *(Unit 5)* Explain the INVEST criteria for good User Stories.**
> **Answer:** **I**ndependent, **N**egotiable, **V**aluable, **E**stimable, **S**mall, and **T**estable.

---

## Section E: 4 Marks Questions (4 $\times$ 2 = 8 Marks)

**Q1. *(Unit 2)* Differentiate between Verification and Validation.**
> **Answer:**
> | Aspect | Verification | Validation |
> |---|---|---|
> | **Question** | *"Are we building the product right?"* | *"Are we building the right product?"* |
> | **Type** | **Static testing** (no code execution) | **Dynamic testing** (executes code) |
> | **Methods** | Reviews, walkthroughs, inspections | Black-box, White-box, System testing |
> | **Focus** | Conforms to SRS/specifications | Meets customer requirements |

**Q2. *(Unit 6)* Explain Merge Conflicts in Git and the steps to resolve them.**
> **Answer:** A merge conflict occurs when two branches edit the same lines of the same file differently. Git inserts markers (`<<<<<<< HEAD`, `=======`, `>>>>>>> branch`).
> **Resolution Steps:** (1) Open the conflicted file and choose/combine changes, (2) Remove conflict markers, (3) Stage with `git add <file>`, (4) Complete with `git commit -m "Resolved conflict"`.

---

## Section F: 5 Marks Questions (5 $\times$ 4 = 20 Marks)

**Q1. *(Unit 3)* Explain the Agile SDLC Model and all 6 steps in detail with a neat diagram.**
> **Answer:**
> Cycle: `Requirements Gathering -> Design -> Construction/Iteration -> Testing/QA -> Deployment -> Feedback -> (repeat)`.
> 1. **Requirement Gathering:** Customer interaction, business goals, time/effort estimation, technical & economic feasibility.
> 2. **Design:** Wireframes, user-flow diagrams, high-level UML diagrams, prototypes for feedback.
> 3. **Construction / Iteration:** 1–4 week sprints delivering working increments.
> 4. **Testing / QA:** Unit, Integration, and System testing.
> 5. **Deployment:** Ongoing rollout to test/live environment.
> 6. **Feedback:** Stakeholder review, bug fixes, and next-cycle adjustments.

**Q2. *(Unit 3)* Explain Adaptive Software Development (ASD) with its 3 cyclic phases and principles.**
> **Answer:** ASD is an agile methodology for complex systems focusing on adaptability, continuous learning, and decentralized control.
> - **3 Phases:** (1) **Speculation** (initiation, mission, adaptive cycle planning), (2) **Collaboration** (JAD, mini-specs, trust, individual creativity), (3) **Learning** (Focus groups, Formal technical reviews, Project post-mortem).
> - **Principles:** Adaptability, Collaborative environment, Continuous learning, Iterative development, Responsive to change, Risk management, Quality focus, Empowerment.

**Q3. *(Unit 4)* Explain Extreme Programming (XP) and its core practices (Embracing Change, Simplicity, Incremental Design, TDD, Pair Programming).**
> **Answer:** XP takes engineering best practices to extreme levels to ensure high quality under changing requirements: (1) **Embracing Change** (short iterations, customer feedback), (2) **Simplicity** (avoid over-engineering), (3) **Incremental Design** (continuous refactoring), (4) **TDD** (write failing test $\rightarrow$ pass $\rightarrow$ refactor), (5) **Pair Programming** (Driver + Navigator at one workstation).

**Q4. *(Unit 5)* Explain Atlassian Jira workflow (creating a project, tasks/subtasks, managing Sprints) along with Burndown Charts and Velocity Tracking.**
> **Answer:**
> - **Jira Workflow:** Create Scrum project $\rightarrow$ add Epics, Stories, Tasks, and Subtasks to Backlog $\rightarrow$ create & start Sprint $\rightarrow$ move tasks on Active Sprint Board (`To Do -> In Progress -> Done`) $\rightarrow$ review Reports & complete Sprint.
> - **Burndown Chart:** Plots remaining Story Points vs. Sprint days (Ideal vs. Actual line).
> - **Velocity Tracking:** Average Story Points completed per Sprint (e.g., `(28+32+30)/3 = 30`), used to forecast future Sprint capacity.
