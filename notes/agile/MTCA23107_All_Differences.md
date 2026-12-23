# MTCA23107: All Important Differences (Exam Revision Sheet)

> Separate quick-revision guide covering all **"Differentiate between..."** topics across Units 1–6 of the **MTCA23107** syllabus.

---

## Unit 1: Introduction to Software Engineering

### 1. Software vs. Hardware
| Basis | Software | Hardware |
| :--- | :--- | :--- |
| **Creation** | Developed / engineered logically (not manufactured). | Manufactured physically in factories. |
| **Wear & Tear** | Does **not** wear out physically, but deteriorates due to changes/bugs. | Wears out over time due to dust, heat, vibration, and usage. |
| **Spare Parts** | No spare parts; failures indicate design/code bugs. | Replaced with physical spare parts when damaged. |
| **Maintenance** | Complex (modifying code can introduce new bugs). | Comparatively straightforward (replace faulty component). |
| **Reusability** | Mostly custom-built (component reuse is growing). | Built naturally from standard reusable hardware components. |

### 2. Traditional SDLC (Waterfall) vs. Agile Model
| Basis | Traditional SDLC (Waterfall) | Agile Model |
| :--- | :--- | :--- |
| **Approach** | Linear and sequential (phase by phase). | Iterative and incremental (1–4 week sprints/cycles). |
| **Requirement Changes** | Rigid; hard and costly to change once SRS is frozen. | Welcomes changing requirements at any stage. |
| **Customer Involvement** | Mainly at the start (requirements) and end (delivery). | Continuous involvement and feedback after every iteration. |
| **Delivery** | Single final delivery at the end of the project. | Frequent working software releases after each iteration. |
| **Testing** | Done in a dedicated phase after coding finishes. | Continuous testing in every iteration. |

---

## Unit 2: Testing

### 3. Verification vs. Validation
| Basis | Verification | Validation |
| :--- | :--- | :--- |
| **Core Question** | *"Are we building the product right?"* | *"Are we building the right product?"* |
| **Testing Type** | **Static testing** (no code execution). | **Dynamic testing** (executes the code). |
| **What it Checks** | Documents, design, architecture, and source code. | Actual running software product. |
| **Methods Used** | Reviews, walkthroughs, inspections, desk-checking. | Black-box, White-box, and Non-functional testing. |
| **Goal** | Ensures conformance to specifications. | Ensures software meets customer expectations. |
| **Stage** | Finds bugs early in development. | Finds bugs that verification could not catch. |

### 4. White Box Testing vs. Black Box Testing
| Basis | White Box Testing | Black Box Testing |
| :--- | :--- | :--- |
| **Other Names** | Clear box, glass box, structural, logic-driven testing. | Behavioral, functional, opaque-box testing. |
| **Internal Knowledge** | Tester **knows** internal code, logic, and structure. | Tester **does not know** internal code; tests I/O only. |
| **Focus** | *How* the output is achieved (paths, loops, variables). | *What* output is produced for given inputs. |
| **Techniques** | Control-flow testing, Data-flow testing. | Equivalence class, Boundary value analysis, Cause-effect, Pair-wise, State-based. |
| **Performed By** | Usually developers/programmers. | Usually QA testers / end-users. |
| **Cost & Skill** | Expensive; requires deep programming knowledge. | Less expensive; focuses on functional requirements. |

### 5. Alpha Testing vs. Beta Testing
| Basis | Alpha Testing | Beta Testing |
| :--- | :--- | :--- |
| **Performed By** | Internal QA team / developers inside the organization. | Real end-users / limited customers at customer sites. |
| **Environment** | Controlled lab/test environment. | Real-time production/user environment. |
| **Timing** | Done **before** Beta testing and public release. | Done **after** Alpha testing, before final release. |
| **Testing Type** | Both White-box and Black-box techniques. | Primarily Black-box testing. |

### 6. Smoke Testing vs. Regression Testing
| Basis | Smoke Testing | Regression Testing |
| :--- | :--- | :--- |
| **Purpose** | Quick initial check to verify basic build stability. | Deep re-testing to ensure new changes didn't break old features. |
| **When Done** | Immediately on a new build before detailed testing. | After bug fixes, updates, or adding new modules. |
| **Depth** | Shallow and wide (checks critical paths only). | Deep and thorough on affected and existing modules. |

