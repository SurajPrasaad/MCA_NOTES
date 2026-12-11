# Unit 6: Templates and Exception Handling

> **Subject:** Object Oriented Programming with C++ (`MTCA23105`) — MCA I Semester 1
> **Teaching Hours:** 5 Hrs | **Module Weightage:** **11%** | **Course Outcome:** `CO-6` *(Apply the usage of templates, STL and exception handling mechanisms)*
> **Source Material:** `MTCA23105.pdf` *(Note: No separate professor PDF was present in the `c++` folder for Unit 6, so these notes are prepared directly from the official `MTCA23105.pdf` syllabus topics.)*

---

## 1. Templates (Generic Programming)

### Detailed Notes
**Templates** enable **generic programming**—writing type-independent functions and classes that work with any data type (`int`, `float`, `double`, `string`, etc.) without duplicating code.
- **Function Templates:** A single generic function blueprint; the compiler generates type-specific versions at compile time.
- **Class Templates:** A generic class whose data members and methods use placeholder type(s) `T`.
- **Templates for Member Functions:** When a member function of a class template is defined **outside** the class, it must repeat `template <class T>` and qualify the class as `ClassName<T>::`.

### Syntax
```cpp
// Function template:
template <class T>
T funcName(T a, T b) { ... }

// Class template & external member function:
template <class T>
class ClassName {
    T data;
public:
    void show();
};

template <class T>
void ClassName<T>::show() { ... }
```

### Example 1: Function Template
```cpp
#include <iostream>
using namespace std;

template <class T>
T findMax(T a, T b) {
    return (a > b) ? a : b;
}

int main() {
    cout << findMax(10, 20) << endl;       // T = int -> 20
    cout << findMax(3.5, 2.1) << endl;     // T = double -> 3.5
    cout << findMax('A', 'Z') << endl;     // T = char -> Z
    return 0;
}
```

### Example 2: Class Template & External Member Function
```cpp
#include <iostream>
using namespace std;

template <class T>
class Box {
    T value;
public:
    Box(T v) : value(v) {}
    void show(); // Declared inside
};

template <class T>
void Box<T>::show() { // Defined outside
    cout << "Value: " << value << endl;
}

int main() {
    Box<int> b1(100);
    Box<string> b2("C++");
    b1.show(); // Output: Value: 100
    b2.show(); // Output: Value: C++
    return 0;
}
```

### Important Points
- `template <class T>` and `template <typename T>` are interchangeable.
- Multiple generic types can be used: `template <class T1, class T2>`.
- Template code must be visible at the point of instantiation (usually placed in header files).

---

## 2. Introduction to Standard Template Library (STL)

### Detailed Notes
The **STL (Standard Template Library)** is a collection of ready-to-use C++ template classes and functions for common data structures and algorithms. It has **three core components**:
1. **Containers:** Objects that store data collections:
   - **Sequence Containers:** Linear storage (`vector`, `list`, `deque`).
   - **Associative Containers:** Sorted key-based storage for fast lookup (`set`, `multiset`, `map`, `multimap`).
   - **Container Adapters:** Restricted interfaces built over sequence containers (`stack`, `queue`, `priority_queue`).
2. **Algorithms:** Generic functions (`sort()`, `find()`, `binary_search()`, `reverse()`, `count()`) in `<algorithm>`.
3. **Iterators:** Pointer-like objects (`begin()`, `end()`) that traverse containers and connect **algorithms** to **containers**.

```
[ Containers ] <--- [ Iterators ] ---> [ Algorithms ]
(vector, map)       (begin(), end())   (sort(), find())
```

### Syntax
```cpp
#include <vector>
#include <algorithm>
vector<int> v = {30, 10, 20};
sort(v.begin(), v.end());
```

### Example
```cpp
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;

int main() {
    vector<int> v = {30, 10, 20};
    sort(v.begin(), v.end());

    for (vector<int>::iterator it = v.begin(); it != v.end(); ++it) {
        cout << *it << " ";
    }
    return 0;
}
```
**Output:** `10 20 30`

