# Unit 4: Linked Lists

> **Subject:** Data Structures Using C (`MTCA23101`) — MCA I Semester 1
> **Teaching Hours:** 12 Hrs | **Module Weightage:** **27%** (~16 Marks in 60-Mark TEE) | **Course Outcome:** `CO-4`

---

## 1. Linked Lists: Definition & Comparison with Arrays

### Definition
A **Linked List** is a dynamic, linear data structure made of **nodes** connected by pointers. Each node stores **data** and the **memory address (`next` / `prev`)** of the next (or previous) node. The entry point is **`HEAD`**, and the last node points to **`NULL`** (in linear lists) or back to **`HEAD`** (in circular lists).

### Diagram
```text
HEAD -> [ 10 | * ] -> [ 20 | * ] -> [ 30 | NULL ]
```

### Comparison: Array vs. Linked List
| Feature | Array | Linked List |
|---|---|---|
| **Memory Allocation** | Static (contiguous, fixed size) | **Dynamic** (non-contiguous via `malloc`) |
| **Access Time** | $O(1)$ random access (`A[i]`) | $O(n)$ sequential access |
| **Insertion / Deletion** | Slow $O(n)$ (requires shifting) | Fast $O(1)$ once position pointer is known |
| **Memory Overhead** | None | Extra memory for `next` / `prev` pointer(s) |
| **Binary Search** | Efficient $O(\log n)$ | Not efficient |

### Advantages & Disadvantages
| Advantages | Disadvantages |
|---|---|
| Dynamic size; grows/shrinks at runtime | Extra memory per node for pointer(s) |
| $O(1)$ insertion/deletion without shifting | No $O(1)$ random access (must traverse from `HEAD`) |

---

## 2. Types of Linked Lists (Overview)

1. **Singly Linked List (SLL):** Each node has `data` and 1 pointer (`next`). Traversal is **1-way (forward only)**; `LAST->next = NULL`.
2. **Doubly Linked List (DLL):** Each node has 2 pointers (`prev`, `next`) and `data`. Traversal is **2-way (forward & backward)**; `HEAD->prev = NULL`, `LAST->next = NULL`.
3. **Circular Linked List (CLL):** Like SLL, except `LAST->next = HEAD` (forms a closed loop, no `NULL`).
4. **Circular Doubly Linked List (CDLL):** Combines DLL and CLL (`LAST->next = HEAD` and `HEAD->prev = LAST`, no `NULL` pointers).

---

## 3. Singly Linked List (SLL)

### Definition
A **Singly Linked List (SLL)** is a one-way linked list where each node contains `data` and a `next` pointer to the next node, and the last node's `next` is `NULL`.

### Syntax
```c
struct Node {
    int data;
    struct Node *next;
};
```

### Diagram
```text
HEAD -> [10 | *] -> [20 | *] -> [30 | NULL]
```

### Algorithms (All 8 Operations)
```text
1. Insert at Beginning — SLL_INSERT_BEG(HEAD, ITEM)
   a) Allocate NN; Set NN->data = ITEM, NN->next = HEAD
   b) Set HEAD = NN

2. Insert at End — SLL_INSERT_END(HEAD, ITEM)
   a) Allocate NN; Set NN->data = ITEM, NN->next = NULL
   b) If HEAD == NULL: Set HEAD = NN and Exit
   c) Set PTR = HEAD; While PTR->next != NULL: PTR = PTR->next
   d) Set PTR->next = NN

3. Insert at Position — SLL_INSERT_POS(HEAD, ITEM, POS)   // 1-based
   a) If POS == 1: Call SLL_INSERT_BEG(HEAD, ITEM) and Exit
   b) Set PTR = HEAD; For I = 1 to POS - 2:
          If PTR == NULL: Print "Invalid Position" and Exit
          PTR = PTR->next
   c) If PTR == NULL: Print "Invalid Position" and Exit
   d) Allocate NN; Set NN->data = ITEM, NN->next = PTR->next, PTR->next = NN

4. Delete from Beginning — SLL_DELETE_BEG(HEAD)
   a) If HEAD == NULL: Print "UNDERFLOW" and Exit
   b) Set TEMP = HEAD, HEAD = HEAD->next; free(TEMP)

5. Delete from End — SLL_DELETE_END(HEAD)
   a) If HEAD == NULL: Print "UNDERFLOW" and Exit
   b) If HEAD->next == NULL: free(HEAD); HEAD = NULL and Exit
   c) Set PTR = HEAD; While PTR->next->next != NULL: PTR = PTR->next
   d) free(PTR->next); Set PTR->next = NULL

6. Delete by Value — SLL_DELETE_VAL(HEAD, KEY)
   a) If HEAD == NULL: Print "UNDERFLOW" and Exit
   b) If HEAD->data == KEY: TEMP = HEAD; HEAD = HEAD->next; free(TEMP) and Exit
   c) Set PTR = HEAD; While PTR->next != NULL and PTR->next->data != KEY: PTR = PTR->next
   d) If PTR->next != NULL: TEMP = PTR->next; PTR->next = TEMP->next; free(TEMP)
      Else: Print "Value Not Found"

7. Traversal — SLL_TRAVERSE(HEAD)
   a) Set PTR = HEAD; While PTR != NULL: Print PTR->data; PTR = PTR->next

8. Searching — SLL_SEARCH(HEAD, KEY)
   a) Set PTR = HEAD, POS = 1
   b) While PTR != NULL:
          If PTR->data == KEY: Return POS
          PTR = PTR->next; POS = POS + 1
   c) Return -1
```

