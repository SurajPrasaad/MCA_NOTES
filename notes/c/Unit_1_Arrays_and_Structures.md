# Unit 1: Introduction to Data Structures, Arrays & Structures

> **Subject:** Data Structures Using C (`MTCA23101`) — MCA I Semester 1
> **Teaching Hours:** 3 Hrs | **Module Weightage:** **7%** (~4 Marks in 60-Mark TEE) | **Course Outcome:** `CO-1`

---

## 1. Introduction to Data Structures

### Definition
A **Data Structure** is a simple, organized way to store and arrange data in computer memory (RAM) or on disk so that we can read, update, and search it quickly and efficiently.

### Types of Data Structures
1. **Primitive Data Structure:** Basic built-in data types that machine-level instructions work on directly (e.g., `int`, `float`, `char`, `pointer`). Each type has fixed operations like `+`, `-`, `*`, `/`.
2. **Non-Primitive Data Structure:** Complex structures built using primitive types, divided into two categories:
   - **Linear Data Structure:** Data items are arranged one after another in a straight line and processed sequentially (e.g., `Array`, `Stack`, `Queue`, `Linked List`).
   - **Non-Linear Data Structure:** Data items are NOT arranged sequentially; insertion/deletion does not follow a straight line (e.g., `Tree`, `Graph`).
   - **Static vs. Dynamic:** Fixed size at compile time (`Array`) vs. size can grow/shrink at runtime (`Linked List`).

### Diagram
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

### Working (Standard Operations)
1. **Traversing:** Visiting every element once.
2. **Searching:** Finding the position of a given element.
3. **Inserting:** Adding a new element at a specific position.
4. **Deleting:** Removing an existing element.
5. **Sorting:** Arranging elements in ascending or descending order.
6. **Merging:** Combining two sorted structures into one sorted list.

### Important Points
- Choosing the right data structure directly improves **speed (time complexity)** and **memory usage (space complexity)**.

---

## 2. Arrays & Storage Structure in Memory

### Definition
An **Array** is a fixed-size, ordered collection of elements of the **same data type** stored in **continuous (side-by-side) memory locations**. A 1D array is also called a **Vector**.

### Syntax & Address Formulas
```c
int a[5];          // 1D Array (Vector)
int b[3][4];       // 2D Array (3 rows, 4 columns)
```
- **1D Array Address Formula:**
  - 1-based indexing: `Loc(A[j]) = L0 + C * (j - 1)`
  - 0-based indexing (C): `Loc(A[i]) = L0 + C * i`
  *(where `L0` = base address of first element, `C` = bytes per element)*
  - **Solved Example:** `int A[5] = {11, 22, 44, 55, 33};` with `L0 = 100`, `C = 2` bytes. Address of 3rd element:
    `Loc(A[3]) = 100 + 2 * (3 - 1) = 100 + 4 = 104`.
- **2D Array (`n` rows × `m` columns) Address Formulas:**
  - **Row-Major Order (used by C):** `Loc(A[i][j]) = L0 + (m * i + j) * c`
  - **Column-Major Order:** `Loc(A[i][j]) = L0 + (i + n * j) * c`
  - **Solved Example (College Slide):** `MARKS[25][4]` (25 students × 4 tests), `L0 = 100`, `c = 4` bytes, Row-Major. Find address of 15th student's 3rd test (0-based: `i = 14`, `j = 2`):
    `Loc(MARKS[14][2]) = 100 + (4 * 14 + 2) * 4 = 100 + 58 * 4 = 332`.

### Algorithms
```text
Algorithm TRAVERSE(A, N)
1. Set I = 0
2. Repeat while I < N:
       Print A[I]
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
1D Array in Memory (Base L0 = 100, C = 2 bytes):
Index:    [0]    [1]    [2]    [3]    [4]
Value:   [ 11 |  22 |  44 |  55 |  33 ]
Address:  100   102   104   106   108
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
- Array indexing in C starts at `0`; direct access `A[i]` takes **$O(1)$** time.
- Insertion and deletion in the middle require shifting elements, taking **$O(n)$** time.
- C stores 2D arrays in **Row-Major Order**.

### Advantages & Disadvantages
| Advantages | Disadvantages |
|---|---|
| Instant $O(1)$ random access using index | Fixed size at compile time (cannot resize) |
| Easy to traverse and cache-friendly | $O(n)$ shifting cost for middle insert/delete |

---

## 3. Structures in C *(Let Us C — Yashavant Kanetkar)*

### Definition
A regular variable stores one value, and an array stores multiple values of the **same** type. A **Structure (`struct`)** is a user-defined data type in C that groups **related variables of different data types** (like `id`, `name`, `marks`) under one single name.

### Syntax
```c
struct book {
    char name[30];
    float price;
    int pages;
}; // Semicolon is mandatory!