### Important Points
- Iterators decouple algorithms from containers—one `sort()` works on `vector`, `deque`, or raw arrays.
- `vector` grows dynamically in memory, unlike fixed-size C++ arrays.

---

## 3. Exception Handling (`try`, `throw`, `catch`)

### Detailed Notes
An **exception** is an unexpected runtime error (e.g., division by zero, out-of-bounds index, memory allocation failure). **Exception Handling** lets a program detect and recover from runtime errors cleanly without crashing:
1. **`try`:** Block of code monitored for exceptions.
2. **`throw`:** Raises/signals an exception when an error condition occurs.
3. **`catch`:** Handler block that catches and processes an exception of a matching type.
4. **Catch-All (`catch(...)`):** Catches any exception type; must be placed **last** after all specific `catch` blocks.
5. **Rethrowing (`throw;`):** Inside a `catch` block, `throw;` forwards the current exception to an outer handler.

### Syntax
```cpp
try {
    if (error) throw exception_value;
}
catch (type1 e) {
    // handle type1
}
catch (...) {
    // catch-all handler (must be last)
}
```

### Example
```cpp
#include <iostream>
using namespace std;

int main() {
    int a = 10, b = 0;
    try {
        if (b == 0)
            throw "Division by zero error!";
        cout << a / b << endl;
    }
    catch (const char *msg) {
        cout << "Caught Exception: " << msg << endl;
    }
    catch (...) {
        cout << "Unknown exception!" << endl;
    }
    return 0;
}
```
**Output:**
```text
Caught Exception: Division by zero error!
```

### Important Points
- If a thrown exception is **not caught** by any `catch` block, `std::terminate()` is called and the program aborts.
- Specific `catch` blocks must appear **before** `catch(...)`, otherwise `catch(...)` will intercept everything.

---

## 4. Exceptions in Constructors and Destructors

### Detailed Notes
- **Exceptions in Constructors:** Since constructors have **no return type**, throwing an exception is the standard way to signal object construction failure (e.g., invalid arguments).
- **Exceptions in Destructors:** Destructors should **never throw uncaught exceptions**. During **stack unwinding** (when an earlier exception is active and local objects are being destroyed), if a destructor throws another exception, C++ immediately calls `std::terminate()` and **aborts the program**.

### Example: Exception in Constructor
```cpp
#include <iostream>
using namespace std;

class Account {
    double balance;
public:
    Account(double b) {
        if (b < 0)
            throw "Negative initial balance!";
        balance = b;
    }
    ~Account() { cout << "Account destroyed\n"; }
};

int main() {
    try {
        Account acc(-500);
    }
    catch (const char *msg) {
        cout << "Error: " << msg << endl;
    }
    return 0;
}
```
**Output:**
```text
Error: Negative initial balance!
```
*(Notice `Account destroyed` is NOT printed!)*

### Important Points
- **Critical Constructor Rule:** If a constructor throws an exception, the object is **not fully constructed**, so its **destructor will NOT be called**. Any resources allocated before `throw` must be freed manually before throwing.
- **Destructor Rule:** Always wrap risky cleanup inside a `try-catch` block within the destructor itself.

---

## 5. Exceptions in Operator Overloaded Functions

### Detailed Notes
Overloaded operators (`[]`, `/`, `+`, `()`) can throw exceptions just like regular functions whenever invalid operations occur (such as out-of-bounds indexing or division by zero).

### Syntax
```cpp
ReturnType operator[](int index) {
    if (invalid) throw "Error message";
    return value;
}
```

### Example
```cpp
#include <iostream>
using namespace std;

class SafeArray {
    int arr[5];
public:
    int& operator[](int index) {
        if (index < 0 || index >= 5)
            throw "Index out of bounds!";
        return arr[index];
    }
};

int main() {
    SafeArray sa;
    try {
        sa[2] = 40;
        cout << "sa[2] = " << sa[2] << endl;
        sa[10] = 50; // Triggers exception
    }
    catch (const char *err) {
        cout << "Error: " << err << endl;
    }
    return 0;
}
```
**Output:**
```text
sa[2] = 40
Error: Index out of bounds!
```

