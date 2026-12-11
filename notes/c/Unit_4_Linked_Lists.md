# Unit 4: Linked Lists

> **Subject:** Data Structures Using C (`MTCA23101`) — MCA I Semester 1
> **Teaching Hours:** 12 Hrs | **Module Weightage:** **27%** (~16 Marks in 60-Mark TEE) | **Course Outcome:** `CO-4`

---

## 1. Linked Lists: Definition & Comparison with Arrays

### Definition
A **Linked List** is a dynamic, linear data structure consisting of a sequence of **nodes**, where each node contains:
1. **Data field(s):** Stores the actual value.
2. **Pointer field(s) (`next`):** Stores the memory address of the next node.

The entry point is a pointer called **`HEAD`** (or `START`), and the last node points to **`NULL`**.

```text
HEAD -> [ 10 | * ] -> [ 20 | * ] -> [ 30 | NULL ]
```

### Comparison: Array vs. Linked List
| Feature | Array | Linked List |
|---|---|---|
| **Memory Allocation** | Static (contiguous, fixed size) | **Dynamic** (non-contiguous via `malloc`) |
| **Access Time** | $O(1)$ random access (`A[i]`) | $O(n)$ sequential access |
| **Insertion / Deletion** | Slow $O(n)$ (requires shifting) | Fast $O(1)$ once position pointer is known |
| **Memory Overhead** | None | Extra memory for `next` pointer(s) |
| **Binary Search** | Efficient $O(\log n)$ | Not efficient |

---

## 2. Types & Node Representation in C