struct book b1 = {"C Programming", 450.50, 720}; // Initialization
typedef struct { int id; char name[30]; } Student; // Alias using typedef
```

### Key Features (Simple Guide)
1. **Accessing Members (`.` vs `->`):**
   - Use **dot (`.`)** with a normal structure variable: `b1.price`
   - Use **arrow (`->`)** with a pointer to a structure: `ptr->rollNo`
2. **Structure Assignment (`=`):** C lets you copy one structure variable directly to another of the same type (`s2 = s1;` copies all members).
3. **Array of Structures:** `struct student s[10];` stores records of 10 students (great for searching by ID or finding highest marks).
4. **Nested Structures:** A structure inside another structure (e.g., `struct date joiningDate;` inside `struct employee`).
5. **Passing Structures to Functions:** Pass **by value** (`func(s1)`) to work on a copy, or pass **by pointer** (`func(&s1)`) to modify the original and avoid copying large structures.
6. **Self-Referential Structure:** A structure that contains a **pointer to its own type** (`struct Node *next;`). Used to build Linked Lists and Trees.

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
    printf("Data = %d\n", ptr->data); // Arrow operator for pointer
}

int main() {
    Node n1 = {10, NULL}, n2 = {20, NULL};
    n1.next = &n2;      // Linking n1 to n2
    printNode(&n1);     // Output: Data = 10
    printNode(n1.next); // Output: Data = 20
    return 0;
}
```

### Important Points (Common Mistakes to Avoid)
- Never forget the **semicolon (`;`)** after the closing brace `}` of a `struct`.
- Never use `.` on a structure pointer (`ptr.data` is an error — use `ptr->data`).
- A structure **cannot contain an instance of itself** directly, only a **pointer** to itself.
- **Memory Layout & Padding:** Structure members are stored together in memory, and the compiler may add small padding bytes for memory alignment.

### Advantages & Disadvantages
| Advantages | Disadvantages |
|---|---|
| Groups mixed data types (e.g., student/employee records) cleanly | No data hiding (`public` only) or member functions in C |
| Supports direct assignment (`s2 = s1`) | Padding bytes can slightly increase memory size |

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
  > **Ans:** A data structure is an organized way of storing and managing data in computer memory (RAM or disk) so it can be retrieved and updated efficiently.
- **Q2. What is the use of `typedef` with `struct`?**
  > **Ans:** `typedef` creates a shorter alias name for a `struct` type, avoiding the need to write the `struct` keyword repeatedly.

### 2 Marks Questions
- **Q1. Differentiate between Linear and Non-Linear Data Structures.**
  > **Ans:** In **linear** data structures (Array, Stack, Queue, Linked List), elements are arranged sequentially one after another. In **non-linear** data structures (Trees, Graphs), elements are connected hierarchically or in networks (one-to-many or many-to-many).
- **Q2. Write the Row-Major and Column-Major address formulas for a 2D array `A[n][m]`.**
  > **Ans:** Row-Major: `L0 + (m * i + j) * c`; Column-Major: `L0 + (i + n * j) * c`, where `L0` is base address and `c` is bytes per element.

### 3 Marks Questions
- **Q1. Explain Self-Referential Structure with a C code example.**
  > **Ans:** A self-referential structure contains a pointer to its own structure type (`struct Node *next;`), used to link nodes dynamically in Linked Lists and Trees.
  > ```c
  > #include <stdio.h>
  > typedef struct Node {
  >     int data;
  >     struct Node *next;
  > } Node;
  >
  > int main() {
  >     Node n1 = {10, NULL}, n2 = {20, NULL};
  >     n1.next = &n2;
  >     printf("n1 = %d, n2 = %d\n", n1.data, n1.next->data);
  >     return 0;
  > }
  > ```

### 4 Marks Questions
- **Q1. Write an algorithm (pseudocode) to insert and delete an element at a given position `POS` in a linear array.**
  > **Ans:**
  > ```text
  > Algorithm INSERT(A, N, POS, ITEM)
  > 1. Set I = N - 1
  > 2. Repeat while I >= POS:
  >        Set A[I + 1] = A[I]
  >        Set I = I - 1
  > 3. Set A[POS] = ITEM
  > 4. Set N = N + 1
  > 5. Exit
  >
  > Algorithm DELETE(A, N, POS, ITEM)
  > 1. Set ITEM = A[POS]
  > 2. Set I = POS
  > 3. Repeat while I < N - 1:
  >        Set A[I] = A[I + 1]
  >        Set I = I + 1
  > 4. Set N = N - 1
  > 5. Exit
  > ```

### 5 Marks Questions
- **Q1. Write a C program and pseudocode to merge two sorted arrays `A` and `B` into a third sorted array `C`.**
  > **Ans:**
  > ```text
  > Algorithm MERGE(A, M, B, N, C)
  > 1. Set I = 0, J = 0, K = 0
  > 2. While I < M and J < N:
  >        If A[I] < B[J], then C[K++] = A[I++]
  >        Else C[K++] = B[J++]
  > 3. While I < M: C[K++] = A[I++]
  > 4. While J < N: C[K++] = B[J++]
  > 5. Exit
  > ```
  > ```c
  > #include <stdio.h>
  > int main() {
  >     int a[] = {10, 30, 50}, b[] = {20, 40, 60}, c[6];
  >     int m = 3, n = 3, i = 0, j = 0, k = 0;
  >     while (i < m && j < n) {
  >         if (a[i] < b[j]) c[k++] = a[i++];
  >         else c[k++] = b[j++];
  >     }
  >     while (i < m) c[k++] = a[i++];
  >     while (j < n) c[k++] = b[j++];
  >     for (i = 0; i < m + n; i++) printf("%d ", c[i]); // Output: 10 20 30 40 50 60
  >     return 0;
  > }
  > ```
