# Unit 2: Searching and Sorting

> **Subject:** Data Structures Using C (`MTCA23101`) — MCA I Semester 1
> **Teaching Hours:** 7 Hrs | **Module Weightage:** **15%** (~9 Marks in 60-Mark TEE) | **Course Outcome:** `CO-2`

---

## 1. Searching Algorithms

### 1.1 Linear Search (Sequential Search)
- **Definition:** Checks every element of the array sequentially from index `0` to `N-1` until the target `KEY` is found or the array ends.
- **Algorithm:**
  ```text
  * ALGORITHM OF LINEAR SEARCH:
  Input: Key is the element to be searched.
  Output: Index of key in array or message on failure.

  Step 01: i = lowerBound, found = 0, location = -1
  Step 02: while (i <= upperBound) and (found == 0) do
               if compare(Array[i], key) == True then
                   found = 1
                   location = i
               else
                   i = i + 1
               End if
  Step 03: End while
  Step 04: If (found == 0) then
               print "Key not found"
           else
               print "Key is found at %d", location
           End if
           return location
  ```
- **Diagram:**
  ```text
  A: [25] -> [10] -> [40] -> [15*] -> [30]   (KEY = 15 found at index 3)
  ```
- **Code:**
  ```c
  #include <stdio.h>

  int linearSearch(int array[], int n, int key) {
      int lowerBound = 0, upperBound = n - 1;
      int i = lowerBound, found = 0, location = -1;

      while (i <= upperBound && found == 0) {
          if (array[i] == key) {
              found = 1;
              location = i;
          } else {
              i = i + 1;
          }
      }

      if (found == 0) {
          printf("Key not found\n");
      } else {
          printf("Key is found at %d\n", location);
      }
      return location;
  }

  int main() {
      int a[] = {25, 10, 40, 15, 30};
      linearSearch(a, 5, 15); // Output: Key is found at 3
      return 0;
  }
  ```
- **Important Points:** Works on both sorted and unsorted arrays; Best case $O(1)$, Worst/Average case $O(n)$.
- **Advantages & Disadvantages:** Simple and works on linked lists, but slow ($O(n)$) for large datasets.

---

### 1.2 Binary Search
- **Definition:** A **divide-and-conquer** search algorithm for **sorted** arrays that repeatedly compares `KEY` with the middle element `MID` and halves the search space.
- **Algorithm:**
  ```text
  * ALGORITHM OF BINARY SEARCH:
  BinarySearch(Array, n, key)
  LB = 0, UB = n - 1
  while (LB <= UB) do
      mid = (LB + UB) / 2
      If (key == array[mid]) then
          return mid
      end if
      If (key < array[mid]) then
          UB = mid - 1
      end if
      If (key > array[mid]) then
          LB = mid + 1
      end if
  End while
  return -1
  ```
- **Diagram:**
  ```text
  A: [10, 15, 25, 30, 40]   KEY = 30
      LB      mid     UB   -> 30 > 25 -> LB = mid + 1 -> mid = 3 -> FOUND!
  ```
- **Code:**
  ```c
  #include <stdio.h>

  int binarySearch(int array[], int n, int key) {
      int LB = 0, UB = n - 1, mid;
      while (LB <= UB) {
          mid = (LB + UB) / 2;
          if (key == array[mid]) {
              return mid;
          }
          if (key < array[mid]) {
              UB = mid - 1;
          }
          if (key > array[mid]) {
              LB = mid + 1;
          }
      }
      return -1;
  }

  int main() {
      int a[] = {10, 15, 25, 30, 40};
      printf("Found at index: %d\n", binarySearch(a, 5, 30)); // Output: 3
      return 0;
  }
  ```
- **Important Points:**
  - Cannot be applied efficiently to Singly Linked Lists because finding `MID` takes $O(n)$.
  - **Comparison (Linear vs. Binary):**
    | Feature | Linear Search | Binary Search |
    |---|---|---|
    | **Prerequisite** | Sorted or unsorted | **Sorted only** |
    | **Worst Case** | $O(n)$ | $O(\log n)$ |