1. **Singly Linked List (SLL):** Each node has `data` and one `next` pointer (1-way traversal; last node's `next` = `NULL`).
   ```c
   struct Node { int data; struct Node *next; };
   ```
2. **Doubly Linked List (DLL):** Each node has `prev`, `data`, and `next` pointers (2-way traversal; `HEAD->prev = NULL`, `LAST->next = NULL`).
   ```c
   struct DNode { int data; struct DNode *prev, *next; };
   ```
3. **Circular Linked List (CLL):** Like SLL, except the last node's `next` points back to **`HEAD`** instead of `NULL`.
4. **Circular Doubly Linked List (CDLL):** Combines DLL and CLL—`LAST->next = HEAD` and `HEAD->prev = LAST` (no `NULL` pointers).

---

## 3. Singly Linked List (SLL) — Complete Algorithms & C Example

### Pseudocode (All 8 Operations)
```text
1. INSERT_BEG(HEAD, ITEM)
   a) Allocate NN; Set NN->data = ITEM, NN->next = HEAD
   b) Set HEAD = NN

2. INSERT_END(HEAD, ITEM)
   a) Allocate NN; Set NN->data = ITEM, NN->next = NULL
   b) If HEAD == NULL: Set HEAD = NN and Exit
   c) Set PTR = HEAD; While PTR->next != NULL: PTR = PTR->next
   d) Set PTR->next = NN

3. INSERT_POS(HEAD, ITEM, POS)   // 1-based position
   a) If POS == 1: Call INSERT_BEG(HEAD, ITEM) and Exit
   b) Allocate NN; Set NN->data = ITEM
   c) Set PTR = HEAD; For I = 1 to POS - 2:
          If PTR == NULL: Print "Invalid Position" and Exit
          PTR = PTR->next
   d) If PTR == NULL: Print "Invalid Position" and Exit
   e) Set NN->next = PTR->next, PTR->next = NN

4. DELETE_BEG(HEAD)
   a) If HEAD == NULL: Print "UNDERFLOW" and Exit
   b) Set TEMP = HEAD, HEAD = HEAD->next; free(TEMP)

5. DELETE_END(HEAD)
   a) If HEAD == NULL: Print "UNDERFLOW" and Exit
   b) If HEAD->next == NULL: free(HEAD); HEAD = NULL and Exit
   c) Set PTR = HEAD; While PTR->next->next != NULL: PTR = PTR->next
   d) free(PTR->next); Set PTR->next = NULL

6. DELETE_VAL(HEAD, KEY)
   a) If HEAD == NULL: Print "UNDERFLOW" and Exit
   b) If HEAD->data == KEY: TEMP = HEAD; HEAD = HEAD->next; free(TEMP) and Exit
   c) Set PTR = HEAD; While PTR->next != NULL and PTR->next->data != KEY: PTR = PTR->next
   d) If PTR->next != NULL: TEMP = PTR->next; PTR->next = TEMP->next; free(TEMP)
      Else: Print "Value Not Found"

7. TRAVERSE(HEAD)
   a) Set PTR = HEAD; While PTR != NULL: Print PTR->data; PTR = PTR->next

8. SEARCH(HEAD, KEY)
   a) Set PTR = HEAD, POS = 1
   b) While PTR != NULL:
          If PTR->data == KEY: Return POS
          PTR = PTR->next; POS = POS + 1
   c) Return -1
```

### Complete C Example (SLL)
```c
#include <stdio.h>
#include <stdlib.h>

struct Node { int data; struct Node *next; };

struct Node* createNode(int val) {
    struct Node *nn = (struct Node*)malloc(sizeof(struct Node));
    nn->data = val; nn->next = NULL;
    return nn;
}

struct Node* insertBeg(struct Node *head, int val) {
    struct Node *nn = createNode(val);
    nn->next = head;
    return nn;
}

struct Node* insertEnd(struct Node *head, int val) {
    struct Node *nn = createNode(val);
    if (!head) return nn;
    struct Node *p = head;
    while (p->next) p = p->next;
    p->next = nn;
    return head;
}

struct Node* insertPos(struct Node *head, int val, int pos) {
    if (pos == 1) return insertBeg(head, val);
    struct Node *p = head;
    for (int i = 1; i < pos - 1 && p; i++) p = p->next;
    if (!p) { printf("Invalid pos\n"); return head; }
    struct Node *nn = createNode(val);
    nn->next = p->next; p->next = nn;
    return head;
}

struct Node* deleteBeg(struct Node *head) {
    if (!head) return NULL;
    struct Node *t = head; head = head->next; free(t);
    return head;
}

struct Node* deleteEnd(struct Node *head) {
    if (!head) return NULL;
    if (!head->next) { free(head); return NULL; }
    struct Node *p = head;
    while (p->next->next) p = p->next;
    free(p->next); p->next = NULL;
    return head;
}

struct Node* deleteVal(struct Node *head, int key) {
    if (!head) return NULL;
    if (head->data == key) return deleteBeg(head);
    struct Node *p = head;
    while (p->next && p->next->data != key) p = p->next;
    if (p->next) { struct Node *t = p->next; p->next = t->next; free(t); }
    return head;
}

int search(struct Node *head, int key) {
    for (int pos = 1; head; head = head->next, pos++)
        if (head->data == key) return pos;
    return -1;
}

void traverse(struct Node *head) {
    while (head) { printf("%d -> ", head->data); head = head->next; }
    printf("NULL\n");
}

int main() {
    struct Node *head = NULL;
    head = insertEnd(head, 10); head = insertEnd(head, 30);
    head = insertPos(head, 20, 2); // 10 -> 20 -> 30 -> NULL
    traverse(head);
    printf("Search 20 at pos: %d\n", search(head, 20)); // pos: 2
    head = deleteVal(head, 20);    // 10 -> 30 -> NULL
    traverse(head);
    return 0;
}
```

---

## 4. Doubly Linked List (DLL) — Complete Algorithms & C Example

### Pseudocode (All 8 Operations)
```text
1. DLL_INSERT_BEG(HEAD, ITEM)
   a) Allocate NN; Set NN->data = ITEM, NN->prev = NULL, NN->next = HEAD
   b) If HEAD != NULL: Set HEAD->prev = NN
   c) Set HEAD = NN

2. DLL_INSERT_END(HEAD, ITEM)
   a) Allocate NN; Set NN->data = ITEM, NN->next = NULL
   b) If HEAD == NULL: Set NN->prev = NULL, HEAD = NN and Exit
   c) Set PTR = HEAD; While PTR->next != NULL: PTR = PTR->next
   d) Set PTR->next = NN, NN->prev = PTR

3. DLL_INSERT_POS(HEAD, ITEM, POS)
   a) If POS == 1: Call DLL_INSERT_BEG(HEAD, ITEM) and Exit
   b) Set PTR = HEAD; For I = 1 to POS - 2:
          If PTR == NULL: Print "Invalid Position" and Exit
          PTR = PTR->next
   c) If PTR == NULL: Print "Invalid Position" and Exit
   d) Allocate NN; Set NN->data = ITEM, NN->next = PTR->next, NN->prev = PTR
   e) If PTR->next != NULL: Set PTR->next->prev = NN
   f) Set PTR->next = NN

4. DLL_DELETE_BEG(HEAD)
   a) If HEAD == NULL: Print "UNDERFLOW" and Exit
   b) Set TEMP = HEAD, HEAD = HEAD->next
   c) If HEAD != NULL: Set HEAD->prev = NULL
   d) free(TEMP)

5. DLL_DELETE_END(HEAD)
   a) If HEAD == NULL: Print "UNDERFLOW" and Exit
   b) If HEAD->next == NULL: free(HEAD); HEAD = NULL and Exit
   c) Set PTR = HEAD; While PTR->next != NULL: PTR = PTR->next
   d) Set PTR->prev->next = NULL; free(PTR)

6. DLL_DELETE_VAL(HEAD, KEY)
   a) Set PTR = HEAD; While PTR != NULL and PTR->data != KEY: PTR = PTR->next
   b) If PTR == NULL: Print "Not Found" and Exit
   c) If PTR == HEAD: Call DLL_DELETE_BEG(HEAD) and Exit
   d) Set PTR->prev->next = PTR->next
   e) If PTR->next != NULL: Set PTR->next->prev = PTR->prev
   f) free(PTR)

7. DLL_TRAVERSE(HEAD)
   a) Forward: Set PTR = HEAD; While PTR != NULL: Print PTR->data; PTR = PTR->next

8. DLL_SEARCH(HEAD, KEY)
   a) Set PTR = HEAD, POS = 1
   b) While PTR != NULL: If PTR->data == KEY Return POS; PTR = PTR->next; POS++
   c) Return -1
```

### Complete C Example (DLL)
```c
#include <stdio.h>
#include <stdlib.h>

struct DNode { int data; struct DNode *prev, *next; };

struct DNode* newDNode(int val) {
    struct DNode *nn = (struct DNode*)malloc(sizeof(struct DNode));
    nn->data = val; nn->prev = nn->next = NULL;
    return nn;
}

struct DNode* dllInsertBeg(struct DNode *head, int val) {
    struct DNode *nn = newDNode(val);
    nn->next = head;
    if (head) head->prev = nn;
    return nn;
}

struct DNode* dllInsertEnd(struct DNode *head, int val) {
    struct DNode *nn = newDNode(val);
    if (!head) return nn;
    struct DNode *p = head;
    while (p->next) p = p->next;
    p->next = nn; nn->prev = p;
    return head;
}

struct DNode* dllDeleteVal(struct DNode *head, int key) {
    struct DNode *p = head;
    while (p && p->data != key) p = p->next;
    if (!p) return head;
    if (p == head) { head = head->next; if (head) head->prev = NULL; free(p); return head; }
    p->prev->next = p->next;
    if (p->next) p->next->prev = p->prev;
    free(p);
    return head;
}

void dllTraverse(struct DNode *head) {
    while (head) { printf("%d <-> ", head->data); head = head->next; }
    printf("NULL\n");
}

int main() {
    struct DNode *head = NULL;
    head = dllInsertBeg(head, 20);
    head = dllInsertBeg(head, 10);
    head = dllInsertEnd(head, 30);
    dllTraverse(head);             // 10 <-> 20 <-> 30 <-> NULL
    head = dllDeleteVal(head, 20);
    dllTraverse(head);             // 10 <-> 30 <-> NULL
    return 0;
}
```

---

## 5. Circular Linked List (CLL) — Complete Algorithms & C Example

### Pseudocode (All 8 Operations)
```text
1. CLL_INSERT_BEG(HEAD, ITEM)
   a) Allocate NN; Set NN->data = ITEM
   b) If HEAD == NULL: Set NN->next = NN, HEAD = NN and Exit
   c) Set PTR = HEAD; While PTR->next != HEAD: PTR = PTR->next
   d) Set NN->next = HEAD, PTR->next = NN, HEAD = NN

2. CLL_INSERT_END(HEAD, ITEM)
   a) Allocate NN; Set NN->data = ITEM
   b) If HEAD == NULL: Set NN->next = NN, HEAD = NN and Exit
   c) Set PTR = HEAD; While PTR->next != HEAD: PTR = PTR->next
   d) Set PTR->next = NN, NN->next = HEAD

3. CLL_INSERT_POS(HEAD, ITEM, POS)
   a) If POS == 1: Call CLL_INSERT_BEG(HEAD, ITEM) and Exit
   b) Set PTR = HEAD; For I = 1 to POS - 2:
          PTR = PTR->next
          If PTR == HEAD: Print "Invalid Position" and Exit
   c) Allocate NN; Set NN->data = ITEM, NN->next = PTR->next, PTR->next = NN

4. CLL_DELETE_BEG(HEAD)
   a) If HEAD == NULL: Print "UNDERFLOW" and Exit
   b) If HEAD->next == HEAD: free(HEAD); HEAD = NULL and Exit
   c) Set PTR = HEAD; While PTR->next != HEAD: PTR = PTR->next
   d) Set TEMP = HEAD, HEAD = HEAD->next, PTR->next = HEAD; free(TEMP)

5. CLL_DELETE_END(HEAD)
   a) If HEAD == NULL: Print "UNDERFLOW" and Exit
   b) If HEAD->next == HEAD: free(HEAD); HEAD = NULL and Exit
   c) Set PTR = HEAD; While PTR->next->next != HEAD: PTR = PTR->next
   d) Set TEMP = PTR->next, PTR->next = HEAD; free(TEMP)

6. CLL_DELETE_VAL(HEAD, KEY)
   a) If HEAD == NULL: Return
   b) If HEAD->data == KEY: Call CLL_DELETE_BEG(HEAD) and Exit
   c) Set PTR = HEAD; While PTR->next != HEAD and PTR->next->data != KEY: PTR = PTR->next
   d) If PTR->next->data == KEY: TEMP = PTR->next; PTR->next = TEMP->next; free(TEMP)

7. CLL_TRAVERSE(HEAD)
   a) If HEAD == NULL: Return
   b) Set PTR = HEAD; Do { Print PTR->data; PTR = PTR->next; } While PTR != HEAD

8. CLL_SEARCH(HEAD, KEY)
   a) If HEAD == NULL: Return -1
   b) Set PTR = HEAD, POS = 1
   c) Do { If PTR->data == KEY Return POS; PTR = PTR->next; POS++; } While PTR != HEAD
   d) Return -1
```

### Complete C Example (CLL)
```c
#include <stdio.h>
#include <stdlib.h>

struct Node { int data; struct Node *next; };

struct Node* cllInsertEnd(struct Node *head, int val) {
    struct Node *nn = (struct Node*)malloc(sizeof(struct Node));
    nn->data = val;
    if (!head) { nn->next = nn; return nn; }
    struct Node *p = head;
    while (p->next != head) p = p->next;
    p->next = nn; nn->next = head;
    return head;
}

struct Node* cllDeleteBeg(struct Node *head) {
    if (!head) return NULL;
    if (head->next == head) { free(head); return NULL; }
    struct Node *p = head;
    while (p->next != head) p = p->next;
    struct Node *t = head;
    head = head->next; p->next = head; free(t);
    return head;
}

void cllTraverse(struct Node *head) {
    if (!head) return;
    struct Node *p = head;
    do { printf("%d -> ", p->data); p = p->next; } while (p != head);
    printf("(HEAD)\n");
}

int main() {
    struct Node *head = NULL;
    head = cllInsertEnd(head, 10); head = cllInsertEnd(head, 20); head = cllInsertEnd(head, 30);
    cllTraverse(head);       // 10 -> 20 -> 30 -> (HEAD)
    head = cllDeleteBeg(head);
    cllTraverse(head);       // 20 -> 30 -> (HEAD)
    return 0;
}
```

---

## 6. Circular Doubly Linked List (CDLL) — Complete Algorithms & C Example

### Pseudocode (All 8 Operations)
*(Here `LAST = HEAD->prev` is always accessible in $O(1)$ without looping!)*
```text
1. CDLL_INSERT_BEG(HEAD, ITEM)
   a) Allocate NN; Set NN->data = ITEM
   b) If HEAD == NULL: Set NN->next = NN, NN->prev = NN, HEAD = NN and Exit
   c) Set LAST = HEAD->prev
   d) Set NN->next = HEAD, NN->prev = LAST, LAST->next = NN, HEAD->prev = NN, HEAD = NN

2. CDLL_INSERT_END(HEAD, ITEM)
   a) Allocate NN; Set NN->data = ITEM
   b) If HEAD == NULL: Set NN->next = NN, NN->prev = NN, HEAD = NN and Exit
   c) Set LAST = HEAD->prev
   d) Set NN->next = HEAD, NN->prev = LAST, LAST->next = NN, HEAD->prev = NN

3. CDLL_INSERT_POS(HEAD, ITEM, POS)
   a) If POS == 1: Call CDLL_INSERT_BEG(HEAD, ITEM) and Exit
   b) Set PTR = HEAD; For I = 1 to POS - 2:
          PTR = PTR->next; If PTR == HEAD: Print "Invalid Position" and Exit
   c) Allocate NN; Set NN->data = ITEM, NN->next = PTR->next, NN->prev = PTR
   d) Set PTR->next->prev = NN, PTR->next = NN

4. CDLL_DELETE_BEG(HEAD)
   a) If HEAD == NULL: Print "UNDERFLOW" and Exit
   b) If HEAD->next == HEAD: free(HEAD); HEAD = NULL and Exit
   c) Set LAST = HEAD->prev, TEMP = HEAD, HEAD = HEAD->next
   d) Set HEAD->prev = LAST, LAST->next = HEAD; free(TEMP)

5. CDLL_DELETE_END(HEAD)
   a) If HEAD == NULL: Print "UNDERFLOW" and Exit
   b) If HEAD->next == HEAD: free(HEAD); HEAD = NULL and Exit
   c) Set LAST = HEAD->prev
   d) Set LAST->prev->next = HEAD, HEAD->prev = LAST->prev; free(LAST)

6. CDLL_DELETE_VAL(HEAD, KEY)
   a) If HEAD == NULL: Return
   b) Set PTR = HEAD; Do { If PTR->data == KEY Break; PTR = PTR->next; } While PTR != HEAD
   c) If PTR->data != KEY: Print "Not Found" and Exit
   d) If PTR == HEAD: Call CDLL_DELETE_BEG(HEAD) and Exit
   e) Set PTR->prev->next = PTR->next, PTR->next->prev = PTR->prev; free(PTR)

7. CDLL_TRAVERSE(HEAD)
   a) If HEAD == NULL: Return
   b) Set PTR = HEAD; Do { Print PTR->data; PTR = PTR->next; } While PTR != HEAD

8. CDLL_SEARCH(HEAD, KEY)
   a) If HEAD == NULL: Return -1
   b) Set PTR = HEAD, POS = 1
   c) Do { If PTR->data == KEY Return POS; PTR = PTR->next; POS++; } While PTR != HEAD
   d) Return -1
```

### Complete C Example (CDLL)
```c
#include <stdio.h>
#include <stdlib.h>

struct DNode { int data; struct DNode *prev, *next; };

struct DNode* cdllInsertEnd(struct DNode *head, int val) {
    struct DNode *nn = (struct DNode*)malloc(sizeof(struct DNode));
    nn->data = val;
    if (!head) { nn->next = nn->prev = nn; return nn; }
    struct DNode *last = head->prev;
    nn->next = head; nn->prev = last;
    last->next = nn; head->prev = nn;
    return head;
}

struct DNode* cdllDeleteEnd(struct DNode *head) {
    if (!head) return NULL;
    if (head->next == head) { free(head); return NULL; }
    struct DNode *last = head->prev;
    last->prev->next = head;
    head->prev = last->prev;
    free(last);
    return head;
}

void cdllTraverse(struct DNode *head) {
    if (!head) return;
    struct DNode *p = head;
    do { printf("%d <-> ", p->data); p = p->next; } while (p != head);
    printf("(HEAD)\n");
}

int main() {
    struct DNode *head = NULL;
    head = cdllInsertEnd(head, 10); head = cdllInsertEnd(head, 20); head = cdllInsertEnd(head, 30);
    cdllTraverse(head);       // 10 <-> 20 <-> 30 <-> (HEAD)
    head = cdllDeleteEnd(head);
    cdllTraverse(head);       // 10 <-> 20 <-> (HEAD)
    return 0;
}
```

### Important Notes
- Always check `malloc() == NULL` before using a new node and call `free()` after unlinking a node.
- In **CDLL**, inserting/deleting at **both** beginning and end takes **$O(1)$** time because `HEAD->prev` gives `LAST` directly.

---

## 7. Application: Addition of Polynomials Using Linked Lists

### Definition & Node Structure
A polynomial like $5x^3 + 4x^2 + 2x^0$ can be stored as a linked list where each node holds `coeff` (coefficient), `exp` (exponent), and `next`:
```c
struct Poly {
    int coeff, exp;
    struct Poly *next;
};
```

### Pseudocode (Adding Two Polynomials `P1` and `P2` in Descending Order of `exp`)
```text
Algorithm ADD_POLY(P1, P2)
1. Create empty result list RES = NULL
2. While P1 != NULL and P2 != NULL:
   a) If P1->exp == P2->exp:
          SUM = P1->coeff + P2->coeff
          If SUM != 0, append (SUM, P1->exp) to RES
          Move P1 = P1->next, P2 = P2->next
   b) Else if P1->exp > P2->exp:
          Append (P1->coeff, P1->exp) to RES
          Move P1 = P1->next
   c) Else:
          Append (P2->coeff, P2->exp) to RES
          Move P2 = P2->next
3. Append remaining terms of P1 (if any) and P2 (if any) to RES
4. Return RES
```

### Example
- $P_1 = 5x^3 + 4x^2 + 2$
- $P_2 = 3x^3 + 2x + 1$
- $P_1 + P_2 = (5+3)x^3 + 4x^2 + 2x + (2+1) = \mathbf{8x^3 + 4x^2 + 2x + 3}$

---

## Exam Question Bank (Unit 4 — 27% Weightage)

### MCQs (1 Mark Each)
1. Which pointer of the last node in a **Circular Linked List** points back to the first node?
   a) `prev` &nbsp; b) **`next`** &nbsp; c) `head` &nbsp; d) `NULL`
   **Ans:** b) `next`
