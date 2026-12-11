# Unit 5: Graphs and Trees

> **Subject:** Data Structures Using C (`MTCA23101`) — MCA I Semester 1
> **Teaching Hours:** 11 Hrs | **Module Weightage:** **24%** (~14–15 Marks in 60-Mark TEE) | **Course Outcome:** `CO-5`

---

## 1. Graphs: Definition, Types & Terminology

### Definition
A **Graph** $G = (V, E)$ is a non-linear data structure consisting of a finite set of **Vertices ($V$)** (nodes) and a set of **Edges ($E$)** connecting pairs of vertices.

### Types of Graphs
1. **Undirected Graph:** Edges have no direction; `(u, v)` is the same as `(v, u)`.
2. **Directed Graph (Digraph):** Edges have a specific direction (`u -> v` means from `u` to `v` only).
3. **Weighted Graph:** Each edge has an associated numerical weight/cost (e.g., distance, time).
4. **Unweighted Graph:** All edges have equal/no weight.
5. **Cyclic Graph:** Contains at least one **cycle** (a path starting and ending at the same vertex).
6. **Acyclic Graph:** Contains **no cycles** (e.g., **DAG** — Directed Acyclic Graph).
7. **Connected vs. Disconnected Graph:** Every vertex is reachable from every other vertex vs. at least one pair has no path.
8. **Complete Graph:** Every pair of distinct vertices is connected by a unique edge (an undirected complete graph with $V$ vertices has $\frac{V(V-1)}{2}$ edges).

### Key Graph Terminology
- **Path & Path Length:** A sequence of vertices $v_0, v_1, \dots, v_k$ connected by edges; **length** = number of edges ($k$).
- **Cycle:** A closed path ($v_0 = v_k$) with length $\ge 1$ and no repeated edges.
- **Degree (Undirected):** Number of edges incident on a vertex.
- **In-degree / Out-degree (Directed):** Number of incoming edges / outgoing edges at a vertex.
- **Spanning Tree:** A connected, acyclic subgraph containing **all $V$ vertices** and exactly **$V - 1$ edges**.

---

## 2. Storage Representation of Graphs

### 1. Adjacency Matrix
A $V \times V$ 2D array `adj[V][V]` where `adj[i][j] = 1` (or `weight`) if edge `(i, j)` exists, else `0`.
- **Example (Undirected graph with edges `0-1`, `0-2`, `1-2`):**
  ```text
      0  1  2
  0 [ 0  1  1 ]
  1 [ 1  0  1 ]
  2 [ 1  1  0 ]
  ```
- **Space:** $O(V^2)$ | **Edge Lookup:** $O(1)$ | **Best for:** Dense graphs.

### 2. Adjacency List
An array of $V$ linked lists where `list[i]` stores all neighbors of vertex `i`.
```c
struct AdjNode { int dest; struct AdjNode *next; };
```
- **Example:** `0 -> 1 -> 2`, `1 -> 0 -> 2`, `2 -> 0 -> 1`
- **Space:** $O(V + E)$ | **Best for:** Sparse graphs.

---

## 3. Graph Algorithms: BFS, DFS, MST & Shortest Path

### A. Breadth-First Search (BFS) — Uses **Queue**
Explores the graph **level by level** starting from `START`.
```text
Algorithm BFS(G, START)
1. Mark all vertices as UNVISITED; Create empty Queue Q
2. Mark START as VISITED and ENQUEUE(Q, START)
3. While Q is not empty:
       U = DEQUEUE(Q)
       Print U
       For each neighbor V of U:
           If V is UNVISITED:
               Mark V as VISITED
               ENQUEUE(Q, V)
4. Exit
```

### B. Depth-First Search (DFS) — Uses **Stack / Recursion**
Explores as deep as possible along each branch before backtracking.
```text
Algorithm DFS(G, U)
1. Mark U as VISITED
2. Print U
3. For each neighbor V of U:
       If V is UNVISITED:
           Call DFS(G, V)
4. Exit
```