### Code (All 8 Operations in C)
```c
#include <stdio.h>
#include <stdlib.h>

struct Node { int data; struct Node *next; };

struct Node* createNode(int val) {
    struct Node *nn = (struct Node*)malloc(sizeof(struct Node));
    nn->data = val; nn->next = NULL;
    return nn;
}

// 1. Insert at Beginning
struct Node* insertBeg(struct Node *head, int val) {
    struct Node *nn = createNode(val);
    nn->next = head;
    return nn;
}

// 2. Insert at End
struct Node* insertEnd(struct Node *head, int val) {
    struct Node *nn = createNode(val);
    if (!head) return nn;
    struct Node *p = head;
    while (p->next) p = p->next;
    p->next = nn;
    return head;
}

// 3. Insert at Position (1-based)
struct Node* insertPos(struct Node *head, int val, int pos) {
    if (pos == 1) return insertBeg(head, val);
    struct Node *p = head;
    for (int i = 1; i < pos - 1 && p; i++) p = p->next;
    if (!p) { printf("Invalid position\n"); return head; }
    struct Node *nn = createNode(val);
    nn->next = p->next; p->next = nn;
    return head;
}

// 4. Delete from Beginning
struct Node* deleteBeg(struct Node *head) {
    if (!head) { printf("Underflow\n"); return NULL; }
    struct Node *t = head; head = head->next; free(t);
    return head;
}

// 5. Delete from End
struct Node* deleteEnd(struct Node *head) {
    if (!head) { printf("Underflow\n"); return NULL; }
    if (!head->next) { free(head); return NULL; }
    struct Node *p = head;
    while (p->next->next) p = p->next;
    free(p->next); p->next = NULL;
    return head;
}

// 6. Delete by Value
struct Node* deleteVal(struct Node *head, int key) {
    if (!head) { printf("Underflow\n"); return NULL; }
    if (head->data == key) return deleteBeg(head);
    struct Node *p = head;
    while (p->next && p->next->data != key) p = p->next;
    if (p->next) { struct Node *t = p->next; p->next = t->next; free(t); }
    else printf("Value %d not found\n", key);
    return head;
}

// 7. Traversal
void traverse(struct Node *head) {
    while (head) { printf("%d -> ", head->data); head = head->next; }
    printf("NULL\n");
}

// 8. Searching
int search(struct Node *head, int key) {
    for (int pos = 1; head; head = head->next, pos++)
        if (head->data == key) return pos;
    return -1;
}

int main() {
    struct Node *head = NULL;
    head = insertBeg(head, 10);
    head = insertEnd(head, 30);
    head = insertPos(head, 20, 2);
    traverse(head);                                 // 10 -> 20 -> 30 -> NULL
    printf("20 at pos: %d\n", search(head, 20));    // 2
    head = deleteBeg(head);
    head = deleteEnd(head);
    head = deleteVal(head, 20);
    traverse(head);                                 // NULL
    return 0;
}
```

### Important Points
- `insertBeg()` and `deleteBeg()` take **$O(1)$** time; `insertEnd()` and `deleteEnd()` take **$O(n)$** without a tail pointer.

---

## 4. Doubly Linked List (DLL)

### Definition
A **Doubly Linked List (DLL)** is a two-way linked list where each node stores `prev` (address of previous node), `data`, and `next` (address of next node), allowing both forward and backward traversal.

### Syntax
```c
struct DNode {
    int data;
    struct DNode *prev, *next;
};
```

