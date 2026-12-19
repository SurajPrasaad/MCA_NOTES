# Unit 5: Graphs and Trees

> **Subject:** Data Structures Using C (`MTCA23101`) — MCA I Semester 1
> **Teaching Hours:** 11 Hrs | **Module Weightage:** **24%** (~14–15 Marks in 60-Mark TEE) | **Course Outcome:** `CO-5`

---

## 1. Graphs: Definition, Types & Terminology

### Definition
A **Graph** $G = (V, E)$ is a non-linear data structure made of **Vertices ($V$)** (nodes/points) connected by **Edges ($E$)** (lines/links). Unlike a tree, a graph has no fixed root and can have cycles or multiple paths between nodes (e.g., road maps, social networks).

### Types of Graphs (Simple Guide)
1. **Undirected Graph:** Edges have no arrow; `(u, v)` means you can go both ways (`u <-> v`).
2. **Directed Graph (Digraph):** Edges have arrows (`u -> v` means one-way from `u` to `v`).
3. **Weighted Graph:** Each edge has a number/cost (like km distance or travel time).
4. **Unweighted Graph:** Edges have no weights.
5. **Cyclic vs. Acyclic Graph:** Contains at least one closed loop (**Cycle**) vs. no cycles (e.g., **DAG** — Directed Acyclic Graph).
6. **Connected vs. Disconnected:** Every vertex has a path to every other vertex vs. at least one vertex is isolated.
7. **Complete Graph:** Every pair of distinct vertices is directly connected ($\frac{V(V-1)}{2}$ edges in an undirected graph).

### Diagram
```text
Undirected Graph:           Directed Graph (Digraph):        Weighted Graph:
   (0) ---- (1)                (0) ---> (1)                    (0) --5-- (1)
    |      /                    |      /                        |       /
    |    /                      v     v                         2      3
   (2)                         (2) <---                        (2) ----
```

### Important Points (Key Terminology)
- **Path & Length:** A route of vertices connected by edges; **length** = number of edges in the path.
- **Cycle:** A closed path that starts and ends at the same vertex.
- **Degree (Undirected):** Number of edges attached to a vertex.
- **In-degree / Out-degree (Directed):** Number of arrows coming **into** / going **out of** a vertex.
- **Spanning Tree:** A connected subgraph with **no cycles** that includes **all $V$ vertices** and **$V - 1$ edges**.

---

## 2. Storage Representation of Graphs (All 4 Types)

Consider a 4-vertex undirected graph with edges: `e0=(0,1)`, `e1=(0,2)`, `e2=(1,2)`, `e3=(2,3)`.

### 2.1 Adjacency Matrix
- **Definition:** A $V \times V$ 2D array `adj[V][V]` where `adj[i][j] = 1` (or `weight`) if edge `(i, j)` exists, else `0`.
- **Diagram:**
  ```text
      0  1  2  3
  0 [ 0  1  1  0 ]
  1 [ 1  0  1  0 ]
  2 [ 1  1  0  1 ]
  3 [ 0  0  1  0 ]
  ```
- **Code (Graph Implementation using Adjacency Matrix in C):**
  ```c
  #include <stdio.h>
  #define V 4

  void init(int arr[][V]) {
      for (int i = 0; i < V; i++)
          for (int j = 0; j < V; j++)
              arr[i][j] = 0;
  }

  void addEdge(int arr[][V], int i, int j) {
      arr[i][j] = 1;
      arr[j][i] = 1; // Undirected graph
  }

  void printMatrix(int arr[][V]) {
      for (int i = 0; i < V; i++) {
          printf("%d: ", i);
          for (int j = 0; j < V; j++)
              printf("%d ", arr[i][j]);
          printf("\n");
      }
  }

  int main() {
      int adjMatrix[V][V];
      init(adjMatrix);
      addEdge(adjMatrix, 0, 1);
      addEdge(adjMatrix, 0, 2);
      addEdge(adjMatrix, 1, 2);
      addEdge(adjMatrix, 2, 3);
      printMatrix(adjMatrix);
      return 0;
  }
  ```
- **Advantages & Disadvantages:** $O(1)$ fast edge lookup, easy to code, but wastes $O(V^2)$ space on sparse graphs.

### 2.2 Adjacency List
- **Definition:** An array of $V$ linked lists where `array[i]` stores all direct neighbors of vertex `i`.
- **Syntax:** `struct Node { int dest; struct Node *next; };`
- **Diagram:**
  ```text
  0 -> [1] -> [2] -> NULL
  1 -> [0] -> [2] -> NULL
  2 -> [0] -> [1] -> [3] -> NULL
  3 -> [2] -> NULL
  ```