### Complete C Example (BFS & DFS Using Adjacency Matrix)
```c
#include <stdio.h>
#define V 4

int adj[V][V] = {
    {0, 1, 1, 0},
    {1, 0, 0, 1},
    {1, 0, 0, 1},
    {0, 1, 1, 0}
};
int visited[V];

void dfs(int u) {
    visited[u] = 1;
    printf("%d ", u);
    for (int v = 0; v < V; v++)
        if (adj[u][v] && !visited[v]) dfs(v);
}

void bfs(int start) {
    int q[V], front = 0, rear = 0, vis[V] = {0};
    vis[start] = 1; q[rear++] = start;
    while (front < rear) {
        int u = q[front++];
        printf("%d ", u);
        for (int v = 0; v < V; v++) {
            if (adj[u][v] && !vis[v]) { vis[v] = 1; q[rear++] = v; }
        }
    }
}

int main() {
    printf("BFS: "); bfs(0); // Output: 0 1 2 3
    printf("\nDFS: "); dfs(0); // Output: 0 1 3 2
    return 0;
}
```

### C. Minimum Spanning Tree (Prim's Algorithm Pseudocode)
Finds a spanning tree of a connected weighted graph with minimum total edge weight.
```text
Algorithm PRIMS_MST(G, START)
1. Set KEY[v] = INFINITY for all v; Set KEY[START] = 0, MST_SET = {}
2. Repeat V times:
       Pick vertex U not in MST_SET with minimum KEY[U]
       Add U to MST_SET
       For each neighbor V of U:
           If V not in MST_SET and WEIGHT(U, V) < KEY[V]:
               Set KEY[V] = WEIGHT(U, V), PARENT[V] = U
3. Exit
```

### D. Shortest Path (Dijkstra's Algorithm Pseudocode)
Finds the shortest path from a single source `SRC` to all other vertices (non-negative weights).
```text
Algorithm DIJKSTRA(G, SRC)
1. Set DIST[v] = INFINITY for all v; Set DIST[SRC] = 0
2. Repeat V times:
       Pick unvisited vertex U with minimum DIST[U]
       Mark U as VISITED
       For each neighbor V of U:
           If DIST[U] + WEIGHT(U, V) < DIST[V]:
               Set DIST[V] = DIST[U] + WEIGHT(U, V)
3. Exit
```

### Important Notes
- BFS finds the shortest path in **unweighted** graphs; Dijkstra finds it in **weighted** graphs.
- Time complexity of BFS and DFS using Adjacency List is **$O(V + E)$**, and using Adjacency Matrix is **$O(V^2)$**.

---

## 4. Trees & Types of Binary Trees

### Definition & Terminology
A **Tree** is a connected, acyclic hierarchical data structure with a designated **Root** node.
- **Root:** Topmost node (no parent).
- **Leaf (External Node):** Node with 0 children.
- **Internal Node:** Node with at least 1 child.
- **Siblings:** Nodes sharing the same parent.
- **Degree of Node:** Number of children of that node.
- **Depth / Level:** Number of edges from Root to the node (`Root` is at depth 0).
- **Height of Tree:** Maximum depth among all nodes.

### Types of Binary Trees
A **Binary Tree** is a tree where each node has **at most 2 children** (`left` and `right`).
1. **Full (Strict) Binary Tree:** Every node has either **0 or 2** children.
2. **Complete Binary Tree:** All levels are completely filled except possibly the last level, which is filled from **left to right**.
3. **Perfect Binary Tree:** All internal nodes have 2 children and **all leaves are at the same level** (total nodes $= 2^{h+1} - 1$).
4. **Skewed Binary Tree:** Every node has only one child (Left-skewed or Right-skewed); behaves like a Linked List ($O(n)$ height).
5. **Height-Balanced Binary Tree:** Difference between heights of left and right subtrees of every node is at most 1 (e.g., AVL Tree).

