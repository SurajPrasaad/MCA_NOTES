# Unit 4: Scrum and Extreme Programming (XP)

> **Subject:** Agile Methodologies (`MTCA23107`) — MCA I Semester 1
> **Teaching Hours:** 5 Hrs | **Module Weightage:** **17%** (~10 Marks in 60-Mark TEE) | **Course Outcome:** `CO-4`
> **Source Material:** `MTCA23107.pdf` *(Syllabus-based complete notes)*

---

## 1. Scrum Framework & Self-Organizing Teams

### Definition
**Scrum** is a lightweight, iterative, and incremental Agile framework for managing complex product development using short fixed-length iterations called **Sprints** (typically **1–4 weeks**).

### Self-Organizing Teams & Collective Commitment
- **Self-Organizing Team:** The team itself decides *how* to accomplish the work rather than being micromanaged by a manager.
- **Scrum Planning & Collective Commitment:** During Sprint Planning, the entire Scrum Team collaborates to select Product Backlog items they **collectively commit** to delivering by the end of the Sprint.

---

## 2. Scrum Roles (3 Core Roles)

1. **Product Owner (PO):**
   - Represents the **customer/business stakeholders**.
   - Defines product vision, manages and prioritizes the **Product Backlog** (maximizing business value), and accepts/rejects completed increments.
2. **Scrum Master (SM):**
   - **Servant-leader** and facilitator of the Scrum Team.
   - Ensures Scrum rules/events are followed, coaches the team, and **removes impediments (blockers)** slowing the team down.
3. **Development Team (Developers):**
   - Cross-functional, self-organizing group (typically 3–9 members: programmers, testers, designers) responsible for delivering a potentially shippable **Increment** every Sprint.

---

## 3. Sprint & Scrum Events

- **Sprint:** A time-boxed iteration (1–4 weeks) during which a usable Increment is created. Once started, its **Sprint Goal** and duration do not change.
- **Sprint Planning:** Team + PO decide *what* can be delivered in the Sprint and *how* to build it.
- **Daily Scrum (Stand-up):** A **15-minute** daily sync where developers inspect progress toward the Sprint Goal and identify blockers.
- **Sprint Review:** Held at the end of the Sprint to **demonstrate the Increment** to stakeholders and gather feedback.
- **Sprint Retrospective:** Held after Sprint Review; the team reflects on **what went well, what didn't, and how to improve** processes in the next Sprint.

---

## 4. Extreme Programming (XP)

### Definition & Embracing Change
**Extreme Programming (XP)** is an Agile software engineering methodology focused on **high code quality** and **responsiveness to changing customer requirements** ("embracing change"), taking best practices (like testing and code review) to "extreme" levels.

### Core XP Practices
1. **Simplicity:** *"Do the simplest thing that could possibly work"* — avoid over-engineering for speculative future needs.
2. **Incremental Design:** Continuously evolve and improve system architecture via **Refactoring** rather than big upfront design.
3. **Test-Driven Development (TDD):** Write automated unit tests *before* writing production code (Red $\rightarrow$ Green $\rightarrow$ Refactor).
4. **Pair Programming:** Two developers work together at one workstation (one writes code — *Driver*, one reviews — *Navigator*).
5. **Continuous Integration (CI):** Integrate and test code changes multiple times a day.
6. **Small Releases & Collective Code Ownership:** Frequent small deployments; any team member can improve any part of the code.

---

## 5. Kanban & Story Grooming

### Kanban
- A visual workflow management method using a **Kanban Board** with columns (e.g., `To Do` $\rightarrow$ `In Progress` $\rightarrow$ `Testing` $\rightarrow$ `Done`).
- **Core Principles:** Visualize work, **Limit Work-In-Progress (WIP)** to prevent bottlenecks, and manage continuous flow (unlike Scrum, Kanban does **not** require fixed-length Sprints).

### Story Grooming (Backlog Refinement)
- An ongoing collaborative activity (led by PO + Team) to keep the Product Backlog healthy:
  - Splitting large stories (**Epics**) into smaller, Sprint-ready User Stories.
  - Clarifying acceptance criteria and adding **Story Point** estimates.
  - Re-prioritizing items before the next Sprint Planning.

---

## Exam Question Bank (Unit 4 — 17% Weightage)

### 2 Marks Questions
**Q1. What is a Sprint in Scrum?**
> **Ans:** A Sprint is a fixed time-boxed iteration (typically 1–4 weeks) in Scrum during which a cross-functional team builds a potentially shippable product Increment.

**Q2. What is Pair Programming in XP?**
> **Ans:** An XP practice where two programmers share one workstation: the **Driver** writes the code while the **Navigator** reviews each line, catches errors early, and thinks about design.

**Q3. What is Story Grooming (Backlog Refinement)?**
> **Ans:** Story Grooming is the ongoing process of reviewing, splitting large stories, clarifying acceptance criteria, estimating, and prioritizing Product Backlog items before Sprint Planning.

---

### 3 Marks Questions
**Q1. Explain the 3 core roles in Scrum.**
> **Ans:** (1) **Product Owner:** Maximizes value and prioritizes the Product Backlog; (2) **Scrum Master:** Servant-leader who coaches the team and removes blockers; (3) **Development Team:** Cross-functional, self-organizing team that builds the Increment.

**Q2. Differentiate between Scrum and Kanban.**
> **Ans:**
> | Feature | Scrum | Kanban |
> |---|---|---|
> | **Iterations** | Fixed time-boxed Sprints (1–4 weeks) | Continuous flow (no fixed sprints) |
> | **Roles** | PO, Scrum Master, Developers | No mandatory prescribed roles |
> | **Control** | Sprint capacity / velocity | **WIP (Work-In-Progress) limits** |

---

### 4 Marks Questions
**Q1. Explain Scrum Events (Sprint Planning, Daily Scrum, Sprint Review, Sprint Retrospective).**
> **Ans:** Define each event's purpose, participants, and timebox (e.g., Daily Scrum = 15 mins; Sprint Review = demo to stakeholders; Sprint Retrospective = internal process improvement).

---

### 5 Marks Questions
**Q1. What is Extreme Programming (XP)? Explain Embracing Change, Simplicity, Incremental Design, TDD, and Pair Programming.**
> **Ans:** Define XP and explain all 5 practices in detail with how they work together to deliver high-quality software rapidly even when requirements change frequently.

**Q2. Explain Scrum and its self-organizing, collective commitment approach along with Roles and Retrospective.**
> **Ans:** Explain self-organizing teams, collective commitment during Sprint Planning, the 3 Scrum roles (PO, SM, Dev Team), and how the Sprint Retrospective drives continuous improvement.
