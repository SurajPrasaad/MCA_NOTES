# MTCA23107: Most Important Differences (Exam Revision Sheet)

> Focused list of **high-probability exam differences** directly from the **MTCA23107** syllabus and college notes (no extra filler).

---

## Unit 1 & Unit 3: SDLC & Agile

### 1. Traditional SDLC (Waterfall) vs. Agile Model
| Basis | Traditional SDLC (Waterfall) | Agile Model |
| :--- | :--- | :--- |
| **Approach** | Linear and sequential (phase by phase). | Iterative and incremental (1–4 week sprints). |
| **Requirement Changes** | Rigid; hard and costly to change once SRS is frozen. | Welcomes changing requirements at any stage. |
| **Customer Involvement** | Mainly at the start (requirements) and end (delivery). | Continuous involvement and feedback after every iteration. |
| **Delivery** | Single final delivery at the end of the project. | Frequent working software releases after each iteration. |
| **Testing** | Done in a dedicated phase after coding finishes. | Continuous testing in every iteration. |

---

## Unit 2: Testing

### 2. Verification vs. Validation
| Basis | Verification | Validation |
| :--- | :--- | :--- |
| **Core Question** | *"Are we building the product right?"* | *"Are we building the right product?"* |
| **Testing Type** | **Static testing** (no code execution). | **Dynamic testing** (executes the code). |
| **What it Checks** | Documents, design, architecture, and source code. | Actual running software product. |
| **Methods Used** | Reviews, walkthroughs, inspections, desk-checking. | Black-box, White-box, and Non-functional testing. |
| **Goal** | Ensures conformance to specifications. | Ensures software meets customer expectations. |
| **Timing** | Early stage of development. | After/during coding on actual product. |

### 3. White Box Testing vs. Black Box Testing
| Basis | White Box Testing | Black Box Testing |
| :--- | :--- | :--- |
| **Other Names** | Clear box, glass box, structural, logic-driven testing. | Behavioral, functional, opaque-box testing. |
| **Internal Knowledge** | Tester **knows** internal code, logic, and structure. | Tester **does not know** internal code; tests I/O only. |
| **Focus** | *How* the output is achieved (paths, loops, variables). | *What* output is produced for given inputs. |
| **Techniques** | Control-flow testing, Data-flow testing. | Equivalence class, Boundary value analysis, Cause-effect, Pair-wise, State-based. |
| **Performed By** | Usually developers/programmers. | Usually QA testers / end-users. |

### 4. Alpha Testing vs. Beta Testing
| Basis | Alpha Testing | Beta Testing |
| :--- | :--- | :--- |
| **Performed By** | Internal QA team / developers inside the organization. | Real end-users / limited customers at customer sites. |
| **Environment** | Controlled lab/test environment. | Real-time production/user environment. |
| **Timing** | Done **before** Beta testing and public release. | Done **after** Alpha testing, before final release. |

### 5. Smoke Testing vs. Regression Testing
| Basis | Smoke Testing | Regression Testing |
| :--- | :--- | :--- |
| **Purpose** | Quick initial check to verify basic build stability. | Deep re-testing to ensure new changes didn't break old features. |
| **When Done** | Immediately on a new build before detailed testing. | After bug fixes, updates, or adding new modules. |

---

## Unit 3: UML Diagrams

### 6. Use Case Diagram vs. Deployment Diagram (UML)
| Basis | Use Case Diagram | Deployment Diagram |
| :--- | :--- | :--- |
| **Diagram Type** | **Behavioral** UML diagram. | **Structural** UML diagram. |
| **Purpose** | Shows functional requirements and user-system interaction. | Shows physical hardware nodes and software deployment. |
| **Main Elements** | Actor, Use Case (oval), System Boundary, Association. | Node (device/server), Component, Artifact, Communication Path. |

### 7. `<<include>>` vs. `<<extend>>` (Use Case Relationships)
| Basis | `<<include>>` | `<<extend>>` |
| :--- | :--- | :--- |
| **Nature** | **Mandatory** — base use case always calls the included one. | **Optional / Conditional** — runs only if a condition is met. |
| **Example** | *Generate Report* `<<include>>` *Print Report*. | *Publish Results* `<<extend>>` *Manage Exam Schedule*. |

