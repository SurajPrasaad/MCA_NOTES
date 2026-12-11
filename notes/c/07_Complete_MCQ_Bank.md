# Complete Exam MCQ Bank — Data Structures Using C (`MTCA23101`)

> **Subject:** Data Structures Using C (`MTCA23101`) — MCA I Semester 1
> **Total Questions:** **60 High-Yield Exam MCQs** *(weighted across all 5 units with Answers & Explanations)*

---

## Unit 1: Intro to Data Structures, Arrays & Structures (7% Weightage — Q1 to Q6)

1. Which of the following is a **non-linear** data structure?
   a) Array &nbsp; b) Stack &nbsp; c) Queue &nbsp; d) **Tree**
   > **Ans: d)** Trees and Graphs are non-linear; Arrays, Stacks, Queues, and Linked Lists are linear.

2. C stores 2D arrays in memory using:
   a) **Row-Major Order** &nbsp; b) Column-Major Order &nbsp; c) Random Order &nbsp; d) Tree Order
   > **Ans: a)** C uses Row-Major Order: `Base + W * (i * N + j)`.

3. Time complexity to access `A[i]` in a 1D array is:
   a) $O(n)$ &nbsp; b) $O(\log n)$ &nbsp; c) **$O(1)$** &nbsp; d) $O(n^2)$
   > **Ans: c)** Arrays support constant-time $O(1)$ random access via base address + offset.

4. Inserting an element at index `0` of an array of size $n$ takes:
   a) $O(1)$ &nbsp; b) **$O(n)$** &nbsp; c) $O(\log n)$ &nbsp; d) $O(n^2)$
   > **Ans: b)** All $n$ elements must be shifted one position to the right.

5. A structure that contains a pointer to its own type is called:
   a) Nested structure &nbsp; b) **Self-referential structure** &nbsp; c) Union &nbsp; d) Enum
   > **Ans: b)** Used to link nodes in Linked Lists and Trees (`struct Node *next;`).

6. Which keyword creates an alias name for a `struct` in C?
   a) `define` &nbsp; b) `struct` &nbsp; c) **`typedef`** &nbsp; d) `alias`
   > **Ans: c)** `typedef` defines a shorter type alias.

---

## Unit 2: Searching and Sorting (15% Weightage — Q7 to Q16)

7. Which condition is **mandatory** for Binary Search?
   a) Array must be small &nbsp; b) **Array must be sorted** &nbsp; c) Linked list must be used &nbsp; d) Elements must be unique
   > **Ans: b)** Binary Search repeatedly halves a sorted search space.

8. Worst-case time complexity of **Binary Search** is:
   a) $O(1)$ &nbsp; b) $O(n)$ &nbsp; c) **$O(\log n)$** &nbsp; d) $O(n \log n)$
   > **Ans: c)** Each step halves the remaining elements.

9. Worst-case time complexity of **Linear Search** is:
   a) $O(1)$ &nbsp; b) **$O(n)$** &nbsp; c) $O(\log n)$ &nbsp; d) $O(n^2)$
   > **Ans: b)** In the worst case, all $n$ elements are checked.

10. Which sorting algorithm has a guaranteed worst-case time complexity of **$O(n \log n)$**?
    a) Quick Sort &nbsp; b) Bubble Sort &nbsp; c) **Merge Sort** &nbsp; d) Insertion Sort
    > **Ans: c)** Merge Sort always runs in $O(n \log n)$ time (uses $O(n)$ extra space).

11. Worst-case time complexity of **Quick Sort** (e.g., on an already sorted array with last/first pivot) is:
    a) $O(n)$ &nbsp; b) $O(n \log n)$ &nbsp; c) **$O(n^2)$** &nbsp; d) $O(\log n)$
    > **Ans: c)** Unbalanced partitions degrade Quick Sort to $O(n^2)$.

12. Which sorting algorithm is fastest ($O(n)$) when the input array is **already or nearly sorted**?
    a) Selection Sort &nbsp; b) **Insertion Sort** &nbsp; c) Merge Sort &nbsp; d) Radix Sort
    > **Ans: b)** Insertion Sort does only $n - 1$ comparisons on a sorted array.

13. Which sorting algorithm performs at most $n - 1$ swaps (minimum writes)?
    a) Bubble Sort &nbsp; b) **Selection Sort** &nbsp; c) Insertion Sort &nbsp; d) Quick Sort
    > **Ans: b)** Selection Sort swaps only once per pass.

14. Which sorting algorithm is **non-comparative** and sorts digit by digit?
    a) Quick Sort &nbsp; b) Merge Sort &nbsp; c) **Radix Sort** &nbsp; d) Selection Sort
    > **Ans: c)** Radix Sort sorts integers by LSD to MSD using buckets `0–9`.

