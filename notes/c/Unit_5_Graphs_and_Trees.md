# Unit 5: Graphs and Trees

> **Subject:** Data Structures Using C (`MTCA23101`) — MCA I Semester 1
> **Teaching Hours:** 11 Hrs | **Module Weightage:** **24%** (~14–15 Marks in 60-Mark TEE) | **Course Outcome:** `CO-5`

---

## 1. Graphs: Definition, Types & Terminology

### Definition
A **Graph** $G = (V, E)$ is a non-linear data structure consisting of a finite set of **Vertices ($V$)** (nodes) and a set of **Edges ($E$)** connecting pairs of vertices.

### Types & Terminology
- **Types:** Undirected, Directed (Digraph), Weighted, Unweighted, Cyclic, Acyclic (e.g., **DAG**), Connected/Disconnected, Complete ($\frac{V(V-1)}{2}$ edges for undirected).
- **Terminology:**
  - **Path & Length:** Sequence of vertices connected by edges; length = number of edges.
  - **Cycle:** Closed path ($v_0 = v_k$) with length $\ge 1$.
  - **Degree (Undirected)** / **In-degree & Out-degree (Directed):** Edges incident on / entering / leaving a vertex.
  - **Spanning Tree:** Connected acyclic subgraph containing **all $V$ vertices** and **$V - 1$ edges**.

### Diagram
```text
(0) ---- (1)
 |      /
 |    /       Undirected Graph: V = {0, 1, 2}, E = {(0,1), (0,2), (1,2)}
(2)
```

---

## 2. Storage Representation of Graphs

### 2.1 Adjacency Matrix
- **Definition:** A $V \times V$ 2D array `adj[V][V]` where `adj[i][j] = 1` (or `weight`) if edge `(i, j)` exists, else `0`.
- **Diagram:**
  ```text
      0  1  2
  0 [ 0  1  1 ]
  1 [ 1  0  1 ]
  2 [ 1  1  0 ]
  ```
- **Important Points:** Space $O(V^2)$, Edge lookup $O(1)$, best for **dense** graphs.

### 2.2 Adjacency List
- **Definition:** An array of $V$ linked lists where `list[i]` stores all neighbors of vertex `i`.
- **Syntax:** `struct AdjNode { int dest; struct AdjNode *next; };`
- **Diagram:** `0 -> 1 -> 2`, `1 -> 0 -> 2`, `2 -> 0 -> 1`
- **Important Points:** Space $O(V + E)$, best for **sparse** graphs.

---

## 3. Graph Algorithms: BFS, DFS, MST & Shortest Path

### Definition
- **BFS (Breadth-First Search):** Explores a graph **level by level** using a **Queue**.
- **DFS (Depth-First Search):** Explores as deep as possible along each branch before backtracking using a **Stack / Recursion**.
- **Prim's MST:** Finds a spanning tree of a connected weighted graph with minimum total edge weight.
- **Dijkstra's Algorithm:** Finds shortest paths from a single source `SRC` to all vertices (non-negative weights).

### Algorithms
```text
Algorithm BFS(G, START)
1. Mark all vertices as UNVISITED; Create empty Queue Q
2. Mark START as VISITED and ENQUEUE(Q, START)
3. While Q is not empty:
       U = DEQUEUE(Q); Print U
       For each neighbor V of U:
           If V is UNVISITED: Mark V as VISITED; ENQUEUE(Q, V)
4. Exit

Algorithm DFS(G, U)
1. Mark U as VISITED; Print U
2. For each neighbor V of U:
       If V is UNVISITED: Call DFS(G, V)
3. Exit

Algorithm PRIMS_MST(G, START)
1. Set KEY[v] = INFINITY for all v; KEY[START] = 0, MST_SET = {}
2. Repeat V times:
       Pick U not in MST_SET with minimum KEY[U]; Add U to MST_SET
       For each neighbor V of U:
           If V not in MST_SET and WEIGHT(U, V) < KEY[V]:
               KEY[V] = WEIGHT(U, V), PARENT[V] = U

Algorithm DIJKSTRA(G, SRC)
1. Set DIST[v] = INFINITY for all v; DIST[SRC] = 0
2. Repeat V times:
       Pick unvisited U with minimum DIST[U]; Mark U as VISITED
       For each neighbor V of U:
           If DIST[U] + WEIGHT(U, V) < DIST[V]:
               DIST[V] = DIST[U] + WEIGHT(U, V)
```