### Binary Tree Traversals (Pseudocode & C)
1. **Inorder (`Left -> Root -> Right`)** *(gives sorted order in a BST)*
2. **Preorder (`Root -> Left -> Right`)**
3. **Postorder (`Left -> Right -> Root`)**

```text
Algorithm INORDER(ROOT)
1. If ROOT != NULL:
       Call INORDER(ROOT->left)
       Print ROOT->data
       Call INORDER(ROOT->right)

Algorithm PREORDER(ROOT)
1. If ROOT != NULL:
       Print ROOT->data
       Call PREORDER(ROOT->left)
       Call PREORDER(ROOT->right)

Algorithm POSTORDER(ROOT)
1. If ROOT != NULL:
       Call POSTORDER(ROOT->left)
       Call POSTORDER(ROOT->right)
       Print ROOT->data
```

---

## 5. Binary Search Tree (BST)

### Definition
A **Binary Search Tree (BST)** is a binary tree where for every node `N`:
- All keys in `N->left` are **less than** `N->data`.
- All keys in `N->right` are **greater than** `N->data`.

### BST Operations (Pseudocode)
```text
Algorithm BST_SEARCH(ROOT, KEY)
1. If ROOT == NULL or ROOT->data == KEY: Return ROOT
2. If KEY < ROOT->data: Return BST_SEARCH(ROOT->left, KEY)
3. Else: Return BST_SEARCH(ROOT->right, KEY)

Algorithm BST_INSERT(ROOT, KEY)
1. If ROOT == NULL: Return NEW_NODE(KEY)
2. If KEY < ROOT->data: ROOT->left = BST_INSERT(ROOT->left, KEY)
3. Else if KEY > ROOT->data: ROOT->right = BST_INSERT(ROOT->right, KEY)
4. Return ROOT

Algorithm BST_DELETE(ROOT, KEY)
1. If ROOT == NULL: Return NULL
2. If KEY < ROOT->data: ROOT->left = BST_DELETE(ROOT->left, KEY)
3. Else if KEY > ROOT->data: ROOT->right = BST_DELETE(ROOT->right, KEY)
4. Else:  // Node found
   a) Case 1 (0 children) / Case 2 (1 child):
      If ROOT->left == NULL: TEMP = ROOT->right; free(ROOT); Return TEMP
      Else if ROOT->right == NULL: TEMP = ROOT->left; free(ROOT); Return TEMP
   b) Case 3 (2 children):
      TEMP = FIND_MIN(ROOT->right)       // Inorder Successor
      ROOT->data = TEMP->data
      ROOT->right = BST_DELETE(ROOT->right, TEMP->data)
5. Return ROOT
```

### Complete C Example (BST Insert, Search, Delete & Traversals)
```c
#include <stdio.h>
#include <stdlib.h>

struct TNode { int data; struct TNode *left, *right; };

struct TNode* newNode(int val) {
    struct TNode *n = (struct TNode*)malloc(sizeof(struct TNode));
    n->data = val; n->left = n->right = NULL;
    return n;
}

struct TNode* insert(struct TNode *root, int val) {
    if (!root) return newNode(val);
    if (val < root->data) root->left = insert(root->left, val);
    else if (val > root->data) root->right = insert(root->right, val);
    return root;
}

struct TNode* findMin(struct TNode *root) {
    while (root && root->left) root = root->left;
    return root;
}

struct TNode* deleteNode(struct TNode *root, int key) {
    if (!root) return NULL;
    if (key < root->data) root->left = deleteNode(root->left, key);
    else if (key > root->data) root->right = deleteNode(root->right, key);
    else {
        if (!root->left) { struct TNode *t = root->right; free(root); return t; }
        if (!root->right) { struct TNode *t = root->left; free(root); return t; }
        struct TNode *t = findMin(root->right);
        root->data = t->data;
        root->right = deleteNode(root->right, t->data);
    }
    return root;
}

void inorder(struct TNode *root) {
    if (root) { inorder(root->left); printf("%d ", root->data); inorder(root->right); }
}

int main() {
    struct TNode *root = NULL;
    root = insert(root, 50); insert(root, 30); insert(root, 70); insert(root, 20);
    printf("Inorder: "); inorder(root);       // 20 30 50 70
    root = deleteNode(root, 50);
    printf("\nAfter delete 50: "); inorder(root); // 20 30 70
    return 0;
}
```