- **Advantages & Disadvantages:** Extremely fast ($O(\log n)$) on large sorted arrays, but requires sorting first.

---

## 2. Sorting Algorithms

### Master Complexity Comparison Table
| Algorithm | Best Case | Average Case | Worst Case | Space | Stable? |
|---|---|---|---|---|---|
| **Bubble Sort** | $O(n)$ *(with flag)* | $O(n^2)$ | $O(n^2)$ | $O(1)$ | Yes |
| **Selection Sort** | $O(n^2)$ | $O(n^2)$ | $O(n^2)$ | $O(1)$ | No |
| **Insertion Sort** | $O(n)$ | $O(n^2)$ | $O(n^2)$ | $O(1)$ | Yes |
| **Quick Sort** | $O(n \log n)$ | $O(n \log n)$ | $O(n^2)$ | $O(\log n)$ | No |
| **Merge Sort** | $O(n \log n)$ | $O(n \log n)$ | $O(n \log n)$ | $O(n)$ | Yes |
| **Radix Sort** | $O(d(n+k))$ | $O(d(n+k))$ | $O(d(n+k))$ | $O(n+k)$ | Yes |

---

### 2.1 Bubble Sort
- **Definition:** Repeatedly compares adjacent elements and swaps them if out of order, bubbling the largest element to the end in each pass.
- **Algorithm:**
  ```text
  Algorithm BUBBLE_SORT(A, N)
  1. For I = 0 to N - 2:
         For J = 0 to N - I - 2:
             If A[J] > A[J + 1]: Swap A[J] and A[J + 1]
  2. Exit
  ```
- **Code:**
  ```c
  void bubbleSort(int a[], int n) {
      for (int i = 0; i < n - 1; i++) {
          int swapped = 0;
          for (int j = 0; j < n - i - 1; j++) {
              if (a[j] > a[j + 1]) {
                  int temp = a[j]; a[j] = a[j + 1]; a[j + 1] = temp;
                  swapped = 1;
              }
          }
          if (!swapped) break; // Early exit if already sorted
      }
  }
  ```
- **Important Points:** Adding a `swapped` flag optimizes best-case complexity to $O(n)$.
- **Advantages & Disadvantages:** Easy to implement and stable, but $O(n^2)$ makes it slow for large datasets.

---

### 2.2 Selection Sort
- **Definition:** Divides the array into sorted and unsorted parts; in each pass, finds the **minimum** element from the unsorted part and swaps it with the first unsorted element.
- **Algorithm:**
  ```text
  Algorithm SELECTION_SORT(A, N)
  1. For I = 0 to N - 2:
         Set MIN = I
         For J = I + 1 to N - 1:
             If A[J] < A[MIN], then Set MIN = J
         Swap A[I] and A[MIN]
  2. Exit
  ```
- **Code:**
  ```c
  void selectionSort(int a[], int n) {
      for (int i = 0; i < n - 1; i++) {
          int min = i;
          for (int j = i + 1; j < n; j++) {
              if (a[j] < a[min]) min = j;
          }
          int temp = a[i]; a[i] = a[min]; a[min] = temp;
      }
  }
  ```
- **Important Points:** Performs at most $n - 1$ swaps (best when memory writes are costly). Not stable.

---

### 2.3 Insertion Sort
- **Definition:** Builds the sorted array one element at a time by picking `KEY` and inserting it into its correct position among already sorted elements.
- **Algorithm:**
  ```text
  Algorithm INSERTION_SORT(A, N)
  1. For I = 1 to N - 1:
         Set KEY = A[I], J = I - 1
         While J >= 0 and A[J] > KEY:
             Set A[J + 1] = A[J]
             Set J = J - 1
         Set A[J + 1] = KEY
  2. Exit
  ```
