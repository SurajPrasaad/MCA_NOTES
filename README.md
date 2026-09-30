# ⚡ QUICK EXAM REVISION — All 3 Chapters

> **Read this 30 minutes before exam. All key points in one place.**

---
---

# 📘 CHAPTER 1 — Introduction to Software Engineering

---

### ✦ Software Engineering — Definition
> "Systematic, disciplined, quantifiable approach to development, operation, and maintenance of software." — IEEE

---

### ✦ Software Characteristics (6 Points)

| # | Characteristic | One Line |
|---|---------------|----------|
| 1 | **Not manufactured** | Developed through coding, not factory. Copying is trivial. |
| 2 | **Doesn't wear out** | No physical degradation. Changes introduce new bugs (software decay). |
| 3 | **Custom-built** | Mostly built from scratch (changing with reuse/libraries) |
| 4 | **Complex** | Millions of states, non-linear complexity |
| 5 | **Flexible** | Easy to change → but causes scope creep |
| 6 | **Human-dependent** | Quality depends on developer skill |

### ✦ Wear-Out Curves (Remember the Shape!)

```
HARDWARE (Bathtub):          SOFTWARE (Stepped):
 \        /                   \     ↗ ↗ ↗
  \______/                     \___/ ↑ changes
 Early  Wear-out              Bugs go UP with each change
```

---

### ✦ SDLC — 7 Phases

```
Planning → Requirements → Design → Coding → Testing → Deployment → Maintenance
```

| Phase | Output |
|-------|--------|
| Planning | Project Plan, Feasibility Report |
| Requirements | **SRS Document** |
| Design | SDD (Design Document) |
| Coding | Source Code |
| Testing | Test Reports, Bug Reports |
| Deployment | Released Software |
| Maintenance | Updated Software (60-70% of cost!) |

**4 Types of Maintenance:** **C-A-P-P**
- **C**orrective — fix bugs
- **A**daptive — adapt to new environment
- **P**erfective — add new features
- **P**reventive — refactor to prevent future issues

---

### ✦ SRS — Software Requirements Specification

**What:** Complete document of what software should do

**Characteristics of Good SRS:** **C-C-U-C-V-M-T-R**
- **C**orrect, **C**omplete, **U**nambiguous, **C**onsistent
- **V**erifiable, **M**odifiable, **T**raceable, **R**anked

**Two Requirement Types:**
- **Functional** → WHAT system does (search books, login)
- **Non-functional** → HOW WELL (speed < 2s, 99.9% uptime, encrypted)

---

### ✦ SDLC Models — Quick Comparison

| Model | Key Feature | Best For |
|-------|------------|----------|
| **Waterfall** | Linear, no going back | Small, clear requirements |
| **Iterative** | Repeated cycles | Evolving requirements |
| **Spiral** | Risk analysis + iterative | Large, high-risk (banking) |
| **V-Model** | Each dev phase ↔ test phase | Safety-critical (medical) |
| **Prototype** | Build demo first, get feedback | Unclear requirements |
| **RAD** | Fast, parallel, components | Tight deadlines |
| **Incremental** | Build in pieces, core first | Large projects, early delivery |

```
Waterfall: Requirements → Design → Code → Test → Deploy (one-way)
Spiral:    4 quadrants × multiple spirals (Plan → Risk → Build → Review)
V-Model:   Requirements ↔ Acceptance Test, Design ↔ System Test, Code ↔ Unit Test
```

---
---

# 📗 CHAPTER 2 — Software Testing

---

### ✦ Error vs Fault/Bug vs Failure

```
ERROR (Human Mistake) → FAULT/BUG (Flaw in Code) → FAILURE (Wrong Output to User)
```

| Term | Who/Where | Example |
|------|-----------|---------|
| **Error** | Human (developer) | Writing `>` instead of `>=` |
| **Fault/Bug** | In the code | `if (age > 18)` instead of `>=` |
| **Failure** | Seen by user | 18-year-old told "Not eligible" |

---

### ✦ Verification vs Validation

| | Verification | Validation |
|---|---|---|
| **Question** | Built **RIGHT**? | **RIGHT** product? |
| **Type** | **Static** (no execution) | **Dynamic** (execute code) |
| **Activities** | Reviews, Inspections | Testing (Unit, System, UAT) |
| **Focus** | Process | Product |
| **Done by** | Developers | Testers / Users |

---

### ✦ Testing Types — One-Line Each

| Type | What |
|------|------|
| **Unit** | Test single function/module (by developer) |
| **Integration** | Test modules working together |
| **System** | Test complete system end-to-end |
| **Acceptance** | Customer says yes/no to release |
| **Alpha** | Internal testing at **developer's site** |
| **Beta** | Real users at **customer's site** |
| **Regression** | Re-test after changes — did anything break? |
| **Smoke** | Quick basic check — is build stable enough to test? |
| **Stress** | Push beyond limits — when does it crash? |
| **Performance** | How fast? How responsive? (Load, Spike, Endurance) |
| **OO Testing** | Test classes, inheritance, polymorphism |

```
Testing Levels:  Unit → Integration → System → Acceptance (Alpha → Beta)
```

---

### ✦ White Box vs Black Box

| | ⬜ White Box | ⬛ Black Box |
|---|---|---|
| **Code** | Known | Hidden |
| **Focus** | Structure/Logic | Functionality |
| **By** | Developers | Testers |
| **Level** | Unit testing | System/Acceptance |
| **Techniques** | Statement, Branch, Path Coverage | EP, BVA, Decision Table |

### ✦ White Box Techniques