### Important Notes
- BST Search/Insert/Delete takes **$O(\log n)$** on average, but degrades to **$O(n)$** on a skewed tree.

---

## 6. Height-Balanced Trees: AVL, 2-3 & Weight-Balanced Trees

### A. AVL Trees (Adelson-Velsky and Landis)
- **Definition:** A self-balancing BST where the **Balance Factor (BF)** of every node is **$-1, 0,$ or $+1$**:
  $$\text{BF} = \text{Height}(\text{Left Subtree}) - \text{Height}(\text{Right Subtree})$$

#### 4 AVL Rotations
1. **LL Rotation (Right Rotation):** Unbalanced due to insertion in left subtree of left child (`BF = +2`, `left->BF >= 0`).
2. **RR Rotation (Left Rotation):** Unbalanced due to insertion in right subtree of right child (`BF = -2`, `right->BF <= 0`).
3. **LR Rotation (Left-Right):** Left Rotate on left child, then Right Rotate on node (`BF = +2`, `left->BF < 0`).
4. **RL Rotation (Right-Left):** Right Rotate on right child, then Left Rotate on node (`BF = -2`, `right->BF > 0`).

#### AVL Insertion & Deletion Pseudocode
```text
Algorithm AVL_INSERT(NODE, KEY)
1. Perform standard BST insertion of KEY
2. Update height of NODE
3. Compute BF = Height(NODE->left) - Height(NODE->right)
4. If BF > 1 and KEY < NODE->left->data:  Return RIGHT_ROTATE(NODE)         // LL
5. If BF < -1 and KEY > NODE->right->data: Return LEFT_ROTATE(NODE)         // RR
6. If BF > 1 and KEY > NODE->left->data:                                    // LR
       NODE->left = LEFT_ROTATE(NODE->left); Return RIGHT_ROTATE(NODE)
7. If BF < -1 and KEY < NODE->right->data:                                  // RL
       NODE->right = RIGHT_ROTATE(NODE->right); Return LEFT_ROTATE(NODE)
8. Return NODE
```
- **AVL Deletion:** Perform standard BST deletion, update height, compute `BF`, and apply LL/RR/LR/RL rotations if $|\text{BF}| > 1$ while unwinding recursion back to the root.

### B. 2-3 Trees
- **Definition:** A balanced multi-way search tree where every internal node is either a:
  - **2-node:** 1 key, 2 children (`left < key < right`).
  - **3-node:** 2 keys ($k_1 < k_2$), 3 children (`left < k_1 < mid < k_2 < right`).
- **Properties & Insertion:** **All leaf nodes are at the exact same depth**. When a node overflows (gets 3 keys), it **splits** into two 2-nodes and pushes the **middle key** up to the parent.

### C. Weight-Balanced Tree (BB[$\alpha$] Tree)
- **Definition:** A binary search tree balanced by the **number of nodes (weight/size)** in left and right subtrees rather than height. For every node, the fraction of nodes in its left and right subtrees stays within $[\alpha, 1 - \alpha]$ (typically $\alpha \le 1 - \frac{\sqrt{2}}{2} \approx 0.292$), restored via single/double rotations.

---

## Exam Question Bank (Unit 5 — 24% Weightage)

### MCQs (1 Mark Each)
1. Which traversal of a BST produces elements in **sorted ascending order**?
   a) Preorder &nbsp; b) **Inorder** &nbsp; c) Postorder &nbsp; d) Level-order
   **Ans:** b) Inorder