---

## Unit 4: Scrum and Extreme Programming (XP)

### 8. Scrum vs. Extreme Programming (XP)
| Basis | Scrum | Extreme Programming (XP) |
| :--- | :--- | :--- |
| **Primary Focus** | **Project management** and team workflow. | **Engineering practices** and high code quality. |
| **Iteration Length** | Sprints of **1 to 4 weeks**. | Shorter iterations of **1 to 2 weeks**. |
| **Changes During Iteration** | Scope is generally locked during a Sprint. | Flexible; can swap unstarted stories mid-iteration. |
| **Coding Practices** | Does not prescribe specific coding/testing practices. | Enforces Pair Programming, TDD, Continuous Integration, Refactoring. |

### 9. Scrum vs. Kanban
| Basis | Scrum | Kanban |
| :--- | :--- | :--- |
| **Cadence** | Fixed time-boxed **Sprints** (1–4 weeks). | **Continuous flow** (no mandatory sprints). |
| **Roles** | Defined roles: Product Owner, Scrum Master, Dev Team. | No prescribed roles. |
| **WIP Control** | Controlled by Sprint capacity (Sprint Backlog). | Controlled via explicit **WIP (Work-In-Progress) limits** per column. |
| **Changes** | Avoided once Sprint starts. | Can add/reprioritize tasks anytime if WIP allows. |

### 10. Sprint Review vs. Sprint Retrospective
| Basis | Sprint Review | Sprint Retrospective |
| :--- | :--- | :--- |
| **Focus** | Inspects the **Product (Increment)**. | Inspects the **Team Process & Collaboration**. |
| **Attendees** | Scrum Team + **Stakeholders / Customers**. | **Scrum Team only** (internal). |
| **Output** | Feedback & updated Product Backlog. | 1–2 concrete process improvements for next Sprint. |

---

## Unit 5: Agile Project Management

### 11. Product Backlog vs. Sprint Backlog
| Basis | Product Backlog | Sprint Backlog |
| :--- | :--- | :--- |
| **Scope** | Entire product (all features, bugs, enhancements). | Subset of items selected for the **current Sprint**. |
| **Owner** | **Product Owner**. | **Development Team**. |
| **Mutability** | Continuously evolving and reprioritized. | Generally fixed for the duration of the Sprint. |

### 12. Burndown Chart vs. Velocity Tracking
| Basis | Burndown Chart | Velocity Tracking |
| :--- | :--- | :--- |
| **What it Measures** | **Remaining work** over time within a Sprint. | **Completed work** (story points) per Sprint. |
| **Purpose** | Tracks daily progress to see if Sprint is on schedule. | Predicts how much work the team can take in future Sprints. |
| **Used When** | Daily during Sprint Execution. | During Sprint Planning & Release Planning. |

---

## Unit 6: Git and GitHub

### 13. Git vs. GitHub
| Basis | Git | GitHub |
| :--- | :--- | :--- |
| **Type** | Version control **software** (installed locally). | Cloud-based **hosting service / platform** (hosted on web). |
| **Interface** | Primarily a **Command-Line Interface (CLI)** tool. | Provides a **Graphical Web Interface (GUI)**. |
| **Internet** | Works **offline** for commits, branches, and logs. | Requires **internet** to push, pull, and collaborate online. |
| **Purpose** | Tracks code versions and manages local repositories. | Hosts remote Git repos + adds Pull Requests, Issues, CI/CD. |

### 14. Centralized VCS (CVCS) vs. Distributed VCS (DVCS / Git)
| Basis | Centralized VCS (CVCS) | Distributed VCS (DVCS — Git) |
| :--- | :--- | :--- |
| **Repository Copy** | Only the central server holds full history. | Every developer has a **full mirror/backup** locally. |
| **Single Point of Failure** | **Yes** — if server crashes, no one can commit/collaborate. | **No** — any client repo can restore the server. |
| **Offline Work** | Cannot commit or view full history offline. | Can commit, branch, and view logs offline. |
| **Speed & Branching** | Slower; branching copies code on server. | Fast (local operations); branching is instant. |
