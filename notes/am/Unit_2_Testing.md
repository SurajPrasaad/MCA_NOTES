# Unit 2: Testing

> **Subject:** Agile Methodologies (`MTCA23107`) — MCA I Semester 1
> **Teaching Hours:** 5 Hrs | **Module Weightage:** **17%** (~10 Marks in 60-Mark TEE) | **Course Outcome:** `CO-2`
> **Source Material:** `Unit-2 Testing.pdf` & `MTCA23107.pdf`

---

## 1. Introduction & Principles of Software Testing

### Definition
- **Testing:** Executing a program with the intent of finding errors.
- **Software Testing:** A method to verify whether the actual software product matches expected requirements and is defect-free.

### Principles of Software Testing
1. **Testing shows the Presence of Defects:** Testing reveals defects in a system, but cannot prove the software is 100% bug-free.
2. **Exhaustive Testing is NOT Possible:** Testing all possible inputs (valid/invalid) and preconditions is practically impossible; only a representative subset is tested.
3. **Early Testing:** Testing should start as early as possible in the SDLC (e.g., requirement analysis) because early defect detection is much cheaper and prevents complex downstream bugs.

### Classification of Software Testing
1. **Functional Testing**
2. **Non-Functional Testing** (Performance testing)
3. **Maintenance Testing** (Regression & Maintenance)

---

## 2. Verification vs. Validation

- **Verification:** *"Are we building the product right?"* — Checking documents, design, and code to ensure conformance to specifications (**Static testing**).
- **Validation:** *"Are we building the right product?"* — Testing the actual software product against customer requirements (**Dynamic testing**).

| Aspect | Verification | Validation |
|---|---|---|
| **Scope** | Checking documents, design, code | Testing and validating the actual product |
| **Testing Type** | **Static testing** | **Dynamic testing** |
| **Code Execution** | Does **not** execute code | **Includes** execution of code |
| **Methods Used** | Reviews, walkthroughs, inspections, desk-checking | Black-box, White-box, Non-functional testing |
| **Focus** | Conformance to specifications | Customer requirements & expectations |
| **Bug Detection** | Finds bugs early in development | Finds bugs missed by verification |

---

## 3. Types of Testing

1. **Unit Testing:** Tests the smallest unit/module of software (performed by programmers). Checks 5 areas: **Interface, Local data structures, Boundary conditions, Independent paths, Error handling paths** (e.g., loop logic, arithmetic precedence, initialization).
2. **Integration Testing:** Combines unit-tested modules to verify interfaces and output.
   - **4 Approaches:** Top-down, Bottom-up, Sandwich, Big-Bang.
3. **Regression Testing:** Re-testing the system after adding a new module or making changes to ensure existing functionality still works (e.g., integrating `staff`, `students`, and `finance` modules in a school system).
4. **Smoke Testing:** Initial sanity check to verify the build is stable enough for further detailed testing (e.g., ensuring Module 1 works before testing Module 2).
5. **Alpha Testing:** Internal acceptance testing performed by QA/testers inside the organization before customer release.
6. **Beta Testing:** Acceptance testing conducted at customer sites by a limited number of end-users in a real-time environment.
7. **System Testing:** Black-box testing of the complete integrated system across different operating systems; includes **Security, Recovery, Stress, and Performance testing**.
8. **Stress Testing:** Testing under unfavorable/extreme conditions (maximum memory, thrashing in virtual OS, excessive disk usage).
9. **Performance (Load) Testing:** Tests runtime speed, responsiveness, and processor cycles under a given load.
10. **Object-Oriented Testing:** Combines Requirement testing, Design & Analysis testing, Code testing, Integration testing, System testing, and User testing.

---

## 4. Black-Box Testing vs. White-Box Testing