### 7. Stress Testing vs. Performance (Load) Testing
| Basis | Stress Testing | Performance (Load) Testing |
| :--- | :--- | :--- |
| **Purpose** | Tests system stability under **extreme/unfavorable** conditions. | Tests speed, response time, and throughput under **expected** load. |
| **Conditions** | Max memory exhaustion, thrashing, excessive disk usage. | Normal to peak expected user/processor load. |
| **Goal** | Find breaking point and verify graceful recovery. | Verify speed and efficiency meet requirements. |

### 8. Functional Testing vs. Non-Functional Testing
| Basis | Functional Testing | Non-Functional Testing |
| :--- | :--- | :--- |
| **Focus** | *What* the system does (features & business logic). | *How well* the system performs (speed, security, usability). |
| **Examples** | Unit, Integration, System, Smoke, Alpha/Beta testing. | Performance, Load, Stress, Security, Recovery testing. |

---

## Unit 3: Agile Development & UML Diagrams

### 9. Comparison of Agile Process Models
| Model | Core Focus | Key Structure / Phases | Best Used When |
| :--- | :--- | :--- | :--- |
| **ASD** | Adaptability & continuous learning | Speculation -> Collaboration -> Learning | Building complex systems with high uncertainty |
| **DSDM** | Fixed time, cost & quality; flexible features | MoSCoW prioritization + 5 iterative phases | Strict deadlines and budget constraints |
| **Crystal** | People & communication over process | Color-coded by team size (Clear, Yellow, Orange, Red) | Tailoring lightweight rules to team size & criticality |
| **FDD** | Tangible client-valued features | Overall Model -> Feature List -> Plan -> Design -> Build | Larger teams needing predictable feature tracking |
| **Agile Modeling** | Lightweight "just-enough" modeling | Simple sketches/UML; travel light; prove with code | Supporting Agile teams without heavy documentation |

### 10. Use Case Diagram vs. Deployment Diagram (UML)
| Basis | Use Case Diagram | Deployment Diagram |
| :--- | :--- | :--- |
| **Diagram Type** | **Behavioral** UML diagram. | **Structural** UML diagram. |
| **Purpose** | Shows functional requirements and user-system interaction. | Shows physical hardware nodes and software deployment. |
| **Main Elements** | Actor, Use Case (oval), System Boundary, Association. | Node (device/server), Component, Artifact, Communication Path. |
| **When Used** | During requirement analysis. | During system architecture and deployment planning. |

### 11. `<<include>>` vs. `<<extend>>` (Use Case Relationships)
| Basis | `<<include>>` | `<<extend>>` |
| :--- | :--- | :--- |
| **Nature** | **Mandatory** — base use case always calls the included one. | **Optional / Conditional** — runs only if a condition is met. |
| **Arrow Direction** | Base Use Case `--->` Included Use Case. | Extending Use Case `--->` Base Use Case. |
| **Example** | *Generate Report* `<<include>>` *Print Report*. | *Publish Results* `<<extend>>` *Manage Exam Schedule*. |

---

## Unit 4: Scrum and Extreme Programming (XP)

### 12. Scrum vs. Extreme Programming (XP)
| Basis | Scrum | Extreme Programming (XP) |
| :--- | :--- | :--- |
| **Primary Focus** | **Project management** and team workflow. | **Engineering practices** and high code quality. |
| **Iteration Length** | Sprints of **1 to 4 weeks**. | Shorter iterations of **1 to 2 weeks**. |
| **Changes During Iteration** | Scope is generally locked during a Sprint. | Very flexible; can swap unstarted stories mid-iteration. |
| **Engineering Practices** | Does not prescribe specific coding/testing practices. | Enforces Pair Programming, TDD, Continuous Integration, Refactoring. |

### 13. Scrum vs. Kanban
| Basis | Scrum | Kanban |
| :--- | :--- | :--- |
| **Cadence** | Fixed time-boxed **Sprints** (1–4 weeks). | **Continuous flow** (no mandatory sprints). |
| **Roles** | Defined roles: Product Owner, Scrum Master, Dev Team. | No prescribed roles. |
| **WIP Control** | Controlled by Sprint capacity (Sprint Backlog). | Controlled via explicit **WIP (Work-In-Progress) limits** per column. |
| **Changes** | Avoided once Sprint starts. | Can add/reprioritize tasks anytime if WIP allows. |
| **Key Metric** | Velocity & Sprint Burndown. | Cycle time, Lead time, & Flow efficiency. |