2. Time complexity to insert a new node at the **beginning** of a Singly Linked List is:
   a) **$O(1)$** &nbsp; b) $O(n)$ &nbsp; c) $O(\log n)$ &nbsp; d) $O(n^2)$
   **Ans:** a) $O(1)$
3. Each node in a Doubly Linked List contains how many pointers?
   a) 1 &nbsp; b) **2** &nbsp; c) 3 &nbsp; d) 0
   **Ans:** b) 2 (`prev` and `next`)
4. Which function in C is used to deallocate memory of a deleted node?
   a) `malloc()` &nbsp; b) `calloc()` &nbsp; c) **`free()`** &nbsp; d) `delete()`
   **Ans:** c) `free()`

### 1 Mark Questions
- **Q1. What is a Linked List?**
  > **Ans:** A linear data structure of dynamically allocated nodes connected via pointers (`next`), where `HEAD` points to the first node and the last node points to `NULL`.
- **Q2. What is the advantage of a Circular Linked List?**
  > **Ans:** Any node can be reached starting from any other node in the list, and round-robin scheduling can cycle continuously without resetting to `NULL`.

### 2 Marks Questions
- **Q1. Differentiate between Singly Linked List and Doubly Linked List.**
  > **Ans:** SLL has 1 pointer (`next`) per node and allows only forward traversal; DLL has 2 pointers (`prev`, `next`) per node and allows bidirectional traversal at the cost of extra memory.