15. Which of the following sorting algorithms is **NOT stable** by default?
    a) Bubble Sort &nbsp; b) Insertion Sort &nbsp; c) Merge Sort &nbsp; d) **Quick Sort**
    > **Ans: d)** Quick Sort and Selection Sort are not stable in standard implementations.

16. Quick Sort and Merge Sort both use which algorithmic paradigm?
    a) Greedy &nbsp; b) Dynamic Programming &nbsp; c) **Divide and Conquer** &nbsp; d) Backtracking
    > **Ans: c)** Both split the problem into subarrays and solve recursively.

---

## Unit 3: Stacks, Recursion and Queues (27% Weightage — Q17 to Q31)

17. A Stack follows which principle?
    a) FIFO &nbsp; b) **LIFO** &nbsp; c) LILO &nbsp; d) Random
    > **Ans: b)** Last In, First Out.

18. Attempting to `POP` from an empty stack (`TOP == -1`) causes:
    a) Overflow &nbsp; b) **Underflow** &nbsp; c) Segmentation fault &nbsp; d) Deadlock
    > **Ans: b)** Removing from an empty stack/queue is Underflow.

19. In a Stack of size `MAX`, `STACK[TOP - I + 1]` is used in which operation?
    a) `PUSH` &nbsp; b) `POP` &nbsp; c) **`PEEP` / `UPDATE`** &nbsp; d) `DISPLAY`
    > **Ans: c)** `TOP - I + 1` accesses or updates the $I$-th element from the top.

20. The postfix equivalent of `A + B * C` is:
    a) `A B + C *` &nbsp; b) **`A B C * +`** &nbsp; c) `+ A * B C` &nbsp; d) `A * B + C`
    > **Ans: b)** `*` has higher precedence than `+`, so `B C *` is evaluated first.

21. The postfix equivalent of `(A + B) * (C - D)` is:
    a) `A B + C D - *` &nbsp; b) `A B C D + - *` &nbsp; c) `A + B * C - D` &nbsp; d) `* + A B - C D`
    > **Ans: a)** `A B +` and `C D -` are evaluated before `*`.

22. Result of evaluating the postfix expression `6 2 3 + - 3 8 2 / + *` is:
    a) `1` &nbsp; b) **`7`** &nbsp; c) `14` &nbsp; d) `21`
    > **Ans: b)** `(6 - (2 + 3)) * (3 + (8 / 2)) = 1 * 7 = 7`.

23. Which data structure is used internally by the system to manage **Recursion**?
    a) Queue &nbsp; b) **Runtime Stack** &nbsp; c) Linked List &nbsp; d) Graph
    > **Ans: b)** Each recursive call pushes a stack frame onto the runtime stack.

24. Minimum number of moves required in **Towers of Hanoi** for $N = 4$ disks is:
    a) 7 &nbsp; b) 8 &nbsp; c) **15** &nbsp; d) 16
    > **Ans: c)** Formula is $2^N - 1 = 2^4 - 1 = 15$.

25. A Queue follows which principle?
    a) LIFO &nbsp; b) **FIFO** &nbsp; c) FILO &nbsp; d) Random
    > **Ans: b)** First In, First Out.

26. In a Simple Queue using an array, insertions (`ENQUEUE`) happen at:
    a) `FRONT` &nbsp; b) **`REAR`** &nbsp; c) `TOP` &nbsp; d) `MID`
    > **Ans: b)** Elements are inserted at `REAR` and deleted from `FRONT`.

27. In a Circular Queue of size `MAX`, the **full (Overflow)** condition is:
    a) `REAR == MAX - 1` &nbsp; b) `FRONT == REAR` &nbsp; c) **`(REAR + 1) % MAX == FRONT`** &nbsp; d) `FRONT == -1`
    > **Ans: c)** `(REAR + 1) % MAX == FRONT` detects a full circular queue.

28. Circular Queue solves which problem of Simple Linear Queue?
    a) Underflow &nbsp; b) **False Overflow (wasted front space)** &nbsp; c) Slow search &nbsp; d) Recursion depth
    > **Ans: b)** Circular Queue wraps around to reuse empty slots at the front.

29. A queue in which insertions and deletions can occur at **both ends** is called:
    a) Circular Queue &nbsp; b) Priority Queue &nbsp; c) **Deque (Double-Ended Queue)** &nbsp; d) Simple Queue
    > **Ans: c)** Deque allows insert/delete at both `FRONT` and `REAR`.