### Diagram
```text
NULL <- [prev | 10 | next] <==> [prev | 20 | next] <==> [prev | 30 | next] -> NULL
```

### Algorithms (All 8 Operations)
```text
1. Insert at Beginning — DLL_INSERT_BEG(HEAD, ITEM)
   a) Allocate NN; Set NN->data = ITEM, NN->prev = NULL, NN->next = HEAD
   b) If HEAD != NULL: Set HEAD->prev = NN
   c) Set HEAD = NN

2. Insert at End — DLL_INSERT_END(HEAD, ITEM)
   a) Allocate NN; Set NN->data = ITEM, NN->next = NULL
   b) If HEAD == NULL: Set NN->prev = NULL, HEAD = NN and Exit
   c) Set PTR = HEAD; While PTR->next != NULL: PTR = PTR->next
   d) Set PTR->next = NN, NN->prev = PTR

3. Insert at Position — DLL_INSERT_POS(HEAD, ITEM, POS)
   a) If POS == 1: Call DLL_INSERT_BEG(HEAD, ITEM) and Exit
   b) Set PTR = HEAD; For I = 1 to POS - 2:
          If PTR == NULL: Print "Invalid Position" and Exit
          PTR = PTR->next
   c) If PTR == NULL: Print "Invalid Position" and Exit
   d) Allocate NN; Set NN->data = ITEM, NN->next = PTR->next, NN->prev = PTR
   e) If PTR->next != NULL: Set PTR->next->prev = NN
   f) Set PTR->next = NN

4. Delete from Beginning — DLL_DELETE_BEG(HEAD)
   a) If HEAD == NULL: Print "UNDERFLOW" and Exit
   b) Set TEMP = HEAD, HEAD = HEAD->next
   c) If HEAD != NULL: Set HEAD->prev = NULL
   d) free(TEMP)

5. Delete from End — DLL_DELETE_END(HEAD)
   a) If HEAD == NULL: Print "UNDERFLOW" and Exit
   b) If HEAD->next == NULL: free(HEAD); HEAD = NULL and Exit
   c) Set PTR = HEAD; While PTR->next != NULL: PTR = PTR->next
   d) Set PTR->prev->next = NULL; free(PTR)

6. Delete by Value — DLL_DELETE_VAL(HEAD, KEY)
   a) Set PTR = HEAD; While PTR != NULL and PTR->data != KEY: PTR = PTR->next
   b) If PTR == NULL: Print "Not Found" and Exit
   c) If PTR == HEAD: Call DLL_DELETE_BEG(HEAD) and Exit
   d) Set PTR->prev->next = PTR->next
   e) If PTR->next != NULL: Set PTR->next->prev = PTR->prev
   f) free(PTR)

7. Traversal — DLL_TRAVERSE(HEAD)
   a) Set PTR = HEAD; While PTR != NULL: Print PTR->data; PTR = PTR->next

8. Searching — DLL_SEARCH(HEAD, KEY)
   a) Set PTR = HEAD, POS = 1
   b) While PTR != NULL: If PTR->data == KEY Return POS; PTR = PTR->next; POS++
   c) Return -1
```

