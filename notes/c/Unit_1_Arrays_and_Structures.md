# Unit 1: Introduction to Data Structures, Arrays & Structures

> **Subject:** Data Structures Using C (`MTCA23101`) — MCA I Semester 1
> **Teaching Hours:** 3 Hrs | **Module Weightage:** **7%** (~4 Marks in 60-Mark TEE) | **Course Outcome:** `CO-1`

---

## 1. Introduction to Data Structures

### Definition
A **Data Structure** is a systematic way of organizing, storing, and managing data in memory so that it can be accessed and modified efficiently.

### Types & Diagram
```text
                        Data Structures
               ________________|________________
              |                                 |
          Primitive                       Non-Primitive
   (int, float, char, ptr)             _________|_________
                                      |                   |
                                    Linear            Non-Linear
                             (Array, Stack, Queue,    (Tree, Graph)
                                 Linked List)
```
- **Static vs. Dynamic:** Fixed size at compile time (`Array`) vs. variable size at runtime (`Linked List`).

### Standard Operations (Working)
1. **Traversing:** Visiting each element exactly once.
2. **Searching:** Finding the location of a given element.
3. **Inserting:** Adding a new element at a given position.
4. **Deleting:** Removing an existing element.
5. **Sorting:** Arranging elements in ascending/descending order.
6. **Merging:** Combining two sorted structures into one sorted structure.

### Important Points
- Choosing the right data structure directly affects **time complexity** and **space complexity**.

---

## 2. Arrays & Memory Storage Structure

### Definition
An **Array** is a fixed-size, homogeneous (same data type) collection of elements stored in **contiguous memory locations**.

### Syntax
```c
int a[5];          // 1D Array
int b[3][4];       // 2D Array (3 rows, 4 columns)
```
- **Address Formulas:**
  - **1D Array:** `Address(A[i]) = Base_Address + W * (i - LB)` (`W` = `sizeof(type)`, `LB = 0` in C)
  - **2D Array (`M x N`) Row-Major Order (used by C):** `Address(A[i][j]) = Base + W * (i * N + j)`
  - **2D Array (`M x N`) Column-Major Order:** `Address(A[i][j]) = Base + W * (j * M + i)`

### Algorithms
```text
Algorithm TRAVERSE(A, N)
1. Set I = 0
2. Repeat while I < N:
       Process / Print A[I]
       Set I = I + 1
3. Exit

Algorithm INSERT(A, N, POS, ITEM)
1. Set I = N - 1
2. Repeat while I >= POS:
       Set A[I + 1] = A[I]
       Set I = I - 1
3. Set A[POS] = ITEM
4. Set N = N + 1
5. Exit

Algorithm DELETE(A, N, POS, ITEM)
1. Set ITEM = A[POS]
2. Set I = POS
3. Repeat while I < N - 1:
       Set A[I] = A[I + 1]
       Set I = I + 1
4. Set N = N - 1
5. Exit

Algorithm MERGE(A, M, B, N, C)
1. Set I = 0, J = 0, K = 0
2. While I < M and J < N:
       If A[I] < B[J], then C[K++] = A[I++]
       Else C[K++] = B[J++]
3. While I < M: C[K++] = A[I++]
4. While J < N: C[K++] = B[J++]
5. Exit
```

### Diagram
```text
Index:     0      1      2      3      4
Array A: [ 10  |  20  |  30  |  40  |  __ ]
Addr:     1000   1004   1008   1012   1016  (Contiguous memory, W = 4 bytes)
```

### Code
```c
#include <stdio.h>

int main() {
    int a[10] = {10, 20, 30, 40};
    int n = 4, pos = 2, item = 25, i;

    // Insert 25 at index 2
    for (i = n - 1; i >= pos; i--)
        a[i + 1] = a[i];
    a[pos] = item;
    n++;

    printf("After Insert: ");
    for (i = 0; i < n; i++) printf("%d ", a[i]); // 10 20 25 30 40

    // Delete element at index 1
    for (i = 1; i < n - 1; i++)
        a[i] = a[i + 1];
    n--;

    printf("\nAfter Delete: ");
    for (i = 0; i < n; i++) printf("%d ", a[i]); // 10 25 30 40
    return 0;
}
```

### Important Points
- Array indexing in C starts at `0`, and random access `A[i]` takes **$O(1)$** time.
- Insertion and deletion in the middle require shifting elements, taking **$O(n)$** time.
- C stores 2D arrays in **Row-Major Order**.

### Advantages & Disadvantages
| Advantages | Disadvantages |
|---|---|
| Constant-time $O(1)$ random access via index | Fixed size at compile time (cannot grow/shrink) |
| Cache-friendly contiguous memory | $O(n)$ shifting cost for middle insert/delete |