### 14. Product Owner vs. Scrum Master vs. Development Team
| Role | Primary Responsibility | Focus Area |
| :--- | :--- | :--- |
| **Product Owner (PO)** | Manages & prioritizes Product Backlog; defines *what* to build. | Business value & customer needs. |
| **Scrum Master (SM)** | Coaches Scrum practices; removes team blockers/impediments. | Process efficiency & team enablement. |
| **Development Team** | Self-organizing, cross-functional builders; decides *how* to build. | Delivering a tested, working Increment. |

### 15. Sprint Review vs. Sprint Retrospective
| Basis | Sprint Review | Sprint Retrospective |
| :--- | :--- | :--- |
| **Focus** | Inspects the **Product (Increment)**. | Inspects the **Team Process & Collaboration**. |
| **Attendees** | Scrum Team + **Stakeholders / Customers**. | **Scrum Team only** (internal). |
| **Output** | Feedback & updated Product Backlog. | 1–2 concrete process improvements for next Sprint. |

---

## Unit 5: Agile Project Management & Tools

### 16. Product Backlog vs. Sprint Backlog
| Basis | Product Backlog | Sprint Backlog |
| :--- | :--- | :--- |
| **Scope** | Entire product (all features, bugs, enhancements). | Subset of items selected for the **current Sprint**. |
| **Owner** | **Product Owner**. | **Development Team**. |
| **Mutability** | Continuously evolving and reprioritized. | Generally fixed for the duration of the Sprint. |
| **Detail Level** | High-level user stories (top items refined). | Broken down into detailed, actionable tasks. |

### 17. Burndown Chart vs. Velocity Tracking
| Basis | Burndown Chart | Velocity Tracking |
| :--- | :--- | :--- |
| **What it Measures** | **Remaining work** over time within a Sprint. | **Completed work** (story points) per Sprint. |
| **Purpose** | Tracks daily progress to see if Sprint is on schedule. | Predicts how much work the team can take in future Sprints. |
| **Visual Form** | Line chart (Ideal line vs. Actual line going down to 0). | Bar/trend chart comparing story points across Sprints. |
| **Used When** | Daily during Sprint Execution. | During Sprint Planning & Release Planning. |

### 18. Jira Issue Types: Story vs. Task vs. Bug vs. Subtask
| Issue Type | Meaning |
| :--- | :--- |
| **User Story** | A feature written from the end-user's perspective delivering business value. |
| **Task** | A general piece of technical or operational work (not directly a user-facing feature). |
| **Bug** | A defect or error in the software that needs fixing. |
| **Subtask** | A smaller breakdown step inside a Story, Task, or Bug. |

---

## Unit 6: Introduction to Git and GitHub

### 19. Git vs. GitHub
| Basis | Git | GitHub |
| :--- | :--- | :--- |
| **Type** | Version control **software** (installed locally). | Cloud-based **hosting service / platform** (hosted on web). |
| **Interface** | Primarily a **Command-Line Interface (CLI)** tool. | Provides a **Graphical Web Interface (GUI)**. |
| **Internet** | Works **offline** for commits, branches, and logs. | Requires **internet** to push, pull, and collaborate online. |
| **Purpose** | Tracks code versions and manages local repositories. | Hosts remote Git repos + adds Pull Requests, Issues, CI/CD. |

### 20. Centralized VCS (CVCS) vs. Distributed VCS (DVCS / Git)
| Basis | Centralized VCS (CVCS) | Distributed VCS (DVCS — Git) |
| :--- | :--- | :--- |
| **Repository Copy** | Only the central server holds full history. | Every developer has a **full mirror/backup** locally. |
| **Single Point of Failure** | **Yes** — if server crashes, no one can commit/collaborate. | **No** — any client repo can restore the server. |
| **Offline Work** | Cannot commit or view full history offline. | Can commit, branch, and view logs offline. |
| **Speed & Branching** | Slower; branching copies code on server. | Fast (local operations); branching is instant. |

### 21. Git Branch vs. Git Tag
| Basis | Branch | Tag |
| :--- | :--- | :--- |
| **Mutability** | **Mutable** — moves forward as new commits are added. | **Immutable** — permanently points to one specific commit. |
| **Purpose** | Active development of new features or bug fixes. | Marking fixed release versions (e.g., `v1.0`, `v2.0`). |

### 22. `git clone` vs. `git pull` vs. `git push`
| Command | Direction | Purpose |
| :--- | :--- | :--- |
| **`git clone`** | Remote -> Local (one-time) | Creates a brand-new local copy of a remote repository. |
| **`git pull`** | Remote -> Local (ongoing) | Downloads and merges latest remote changes into your local branch. |
| **`git push`** | Local -> Remote | Uploads your local commits to the remote repository (GitHub). |