### Code (All 8 Operations in C)
```c
#include <stdio.h>
#include <stdlib.h>

struct DNode { int data; struct DNode *prev, *next; };

struct DNode* newDNode(int val) {
    struct DNode *nn = (struct DNode*)malloc(sizeof(struct DNode));
    nn->data = val; nn->prev = nn->next = NULL;
    return nn;
}

// 1. Insert at Beginning
struct DNode* dllInsertBeg(struct DNode *head, int val) {
    struct DNode *nn = newDNode(val);
    nn->next = head;
    if (head) head->prev = nn;
    return nn;
}

// 2. Insert at End
struct DNode* dllInsertEnd(struct DNode *head, int val) {
    struct DNode *nn = newDNode(val);
    if (!head) return nn;
    struct DNode *p = head;
    while (p->next) p = p->next;
    p->next = nn; nn->prev = p;
    return head;
}

// 3. Insert at Position (1-based)
struct DNode* dllInsertPos(struct DNode *head, int val, int pos) {
    if (pos == 1) return dllInsertBeg(head, val);
    struct DNode *p = head;
    for (int i = 1; i < pos - 1 && p; i++) p = p->next;
    if (!p) { printf("Invalid position\n"); return head; }
    struct DNode *nn = newDNode(val);
    nn->next = p->next; nn->prev = p;
    if (p->next) p->next->prev = nn;
    p->next = nn;
    return head;
}

// 4. Delete from Beginning
struct DNode* dllDeleteBeg(struct DNode *head) {
    if (!head) { printf("Underflow\n"); return NULL; }
    struct DNode *t = head;
    head = head->next;
    if (head) head->prev = NULL;
    free(t);
    return head;
}

// 5. Delete from End
struct DNode* dllDeleteEnd(struct DNode *head) {
    if (!head) { printf("Underflow\n"); return NULL; }
    if (!head->next) { free(head); return NULL; }
    struct DNode *p = head;
    while (p->next) p = p->next;
    p->prev->next = NULL;
    free(p);
    return head;
}

// 6. Delete by Value
struct DNode* dllDeleteVal(struct DNode *head, int key) {
    struct DNode *p = head;
    while (p && p->data != key) p = p->next;
    if (!p) { printf("Value %d not found\n", key); return head; }
    if (p == head) return dllDeleteBeg(head);
    p->prev->next = p->next;
    if (p->next) p->next->prev = p->prev;
    free(p);
    return head;
}

// 7. Traversal
void dllTraverse(struct DNode *head) {
    while (head) { printf("%d <-> ", head->data); head = head->next; }
    printf("NULL\n");
}

// 8. Searching
int dllSearch(struct DNode *head, int key) {
    for (int pos = 1; head; head = head->next, pos++)
        if (head->data == key) return pos;
    return -1;
}

int main() {
    struct DNode *head = NULL;
    head = dllInsertBeg(head, 10);
    head = dllInsertEnd(head, 30);
    head = dllInsertPos(head, 20, 2);
    dllTraverse(head);                                  // 10 <-> 20 <-> 30 <-> NULL
    printf("30 at pos: %d\n", dllSearch(head, 30));     // 3
    head = dllDeleteBeg(head);
    head = dllDeleteEnd(head);
    head = dllDeleteVal(head, 20);
    dllTraverse(head);                                  // NULL
    return 0;
}
```

### Advantages & Disadvantages
| Advantages | Disadvantages |
|---|---|
| Bidirectional traversal; $O(1)$ deletion given node pointer | Extra `prev` pointer per node increases memory usage |

---

## 5. Circular Linked List (CLL)

### Definition
A **Circular Linked List (CLL)** is a singly linked list in which the `next` pointer of the last node points back to **`HEAD`** instead of `NULL`, forming a continuous circle.

### Syntax
```c
struct Node {
    int data;
    struct Node *next; // LAST->next == HEAD
};
```

### Diagram
```text
HEAD -> [10 | *] -> [20 | *] -> [30 | *] --+
  ^                                        |
  +----------------------------------------+
```

### Algorithms (All 8 Operations)
```text
1. Insert at Beginning — CLL_INSERT_BEG(HEAD, ITEM)
   a) Allocate NN; Set NN->data = ITEM
   b) If HEAD == NULL: Set NN->next = NN, HEAD = NN and Exit
   c) Set PTR = HEAD; While PTR->next != HEAD: PTR = PTR->next
   d) Set NN->next = HEAD, PTR->next = NN, HEAD = NN

2. Insert at End — CLL_INSERT_END(HEAD, ITEM)
   a) Allocate NN; Set NN->data = ITEM
   b) If HEAD == NULL: Set NN->next = NN, HEAD = NN and Exit
   c) Set PTR = HEAD; While PTR->next != HEAD: PTR = PTR->next
   d) Set PTR->next = NN, NN->next = HEAD

3. Insert at Position — CLL_INSERT_POS(HEAD, ITEM, POS)
   a) If POS == 1: Call CLL_INSERT_BEG(HEAD, ITEM) and Exit
   b) Set PTR = HEAD; For I = 1 to POS - 2:
          PTR = PTR->next
          If PTR == HEAD: Print "Invalid Position" and Exit
   c) Allocate NN; Set NN->data = ITEM, NN->next = PTR->next, PTR->next = NN

4. Delete from Beginning — CLL_DELETE_BEG(HEAD)
   a) If HEAD == NULL: Print "UNDERFLOW" and Exit
   b) If HEAD->next == HEAD: free(HEAD); HEAD = NULL and Exit
   c) Set PTR = HEAD; While PTR->next != HEAD: PTR = PTR->next
   d) Set TEMP = HEAD, HEAD = HEAD->next, PTR->next = HEAD; free(TEMP)

5. Delete from End — CLL_DELETE_END(HEAD)
   a) If HEAD == NULL: Print "UNDERFLOW" and Exit
   b) If HEAD->next == HEAD: free(HEAD); HEAD = NULL and Exit
   c) Set PTR = HEAD; While PTR->next->next != HEAD: PTR = PTR->next
   d) Set TEMP = PTR->next, PTR->next = HEAD; free(TEMP)

6. Delete by Value — CLL_DELETE_VAL(HEAD, KEY)
   a) If HEAD == NULL: Print "UNDERFLOW" and Exit
   b) If HEAD->data == KEY: Call CLL_DELETE_BEG(HEAD) and Exit
   c) Set PTR = HEAD; While PTR->next != HEAD and PTR->next->data != KEY: PTR = PTR->next
   d) If PTR->next->data == KEY: TEMP = PTR->next; PTR->next = TEMP->next; free(TEMP)

7. Traversal — CLL_TRAVERSE(HEAD)
   a) If HEAD == NULL: Return
   b) Set PTR = HEAD; Do { Print PTR->data; PTR = PTR->next; } While PTR != HEAD

8. Searching — CLL_SEARCH(HEAD, KEY)
   a) If HEAD == NULL: Return -1
   b) Set PTR = HEAD, POS = 1
   c) Do { If PTR->data == KEY Return POS; PTR = PTR->next; POS++; } While PTR != HEAD
   d) Return -1
```

