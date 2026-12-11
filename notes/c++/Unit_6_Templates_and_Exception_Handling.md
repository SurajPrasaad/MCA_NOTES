# Unit 6: Templates and Exception Handling

> **Subject:** Object Oriented Programming with C++ (`MTCA23105`) — MCA I Semester 1
> **Teaching Hours:** 5 Hrs | **Module Weightage:** **11%** | **Course Outcome:** `CO-6` *(Apply the usage of templates, STL and exception handling mechanisms)*
> **Source Material:** `MTCA23105.pdf` *(Note: No separate professor PDF was present in the `c++` folder for Unit 6, so these notes are prepared directly from the official `MTCA23105.pdf` syllabus topics.)*

---

## 1. Templates (Generic Programming)

**Templates** allow writing generic, type-independent functions and classes so that the same code works with different data types (`int`, `float`, `double`, `string`, etc.) without rewriting logic.

### A. Function Templates
A function template defines a blueprint for a function using a placeholder type parameter (`template <class T>` or `template <typename T>`).

```cpp
#include <iostream>
using namespace std;

template <class T>
T findMax(T a, T b) {
    return (a > b) ? a : b;
}

int main() {
    cout << findMax(10, 20) << endl;       // T = int
    cout << findMax(3.5, 2.1) << endl;     // T = double
    cout << findMax('A', 'Z') << endl;     // T = char
    return 0;
}
```
- **Multiple Template Parameters:** `template <class T1, class T2> void display(T1 a, T2 b) { ... }`

### B. Class Templates
A class template defines a generic class whose data members and member functions can operate on generic types.

```cpp
template <class T>
class Box {
    T value;
public:
    Box(T v) : value(v) {}
    void show();
};
```

### C. Templates for Member Functions (Defined Outside the Class)
When defining a member function of a class template **outside** the class, you must repeat the `template <class T>` header and qualify the class name with `<T>`:
```cpp
template <class T>
void Box<T>::show() {
    cout << "Value: " << value << endl;
}

int main() {
    Box<int> b1(100);
    Box<string> b2("C++");
    b1.show();
    b2.show();
    return 0;
}
```

---

## 2. Introduction to Standard Template Library (STL)

- **STL (Standard Template Library)** is a powerful set of C++ template classes providing common data structures (like dynamic arrays, lists, stacks, maps) and algorithms (like sorting and searching).
- Built on **generic programming**, promoting high reusability and performance.

### Components of STL (3 Core Components)
1. **Containers:** Objects that store data (collections of elements).
   - **Sequence Containers:** Linear storage — `vector`, `list`, `deque`.
   - **Associative Containers:** Fast key-based lookup (sorted tree) — `set`, `multiset`, `map`, `multimap`.
   - **Container Adapters:** Restricted interfaces built on sequence containers — `stack`, `queue`, `priority_queue`.
2. **Algorithms:** Generic functions that process elements in containers (defined in `<algorithm>`), e.g., `sort()`, `find()`, `binary_search()`, `reverse()`, `count()`.
3. **Iterators:** Pointer-like objects used to traverse elements of a container and connect **algorithms** to **containers** (e.g., `vector<int>::iterator it;`, `begin()`, `end()`).

```
[ Containers ] <--- [ Iterators ] ---> [ Algorithms ]
(vector, map)       (begin(), end())   (sort(), find())
```

### Quick STL Example (`vector` + `sort`)
```cpp
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;

int main() {
    vector<int> v = {30, 10, 20};
    sort(v.begin(), v.end());
    for (vector<int>::iterator it = v.begin(); it != v.end(); ++it) {
        cout << *it << " "; // Output: 10 20 30
    }
    return 0;
}
```

---

## 3. Introduction to Exception Handling

- **Exception:** An unexpected runtime anomaly or error condition (e.g., division by zero, array index out of bounds, memory allocation failure, file not found).
- **Exception Handling:** A structured mechanism in C++ to detect and handle runtime errors gracefully without crashing the program abruptly.