### Code (BFS & DFS)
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
    printf("BFS: "); bfs(0);  // Output: 0 1 2 3
    printf("\nDFS: "); dfs(0); // Output: 0 1 3 2
    return 0;
}
```

### Important Points
- BFS finds shortest paths in **unweighted** graphs; Dijkstra finds them in **weighted** graphs.
- Complexity: $O(V + E)$ with Adjacency List, $O(V^2)$ with Adjacency Matrix.

---

## 4. Trees & Types of Binary Trees

### Definition
A **Tree** is a connected, acyclic hierarchical data structure with a **Root** node. A **Binary Tree** is a tree where each node has **at most 2 children** (`left` and `right`).
- **Types:** **Full (Strict)** (0 or 2 children), **Complete** (filled left to right), **Perfect** ($2^{h+1} - 1$ nodes), **Skewed** (height $O(n)$), **Height-Balanced** ($|\text{BF}| \le 1$).

### Algorithms (Binary Tree Traversals)
```text
Algorithm INORDER(ROOT)    // Left -> Root -> Right (sorted in BST)
1. If ROOT != NULL: INORDER(ROOT->left); Print ROOT->data; INORDER(ROOT->right)

Algorithm PREORDER(ROOT)   // Root -> Left -> Right
1. If ROOT != NULL: Print ROOT->data; PREORDER(ROOT->left); PREORDER(ROOT->right)

Algorithm POSTORDER(ROOT)  // Left -> Right -> Root
1. If ROOT != NULL: POSTORDER(ROOT->left); POSTORDER(ROOT->right); Print ROOT->data
```

### Diagram
```text
        [50]             Root (Depth 0)
       /    \
     [30]   [70]         Internal / Leaf Nodes
     /
   [20]                  Leaf (0 children)
```

---

## 5. Binary Search Tree (BST)

### Definition
A **Binary Search Tree (BST)** is a binary tree where for every node `N`, all keys in `N->left` are **less than** `N->data`, and all keys in `N->right` are **greater than** `N->data`.

### Syntax
```c
struct TNode { int data; struct TNode *left, *right; };
```

### Algorithms (Search, Insert, Delete)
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
4. Else:
   a) 0 or 1 child: Replace node with its non-NULL child (or NULL) and free(ROOT)
   b) 2 children: TEMP = FIND_MIN(ROOT->right); ROOT->data = TEMP->data;
      ROOT->right = BST_DELETE(ROOT->right, TEMP->data)
5. Return ROOT
```

### Code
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
    printf("Inorder: "); inorder(root);             // 20 30 50 70
    root = deleteNode(root, 50);
    printf("\nAfter delete 50: "); inorder(root); // 20 30 70
    return 0;
}
```

### Important Points
- Average Search/Insert/Delete is **$O(\log n)$**, degrading to **$O(n)$** on a skewed tree.

### Advantages & Disadvantages
| Advantages | Disadvantages |
|---|---|
| Fast $O(\log n)$ search & sorted Inorder traversal | Can become skewed ($O(n)$) without self-balancing |

---

## 6. Height-Balanced Trees: AVL, 2-3 & Weight-Balanced Trees

### 6.1 AVL Trees
- **Definition:** A self-balancing BST where the **Balance Factor (BF)** of every node is **$-1, 0,$ or $+1$**:
  $$\text{BF} = \text{Height}(\text{Left Subtree}) - \text{Height}(\text{Right Subtree})$$
- **Algorithm (`AVL_INSERT` & 4 Rotations):**
  ```text
  Algorithm AVL_INSERT(NODE, KEY)
  1. Perform standard BST insertion of KEY and update height of NODE
  2. Compute BF = Height(NODE->left) - Height(NODE->right)
  3. If BF > 1 and KEY < NODE->left->data:  Return RIGHT_ROTATE(NODE)         // LL
  4. If BF < -1 and KEY > NODE->right->data: Return LEFT_ROTATE(NODE)         // RR
  5. If BF > 1 and KEY > NODE->left->data:                                    // LR
         NODE->left = LEFT_ROTATE(NODE->left); Return RIGHT_ROTATE(NODE)
  6. If BF < -1 and KEY < NODE->right->data:                                  // RL
         NODE->right = RIGHT_ROTATE(NODE->right); Return LEFT_ROTATE(NODE)
  7. Return NODE
  ```
- **Important Points:** Guarantees $O(\log n)$ worst-case search, insert, and delete.

### 6.2 2-3 Trees
- **Definition:** A balanced multi-way search tree where every internal node is either a **2-node** (1 key, 2 children) or a **3-node** (2 keys $k_1 < k_2$, 3 children), and **all leaves are at the same depth**.
- **Working:** On overflow (3 keys), the node **splits** into two 2-nodes and pushes the **middle key** up to the parent.

### 6.3 Weight-Balanced Tree (BB[$\alpha$] Tree)
- **Definition:** A BST balanced by **subtree node count (weight)** rather than height, keeping left/right subtree weight ratios within $[\alpha, 1 - \alpha]$ via rotations.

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