### Code (All 8 Operations in C)
```c
#include <stdio.h>
#include <stdlib.h>

struct Node { int data; struct Node *next; };

struct Node* createCNode(int val) {
    struct Node *nn = (struct Node*)malloc(sizeof(struct Node));
    nn->data = val; nn->next = nn;
    return nn;
}

// 1. Insert at Beginning
struct Node* cllInsertBeg(struct Node *head, int val) {
    struct Node *nn = createCNode(val);
    if (!head) return nn;
    struct Node *p = head;
    while (p->next != head) p = p->next;
    nn->next = head; p->next = nn;
    return nn;
}

// 2. Insert at End
struct Node* cllInsertEnd(struct Node *head, int val) {
    struct Node *nn = createCNode(val);
    if (!head) return nn;
    struct Node *p = head;
    while (p->next != head) p = p->next;
    p->next = nn; nn->next = head;
    return head;
}

// 3. Insert at Position (1-based)
struct Node* cllInsertPos(struct Node *head, int val, int pos) {
    if (pos == 1) return cllInsertBeg(head, val);
    if (!head) { printf("Invalid position\n"); return NULL; }
    struct Node *p = head;
    for (int i = 1; i < pos - 1; i++) {
        p = p->next;
        if (p == head) { printf("Invalid position\n"); return head; }
    }
    struct Node *nn = createCNode(val);
    nn->next = p->next; p->next = nn;
    return head;
}

// 4. Delete from Beginning
struct Node* cllDeleteBeg(struct Node *head) {
    if (!head) { printf("Underflow\n"); return NULL; }
    if (head->next == head) { free(head); return NULL; }
    struct Node *p = head;
    while (p->next != head) p = p->next;
    struct Node *t = head;
    head = head->next; p->next = head; free(t);
    return head;
}

// 5. Delete from End
struct Node* cllDeleteEnd(struct Node *head) {
    if (!head) { printf("Underflow\n"); return NULL; }
    if (head->next == head) { free(head); return NULL; }
    struct Node *p = head;
    while (p->next->next != head) p = p->next;
    struct Node *t = p->next;
    p->next = head; free(t);
    return head;
}

// 6. Delete by Value
struct Node* cllDeleteVal(struct Node *head, int key) {
    if (!head) { printf("Underflow\n"); return NULL; }
    if (head->data == key) return cllDeleteBeg(head);
    struct Node *p = head;
    while (p->next != head && p->next->data != key) p = p->next;
    if (p->next->data == key) {
        struct Node *t = p->next; p->next = t->next; free(t);
    } else printf("Value %d not found\n", key);
    return head;
}

// 7. Traversal
void cllTraverse(struct Node *head) {
    if (!head) { printf("Empty\n"); return; }
    struct Node *p = head;
    do { printf("%d -> ", p->data); p = p->next; } while (p != head);
    printf("(HEAD)\n");
}

// 8. Searching
int cllSearch(struct Node *head, int key) {
    if (!head) return -1;
    struct Node *p = head;
    int pos = 1;
    do {
        if (p->data == key) return pos;
        p = p->next; pos++;
    } while (p != head);
    return -1;
}

int main() {
    struct Node *head = NULL;
    head = cllInsertBeg(head, 10);
    head = cllInsertEnd(head, 30);
    head = cllInsertPos(head, 20, 2);
    cllTraverse(head);                                  // 10 -> 20 -> 30 -> (HEAD)
    printf("20 at pos: %d\n", cllSearch(head, 20));     // 2
    head = cllDeleteBeg(head);
    head = cllDeleteEnd(head);
    head = cllDeleteVal(head, 20);
    cllTraverse(head);                                  // Empty
    return 0;
}
```

