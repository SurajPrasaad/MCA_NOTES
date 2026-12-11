# Unit 1: Introduction to Data Structures, Arrays & Structures

> **Subject:** Data Structures Using C (`MTCA23101`) — MCA I Semester 1
> **Teaching Hours:** 3 Hrs | **Module Weightage:** **7%** (~4 Marks in 60-Mark TEE) | **Course Outcome:** `CO-1`

---

## 1. Introduction to Data Structures

### Definition
A **Data Structure** is a systematic way of organizing, storing, and managing data in memory so that it can be accessed and modified efficiently.

### Types of Data Structures
1. **Primitive Data Structures:** Basic built-in types (`int`, `float`, `char`, `double`, pointers).
2. **Non-Primitive Data Structures:**
   - **Linear:** Elements arranged sequentially (`Array`, `Stack`, `Queue`, `Linked List`).
   - **Non-Linear:** Elements arranged hierarchically or in networks (`Tree`, `Graph`).
   - **Static vs. Dynamic:** Fixed size at compile time (`Array`) vs. variable size at runtime (`Linked List`).

### Standard Operations on Data Structures
- **Traversing:** Visiting each element exactly once.
- **Searching:** Finding the location of a given element.
- **Inserting:** Adding a new element at a given position.
- **Deleting:** Removing an existing element.
- **Sorting:** Arranging elements in ascending/descending order.
- **Merging:** Combining two sorted structures into a single sorted structure.

### Important Notes
- Choosing the right data structure directly affects **time complexity** and **space complexity**.

---

## 2. Arrays & Memory Storage Structure

### Definition & Types
An **Array** is a fixed-size, homogeneous (same data type) collection of elements stored in **contiguous memory locations**.
- **1D Array:** `int a[5];` (linear list)
- **2D Array:** `int b[3][4];` (matrix/table)
- **Multi-Dimensional Array:** 3D or higher.

### Storage Structure in Memory (Address Calculation)
- **1D Array:** `Address(A[i]) = Base_Address + W * (i - LB)`
  - `W` = size of each element in bytes (`sizeof(int)`), `LB` = lower bound (0 in C).
- **2D Array (`M x N`):**
  - **Row-Major Order:** `Address(A[i][j]) = Base + W * (i * N + j)`
  - **Column-Major Order:** `Address(A[i][j]) = Base + W * (j * M + i)`

### Operations on Linear Arrays (Pseudocode & C Example)

#### A. Traversing
```text
Algorithm TRAVERSE(A, N)
1. Set I = 0
2. Repeat steps 3 and 4 while I < N
3.     Process / Print A[I]
4.     Set I = I + 1
5. Exit
```

#### B. Inserting an Element at Position `POS` (0-indexed)
```text
Algorithm INSERT(A, N, POS, ITEM)
1. Set I = N - 1
2. Repeat steps 3 and 4 while I >= POS
3.     Set A[I + 1] = A[I]
4.     Set I = I - 1
5. Set A[POS] = ITEM
6. Set N = N + 1
7. Exit
```

#### C. Deleting an Element from Position `POS`
```text
Algorithm DELETE(A, N, POS, ITEM)
1. Set ITEM = A[POS]
2. Set I = POS
3. Repeat steps 4 and 5 while I < N - 1
4.     Set A[I] = A[I + 1]
5.     Set I = I + 1
6. Set N = N - 1
7. Exit
```

#### D. Merging Two Sorted Arrays `A` (size `M`) and `B` (size `N`) into `C`
```text
Algorithm MERGE(A, M, B, N, C)
1. Set I = 0, J = 0, K = 0
2. While I < M and J < N:
       If A[I] < B[J], then C[K++] = A[I++]
       Else C[K++] = B[J++]
3. While I < M: C[K++] = A[I++]
4. While J < N: C[K++] = B[J++]
5. Exit
```

### Complete C Example (Insert, Delete & Traverse)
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

### Important Notes
- Array indexing in C starts at `0`, and random access `A[i]` takes **$O(1)$** time.
- Insertion and deletion in the middle require shifting elements, taking **$O(n)$** time.
- C stores 2D arrays in **Row-Major Order**.

---

## 3. Structures in C

### Definition & Usage
A **Structure (`struct`)** is a user-defined data type in C that groups **heterogeneous** (different data types) variables under a single name.

### Syntax & `typedef`
```c
typedef struct {
    int id;
    char name[30];
} Student; // Using typedef creates an alias 'Student'
```

### Nested Structures, Array of Structures, Structures & Functions, Self-Referential Structures
1. **Nested Structure:** A structure variable declared inside another structure (e.g., `struct Date dob;` inside `struct Student`).
2. **Array of Structures:** `Student s[50];` stores records of 50 students.
3. **Structures & Functions:** Structures can be passed by value (`func(s1)`), by pointer/reference (`func(&s1)` using `->`), or returned from a function.
4. **Self-Referential Structure:** A structure containing a **pointer to the same structure type**. Essential for building **Linked Lists** and **Trees**.

### Complete C Example (Self-Referential Structure & `typedef`)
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
    n1.next = &n2; // Linking n1 to n2
    printNode(&n1);          // Output: Data = 10
    printNode(n1.next);      // Output: Data = 20
    return 0;
}
```

### Important Notes
- A structure **cannot contain an instance of itself** directly, only a **pointer** to itself (`struct Node *next;`).
- Use `.` (dot) for normal structure variables and `->` (arrow) for structure pointers.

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