- **Q2. Why is insertion/deletion faster in a Linked List than an Array?**
  > **Ans:** Linked lists only update pointer links ($O(1)$ once at position) instead of shifting subsequent elements in contiguous memory ($O(n)$ in arrays).

### 3 Marks Questions
- **Q1. Compare Arrays and Linked Lists on any 4 parameters.**
  > **Ans:** *(Present the comparison table from Section 1: Memory Allocation, Access Time, Insertion/Deletion, Memory Overhead.)*

### 4 Marks Questions
- **Q1. Write pseudocode to insert a node at the beginning and at the end of a Singly Linked List.**
  > **Ans:**
  > ```text
  > Algorithm INSERT_BEG(HEAD, ITEM)
  > 1. Allocate NEWNODE using malloc
  > 2. If NEWNODE == NULL, Print "OVERFLOW" and Exit
  > 3. Set NEWNODE->data = ITEM
  > 4. Set NEWNODE->next = HEAD
  > 5. Set HEAD = NEWNODE
  > 6. Exit
  >
  > Algorithm INSERT_END(HEAD, ITEM)
  > 1. Allocate NEWNODE; Set NEWNODE->data = ITEM, NEWNODE->next = NULL
  > 2. If HEAD == NULL: Set HEAD = NEWNODE and Exit
  > 3. Set PTR = HEAD
  > 4. While PTR->next != NULL: Set PTR = PTR->next
  > 5. Set PTR->next = NEWNODE
  > 6. Exit
  > ```