- **Code (Graph Implementation using Adjacency List in C):**
  ```c
  #include <stdio.h>
  #include <stdlib.h>

  struct Node { int dest; struct Node* next; };
  struct AdjList { struct Node* head; };
  struct Graph { int numVertices; struct AdjList* array; };

  struct Graph* createGraph(int V) {
      struct Graph* graph = (struct Graph*)malloc(sizeof(struct Graph));
      graph->numVertices = V;
      graph->array = (struct AdjList*)malloc(V * sizeof(struct AdjList));
      for (int i = 0; i < V; i++)
          graph->array[i].head = NULL;
      return graph;
  }

  void addEdge(struct Graph* graph, int src, int dest) {
      struct Node* newNode = (struct Node*)malloc(sizeof(struct Node));
      newNode->dest = dest;
      newNode->next = graph->array[src].head;
      graph->array[src].head = newNode;

      // Undirected graph: add edge from dest to src as well
      newNode = (struct Node*)malloc(sizeof(struct Node));
      newNode->dest = src;
      newNode->next = graph->array[dest].head;
      graph->array[dest].head = newNode;
  }

  void printGraph(struct Graph* graph) {
      for (int v = 0; v < graph->numVertices; v++) {
          struct Node* pCrawl = graph->array[v].head;
          printf("Vertex %d: head", v);
          while (pCrawl) {
              printf(" -> %d", pCrawl->dest);
              pCrawl = pCrawl->next;
          }
          printf("\n");
      }
  }

  int main() {
      struct Graph* graph = createGraph(4);
      addEdge(graph, 0, 1);
      addEdge(graph, 0, 2);
      addEdge(graph, 1, 2);
      addEdge(graph, 2, 3);
      printGraph(graph);
      return 0;
  }
  ```
- **Advantages & Disadvantages:** Saves huge memory ($O(V + E)$) for sparse graphs, ideal for BFS/DFS; checking a specific edge takes $O(\text{degree})$.

### 2.3 Incidence Matrix
- **Definition:** A $V \times E$ 2D matrix where rows = vertices and columns = edges. `M[v][e] = 1` if vertex `v` touches edge `e`, else `0` (`+1` out / `-1` in for directed graphs).
- **Diagram:**
  ```text
      e0 e1 e2 e3
  0 [  1  1  0  0 ]
  1 [  1  0  1  0 ]
  2 [  0  1  1  1 ]
  3 [  0  0  0  1 ]
  ```
- **Important Points:** Space $O(V \cdot E)$; naturally handles parallel edges and self-loops.