### Important Points
- Ideal for **Round-Robin CPU scheduling** and circular buffers because traversal never hits `NULL`.

---

## 6. Circular Doubly Linked List (CDLL)

### Definition
A **Circular Doubly Linked List (CDLL)** combines DLL and CLL: each node has `prev` and `next`, with `LAST->next = HEAD` and `HEAD->prev = LAST` (no `NULL` pointers anywhere).

### Syntax
```c
struct DNode {
    int data;
    struct DNode *prev, *next; // HEAD->prev == LAST, LAST->next == HEAD
};
```

### Diagram
```text
  +----------------------------------------------------------+
  v                                                          |
[prev | 10 | next] <==> [prev | 20 | next] <==> [prev | 30 | next]
  ^ HEAD                                                     |
  +----------------------------------------------------------+
```

### Algorithms (All 8 Operations)
*(Here `LAST = HEAD->prev` is always accessible in $O(1)$ without looping!)*
```text
1. Insert at Beginning — CDLL_INSERT_BEG(HEAD, ITEM)
   a) Allocate NN; Set NN->data = ITEM
   b) If HEAD == NULL: Set NN->next = NN, NN->prev = NN, HEAD = NN and Exit
   c) Set LAST = HEAD->prev
   d) Set NN->next = HEAD, NN->prev = LAST, LAST->next = NN, HEAD->prev = NN, HEAD = NN

2. Insert at End — CDLL_INSERT_END(HEAD, ITEM)
   a) Allocate NN; Set NN->data = ITEM
   b) If HEAD == NULL: Set NN->next = NN, NN->prev = NN, HEAD = NN and Exit
   c) Set LAST = HEAD->prev
   d) Set NN->next = HEAD, NN->prev = LAST, LAST->next = NN, HEAD->prev = NN

3. Insert at Position — CDLL_INSERT_POS(HEAD, ITEM, POS)
   a) If POS == 1: Call CDLL_INSERT_BEG(HEAD, ITEM) and Exit
   b) Set PTR = HEAD; For I = 1 to POS - 2:
          PTR = PTR->next; If PTR == HEAD: Print "Invalid Position" and Exit
   c) Allocate NN; Set NN->data = ITEM, NN->next = PTR->next, NN->prev = PTR
   d) Set PTR->next->prev = NN, PTR->next = NN

4. Delete from Beginning — CDLL_DELETE_BEG(HEAD)
   a) If HEAD == NULL: Print "UNDERFLOW" and Exit
   b) If HEAD->next == HEAD: free(HEAD); HEAD = NULL and Exit
   c) Set LAST = HEAD->prev, TEMP = HEAD, HEAD = HEAD->next
   d) Set HEAD->prev = LAST, LAST->next = HEAD; free(TEMP)

5. Delete from End — CDLL_DELETE_END(HEAD)
   a) If HEAD == NULL: Print "UNDERFLOW" and Exit
   b) If HEAD->next == HEAD: free(HEAD); HEAD = NULL and Exit
   c) Set LAST = HEAD->prev
   d) Set LAST->prev->next = HEAD, HEAD->prev = LAST->prev; free(LAST)

6. Delete by Value — CDLL_DELETE_VAL(HEAD, KEY)
   a) If HEAD == NULL: Print "UNDERFLOW" and Exit
   b) Set PTR = HEAD; Do { If PTR->data == KEY Break; PTR = PTR->next; } While PTR != HEAD
   c) If PTR->data != KEY: Print "Not Found" and Exit
   d) If PTR == HEAD: Call CDLL_DELETE_BEG(HEAD) and Exit
   e) Set PTR->prev->next = PTR->next, PTR->next->prev = PTR->prev; free(PTR)

7. Traversal — CDLL_TRAVERSE(HEAD)
   a) If HEAD == NULL: Return
   b) Set PTR = HEAD; Do { Print PTR->data; PTR = PTR->next; } While PTR != HEAD

8. Searching — CDLL_SEARCH(HEAD, KEY)
   a) If HEAD == NULL: Return -1
   b) Set PTR = HEAD, POS = 1
   c) Do { If PTR->data == KEY Return POS; PTR = PTR->next; POS++; } While PTR != HEAD
   d) Return -1
```

