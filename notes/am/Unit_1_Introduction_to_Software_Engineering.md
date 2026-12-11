# Unit 1: Introduction to Software Engineering

> **Subject:** Agile Methodologies (`MTCA23107`) — MCA I Semester 1
> **Teaching Hours:** 3 Hrs | **Module Weightage:** **10%** (~6 Marks in 60-Mark TEE) | **Course Outcome:** `CO-1`
> **Source Material:** `Unit-1 Introduction to Software Engineering.pdf` & `MTCA23107.pdf`

---

## 1. Core Definitions

### Software
Software consists of three key components:
1. **Instructions (Computer Programs):** Provide desired features, functions, and performance when executed.
2. **Data Structures:** Enable programs to adequately manipulate information.
3. **Descriptive Information:** Hard copy and virtual documentation describing the operation and use of the programs.

### Software Engineering
The application of a **systematic, disciplined, quantifiable approach** to the design, development, implementation, operation, testing, and maintenance of software.

### Applications of Software Engineering
1. Business-process Re-Engineering
2. Communication Networks
3. Computer Graphics
4. Co-operative work support
5. E-commerce
6. Education
7. Embedded Systems Programming

---

## 2. Characteristics of Software (Software vs. Hardware)

1. **Software is developed or engineered; it is NOT manufactured in the classical sense.**
   - Quality in both hardware and software depends on good design, but hardware manufacturing can introduce defects, whereas software does not have a physical manufacturing phase.
2. **Software does NOT "wear out" — it deteriorates.**
   - **Hardware (Bathtub Curve):** High initial failure rate (*infant mortality*) $\rightarrow$ low steady state $\rightarrow$ sharp rise at the end due to physical **wear out** (dust, vibration, heat). Replaced with **spare parts**.
   - **Software:** Not affected by environmental maladies; **there are no software spare parts**. Every failure indicates a design or coding defect. However, **change requests introduce side effects**, causing failure rates to spike and trend upward over time (**deterioration**).
3. **Most software continues to be custom built, though moving toward component-based construction.**
   - Modern reusable software components encapsulate both **data** and the **processing** applied to that data, similar to hardware component reuse.

### Important Points
- Hardware **wears out**; software **does not wear out, but it deteriorates** due to side effects from changes.

---

## 3. Software Engineering as a Layered Technology

Software engineering is built as a **4-layer stacked technology** (from foundation to top):

```text
+---------------------------------------+
|             4. Tools (CASE)           |  <- Automated/semi-automated support
+---------------------------------------+
|             3. Methods                |  <- Technical "how-to" (analysis, design, coding, test)
+---------------------------------------+
|             2. Process                |  <- Glue holding layers; framework & management control
+---------------------------------------+
|       1. A Quality Focus (Foundation) |  <- Commitment to quality (TQM, Six Sigma)
+---------------------------------------+
```

1. **A Quality Focus (Foundation):** Organizational commitment to quality (e.g., **TQM**, **Six Sigma**) forms the bedrock of software engineering.
2. **Process:** The "glue" holding layers together; defines a framework for timely delivery, management control, milestones, quality assurance, and change management.
3. **Methods:** Provide the technical "how-to" for building software (communication, requirements analysis, design modeling, program construction, testing, support).
4. **Tools:** Provide automated/semi-automated support for process and methods. Integrated tools form **CASE (Computer-Aided Software Engineering)**.

---

## 4. Software Development Life Cycle (SDLC)

### Definition & International Standard
- **SDLC (Software Development Process):** A structured framework defining tasks performed at each step to design, develop, test, deploy, and maintain high-quality software within time and cost estimates.
- **Standard:** **ISO/IEC 12207** is the international standard defining all tasks required for developing and maintaining software life-cycle processes.

### 6-Stage SDLC Cycle
`Planning` $\rightarrow$ `Defining` $\rightarrow$ `Designing` $\rightarrow$ `Building` $\rightarrow$ `Testing` $\rightarrow$ `Deployment` $\rightarrow$ *(cycle repeats)*

1. **Planning:** Conducts **requirement analysis** (most fundamental stage) with customer, sales, and domain experts; performs **feasibility study** across **economical, operational, and technical** areas.
2. **Defining Requirements:** Documents and gets customer approval on requirements in the **SRS (Software Requirement Specification)** document.
3. **Designing the Product Architecture:** Architects use the **SRS** to build high-level models/blueprints showing how components fit together.
4. **Building / Developing the Product:** Actual coding starts using coding guidelines, compilers, debuggers, and languages (e.g., C, C++, Pascal, Java, PHP).
5. **Testing the Product:** Defects are reported, tracked, fixed, and retested until the product meets **SRS** quality standards.
6. **Deployment:** Product is formally released to the market/users (often in phases).

### Important Points
- **SRS** is the output of Stage 2 (Defining) and the input reference for Stage 3 (Designing) and Stage 5 (Testing).
- Feasibility study covers three dimensions: **Economical, Operational, and Technical**.

---

## Exam Question Bank (Unit 1 — 10% Weightage)

### 2 Marks Questions
**Q1. Define Software and Software Engineering.**
> **Ans:** **Software** consists of computer programs (instructions), data structures, and descriptive documentation. **Software Engineering** is the application of a systematic, disciplined, quantifiable approach to the development, operation, and maintenance of software.

**Q2. What is ISO/IEC 12207?**
> **Ans:** **ISO/IEC 12207** is the international standard for software life-cycle processes that defines all tasks required for developing and maintaining software.

**Q3. What is CASE?**
> **Ans:** **CASE (Computer-Aided Software Engineering)** is an integrated system of automated/semi-automated software tools where information created by one tool can be used by another across the SDLC.

---

### 3 Marks Questions
**Q1. Explain why "Software doesn't wear out, but it deteriorates."**
> **Ans:** Unlike hardware, software is unaffected by dust, temperature, or physical wear and has no spare parts. However, as change requests are implemented over time, new side effects introduce defects, causing the failure rate to spike and trend upward—meaning software **deteriorates**.

**Q2. Explain the 3 areas of Feasibility Study in the Planning stage of SDLC.**
> **Ans:**
> 1. **Economical Feasibility:** Cost-benefit analysis to verify the project is worth the investment.
> 2. **Technical Feasibility:** Assessing whether required technology, tools, and skills are available.
> 3. **Operational Feasibility:** Evaluating whether the system will work smoothly in the user's environment.

---

### 4 Marks Questions
**Q1. Explain Software Engineering as a Layered Technology with a neat diagram.**
> **Ans:** Draw the 4-layer stack (`Quality Focus` $\rightarrow$ `Process` $\rightarrow$ `Methods` $\rightarrow$ `Tools`) and explain each layer: Quality Focus (TQM/Six Sigma foundation), Process (glue/management framework), Methods (technical how-to), and Tools (CASE automation).

---

### 5 Marks Questions
**Q1. Explain the 6 stages of the Software Development Life Cycle (SDLC) with a neat cycle diagram.**
> **Ans:** Draw the 6-stage cyclic diagram (`Planning -> Defining -> Designing -> Building -> Testing -> Deployment`) and explain each stage in detail, highlighting Feasibility Study (Stage 1), **SRS** document (Stage 2), Architecture modeling (Stage 3), Coding with compilers/debuggers (Stage 4), Defect tracking/retesting against SRS (Stage 5), and Staged market release (Stage 6).