30. In a **Priority Queue**, elements are dequeued based on:
    a) Arrival time &nbsp; b) **Highest/lowest priority** &nbsp; c) LIFO order &nbsp; d) Random order
    > **Ans: b)** Priority overrides arrival order.

31. Round-Robin CPU scheduling uses which type of queue?
    a) Simple Queue &nbsp; b) **Circular Queue** &nbsp; c) Stack &nbsp; d) Deque
    > **Ans: b)** Processes cycle in a circular ready queue.

---

## Unit 4: Linked Lists (27% Weightage — Q32 to Q46)

32. In a Singly Linked List, the `next` pointer of the last node contains:
    a) `HEAD` &nbsp; b) `0` &nbsp; c) **`NULL`** &nbsp; d) `-1`
    > **Ans: c)** `NULL` marks the end of a non-circular linked list.

33. Time complexity to insert a node at the **beginning** of a Singly Linked List is:
    a) **$O(1)$** &nbsp; b) $O(n)$ &nbsp; c) $O(\log n)$ &nbsp; d) $O(n^2)$
    > **Ans: a)** Only `nn->next = head; head = nn;` is required.

34. Time complexity to insert a node at the **end** of a Singly Linked List (with only `HEAD` pointer) is:
    a) $O(1)$ &nbsp; b) **$O(n)$** &nbsp; c) $O(\log n)$ &nbsp; d) $O(n^2)$
    > **Ans: b)** Must traverse all $n$ nodes to reach the last node.

35. Time complexity to search for a `KEY` in an unsorted Singly Linked List is:
    a) $O(1)$ &nbsp; b) $O(\log n)$ &nbsp; c) **$O(n)$** &nbsp; d) $O(n \log n)$
    > **Ans: c)** Sequential traversal from `HEAD` takes $O(n)$.

36. Each node in a **Doubly Linked List** contains how many pointer fields?
    a) 1 &nbsp; b) **2** &nbsp; c) 3 &nbsp; d) 0
    > **Ans: b)** `prev` and `next`.

37. In a **Circular Linked List**, the `next` pointer of the last node points to:
    a) `NULL` &nbsp; b) Itself &nbsp; c) **`HEAD`** &nbsp; d) Previous node
    > **Ans: c)** It loops back to `HEAD`.

38. In a **Circular Doubly Linked List**, `HEAD->prev` points to:
    a) `NULL` &nbsp; b) **`LAST` node** &nbsp; c) `HEAD->next` &nbsp; d) Garbage
    > **Ans: b)** `HEAD->prev` gives direct $O(1)$ access to the last node.

39. Which C function dynamically allocates memory for a new node?
    a) `free()` &nbsp; b) **`malloc()`** &nbsp; c) `sizeof()` &nbsp; d) `new()`
    > **Ans: b)** `malloc()` allocates heap memory in C (`new` is C++).

40. Which C function frees memory of a deleted node to prevent memory leaks?
    a) `delete()` &nbsp; b) `remove()` &nbsp; c) **`free()`** &nbsp; d) `clear()`
    > **Ans: c)** `free(ptr)` releases heap memory allocated by `malloc()`.

41. If `malloc()` fails because heap memory is full, it returns:
    a) `-1` &nbsp; b) `0x01` &nbsp; c) **`NULL`** &nbsp; d) `EOF`
    > **Ans: c)** `malloc()` returns `NULL` on allocation failure (Overflow).

42. Which data structure is **NOT** suitable for efficient Binary Search?
    a) Sorted Array &nbsp; b) **Singly Linked List** &nbsp; c) Dynamic Array &nbsp; d) Sorted Vector
    > **Ans: b)** Linked Lists lack $O(1)$ random access to find `MID`.

43. Compared to Arrays, Linked Lists have:
    a) Fixed size &nbsp; b) **Extra memory overhead for pointers** &nbsp; c) $O(1)$ random access &nbsp; d) Contiguous allocation
    > **Ans: b)** Every node stores pointer(s) alongside data.

44. In Polynomial representation using a Linked List, each node stores:
    a) Value only &nbsp; b) **Coefficient, Exponent, and `next` pointer** &nbsp; c) Index and Value &nbsp; d) Two exponents
    > **Ans: b)** `struct Poly { int coeff, exp; struct Poly *next; };`.

45. When adding two polynomials $P_1$ and $P_2$, if `P1->exp == P2->exp`, we:
    a) Multiply coefficients &nbsp; b) **Add coefficients and advance both pointers** &nbsp; c) Advance only `P1` &nbsp; d) Skip term
    > **Ans: b)** Like terms are added; if sum $\neq 0$, append to result.