| Technique | Tests |
|-----------|-------|
| **Statement Coverage** | Every LINE executed at least once |
| **Branch Coverage** | Every TRUE/FALSE path taken |
| **Path Coverage** | ALL possible paths (most thorough) |
| **Condition Coverage** | Each boolean sub-expression → TRUE + FALSE |
| **Loop Testing** | 0, 1, 2, typical, max, max+1 iterations |

### ✦ Black Box Techniques

**Equivalence Partitioning (EP):** Divide inputs into groups → test 1 from each
```
Age 18-60:  [Invalid < 18] | [Valid 18-60] | [Invalid > 60]
Test:           10          |      35       |      75
```

**Boundary Value Analysis (BVA):** Test at boundaries (where bugs hide)
```
Age 18-60 → Test: 17, 18, 19, 59, 60, 61
```

**Decision Table:** All condition combinations → actions
**State Transition:** Test state changes (Idle → Card Inserted → Authenticated)
**Error Guessing:** Use experience — empty input? null? special chars?

---
---

# 📙 CHAPTER 3 — Agile Development

---

### ✦ Agile Manifesto — 4 Values (MUST MEMORIZE!)

```
1. Individuals & interactions    OVER  Processes & tools
2. Working software              OVER  Comprehensive documentation
3. Customer collaboration        OVER  Contract negotiation
4. Responding to change          OVER  Following a plan
```

---

### ✦ 12 Principles (Key Ones)

1. **Satisfy customer** → early & continuous delivery
2. **Welcome change** → even late in development
3. **Deliver frequently** → weeks, not months
4. **Business + Dev together** → daily collaboration
5. **Motivated individuals** → trust the team
6. **Face-to-face** → best communication
7. **Working software** → primary measure of progress
8. **Sustainable pace** → no death march
9. **Technical excellence** → good design matters
10. **Simplicity** → maximize work NOT done
11. **Self-organizing teams** → best architectures emerge
12. **Reflect & adjust** → improve regularly

---

### ✦ What is Agility?

> Ability to **respond to change quickly and effectively**

```
Agility = Speed + Flexibility + Collaboration + Adaptability
```

---

### ✦ Benefits of Agile (10 Points)

```
1. Faster delivery          6. Improved team morale
2. Customer satisfaction    7. Transparency
3. Flexibility              8. Lower cost of change
4. Better quality           9. Better communication
5. Reduced risk            10. Continuous improvement
```

---

### ✦ ASD — Adaptive Software Development

**By:** Jim Highsmith (2000)

**Core Cycle:**
```
🔮 SPECULATE → 🤝 COLLABORATE → 📖 LEARN → (repeat)
```

> "Speculate" NOT "Plan" — because outcomes are **uncertain**

---

### ✦ 7 Characteristics of ASD: **M-F-I-T-R-T-L**

| # | Characteristic | Meaning |
|---|---------------|---------|
| 1 | **M**ission-driven | Guided by project mission |
| 2 | **F**eature-based | Deliver user-facing features |
| 3 | **I**terative | Repeated Speculate-Collaborate-Learn cycles |
| 4 | **T**ime-boxed | Fixed duration per cycle |
| 5 | **R**isk-driven | Tackle risky features first |
| 6 | **T**olerant of change | Change is welcome and natural |
| 7 | **L**earning-oriented | Improve after every cycle |

---

### ✦ 3 Phases of ASD (Detail)

```mermaid
graph LR
    A["🔮 SPECULATION<br/>Mission, Features<br/>Adaptive Plan, Risks"] --> B["🤝 COLLABORATION<br/>Teamwork, JAD<br/>Joint Creative Work"]
    B --> C["📖 LEARNING<br/>Focus Groups<br/>Tech Reviews<br/>Post-mortems"]
    C --> A
```

| Phase | Key Activities |
|-------|---------------|
| **Speculation** | Define mission, set time-boxed cycles, list features per cycle, identify risks |
| **Collaboration** | Cross-functional teamwork, JAD sessions, shared decisions, trust |
| **Learning** | 3 mechanisms ↓ |

**3 Learning Mechanisms:**
1. **Focus Groups** → Customer feedback on features
2. **Technical Reviews** → Code/design quality check
3. **Post-mortems** → Team process improvement (what went well/wrong)

---

### ✦ ASD vs Traditional

| | Traditional | ASD |
|---|---|---|
| **Plan** | Fixed | Speculative (adaptive) |
| **Change** | Resisted | Embraced |
| **Focus** | Process & docs | People & collaboration |
| **Learning** | After project | Every cycle |
| **Management** | Command & control | Leadership & collaboration |
| **Success** | "Followed the plan" | "Delivered working software" |

---
---

# 🎯 LAST-MINUTE FORMULAS & FACTS

```
Statement Coverage = (Executed Statements / Total Statements) × 100%
Branch Coverage    = (Executed Branches / Total Branches) × 100%
```

**Maintenance = 60-70% of total software cost**

**Testing Principle: Pesticide Paradox** → Same tests won't find new bugs — update regularly

**Testing Principle: Defect Clustering** → 80% bugs in 20% modules

**SRS Characteristics:** C-C-U-C-V-M-T-R (Correct, Complete, Unambiguous, Consistent, Verifiable, Modifiable, Traceable, Ranked)

**ASD Characteristics:** M-F-I-T-R-T-L (Mission, Feature, Iterative, Time-boxed, Risk, Tolerant, Learning)

**Agile Manifesto:** 4 values, 12 principles — by 17 developers in 2001 (Utah, USA)

**ASD:** By Jim Highsmith, 2000 — Speculate → Collaborate → Learn

---

> [!IMPORTANT]
> 🍀 **ALL THE BEST FOR YOUR EXAM!**
> Read this page once before entering the exam hall.
> Focus on: **definitions, comparison tables, diagrams, and mnemonics!**