---

## 3. Structures in C

### Definition
A **Structure (`struct`)** is a user-defined data type in C that groups **heterogeneous** (different data types) variables under a single name. A **Self-Referential Structure** contains a pointer to its own structure type, forming the building block of Linked Lists and Trees.

### Syntax
```c
typedef struct {
    int id;
    char name[30];
} Student; // Using typedef creates an alias 'Student'
```

### Diagram (Self-Referential Structure)
```text
+--------+--------+      +--------+--------+
|  10    |  next -+----> |  20    |  NULL  |
+--------+--------+      +--------+--------+
```

### Code
```c
#include <stdio.h>

typedef struct Node {
    int data;
    struct Node *next; // Self-referential pointer
} Node;

void printNode(Node *ptr) {
    printf("Data = %d\n", ptr->data);
}

int main() {
    Node n1 = {10, NULL}, n2 = {20, NULL};
    n1.next = &n2;      // Linking n1 to n2
    printNode(&n1);     // Output: Data = 10
    printNode(n1.next); // Output: Data = 20
    return 0;
}
```

### Important Points
- **Nested Structure:** A `struct` variable inside another `struct` (e.g., `struct Date dob;` inside `Student`).
- **Array of Structures:** `Student s[50];` stores 50 student records.
- A structure **cannot contain an instance of itself** directly, only a **pointer** to itself (`struct Node *next;`).
- Use `.` (dot) for normal structure variables and `->` (arrow) for structure pointers.

### Advantages & Disadvantages
| Advantages | Disadvantages |
|---|---|
| Groups related heterogeneous data cleanly | No data hiding (`public` only) or member functions in C |

---

## Exam Question Bank (Unit 1 — 7% Weightage)

### MCQs (1 Mark Each)
1. Which of the following is a **non-linear** data structure?
   a) Array &nbsp; b) Stack &nbsp; c) **Tree** &nbsp; d) Queue
   **Ans:** c) Tree
2. C stores 2D arrays in memory using:
   a) **Row-Major Order** &nbsp; b) Column-Major Order &nbsp; c) Random Order &nbsp; d) Tree Order
   **Ans:** a) Row-Major Order
3. Time complexity to access `A[i]` in an array is:
   a) $O(n)$ &nbsp; b) $O(\log n)$ &nbsp; c) **$O(1)$** &nbsp; d) $O(n^2)$
   **Ans:** c) $O(1)$
4. A structure that contains a pointer to itself is called:
   a) Nested structure &nbsp; b) **Self-referential structure** &nbsp; c) Union &nbsp; d) Array of structures
   **Ans:** b) Self-referential structure

### 1 Mark Questions
- **Q1. Define Data Structure.**
  > **Ans:** A data structure is a specialized format for organizing, storing, and retrieving data efficiently in computer memory.
- **Q2. What is the use of `typedef` with `struct`?**
  > **Ans:** `typedef` creates a shorter alias name for a `struct` type, avoiding the need to write the `struct` keyword repeatedly.

### 2 Marks Questions
- **Q1. Differentiate between Linear and Non-Linear Data Structures.**
  > **Ans:** In **linear** data structures (Array, Stack, Queue, Linked List), elements are arranged sequentially one after another. In **non-linear** data structures (Trees, Graphs), elements are connected hierarchically or in networks (one-to-many or many-to-many).
- **Q2. Write the Row-Major and Column-Major address formulas for a 2D array `A[M][N]`.**
  > **Ans:** Row-Major: `Base + W * (i * N + j)`; Column-Major: `Base + W * (j * M + i)`, where `W` is element size in bytes.

### 3 Marks Questions
- **Q1. Explain Self-Referential Structure with a C code example.**
  > **Ans:** A self-referential structure contains a pointer to its own structure type (`struct Node *next;`), used to link nodes dynamically in Linked Lists and Trees. *(Include the `Node` example from Section 3.)*

### 4 Marks Questions
- **Q1. Write an algorithm (pseudocode) to insert and delete an element at a given position `POS` in a linear array.**
  > **Ans:** *(Write `Algorithm INSERT(A, N, POS, ITEM)` and `Algorithm DELETE(A, N, POS, ITEM)` from Section 2.)*

### 5 Marks Questions
- **Q1. Write a C program and pseudocode to merge two sorted arrays `A` and `B` into a third sorted array `C`.**
  > **Ans:** Include `Algorithm MERGE(A, M, B, N, C)` and a complete C program reading/initializing two sorted arrays, merging them in $O(M+N)$ time, and printing the merged array.