- **Code:**
  ```c
  void insertionSort(int a[], int n) {
      for (int i = 1; i < n; i++) {
          int key = a[i], j = i - 1;
          while (j >= 0 && a[j] > key) {
              a[j + 1] = a[j];
              j--;
          }
          a[j + 1] = key;
      }
  }
  ```
- **Important Points:** Runs in $O(n)$ for **nearly sorted** or small arrays; stable and in-place.

---

### 2.4 Quick Sort
- **Definition:** A **divide-and-conquer** algorithm that chooses a **pivot**, **partitions** elements $\le$ pivot to the left and $>$ pivot to the right, and recursively sorts both halves.
- **Algorithm:**
  ```text
  Algorithm QUICK_SORT(A, LOW, HIGH)
  1. If LOW < HIGH:
         P = PARTITION(A, LOW, HIGH)
         Call QUICK_SORT(A, LOW, P - 1)
         Call QUICK_SORT(A, P + 1, HIGH)

  Algorithm PARTITION(A, LOW, HIGH)
  1. Set PIVOT = A[HIGH], I = LOW - 1
  2. For J = LOW to HIGH - 1:
         If A[J] <= PIVOT:
             I = I + 1
             Swap A[I] and A[J]
  3. Swap A[I + 1] and A[HIGH]
  4. Return I + 1
  ```
- **Diagram:**
  ```text
  [ <= Pivot ]  [ Pivot ]  [ > Pivot ]
   (Left Part)  (Fixed)   (Right Part)
  ```
- **Code:**
  ```c
  int partition(int a[], int low, int high) {
      int pivot = a[high], i = low - 1, temp;
      for (int j = low; j < high; j++) {
          if (a[j] <= pivot) {
              i++;
              temp = a[i]; a[i] = a[j]; a[j] = temp;
          }
      }
      temp = a[i + 1]; a[i + 1] = a[high]; a[high] = temp;
      return i + 1;
  }

  void quickSort(int a[], int low, int high) {
      if (low < high) {
          int p = partition(a, low, high);
          quickSort(a, low, p - 1);
          quickSort(a, p + 1, high);
      }
  }
  ```
- **Important Points:** Average case $O(n \log n)$ and in-place; worst case $O(n^2)$ occurs on already sorted arrays when picking first/last element as pivot.
- **Advantages & Disadvantages:** Fastest in-place general sort in practice, but not stable and has $O(n^2)$ worst case.

---

### 2.5 Merge Sort
- **Definition:** A **divide-and-conquer** algorithm that splits the array into two halves, recursively sorts each half, and **merges** them into a single sorted array.
- **Algorithm:**
  ```text
  Algorithm MERGE_SORT(A, LOW, HIGH)
  1. If LOW < HIGH:
         MID = (LOW + HIGH) / 2
         Call MERGE_SORT(A, LOW, MID)
         Call MERGE_SORT(A, MID + 1, HIGH)
         Call MERGE(A, LOW, MID, HIGH)
  ```
- **Diagram:**
  ```text
          [38, 27, 43, 3]
           /           \
      [38, 27]       [43, 3]      (Divide)
       /    \         /   \
     [38]  [27]     [43]  [3]
       \    /         \   /
      [27, 38]       [3, 43]      (Merge)
           \           /
          [3, 27, 38, 43]
  ```
- **Code:**
  ```c
  void merge(int a[], int low, int mid, int high) {
      int temp[100], i = low, j = mid + 1, k = 0;
      while (i <= mid && j <= high) {
          if (a[i] <= a[j]) temp[k++] = a[i++];
          else temp[k++] = a[j++];
      }
      while (i <= mid) temp[k++] = a[i++];
      while (j <= high) temp[k++] = a[j++];
      for (i = low, k = 0; i <= high; i++, k++) a[i] = temp[k];
  }

  void mergeSort(int a[], int low, int high) {
      if (low < high) {
          int mid = (low + high) / 2;
          mergeSort(a, low, mid);
          mergeSort(a, mid + 1, high);
          merge(a, low, mid, high);
      }
  }
  ```
