# Unit 6: Introduction to Git and GitHub

> **Subject:** Agile Methodologies (`MTCA23107`) — MCA I Semester 1
> **Teaching Hours:** 3 Hrs | **Module Weightage:** **10%** (~6 Marks in 60-Mark TEE) | **Course Outcome:** `CO-6`
> **Source Material:** `MTCA23107.pdf` *(Syllabus-based complete notes)*

---

## 1. Overview of Git, GitHub & Repository Structure

### What is Git and GitHub?
- **Git:** A **Distributed Version Control System (DVCS)** created by Linus Torvalds (2005) to track code changes, collaborate across teams, and maintain full project history locally.
- **GitHub:** A cloud-based **hosting platform for Git repositories**, providing Pull Requests (PRs), Issue tracking, code reviews, and CI/CD (GitHub Actions).

### Git Repository Structure (3 States / Areas)
1. **Working Directory:** The local folder where you edit files.
2. **Staging Area (Index):** Temporary area holding changes marked for the next commit (`git add`).
3. **Local Repository (`.git` folder):** Permanently stores committed snapshots (`git commit`).
4. **Remote Repository (GitHub):** Shared online repository (`git push` / `git pull`).

```text
[Working Directory] --(git add)--> [Staging Area] --(git commit)--> [Local Repo] --(git push)--> [GitHub]
```

---

## 2. Version Control with Git (Essential Commands & Workflow)

### A. Initializing & Adding Code to a Repository
```bash
git init                        # Initialize a new local Git repository
git clone <repo-url>            # Copy an existing GitHub repository locally
git status                      # Check modified, staged, and untracked files
git add <file>                  # Stage a specific file (or 'git add .' for all)
git commit -m "Initial commit"  # Save staged snapshot to local repository
git remote add origin <url>     # Link local repo to GitHub remote
git push -u origin main         # Upload commits to GitHub 'main' branch
git pull origin main            # Fetch and merge latest changes from GitHub
```

### B. Creating & Switching Branches
A **branch** is an independent line of development (e.g., building a new feature without breaking `main`).
```bash
git branch                      # List all local branches
git branch feature-login        # Create a new branch named 'feature-login'
git checkout feature-login      # Switch to 'feature-login'
# Shortcut (create + switch):
git checkout -b feature-login   # (or 'git switch -c feature-login')
```

### C. Merging Branches
Combines changes from a feature branch back into `main`:
```bash
git checkout main               # Switch to target branch
git merge feature-login         # Merge 'feature-login' into 'main'
```
- **Fast-Forward Merge:** `main` has no new commits; pointer simply moves forward.
- **3-Way Merge:** Both branches have new commits; Git creates a new merge commit.

### D. Resolving Merge Conflicts
A **merge conflict** occurs when two branches modify the **same lines of the same file** differently (or one branch deletes a file that another branch modified).
Git pauses the merge and inserts conflict markers in the file:
```text
<<<<<<< HEAD
int rate = 10;
=======
int rate = 15;
>>>>>>> feature-login
```
**Steps to Resolve a Conflict:**
1. Run `git status` to see which files have conflicts (`both modified`).
2. Open the conflicted file and decide which code to keep (or combine both).
3. Remove all conflict markers (`<<<<<<<`, `=======`, `>>>>>>>`).
4. Stage the resolved file: `git add <file>`
5. Complete the merge commit: `git commit -m "Resolved merge conflict"`

### Important Points
- Always run `git pull` before starting new work to stay synced with the remote repository (`origin`).
- Never commit directly to `main` in team projects; create a feature branch, test it, and merge via a **Pull Request (PR)** on GitHub.
- A `.gitignore` file specifies files/folders (like `node_modules/`, `.env`, `*.exe`) that Git should not track.

---

## Exam Question Bank (Unit 6 — 10% Weightage)

### 2 Marks Questions
**Q1. Differentiate between Git and GitHub.**
> **Ans:** **Git** is a local distributed version control tool for tracking code changes, whereas **GitHub** is a cloud-based hosting platform for Git repositories that adds collaboration features like Pull Requests and Issues.

**Q2. What is the difference between `git add` and `git commit`?**
> **Ans:** `git add` moves modified files from the Working Directory to the **Staging Area**, while `git commit` permanently saves the staged snapshot into the **Local Repository** history.

**Q3. What is a Git Branch?**
> **Ans:** A branch is an independent pointer to a line of development, allowing developers to build features or fix bugs in isolation without affecting the stable `main` branch.

---

### 3 Marks Questions
**Q1. Explain the 3 areas of a Git Repository.**
> **Ans:** (1) **Working Directory** (editable local files), (2) **Staging Area / Index** (prepares changes via `git add`), and (3) **Local Repository (`.git`)** (stores permanent commit history via `git commit`).

---

### 4 Marks Questions
**Q1. Write the Git commands to initialize a repo, stage & commit files, create a new branch `dev`, and merge it into `main`.**
> **Ans:**
> ```bash
> git init
> git add .
> git commit -m "Initial commit"
> git checkout -b dev
> # (make changes, then stage & commit on dev)
> git checkout main
> git merge dev
> ```

---

### 5 Marks Questions
**Q1. What is a Merge Conflict in Git? Explain step-by-step how merge conflicts occur and how to resolve them with an example.**
> **Ans:** Explain how two branches modifying the same lines of the same file trigger a merge conflict, show the `<<<<<<< HEAD ... ======= ... >>>>>>> branch` conflict markers, and list the 4-step resolution (`edit file -> remove markers -> git add -> git commit`).