### A. Black-Box Testing (Behavioral Testing)
- Focuses on **functional requirements** and input/output behavior without looking at internal code. Complementary to white-box testing.
- **Errors Targeted:** Missing/incorrect functions, interface errors, data structure/DB access errors, behavior/performance errors, initialization/termination errors.
- **Techniques:**
  1. **Equivalence Class Partitioning:** Divides inputs into equivalent classes; testing one representative from a class represents the whole class.
  2. **Boundary Value Analysis (BVA):** Tests extreme lower and upper boundary values (e.g., for `1–100`, test `0, 1, 2, 99, 100, 101`).
  3. **Cause-Effect Graphing:** Systematically tests combinations of input conditions (**Cause** = input, **Effect** = output).
  4. **Pair-wise Testing:** Tests pairs of parameter values when behavior depends on multiple parameters.
  5. **State-based Testing:** Tests systems whose output depends on current state + input.

### B. White-Box Testing (Glass / Clear / Open Box / Structural Testing)
- Examines **internal code structure and logic** to derive test cases.
- **Advantages:** Forces careful reasoning about implementation, reveals hidden code bugs, spots **Dead Code**.
- **Disadvantages:** Expensive in time and cost, requires deep programming language knowledge, lines may still be missed.
- **Techniques:**
  1. **Control-Flow Testing:** Ensures test cases cover all statements and branch conditions (`true` and `false`).
  2. **Data-Flow Testing:** Tracks where variables are declared, defined, used, and modified.

---

## 5. Quality Assurance (QA)

- **QA Testing** focuses on **preventing defects** (proactive, process-oriented) rather than just finding them.
- Monitors and verifies that project processes, methods, and standards are followed properly.
- **Important Point:** **Quality Assurance must be completed before Quality Control.**

---

## Exam Question Bank (Unit 2 — 17% Weightage)

### 2 Marks Questions
**Q1. State any two Principles of Software Testing.**
> **Ans:** (1) Testing shows the presence of defects (cannot prove 100% bug-free software), (2) Exhaustive testing of all inputs is impossible, (3) Early testing saves cost and prevents complex defects.

**Q2. Differentiate between Alpha Testing and Beta Testing.**
> **Ans:** **Alpha testing** is performed internally at the developer's site by QA staff before release. **Beta testing** is performed externally at customer sites by a limited group of end-users in a real-time environment.

**Q3. What is Regression Testing and Smoke Testing?**
> **Ans:** **Regression testing** ensures existing features still work after code changes or adding new modules. **Smoke testing** is an initial check to verify a build is stable enough for further testing.

---

### 3 Marks Questions
**Q1. Explain Unit Testing and the 5 areas tested per module.**
> **Ans:** Unit testing verifies the smallest testable module of code (e.g., checking loops, arithmetic precedence, initialization). The 5 areas tested are: (1) Interface, (2) Local data structures, (3) Boundary conditions, (4) Independent paths, and (5) Error handling paths.

**Q2. Explain White-Box Testing techniques along with its advantages.**
> **Ans:**
> - **Techniques:** (1) **Control-Flow Testing** (covers all statements and `true`/`false` branches), (2) **Data-Flow Testing** (tracks variable declaration, definition, and usage).
> - **Advantages:** Reveals hidden code errors, spots Dead Code, enforces reasoning about implementation.

---

### 4 Marks Questions
**Q1. Differentiate between Verification and Validation in detail.**
> **Ans:** *(Present the full 6-row comparison table from Section 2: Scope, Static vs. Dynamic, Code execution, Methods [Reviews/Walkthroughs vs. Black/White-box], Focus, and Goal.)*

---

### 5 Marks Questions
**Q1. What is Black-Box Testing? Explain all five Black-Box Testing techniques with examples.**
> **Ans:** Define Black-Box (Behavioral) testing, list the 5 error categories it targets, and explain all 5 techniques:
> 1. **Equivalence Class Partitioning**
> 2. **Boundary Value Analysis** (with `1–100` boundary example)
> 3. **Cause-Effect Graphing**
> 4. **Pair-wise Testing**
> 5. **State-based Testing**

**Q2. Explain any five Types of Software Testing (Unit, Integration, Regression, System, Stress, Performance) with examples.**
> **Ans:** Clearly define and give concrete examples (from Section 3) for Unit Testing, Integration Testing (Top-down, Bottom-up, Sandwich, Big-Bang), Regression Testing (school `staff/students/finance` modules), System Testing, and Stress/Performance Testing.