46. In a Doubly Linked List with 1 node, `HEAD->prev` and `HEAD->next` are both:
    a) `HEAD` &nbsp; b) **`NULL`** &nbsp; c) `-1` &nbsp; d) Undefined
    > **Ans: b)** In a non-circular DLL, both ends point to `NULL`.

---

## Unit 5: Graphs and Trees (24% Weightage — Q47 to Q60)

47. A connected, acyclic undirected graph with $V$ vertices has exactly how many edges?
    a) $V$ &nbsp; b) **$V - 1$** &nbsp; c) $V + 1$ &nbsp; d) $V(V-1)/2$
    > **Ans: b)** A tree/spanning tree on $V$ vertices always has $V - 1$ edges.

48. Space complexity of an **Adjacency Matrix** for a graph with $V$ vertices is:
    a) $O(V)$ &nbsp; b) $O(E)$ &nbsp; c) **$O(V^2)$** &nbsp; d) $O(V + E)$
    > **Ans: c)** It uses a $V \times V$ 2D matrix.

49. Which representation is more space-efficient for **sparse graphs**?
    a) Adjacency Matrix &nbsp; b) **Adjacency List** &nbsp; c) Incidence Matrix &nbsp; d) 2D Array
    > **Ans: b)** Adjacency List takes $O(V + E)$ space.

50. **BFS (Breadth-First Search)** uses which data structure?
    a) Stack &nbsp; b) **Queue** &nbsp; c) Heap &nbsp; d) Tree
    > **Ans: b)** BFS explores level-by-level using a Queue.

51. **DFS (Depth-First Search)** uses which data structure?
    a) Queue &nbsp; b) **Stack (or Recursion)** &nbsp; c) Priority Queue &nbsp; d) Hash Table
    > **Ans: b)** DFS explores deepest paths first using a Stack/call stack.

52. Which algorithm finds the **shortest path** from a single source in a weighted graph (non-negative weights)?
    a) Prim's &nbsp; b) **Dijkstra's** &nbsp; c) BFS &nbsp; d) Binary Search
    > **Ans: b)** Dijkstra's algorithm computes shortest weighted paths.

53. Which traversal of a **Binary Search Tree (BST)** prints elements in **sorted ascending order**?
    a) Preorder &nbsp; b) **Inorder** &nbsp; c) Postorder &nbsp; d) Level-order
    > **Ans: b)** Inorder (`Left -> Root -> Right`) visits BST keys in ascending order.

54. In a BST, the **Inorder Successor** of a node with 2 children is the:
    a) Largest node in left subtree &nbsp; b) **Smallest node in right subtree** &nbsp; c) Parent node &nbsp; d) Root node
    > **Ans: b)** Used in Case 3 of BST deletion.

55. Maximum number of nodes in a Binary Tree of height $h$ (root at height 0) is:
    a) $2^h$ &nbsp; b) $2^h - 1$ &nbsp; c) **$2^{h+1} - 1$** &nbsp; d) $2h + 1$
    > **Ans: c)** A perfect binary tree of height $h$ has $2^{h+1} - 1$ nodes.

56. Valid **Balance Factor (`Height(Left) - Height(Right)`)** values in an **AVL Tree** are:
    a) `0, 1, 2` &nbsp; b) **`-1, 0, +1`** &nbsp; c) `-2, -1, 0` &nbsp; d) Any integer
    > **Ans: b)** $|\text{BF}| > 1$ triggers an AVL rotation.

57. If a node is inserted into the **left subtree of the right child** causing `BF = -2`, which AVL rotation is required?
    a) LL &nbsp; b) RR &nbsp; c) LR &nbsp; d) **RL Rotation**
    > **Ans: d)** Right-Left (RL) double rotation restores balance.

58. Worst-case time complexity of Search, Insert, and Delete in an **AVL Tree** is:
    a) $O(1)$ &nbsp; b) **$O(\log n)$** &nbsp; c) $O(n)$ &nbsp; d) $O(n \log n)$
    > **Ans: b)** Self-balancing keeps height $O(\log n)$.

59. In a **2-3 Tree**, all leaf nodes are:
    a) At different depths &nbsp; b) **At the exact same depth** &nbsp; c) Left-skewed &nbsp; d) Deleted on split
    > **Ans: b)** 2-3 Trees are perfectly height-balanced.

60. A **Weight-Balanced Tree** maintains balance using:
    a) Node colors &nbsp; b) Subtree heights &nbsp; c) **Number of nodes (weight) in subtrees** &nbsp; d) Edge weights
    > **Ans: c)** Balances subtree node counts within $[\alpha, 1 - \alpha]$.