- **Important Points:** Guaranteed $O(n \log n)$ in all cases and **stable**.
- **Advantages & Disadvantages:** Predictable $O(n \log n)$ and great for linked lists, but requires $O(n)$ extra auxiliary space.

---

### 2.6 Radix Sort
- **Definition:** A **non-comparative** integer sorting algorithm that sorts numbers **digit by digit** from Least Significant Digit (LSD) to Most Significant Digit (MSD) using buckets `0–9`.
- **Algorithm:**
  ```text
  Algorithm RADIX_SORT(A, N)
  1. Find MAX element in A
  2. For EXP = 1, 10, 100... while MAX / EXP > 0:
         Call COUNTING_SORT_BY_DIGIT(A, N, EXP)
  3. Exit
  ```
- **Diagram (Trace on `[170, 45, 75, 90, 802, 24, 2, 66]`):**
  ```text
  Pass 1 (1s digit):   170, 90, 802, 2, 24, 45, 75, 66
  Pass 2 (10s digit):  802, 2, 24, 45, 66, 170, 75, 90
  Pass 3 (100s digit): 2, 24, 45, 66, 75, 90, 170, 802
  ```
- **Important Points:** Time complexity is $O(d(n + k))$ where $d$ = digits and $k = 10$; does not compare elements directly.

---

## Exam Question Bank (Unit 2 — 15% Weightage)

### MCQs (1 Mark Each)
1. Binary Search requires the input array to be:
   a) Unsorted &nbsp; b) **Sorted** &nbsp; c) Reversed &nbsp; d) Linked List
   **Ans:** b) Sorted
2. Which sorting algorithm has a guaranteed worst-case time complexity of $O(n \log n)$?
   a) Quick Sort &nbsp; b) Bubble Sort &nbsp; c) **Merge Sort** &nbsp; d) Insertion Sort
   **Ans:** c) Merge Sort
3. Which sorting algorithm is **non-comparative**?
   a) Quick Sort &nbsp; b) Selection Sort &nbsp; c) **Radix Sort** &nbsp; d) Merge Sort
   **Ans:** c) Radix Sort
4. Worst-case time complexity of Quick Sort is:
   a) $O(n \log n)$ &nbsp; b) **$O(n^2)$** &nbsp; c) $O(n)$ &nbsp; d) $O(\log n)$
   **Ans:** b) $O(n^2)$

### 1 Mark Questions
- **Q1. What is the time complexity of Binary Search?**
  > **Ans:** Best case $O(1)$, Average and Worst case $O(\log n)$.
- **Q2. What is meant by a "stable" sorting algorithm?**
  > **Ans:** A sorting algorithm is stable if it preserves the relative order of elements with equal keys.

### 2 Marks Questions
- **Q1. Differentiate between Linear Search and Binary Search (any 2 points).**
  > **Ans:** Linear search works on any array in $O(n)$ worst-case time, whereas Binary search requires a sorted array and runs in $O(\log n)$ worst-case time.
- **Q2. State the best, average, and worst-case complexities of Bubble Sort and Insertion Sort.**
  > **Ans:** Both have Best Case $O(n)$ (with early-exit flag for Bubble), Average Case $O(n^2)$, and Worst Case $O(n^2)$.

### 3 Marks Questions
- **Q1. Trace Insertion Sort on `[12, 11, 13, 5, 6]` step by step.**
  > **Ans:**
  > - Initial: `[12, 11, 13, 5, 6]`
  > - Pass 1 (`key=11`): `[11, 12, 13, 5, 6]`
  > - Pass 2 (`key=13`): `[11, 12, 13, 5, 6]`
  > - Pass 3 (`key=5`): `[5, 11, 12, 13, 6]`
  > - Pass 4 (`key=6`): `[5, 6, 11, 12, 13]`