2. Data structure used by **BFS** traversal of a graph is:
   a) Stack &nbsp; b) **Queue** &nbsp; c) Tree &nbsp; d) Heap
   **Ans:** b) Queue
3. A Spanning Tree of a graph with $V$ vertices has exactly how many edges?
   a) $V$ &nbsp; b) **$V - 1$** &nbsp; c) $V + 1$ &nbsp; d) $2V$
   **Ans:** b) $V - 1$
4. Valid Balance Factor values in an **AVL Tree** are:
   a) `0, 1, 2` &nbsp; b) **`-1, 0, +1`** &nbsp; c) `-2, -1, 0` &nbsp; d) Any integer
   **Ans:** b) `-1, 0, +1`

### 1 Mark Questions
- **Q1. What is the Balance Factor in an AVL tree?**
  > **Ans:** `BF = Height(Left Subtree) - Height(Right Subtree)`, which must be `-1`, `0`, or `+1` for every node.
- **Q2. Define a Complete Binary Tree.**
  > **Ans:** A binary tree in which all levels are completely filled except possibly the last level, which is filled from left to right.

### 2 Marks Questions
- **Q1. Differentiate between Adjacency Matrix and Adjacency List.**
  > **Ans:** Adjacency Matrix uses a $V \times V$ 2D array ($O(V^2)$ space, $O(1)$ edge check, best for dense graphs). Adjacency List uses an array of linked lists ($O(V+E)$ space, best for sparse graphs).
- **Q2. Explain the 3 cases of Deletion in a Binary Search Tree.**
  > **Ans:** (1) Leaf node: delete directly; (2) 1 child: replace node with its child; (3) 2 children: replace node's value with its Inorder Successor and delete the successor.

### 3 Marks Questions
- **Q1. Explain 2-3 Trees and Weight-Balanced Trees briefly.**
  > **Ans:** A **2-3 Tree** is a balanced search tree where internal nodes have 2 children (1 key) or 3 children (2 keys) and all leaves lie at the same depth (overflow splits and pushes the middle key up). A **Weight-Balanced Tree** maintains subtree node-count ratios within $[\alpha, 1-\alpha]$ using rotations.

### 4 Marks Questions
- **Q1. Write the BFS and DFS graph traversal algorithms (pseudocode).**
  > **Ans:** *(Provide `Algorithm BFS` using Queue and `Algorithm DFS` using Recursion from Section 3.)*

### 5 Marks Questions
- **Q1. Explain AVL Tree rotations (LL, RR, LR, RL) and construct an AVL tree by inserting `10, 20, 30, 40, 50, 25`.**
  > **Ans:**
  > - **LL:** Single Right Rotate; **RR:** Single Left Rotate; **LR:** Left Rotate child then Right Rotate node; **RL:** Right Rotate child then Left Rotate node.
  > - **Trace:**
  >   1. Insert `10, 20, 30` $\rightarrow$ RR imbalance at `10` $\rightarrow$ Left Rotate $\rightarrow$ `20` (`10`, `30`).
  >   2. Insert `40, 50` $\rightarrow$ RR imbalance at `30` $\rightarrow$ Left Rotate $\rightarrow$ `40` (`30`, `50`).
  >   3. Insert `25` $\rightarrow$ RL imbalance at `20` (`BF(20) = -2, BF(40) = +1`) $\rightarrow$ Right Rotate `40`, Left Rotate `20` $\rightarrow$ **`30` becomes Root**, left subtree `20` (`10`, `25`), right subtree `40` (`50`).
- **Q2. Write C functions for Binary Tree Traversals (Inorder, Preorder, Postorder) and BST Insertion & Deletion.**
  > **Ans:** *(Provide `insert()`, `deleteNode()`, `inorder()`, `preorder()`, `postorder()`, and `main()` from Sections 4 & 5.)*
