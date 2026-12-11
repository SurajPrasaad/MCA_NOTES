# Unit 5: Agile Project Management

> **Subject:** Agile Methodologies (`MTCA23107`) — MCA I Semester 1
> **Teaching Hours:** 7 Hrs | **Module Weightage:** **23%** (~14 Marks in 60-Mark TEE) | **Course Outcome:** `CO-5`
> **Source Material:** `MTCA23107.pdf` *(Syllabus-based complete notes)*

---

## 1. User Stories & Scrum Artifacts

### User Stories
- **Definition:** A short, simple description of a software feature written from the **end-user's perspective**.
- **Standard Format:**
  > *"As a **[role/user]**, I want **[feature/goal]**, so that **[benefit/value]**."*
- **Example:** *"As a student, I want to download my hall ticket as a PDF, so that I can print it for the exam."*
- **INVEST Criteria for Good User Stories:** **I**ndependent, **N**egotiable, **V**aluable, **E**stimable, **S**mall, **T**estable.

### Scrum Artifacts
1. **Product Backlog:** An ordered, evolving list of all features, bug fixes, and requirements needed for the product (owned by the **Product Owner**).
2. **Sprint Backlog:** The subset of Product Backlog items selected for the current Sprint, plus the plan/tasks for delivering them (owned by the **Developers**).
3. **Increment:** The sum of all Product Backlog items completed during a Sprint and previous Sprints, meeting the **Definition of Done (DoD)** (potentially shippable).

---

## 2. Sprint Planning, Execution, and Review

1. **Sprint Planning:**
   - PO presents top-priority Product Backlog items.
   - Team estimates effort (e.g., Story Points using Planning Poker) and commits to a **Sprint Goal** and **Sprint Backlog**.
2. **Sprint Execution:**
   - Developers break stories into tasks, code, test, and update the task board daily during the **15-minute Daily Scrum**.
3. **Sprint Review:**
   - At Sprint end, the team demonstrates the working **Increment** to stakeholders/PO, gathers feedback, and updates the Product Backlog.

---

## 3. Agile Metrics: Burndown Charts & Velocity Tracking

### A. Sprint Burndown Chart
- A visual graph plotting **remaining work** (Story Points or hours on Y-axis) against **time/days** in the Sprint (X-axis).
- Compares **Ideal Remaining Work** (straight diagonal line) vs. **Actual Remaining Work**.
- Helps detect early if the team is falling behind or finishing ahead of schedule.

```text
Work Remaining (Story Points)
 40 |*
 30 |  \   * (Actual)
 20 |    \    *
 10 |      \     *
  0 +------------------> Days (1..10)
```

### B. Velocity Tracking
- **Velocity:** The total number of **Story Points** a Scrum Team successfully completes ("Done") in a single Sprint.
- **Example:** If a team completes 28, 32, and 30 points in Sprints 1, 2, and 3, their **average velocity = 30 points/sprint**.
- **Use:** Helps the PO forecast how many Sprints are needed to finish the Product Backlog (release planning).

---

## 4. Agile Development Tools & Atlassian Jira

### Overview of Tools Used in Agile Web Development
- **Project Tracking & Boards:** Atlassian Jira, Trello, Azure Boards, GitHub Projects.
- **Version Control & CI/CD:** Git, GitHub, GitLab, Jenkins, GitHub Actions.
- **Modeling & Design:** StarUML, Draw.io, Figma.

### Atlassian Jira Workflow
1. **Creating a Project:** Choose Scrum or Kanban template $\rightarrow$ enter Project Name & Key (e.g., `MCA`).
2. **Adding Issues, Tasks & Subtasks:**
   - **Epic:** Large body of work spanning multiple Sprints.
   - **Story:** User-facing requirement.
   - **Task / Subtask:** Technical work item; Subtasks break a Story/Task into smaller assignable steps.
3. **Managing Sprints Using Tasks:**
   - Create a Sprint in the **Backlog** view $\rightarrow$ drag prioritized Stories into the Sprint $\rightarrow$ click **Start Sprint** (set duration & goal).
   - Move tasks across the **Active Sprint Board** (`To Do` $\rightarrow$ `In Progress` $\rightarrow$ `Done`).
   - View **Burndown Chart** and **Velocity Chart** under **Reports** $\rightarrow$ **Complete Sprint**.

---

## Exam Question Bank (Unit 5 — 23% Weightage)

### 2 Marks Questions
**Q1. Write the standard format of a User Story with an example.**
> **Ans:** *"As a [role], I want [goal], so that [benefit]."* Example: *"As a customer, I want to filter products by price, so that I can find affordable items quickly."*

**Q2. Differentiate between Product Backlog and Sprint Backlog.**
> **Ans:** The **Product Backlog** is the master prioritized list of all product requirements (owned by the PO). The **Sprint Backlog** contains only the items selected for the current Sprint plus the tasks to build them (owned by Developers).

**Q3. Define Velocity in Agile.**
> **Ans:** Velocity is the total number of Story Points a team completes in one Sprint, used to forecast future Sprint capacity and release dates.

---

### 3 Marks Questions
**Q1. Explain the INVEST criteria for User Stories.**
> **Ans:** **I**ndependent (minimal dependencies), **N**egotiable (flexible details), **V**aluable (delivers user value), **E**stimable (size can be estimated), **S**mall (fits in one Sprint), **T**estable (clear acceptance criteria).

**Q2. Explain what an Increment and Definition of Done (DoD) mean.**
> **Ans:** An **Increment** is the working, tested software produced by the end of a Sprint. It must satisfy the **Definition of Done (DoD)**—the agreed quality checklist (coded, reviewed, tested, documented) before work is considered complete.

---

### 4 Marks Questions
**Q1. Explain Burndown Charts and Velocity Tracking with examples.**
> **Ans:** Explain Sprint Burndown Chart (Y-axis: remaining Story Points, X-axis: Sprint days, Ideal vs Actual line) and Velocity Tracking (average of completed Story Points across Sprints, e.g., `(28+32+30)/3 = 30` points/sprint for release forecasting).

---

### 5 Marks Questions
**Q1. Explain how Atlassian Jira is used to create a project, add tasks/subtasks, and manage Sprints.**
> **Ans:** Detail the end-to-end Jira workflow: (1) Creating a Scrum project, (2) Creating Epics, Stories, Tasks, and breaking them into Subtasks in the Backlog, (3) Creating & starting a Sprint with a Sprint Goal, (4) Tracking tasks on the Active Sprint Board (`To Do -> In Progress -> Done`), and (5) Using Burndown/Velocity reports and completing the Sprint.

**Q2. Explain Sprint Planning, Sprint Execution, and Sprint Review along with the three Scrum Artifacts.**
> **Ans:** Explain Product Backlog, Sprint Backlog, and Increment, then describe Sprint Planning (estimation & commitment), Sprint Execution (coding, testing, Daily Scrum), and Sprint Review (stakeholder demo & feedback).
