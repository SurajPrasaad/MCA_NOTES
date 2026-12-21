# Important Differences & Comparisons — Data Structures Using C (`MTCA23101`)

> **Subject:** Data Structures Using C (`MTCA23101`) — MCA I Semester 1
> **Coverage:** High-yield 2–4 Mark Exam Comparison Questions (Array vs. Linked List, Stack vs. Queue, Linear Search vs. Binary Search, Graph vs. Tree)

---

## 1. Array vs. Linked List

| S.No. | Basis | Array | Linked List |
|---|---|---|---|
| 1 | **Memory Allocation** | **Static** — allocated at compile time in contiguous (side-by-side) memory locations. | **Dynamic** — allocated at runtime anywhere in heap memory via `malloc()`. |
| 2 | **Size** | Fixed size; cannot grow or shrink at runtime. | Flexible size; grows and shrinks dynamically at runtime. |
| 3 | **Element Access** | Fast **$O(1)$ random access** using index (`A[i]`). | Slow **$O(n)$ sequential access**; must traverse from `HEAD`. |
| 4 | **Insertion & Deletion** | Slow **$O(n)$** in beginning/middle because elements must be shifted. | Fast **$O(1)$** once the target node/position pointer is known (only links change). |
| 5 | **Memory Overhead** | No extra memory needed per element. | Extra memory needed per node to store `next` / `prev` pointer(s). |
| 6 | **Memory Wastage** | May waste allocated space if array is partially filled. | No unused space; memory is allocated only when a node is created. |
| 7 | **Binary Search** | Can apply **Binary Search** efficiently in $O(\log n)$. | Cannot apply Binary Search efficiently (no $O(1)$ middle access). |

---

## 2. Stack vs. Queue

| S.No. | Basis | Stack | Queue |
|---|---|---|---|
| 1 | **Working Principle** | **LIFO** (Last In, First Out) — last element inserted is removed first. | **FIFO** (First In, First Out) — first element inserted is removed first. |
| 2 | **Ends Used** | Only **one end (`TOP`)** is used for both insertion and deletion. | **Two ends**: insertion at **`REAR`** and deletion at **`FRONT`**. |
| 3 | **Basic Operations** | **`PUSH`** (insert) and **`POP`** (delete). | **`ENQUEUE`** (insert) and **`DEQUEUE`** (delete). |
| 4 | **Pointers / Trackers** | Uses a single pointer/index: `TOP` (initially `-1`). | Uses two pointers/indices: `FRONT` and `REAR` (initially `-1`). |
| 5 | **Empty / Full Check** | Empty: `TOP == -1`; Full: `TOP == MAX - 1`. | Linear Empty: `FRONT == -1`; Circular Full: `(REAR + 1) % MAX == FRONT`. |
| 6 | **Variants** | Simple Stack, Linked Stack. | Linear Queue, Circular Queue, Deque, Priority Queue. |
| 7 | **Applications** | Function calls, Recursion, Infix→Postfix, Undo/Redo, DFS. | CPU Scheduling (Round Robin), Printer Spooling, Keyboard Buffer, BFS. |

---

## 3. Linear Search vs. Binary Search

| S.No. | Basis | Linear Search | Binary Search |
|---|---|---|---|
| 1 | **Prerequisite** | Works on **both sorted and unsorted** arrays. | Works **only on sorted** arrays. |
| 2 | **Approach** | **Sequential** — checks elements one by one from index `0` to `n - 1`. | **Divide & Conquer** — compares `key` with `mid` and halves the search space. |
| 3 | **Best-Case Time** | **$O(1)$** (element found at first index). | **$O(1)$** (element found at middle index). |
| 4 | **Worst-Case Time** | **$O(n)$** (element at end or not present). | **$O(\log n)$** (halves array in each step). |
| 5 | **Data Structure** | Works efficiently on both **Arrays and Linked Lists**. | Efficient only on **Arrays** (needs $O(1)$ random access for `mid`). |
| 6 | **Implementation** | Very simple; single loop (`i = lowerBound` to `upperBound`). | Slightly more complex (`LB`, `UB`, `mid = (LB + UB) / 2`). |
| 7 | **Best Suited For** | Small or unsorted datasets. | Large sorted datasets. |

---

## 4. Graph vs. Tree

| S.No. | Basis | Graph | Tree |
|---|---|---|---|
| 1 | **Definition** | Non-linear structure of **Vertices ($V$)** and **Edges ($E$)** with no restriction on cycles or paths. | Non-linear structure where nodes are connected via edges such that **exactly one path** exists between any two nodes. |
| 2 | **Root Node** | Has **no fixed root** node. | Always has a unique starting node called the **Root** (except empty tree). |
| 3 | **Cycles (Loops)** | **Can contain cycles** (closed loops). | **Acyclic** — can **never** contain a cycle. |
| 4 | **Path Between Nodes** | **Zero, one, or multiple paths** may exist between two nodes. | **Exactly one unique path** exists between any two nodes. |
| 5 | **Connectivity** | May be **connected or disconnected**. | Always **connected** (every node is reachable from Root). |
| 6 | **Edges Count** | No fixed relation between $V$ and $E$ (up to $\frac{V(V-1)}{2}$ in simple undirected). | A tree with $V$ nodes always has exactly **$V - 1$ edges**. |
| 7 | **Traversal** | **BFS** (Queue) and **DFS** (Stack/Recursion) — needs a `visited[]` array to avoid loops. | **Inorder, Preorder, Postorder** (DFS) and Level-Order (BFS). |
| 8 | **Applications** | Google Maps / GPS, Social Networks, Computer Routing (OSPF). | File Systems, Databases (B-Trees/2-3 Trees), Expression Parsing, BST/AVL. |