### Code (All 8 Operations in C)
```c
#include <stdio.h>
#include <stdlib.h>

struct DNode { int data; struct DNode *prev, *next; };

struct DNode* createCDNode(int val) {
    struct DNode *nn = (struct DNode*)malloc(sizeof(struct DNode));
    nn->data = val; nn->prev = nn->next = nn;
    return nn;
}

// 1. Insert at Beginning
struct DNode* cdllInsertBeg(struct DNode *head, int val) {
    struct DNode *nn = createCDNode(val);
    if (!head) return nn;
    struct DNode *last = head->prev;
    nn->next = head; nn->prev = last;
    last->next = nn; head->prev = nn;
    return nn;
}

// 2. Insert at End
struct DNode* cdllInsertEnd(struct DNode *head, int val) {
    struct DNode *nn = createCDNode(val);
    if (!head) return nn;
    struct DNode *last = head->prev;
    nn->next = head; nn->prev = last;
    last->next = nn; head->prev = nn;
    return head;
}

// 3. Insert at Position (1-based)
struct DNode* cdllInsertPos(struct DNode *head, int val, int pos) {
    if (pos == 1) return cdllInsertBeg(head, val);
    if (!head) { printf("Invalid position\n"); return NULL; }
    struct DNode *p = head;
    for (int i = 1; i < pos - 1; i++) {
        p = p->next;
        if (p == head) { printf("Invalid position\n"); return head; }
    }
    struct DNode *nn = createCDNode(val);
    nn->next = p->next; nn->prev = p;
    p->next->prev = nn; p->next = nn;
    return head;
}

// 4. Delete from Beginning
struct DNode* cdllDeleteBeg(struct DNode *head) {
    if (!head) { printf("Underflow\n"); return NULL; }
    if (head->next == head) { free(head); return NULL; }
    struct DNode *last = head->prev, *t = head;
    head = head->next;
    head->prev = last; last->next = head;
    free(t);
    return head;
}

// 5. Delete from End
struct DNode* cdllDeleteEnd(struct DNode *head) {
    if (!head) { printf("Underflow\n"); return NULL; }
    if (head->next == head) { free(head); return NULL; }
    struct DNode *last = head->prev;
    last->prev->next = head;
    head->prev = last->prev;
    free(last);
    return head;
}

// 6. Delete by Value
struct DNode* cdllDeleteVal(struct DNode *head, int key) {
    if (!head) { printf("Underflow\n"); return NULL; }
    struct DNode *p = head;
    do {
        if (p->data == key) break;
        p = p->next;
    } while (p != head);
    if (p->data != key) { printf("Value %d not found\n", key); return head; }
    if (p == head) return cdllDeleteBeg(head);
    p->prev->next = p->next;
    p->next->prev = p->prev;
    free(p);
    return head;
}

// 7. Traversal
void cdllTraverse(struct DNode *head) {
    if (!head) { printf("Empty\n"); return; }
    struct DNode *p = head;
    do { printf("%d <-> ", p->data); p = p->next; } while (p != head);
    printf("(HEAD)\n");
}

// 8. Searching
int cdllSearch(struct DNode *head, int key) {
    if (!head) return -1;
    struct DNode *p = head;
    int pos = 1;
    do {
        if (p->data == key) return pos;
        p = p->next; pos++;
    } while (p != head);
    return -1;
}

int main() {
    struct DNode *head = NULL;
    head = cdllInsertBeg(head, 10);
    head = cdllInsertEnd(head, 30);
    head = cdllInsertPos(head, 20, 2);
    cdllTraverse(head);                                 // 10 <-> 20 <-> 30 <-> (HEAD)
    printf("20 at pos: %d\n", cdllSearch(head, 20));    // 2
    head = cdllDeleteBeg(head);
    head = cdllDeleteEnd(head);
    head = cdllDeleteVal(head, 20);
    cdllTraverse(head);                                 // Empty
    return 0;
}
```

### Important Points
- In **CDLL**, inserting/deleting at **both** beginning and end takes **$O(1)$** time because `HEAD->prev` gives `LAST` directly.
- Always check `malloc() == NULL` before using a new node and call `free()` after unlinking.

---

## 7. Application: Addition of Polynomials Using Linked Lists

### Definition
A sparse polynomial like $5x^3 + 4x^2 + 2x^0$ can be stored as a linked list where each node holds `coeff`, `exp`, and `next`.

### Syntax
```c
struct Poly { int coeff, exp; struct Poly *next; };
```