### Exception Handling Mechanism (`try`, `throw`, `catch`)
C++ uses three keywords:
1. **`try`:** A block of code monitored for exceptions.
2. **`throw`:** Used to signal/raise an exception when an error occurs.
3. **`catch`:** A block that catches and handles the thrown exception of a matching type.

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
    return 0;
}
```

### Multiple `catch` Blocks & Catch-All (`catch(...)`)
```cpp
try {
    // code that may throw int, double, or other types
}
catch (int e) {
    cout << "Integer exception: " << e << endl;
}
catch (double e) {
    cout << "Double exception: " << e << endl;
}
catch (...) { // Catch-all handler (must be placed last)
    cout << "Unknown exception caught!" << endl;
}
```

### Rethrowing an Exception
A `catch` block can rethrow an exception to an outer handler using `throw;` (with no operand).

---

## 4. Exceptions in Constructors and Destructors

### Exceptions in Constructors
- Constructors **do not have return types**, so they cannot return error codes. Throwing an exception is the standard way to report construction failure (e.g., invalid arguments or failed resource allocation).
- **Important Behavior:** If a constructor throws an exception, the object is **not fully constructed**, so its **destructor will NOT be called**! Any resources already allocated inside the constructor before `throw` must be cleaned up manually (or via smart pointers/RAII) to avoid memory leaks.

```cpp
class Account {
    double balance;
public:
    Account(double b) {
        if (b < 0)
            throw "Negative initial balance!";
        balance = b;
    }
};
```

### Exceptions in Destructors
- Destructors should **never throw uncaught exceptions**.
- **Why?** During **stack unwinding** (when an earlier exception is already active and local objects are being destroyed), if a destructor throws another exception, C++ immediately calls `std::terminate()` and **aborts the program**.
- If risky cleanup is needed in a destructor, handle it inside a `try-catch` block within the destructor itself.

---

## 5. Exceptions in Operator Overloaded Functions

- Overloaded operators (like `[]`, `/`, `+`, `()`) can throw exceptions just like normal functions when invalid operations occur (e.g., **array index out of bounds** in `operator[]`, or **division by zero** in `operator/`).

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
        sa[10] = 50; // Triggers exception in operator[]
    }
    catch (const char *err) {
        cout << "Error: " << err << endl;
    }
    return 0;
}
```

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
> **Ans:** Constructors have no return type, so throwing an exception is the standard way to report construction failure (e.g., invalid input or failed allocation). **Critical Rule:** If a constructor throws an exception, the object is incomplete and its **destructor is NOT called**, so any resources allocated prior to `throw` must be cleaned up manually.
> ```cpp
> #include <iostream>
> using namespace std;
>
> class Account {
>     double balance;
> public:
>     Account(double b) {
>         if (b < 0) throw "Negative initial balance!";
>         balance = b;
>     }
> };
>
> int main() {
>     try {
>         Account acc(-500);
>     } catch (const char *msg) {
>         cout << "Error: " << msg << endl; // Output: Error: Negative initial balance!
>     }
>     return 0;
> }
> ```

---

### 5 Marks Questions

**Q1. What is Exception Handling? Explain `try`, `throw`, `catch`, multiple `catch` blocks, and write a complete C++ program for Exceptions in Operator Overloaded Functions.**
> **Ans:**
> Exception handling uses **`try`** (monitored block), **`throw`** (raises an error), and **`catch`** (handles the error; `catch(...)` acts as a catch-all handler placed last).
>
> **Complete Program (Exceptions in Overloaded `operator[]`):**
> ```cpp
> #include <iostream>
> using namespace std;
>
> class SafeArray {
>     int arr[5];
> public:
>     int& operator[](int index) {
>         if (index < 0 || index >= 5)
>             throw "Index out of bounds!";
>         return arr[index];
>     }
> };
>
> int main() {
>     SafeArray sa;
>     try {
>         sa[2] = 40;
>         cout << "sa[2] = " << sa[2] << endl; // Output: sa[2] = 40
>         sa[10] = 50;                        // Throws exception
>     }
>     catch (const char *err) {
>         cout << "Caught: " << err << endl;  // Output: Caught: Index out of bounds!
>     }
>     return 0;
> }
> ```

**Q2. Explain the Standard Template Library (STL) and its three components in detail with a working C++ program.**
> **Ans:**
> The **STL** is a library of generic template classes and functions built around three components:
> 1. **Containers:** Store collections of data — Sequence (`vector`, `list`, `deque`), Associative (`set`, `map`), and Adapters (`stack`, `queue`).
> 2. **Algorithms:** Generic operations (`sort()`, `find()`, `reverse()`) in `<algorithm>`.
> 3. **Iterators:** Pointer-like objects (`begin()`, `end()`) connecting algorithms to containers.
>
> **Complete Program:**
> ```cpp
> #include <iostream>
> #include <vector>
> #include <algorithm>
> using namespace std;
>
> int main() {
>     vector<int> v = {30, 10, 20};
>     sort(v.begin(), v.end());
>     for (vector<int>::iterator it = v.begin(); it != v.end(); ++it) {
>         cout << *it << " "; // Output: 10 20 30
>     }
>     return 0;
> }
> ```
