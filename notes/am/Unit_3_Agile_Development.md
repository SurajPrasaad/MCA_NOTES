# Unit 3: Agile Development

> **Subject:** Agile Methodologies (`MTCA23107`) — MCA I Semester 1
> **Teaching Hours:** 7 Hrs | **Module Weightage:** **23%** (~14 Marks in 60-Mark TEE) | **Course Outcome:** `CO-3`
> **Source Material:** `Unit_3 Agile Development.pdf` & `MTCA23107.pdf`

---

## 1. Software Process Model, Agile & Agility

### Software Process & Process Model
- **Software Process:** A coherent set of activities for specifying, designing, implementing, and testing software systems.
- **Common Activities:** (1) **Specification** (what system should do), (2) **Design & Implementation**, (3) **Validation** (meets customer needs), (4) **Evolution** (adapting to changes).

### What is Agile & Agility?
- **Agile:** Treats every project as unique, tailoring existing methods to suit project needs. Tasks are divided into **time boxes** (small time frames) to deliver working features frequently.
- **Agility:** The ability to move quickly and easily (quickness, lightness, ease of movement). Enables fast response to sudden market changes via intensive customer interaction and incremental adaptation based on **customer feedback**.

---

## 2. Agility Principles (from Professor PDF)

1. Highest priority is to satisfy the customer through early and continuous delivery of software.
2. Welcome changing requirements.
3. Deliver working software frequently.
4. Business people and developers must work together.
5. Build projects around motivated individuals.
6. Emphasize face-to-face conversation.
7. Working software is the measure of progress.
8. Continuous attention to technical excellence and good design.
9. Simplicity — the art of maximizing the amount of work not done.
10. The best designs emerge from self-organizing teams.
11. The team tunes and adjusts its behavior to become more effective.

---

## 3. Agile Model, 6 SDLC Steps & Benefits

The Agile Model combines **iterative** and **incremental** development in a cyclic loop:
`Requirements Gathering` $\rightarrow$ `Design the Requirements` $\rightarrow$ `Construction / Iteration` $\rightarrow$ `Testing / QA` $\rightarrow$ `Deployment` $\rightarrow$ `Feedback` $\rightarrow$ *(repeat)*

1. **Requirement Gathering:** Customer interaction, defining business goals, estimating time/effort, evaluating **technical and economic feasibility**.
2. **Design the Requirements:** Creating **wireframes**, user-flow diagrams, **high-level UML diagrams**, and **prototypes** for early stakeholder feedback.
3. **Construction / Iteration:** Cycles last **1–4 weeks**; coding and integrating features to deliver a working product increment each cycle.
4. **Testing / Quality Assurance:** Unit Testing, Integration Testing, and System Testing.
5. **Deployment:** Ongoing rollout of tested iterations to test or live environments.
6. **Feedback:** Collecting stakeholder feedback to fix bugs and adjust plans for the next cycle.

### Benefits of Agile Model
- **Pair programming** yields compact, well-written code with fewer errors.
- Reduces total project development time.
- Emphasizes **face-to-face communication** and team collaboration.
- Easy to accommodate requirement changes after each iteration review.
- Puts the **customer at the center** of development.

---

## 4. Adaptive Software Development (ASD)

- **Definition:** An agile methodology for building **complex software and systems**, emphasizing **adaptability**, **continuous learning**, iterative development, early risk management, continuous testing, and decentralized team control.
- **3 Cyclic Phases of ASD:**
  1. **Speculation:** Project initiation, mission statement, constraints, and **adaptive cycle planning** (time-boxed release plans).
  2. **Collaboration:** Requires motivated, trusting teams combining communication, **JAD (Joint Application Development)**, mini-specs, and individual creativity.
  3. **Learning:** Increases project understanding through **3 learning methods**: (1) **Focus groups**, (2) **Formal technical reviews**, and (3) **Project post-mortem**.

---

## 5. Other Agile Process Models *(From `MTCA23107.pdf` Syllabus)*