### 4 Marks Questions
- **Q1. Write the Binary Search algorithm (pseudocode) and C function.**
  > **Ans:**
  > ```text
  > Algorithm BINARY_SEARCH(A, N, KEY)
  > 1. Set LOW = 0, HIGH = N - 1
  > 2. Repeat while LOW <= HIGH:
  >        Set MID = (LOW + HIGH) / 2
  >        If A[MID] == KEY, then Return MID
  >        Else if KEY < A[MID], then Set HIGH = MID - 1
  >        Else Set LOW = MID + 1
  > 3. Return -1
  > ```
  > ```c
  > int binarySearch(int a[], int n, int key) {
  >     int low = 0, high = n - 1, mid;
  >     while (low <= high) {
  >         mid = (low + high) / 2;
  >         if (a[mid] == key) return mid;
  >         else if (key < a[mid]) high = mid - 1;
  >         else low = mid + 1;
  >     }
  >     return -1;
  > }
  > ```

### 5 Marks Questions
- **Q1. Explain Quick Sort with pseudocode, C implementation, and complexity analysis.**
  > **Ans:** Quick Sort is a divide-and-conquer algorithm that selects a `PIVOT`, partitions elements $\le$ pivot to the left and $>$ pivot to the right, and recursively sorts both halves.
  > - **Complexity:** Best & Average $O(n \log n)$, Worst $O(n^2)$ (already sorted with end pivot), Space $O(\log n)$.
  > ```text
  > Algorithm QUICK_SORT(A, LOW, HIGH)
  > 1. If LOW < HIGH:
  >        P = PARTITION(A, LOW, HIGH)
  >        Call QUICK_SORT(A, LOW, P - 1)
  >        Call QUICK_SORT(A, P + 1, HIGH)
  > ```
  > ```c
  > int partition(int a[], int low, int high) {
  >     int pivot = a[high], i = low - 1, temp;
  >     for (int j = low; j < high; j++) {
  >         if (a[j] <= pivot) {
  >             i++; temp = a[i]; a[i] = a[j]; a[j] = temp;
  >         }
  >     }
  >     temp = a[i + 1]; a[i + 1] = a[high]; a[high] = temp;
  >     return i + 1;
  > }
  > void quickSort(int a[], int low, int high) {
  >     if (low < high) {
  >         int p = partition(a, low, high);
  >         quickSort(a, low, p - 1);
  >         quickSort(a, p + 1, high);
  >     }
  > }
  > ```
- **Q2. Explain Merge Sort with pseudocode and C implementation.**
  > **Ans:** Merge Sort splits the array into two halves, recursively sorts each half, and merges them. Time complexity is **$O(n \log n)$** in all cases; Space complexity is **$O(n)$**.
  > ```text
  > Algorithm MERGE_SORT(A, LOW, HIGH)
  > 1. If LOW < HIGH:
  >        MID = (LOW + HIGH) / 2
  >        Call MERGE_SORT(A, LOW, MID)
  >        Call MERGE_SORT(A, MID + 1, HIGH)
  >        Call MERGE(A, LOW, MID, HIGH)
  > ```
  > ```c
  > void merge(int a[], int low, int mid, int high) {
  >     int temp[100], i = low, j = mid + 1, k = 0;
  >     while (i <= mid && j <= high) {
  >         if (a[i] <= a[j]) temp[k++] = a[i++];
  >         else temp[k++] = a[j++];
  >     }
  >     while (i <= mid) temp[k++] = a[i++];
  >     while (j <= high) temp[k++] = a[j++];
  >     for (i = low, k = 0; i <= high; i++, k++) a[i] = temp[k];
  > }
  > void mergeSort(int a[], int low, int high) {
  >     if (low < high) {
  >         int mid = (low + high) / 2;
  >         mergeSort(a, low, mid);
  >         mergeSort(a, mid + 1, high);
  >         merge(a, low, mid, high);
  >     }
  > }
  > ```