### 5 Marks Questions
- **Q1. Write a C program to implement Singly Linked List insertion at beginning, deletion of a given key, and traversal.**
  > **Ans:**
  > ```c
  > #include <stdio.h>
  > #include <stdlib.h>
  >
  > struct Node {
  >     int data;
  >     struct Node *next;
  > };
  >
  > struct Node* insertBeg(struct Node *head, int val) {
  >     struct Node *nn = (struct Node*)malloc(sizeof(struct Node));
  >     nn->data = val;
  >     nn->next = head;
  >     return nn;
  > }
  >
  > struct Node* deleteKey(struct Node *head, int key) {
  >     if (head == NULL) return NULL;
  >     if (head->data == key) {
  >         struct Node *temp = head;
  >         head = head->next;
  >         free(temp);
  >         return head;
  >     }
  >     struct Node *ptr = head;
  >     while (ptr->next != NULL && ptr->next->data != key)
  >         ptr = ptr->next;
  >     if (ptr->next != NULL) {
  >         struct Node *temp = ptr->next;
  >         ptr->next = temp->next;
  >         free(temp);
  >     }
  >     return head;
  > }
  >
  > void display(struct Node *head) {
  >     while (head != NULL) {
  >         printf("%d -> ", head->data);
  >         head = head->next;
  >     }
  >     printf("NULL\n");
  > }
  >
  > int main() {
  >     struct Node *head = NULL;
  >     head = insertBeg(head, 30);
  >     head = insertBeg(head, 20);
  >     head = insertBeg(head, 10);
  >     display(head);            // 10 -> 20 -> 30 -> NULL
  >     head = deleteKey(head, 20);
  >     display(head);            // 10 -> 30 -> NULL
  >     return 0;
  > }
  > ```
- **Q2. Explain how Polynomial Addition is performed using Linked Lists with node structure, algorithm, and an example.**
  > **Ans:**
  > **Node Structure:** `struct Poly { int coeff, exp; struct Poly *next; };`
  > ```text
  > Algorithm ADD_POLY(P1, P2)
  > 1. Create empty result list RES = NULL
  > 2. While P1 != NULL and P2 != NULL:
  >    a) If P1->exp == P2->exp:
  >           SUM = P1->coeff + P2->coeff
  >           If SUM != 0, append (SUM, P1->exp) to RES
  >           P1 = P1->next; P2 = P2->next
  >    b) Else if P1->exp > P2->exp:
  >           Append (P1->coeff, P1->exp) to RES; P1 = P1->next
  >    c) Else:
  >           Append (P2->coeff, P2->exp) to RES; P2 = P2->next
  > 3. Append remaining terms of P1 and P2 to RES
  > 4. Return RES
  > ```
  > **Example:** $(5x^3 + 4x^2 + 2) + (3x^3 + 2x + 1) = \mathbf{8x^3 + 4x^2 + 2x + 3}$.