### A. Dynamic Systems Development Method (DSDM)
- Iterative, incremental framework focusing on delivering business value on fixed time and budget (**MoSCoW prioritization:** *Must have, Should have, Could have, Won't have*).
- **5 Phases:** Feasibility Study $\rightarrow$ Business Study $\rightarrow$ Functional Model Iteration $\rightarrow$ Design & Build Iteration $\rightarrow$ Implementation.

### B. Crystal Family of Methodologies
- Developed by **Alistair Cockburn**; tailors process weight by **team size** and **system criticality** using colors: **Crystal Clear** (small, 2–6 people), **Crystal Yellow**, **Crystal Orange**, **Crystal Red** (large teams).
- Prioritizes people, interaction, frequent delivery, and reflective improvement over heavy documentation.

### C. Feature-Driven Development (FDD)
- Model-driven, short-iteration agile process organized around building tangible client-valued **features** (e.g., *"Calculate total bill"*).
- **5 Processes:** Develop an Overall Model $\rightarrow$ Build a Feature List $\rightarrow$ Plan by Feature $\rightarrow$ Design by Feature $\rightarrow$ Build by Feature.

### D. Agile Modeling (AM)
- A practice-based methodology for lightweight, effective modeling and documentation (creates "just enough" models—like sketches/whiteboard diagrams—rather than heavy UML specs).

---

## 6. UML Diagrams *(From `MTCA23107.pdf` Syllabus)*

### A. Use Case Diagram
- **Purpose:** Captures **functional requirements** from the user's perspective (who interacts with the system and what tasks they perform).
- **Key Elements:**
  - **Actor** (stick figure): External user/system interacting with the software (e.g., `Student`, `Admin`).
  - **Use Case** (oval): Specific system function (e.g., `Login`, `Borrow Book`).
  - **System Boundary** (rectangle): Encloses use cases inside the system.
  - **Relationships:** Association (line), `<<include>>` (mandatory sub-use-case), `<<extend>>` (optional behavior).

```text
  Actor                    System: Library
  (User) ---------> ( Login )
         ---------> ( Search Book )
```

### B. Deployment Diagram
- **Purpose:** Visualizes the **physical hardware architecture** and where software artifacts/components are deployed at runtime.
- **Key Elements:**
  - **Node** (3D cube): Physical hardware or execution environment (e.g., `Web Server`, `Database Server`, `Client Browser`).
  - **Artifact / Component:** Deployed software files (`.war`, `.exe`, `DB Schema`).
  - **Communication Path:** Solid line connecting nodes (e.g., `HTTPS`, `TCP/IP`).

---

## Exam Question Bank (Unit 3 — 23% Weightage)

### 2 Marks Questions
**Q1. Define Agility.**
> **Ans:** Agility is the ability to move quickly and easily (quickness, lightness, ease of movement), enabling rapid response to changing market/customer requirements through incremental adaptation and continuous feedback.

**Q2. List the three phases of Adaptive Software Development (ASD).**
> **Ans:** (1) **Speculation**, (2) **Collaboration**, and (3) **Learning**.

**Q3. What is MoSCoW prioritization in DSDM?**
> **Ans:** **M**ust have, **S**hould have, **C**ould have, **W**on't have — used in DSDM to prioritize requirements within fixed time/budget.

**Q4. Differentiate between a UML Use Case Diagram and a Deployment Diagram.**
> **Ans:** A **Use Case Diagram** models functional requirements (actors and system behaviors), whereas a **Deployment Diagram** models the physical hardware nodes and where software artifacts run at runtime.

---

### 3 Marks Questions
**Q1. List any six Agility Principles.**
> **Ans:** (1) Satisfy customer via early/continuous delivery, (2) Welcome changing requirements, (3) Deliver working software frequently, (4) Business and developers work together daily, (5) Emphasize face-to-face conversation, (6) Working software is the primary measure of progress.

**Q2. Explain the 3 ways of Learning in ASD.**
> **Ans:** (1) **Focus groups** (direct customer/user feedback), (2) **Formal technical reviews** (peer code/design inspection), and (3) **Project post-mortem** (team reflection on lessons learned after an iteration).

---

### 4 Marks Questions
**Q1. Explain DSDM, Crystal, FDD, and Agile Modeling briefly.**
> **Ans:** Summarize each: **DSDM** (fixed time/cost + MoSCoW + 5 phases), **Crystal** (Cockburn's color-coded family by team size/criticality), **FDD** (5-step feature-centric iterations), and **Agile Modeling** (lightweight "just-enough" modeling).

**Q2. Explain UML Use Case Diagram with its elements and a neat example.**
> **Ans:** Define Actor, Use Case, System Boundary, `<<include>>`, and `<<extend>>`, and draw a Library/ATM Use Case diagram.

---

### 5 Marks Questions
**Q1. Explain the Agile SDLC Model and all 6 steps in detail with a neat cyclic diagram.**
> **Ans:** Draw `Requirements Gathering -> Design -> Construction/Iteration -> Testing/QA -> Deployment -> Feedback` and explain each step (feasibility, wireframes/UML/prototypes, 1–4 week iterations, Unit/Integration/System testing, ongoing deployment, customer feedback) plus benefits of Agile.

**Q2. Explain Adaptive Software Development (ASD) with its principles and 3 cyclic phases.**
> **Ans:** Define ASD (adaptability, continuous learning, decentralized control), list its principles (Adaptability, Collaboration, Continuous Learning, Iterative, Responsive to Change, Risk Management, Quality, Empowerment), and explain **Speculation**, **Collaboration**, and **Learning** in detail.