### 2.4 Edge List
- **Definition:** A simple list/array storing every edge as a pair `(u, v)` or triple `(u, v, weight)`.
- **Diagram:** `Edges: [ (0, 1), (0, 2), (1, 2), (2, 3) ]`
- **Important Points:** Uses only $O(E)$ space; best for sorting edges by weight (Kruskal's MST).

---

## 3. Graph Algorithms: BFS, DFS, MST & Shortest Path

### Definition
- **BFS (Breadth-First Search):** Visits a graph **level by level** (nearest neighbors first) using a **Queue**.
- **DFS (Depth-First Search):** Goes **as deep as possible** down one path before backtracking, using a **Stack / Recursion**.
- **Prim's MST:** Builds a **Minimum Spanning Tree** by always picking the cheapest edge connecting the visited tree to a new vertex.
- **Dijkstra's Algorithm:** Finds the **shortest path** from one source vertex `SRC` to all other vertices (non-negative weights).

### Algorithms
```text
Algorithm BFS(G, START)
1. Mark all vertices UNVISITED; Create empty Queue Q
2. Mark START VISITED and ENQUEUE(Q, START)
3. While Q is not empty:
       U = DEQUEUE(Q); Print U
       For each neighbor V of U:
           If V is UNVISITED: Mark V VISITED; ENQUEUE(Q, V)
4. Exit

Algorithm DFS(G, U)
1. Mark U VISITED; Print U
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
       Pick unvisited U with minimum DIST[U]; Mark U VISITED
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
- Complexity of BFS and DFS: **$O(V + E)$** with Adjacency List, **$O(V^2)$** with Adjacency Matrix.

---

## 4. Trees & Types of Binary Trees

### Definition
**Tree Data Structure** is a non-linear data structure in which a collection of elements known as **nodes** are connected to each other via **edges** such that there exists **exactly one path between any two nodes**. A **Binary Tree** is a tree where each node has **at most 2 children** (`left` and `right`).

### Key Tree Terminology
- **Root:** Topmost node (no parent).
- **Leaf (External Node):** Node with 0 children.
- **Internal Node:** Node with at least 1 child.
- **Siblings:** Nodes that share the same parent.
- **Depth / Level:** Number of edges from Root to the node (`Root` = depth 0).
- **Height of Tree:** Maximum depth among all nodes.

### Types of Binary Trees (with Diagrams)
1. **Full (Strict) Binary Tree:** Every node has either **0 or 2** children.
2. **Complete Binary Tree:** All levels are full except possibly the last, which is filled **left to right**.
3. **Perfect Binary Tree:** All internal nodes have 2 children and **all leaves are at the same level** (nodes $= 2^{h+1} - 1$).
4. **Skewed Binary Tree:** Every node has only 1 child (looks like a Linked List, height $O(n)$).
5. **Height-Balanced Binary Tree:** Left and right subtree heights differ by at most 1 (e.g., AVL Tree).

```text
   Full Binary Tree        Complete Binary Tree        Skewed Binary Tree
         (A)                       (A)                       (A)
        /   \                     /   \                     /
      (B)   (C)                 (B)   (C)                 (B)
     /   \                     /                         /
   (D)   (E)                 (D)                       (C)
```

### Algorithms (Binary Tree Traversals)
```text
Algorithm INORDER(ROOT)    // Left -> Root -> Right (gives sorted order in BST)
1. If ROOT != NULL: INORDER(ROOT->left); Print ROOT->data; INORDER(ROOT->right)

Algorithm PREORDER(ROOT)   // Root -> Left -> Right
1. If ROOT != NULL: Print ROOT->data; PREORDER(ROOT->left); PREORDER(ROOT->right)

Algorithm POSTORDER(ROOT)  // Left -> Right -> Root
1. If ROOT != NULL: POSTORDER(ROOT->left); POSTORDER(ROOT->right); Print ROOT->data
```

### Code (Tree Traversals)
```c
void inorder(struct TNode *root) {
    if (root) { inorder(root->left); printf("%d ", root->data); inorder(root->right); }
}
void preorder(struct TNode *root) {
    if (root) { printf("%d ", root->data); preorder(root->left); preorder(root->right); }
}
void postorder(struct TNode *root) {
    if (root) { postorder(root->left); postorder(root->right); printf("%d ", root->data); }
}
```

---

## 5. Binary Search Tree (BST)

### Definition
A **Binary Search Tree (BST)** is a binary tree that keeps keys ordered: for every node `N`, all values in `N->left` are **smaller** than `N->data`, and all values in `N->right` are **larger** than `N->data`.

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
   a) 0 children (Leaf): free(ROOT); Return NULL
   b) 1 child: Replace node with its non-NULL child and free(ROOT)
   c) 2 children: Find Inorder Successor TEMP = FIND_MIN(ROOT->right);
      Copy TEMP->data into ROOT->data; Delete TEMP from ROOT->right
5. Return ROOT
```

### Diagram
```text
        [50]
       /    \
     [30]   [70]       Inorder:   20 30 50 70  (Always Sorted!)
     /                 Preorder:  50 30 20 70
   [20]                Postorder: 20 30 70 50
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
    printf("Inorder: "); inorder(root);              // 20 30 50 70
    root = deleteNode(root, 50);
    printf("\nAfter delete 50: "); inorder(root);  // 20 30 70
    return 0;
}
```

### Important Points
- Average Search/Insert/Delete takes **$O(\log n)$**, but degrades to **$O(n)$** if the tree becomes skewed.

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
- **Diagram (Single Rotations: LL & RR):**
  ```text
  LL Imbalance (Right Rotate):      RR Imbalance (Left Rotate):
      30 (BF=+2)                        10 (BF=-2)
     /                                    \
    20          --->     20                20          --->     20
   /                    /  \                 \                 /  \
  10                   10  30                 30              10  30
  ```
- **Important Points:** Guarantees **$O(\log n)$** worst-case search, insert, and delete. For **AVL Deletion**, delete as in BST and apply LL/RR/LR/RL rotations if $|\text{BF}| > 1$.

### 6.2 2-3 Trees
- **Definition:** A balanced multi-way search tree where every internal node is either a **2-node** (1 key, 2 children) or a **3-node** (2 keys $k_1 < k_2$, 3 children), and **all leaves are at the exact same depth**.
- **Diagram (Overflow Split & Promote):**
  ```text
  Insert 30 into [10 | 20]:   Temp [10|20|30]  --->     [20]
                                                      /    \
                                                   [10]    [30]
  ```

### 6.3 Weight-Balanced Tree (BB[$\alpha$] Tree)
- **Definition:** A BST balanced by **subtree node count (weight)** instead of height, keeping left/right subtree node ratios within $[\alpha, 1 - \alpha]$ using rotations.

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
  > **Ans:**
  > ```text
  > Algorithm BFS(G, START)
  > 1. Mark all vertices UNVISITED; Create empty Queue Q
  > 2. Mark START VISITED and ENQUEUE(Q, START)
  > 3. While Q is not empty:
  >        U = DEQUEUE(Q); Print U
  >        For each neighbor V of U:
  >            If V is UNVISITED: Mark V VISITED; ENQUEUE(Q, V)
  > 4. Exit
  >
  > Algorithm DFS(G, U)
  > 1. Mark U VISITED; Print U
  > 2. For each neighbor V of U:
  >        If V is UNVISITED: Call DFS(G, V)
  > 3. Exit
  > ```

### 5 Marks Questions
- **Q1. Explain AVL Tree rotations (LL, RR, LR, RL) and construct an AVL tree by inserting `10, 20, 30, 40, 50, 25`.**
  > **Ans:**
  > - **LL:** Single Right Rotate; **RR:** Single Left Rotate; **LR:** Left Rotate child then Right Rotate node; **RL:** Right Rotate child then Left Rotate node.
  > - **Trace:**
  >   1. Insert `10, 20, 30` $\rightarrow$ RR imbalance at `10` $\rightarrow$ Left Rotate $\rightarrow$ `20` (`10`, `30`).
  >   2. Insert `40, 50` $\rightarrow$ RR imbalance at `30` $\rightarrow$ Left Rotate $\rightarrow$ `40` (`30`, `50`).
  >   3. Insert `25` $\rightarrow$ RL imbalance at `20` (`BF(20) = -2, BF(40) = +1`) $\rightarrow$ Right Rotate `40`, Left Rotate `20` $\rightarrow$ **`30` becomes Root**, left subtree `20` (`10`, `25`), right subtree `40` (`50`).
- **Q2. Write C functions for Binary Tree Traversals (Inorder, Preorder, Postorder) and BST Insertion & Deletion.**
  > **Ans:**
  > ```c
  > #include <stdio.h>
  > #include <stdlib.h>
  >
  > struct TNode { int data; struct TNode *left, *right; };
  >
  > struct TNode* newNode(int val) {
  >     struct TNode *n = (struct TNode*)malloc(sizeof(struct TNode));
  >     n->data = val; n->left = n->right = NULL; return n;
  > }
  > struct TNode* insert(struct TNode *root, int val) {
  >     if (!root) return newNode(val);
  >     if (val < root->data) root->left = insert(root->left, val);
  >     else if (val > root->data) root->right = insert(root->right, val);
  >     return root;
  > }
  > struct TNode* findMin(struct TNode *root) {
  >     while (root && root->left) root = root->left; return root;
  > }
  > struct TNode* deleteNode(struct TNode *root, int key) {
  >     if (!root) return NULL;
  >     if (key < root->data) root->left = deleteNode(root->left, key);
  >     else if (key > root->data) root->right = deleteNode(root->right, key);
  >     else {
  >         if (!root->left) { struct TNode *t = root->right; free(root); return t; }
  >         if (!root->right) { struct TNode *t = root->left; free(root); return t; }
  >         struct TNode *t = findMin(root->right);
  >         root->data = t->data;
  >         root->right = deleteNode(root->right, t->data);
  >     }
  >     return root;
  > }
  > void inorder(struct TNode *r)   { if (r) { inorder(r->left); printf("%d ", r->data); inorder(r->right); } }
  > void preorder(struct TNode *r)  { if (r) { printf("%d ", r->data); preorder(r->left); preorder(r->right); } }
  > void postorder(struct TNode *r) { if (r) { postorder(r->left); postorder(r->right); printf("%d ", r->data); } }
  >
  > int main() {
  >     struct TNode *root = NULL;
  >     root = insert(root, 50); root = insert(root, 30); root = insert(root, 70);
  >     inorder(root);   // 30 50 70
  >     root = deleteNode(root, 50);
  >     inorder(root);   // 30 70
  >     return 0;
  > }
  > ```