### Algorithm (`ADD_POLY`)
```text
Algorithm ADD_POLY(P1, P2)
1. Create empty result list RES = NULL
2. While P1 != NULL and P2 != NULL:
   a) If P1->exp == P2->exp:
          SUM = P1->coeff + P2->coeff
          If SUM != 0, append (SUM, P1->exp) to RES
          Move P1 = P1->next, P2 = P2->next
   b) Else if P1->exp > P2->exp:
          Append (P1->coeff, P1->exp) to RES; Move P1 = P1->next
   c) Else:
          Append (P2->coeff, P2->exp) to RES; Move P2 = P2->next
3. Append remaining terms of P1 (if any) and P2 (if any) to RES
4. Return RES
```

### Diagram & Example
```text
P1 = 5x^3 + 4x^2 + 2:  [5|3|*] -> [4|2|*] -> [2|0|NULL]
P2 = 3x^3 + 2x + 1:    [3|3|*] -> [2|1|*] -> [1|0|NULL]
Sum = 8x^3 + 4x^2 + 2x + 3
```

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
  > **Ans:**
  > | Feature | Array | Linked List |
  > |---|---|---|
  > | **Memory Allocation** | Static (contiguous, fixed size) | Dynamic (non-contiguous via `malloc`) |
  > | **Access Time** | $O(1)$ random access (`A[i]`) | $O(n)$ sequential access |
  > | **Insertion / Deletion** | Slow $O(n)$ (requires shifting) | Fast $O(1)$ once position is known |
  > | **Memory Overhead** | None | Extra memory for `next`/`prev` pointer(s) |

### 4 Marks Questions
- **Q1. Write pseudocode to insert a node at the beginning and at the end of a Singly Linked List.**
  > **Ans:**
  > ```text
  > Algorithm SLL_INSERT_BEG(HEAD, ITEM)
  > 1. Allocate NN using malloc
  > 2. If NN == NULL, Print "OVERFLOW" and Exit
  > 3. Set NN->data = ITEM, NN->next = HEAD
  > 4. Set HEAD = NN
  > 5. Exit
  >
  > Algorithm SLL_INSERT_END(HEAD, ITEM)
  > 1. Allocate NN; Set NN->data = ITEM, NN->next = NULL
  > 2. If HEAD == NULL: Set HEAD = NN and Exit
  > 3. Set PTR = HEAD
  > 4. While PTR->next != NULL: Set PTR = PTR->next
  > 5. Set PTR->next = NN
  > 6. Exit
  > ```

### 5 Marks Questions
- **Q1. Write a C program to implement Singly Linked List insertion at beginning, deletion of a given key, and traversal.**
  > **Ans:**
  > ```c
  > #include <stdio.h>
  > #include <stdlib.h>
  >
  > struct Node { int data; struct Node *next; };
  >
  > struct Node* insertBeg(struct Node *head, int val) {
  >     struct Node *nn = (struct Node*)malloc(sizeof(struct Node));
  >     nn->data = val; nn->next = head;
  >     return nn;
  > }
  >
  > struct Node* deleteKey(struct Node *head, int key) {
  >     if (!head) return NULL;
  >     if (head->data == key) {
  >         struct Node *t = head; head = head->next; free(t); return head;
  >     }
  >     struct Node *p = head;
  >     while (p->next && p->next->data != key) p = p->next;
  >     if (p->next) { struct Node *t = p->next; p->next = t->next; free(t); }
  >     return head;
  > }
  >
  > void traverse(struct Node *head) {
  >     while (head) { printf("%d -> ", head->data); head = head->next; }
  >     printf("NULL\n");
  > }
  >
  > int main() {
  >     struct Node *head = NULL;
  >     head = insertBeg(head, 30); head = insertBeg(head, 20); head = insertBeg(head, 10);
  >     traverse(head);              // 10 -> 20 -> 30 -> NULL
  >     head = deleteKey(head, 20);
  >     traverse(head);              // 10 -> 30 -> NULL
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
  >           Move P1 = P1->next, P2 = P2->next
  >    b) Else if P1->exp > P2->exp:
  >           Append (P1->coeff, P1->exp) to RES; Move P1 = P1->next
  >    c) Else:
  >           Append (P2->coeff, P2->exp) to RES; Move P2 = P2->next
  > 3. Append remaining terms of P1 (if any) and P2 (if any) to RES
  > 4. Return RES
  > ```
  > **Example:** $(5x^3 + 4x^2 + 2) + (3x^3 + 2x + 1) = \mathbf{8x^3 + 4x^2 + 2x + 3}$.