### Important Points
- Throwing from `operator[]` turns silent memory corruption into a safe, catchable runtime error.

---

## Exam Question Bank (Unit 6 — 11% Weightage)

### 2 Marks Questions

**Q1. What is a Template in C++?**
> **Ans:** A template is a blueprint for creating generic functions or classes that operate with any data type without rewriting code for each type, enabling generic programming.

**Q2. Name the three main components of the STL.**
> **Ans:**
> 1. **Containers** (e.g., `vector`, `list`, `map`)
> 2. **Algorithms** (e.g., `sort()`, `find()`)
> 3. **Iterators** (e.g., `begin()`, `end()`)

**Q3. What are the keywords used in C++ Exception Handling?**
> **Ans:** `try` (monitors code), `throw` (raises an exception), and `catch` (handles the exception).

**Q4. What is the purpose of `catch(...)`?**
> **Ans:** `catch(...)` is the **catch-all** exception handler that catches any exception regardless of its data type. It must always be placed as the last `catch` block.

---

### 3 Marks Questions

**Q1. Explain Function Templates with a C++ example.**
> **Ans:** A function template uses `template <class T>` to define a single function that works for multiple data types (`int`, `double`, `char`). The compiler generates the appropriate type-specific version at compile time. Include the `findMax(T a, T b)` example from Section 1.

**Q2. Why should destructors NOT throw exceptions?**
> **Ans:** If an exception is already active and the program is performing **stack unwinding** (destroying local objects), a destructor throwing another unhandled exception causes C++ to invoke `std::terminate()`, immediately crashing the program. Therefore, exceptions inside destructors should be caught locally.

**Q3. Explain the three types of STL containers briefly.**
> **Ans:**
> 1. **Sequence Containers:** Store elements linearly (`vector`, `list`, `deque`).
> 2. **Associative Containers:** Store sorted key-value or unique elements for fast lookup (`set`, `map`).
> 3. **Container Adapters:** Provide restricted interfaces over sequence containers (`stack`, `queue`, `priority_queue`).

---

### 4 Marks Questions

**Q1. Explain Class Templates and how member functions are defined outside a class template with an example.**
> **Ans:** A class template allows defining a generic class using `template <class T>`. When defining a member function outside the class, `template <class T>` and `ClassName<T>::` must be specified:
> ```cpp
> #include <iostream>
> using namespace std;
>
> template <class T>
> class Box {
>     T value;
> public:
>     Box(T v) : value(v) {}
>     void show();
> };
>
> template <class T>
> void Box<T>::show() {
>     cout << "Value: " << value << endl;
> }
>
> int main() {
>     Box<int> b1(100);
>     Box<string> b2("C++");
>     b1.show(); // Output: Value: 100
>     b2.show(); // Output: Value: C++
>     return 0;
> }
> ```

**Q2. Explain Exceptions in Constructors and how they behave with object destruction.**
> **Ans:** Constructors have no return type, so throwing an exception is the standard way to report construction failure. **Critical Rule:** If a constructor throws an exception, the object is incomplete and its **destructor is NOT called**, so any resources allocated prior to `throw` must be cleaned up manually. *(Include the `Account` example from Section 4.)*

---

### 5 Marks Questions

**Q1. What is Exception Handling? Explain `try`, `throw`, `catch`, multiple `catch` blocks, and write a complete C++ program for Exceptions in Operator Overloaded Functions.**
> **Ans:**
> Exception handling uses **`try`** (monitored block), **`throw`** (raises an error), and **`catch`** (handles the error; `catch(...)` acts as a catch-all handler placed last).
> Include the complete `SafeArray` program overloading `operator[]` from Section 5 demonstrating `sa[10] = 50;` throwing and catching `"Index out of bounds!"`.

**Q2. Explain the Standard Template Library (STL) and its three components in detail with a working C++ program.**
> **Ans:**
> The **STL** is a library of generic template classes and functions built around **Containers** (Sequence, Associative, Adapters), **Algorithms** (`sort()`, `find()`), and **Iterators** (`begin()`, `end()`).
> Include the complete `vector<int>` + `sort()` + `iterator` program from Section 2 producing `10 20 30`.
