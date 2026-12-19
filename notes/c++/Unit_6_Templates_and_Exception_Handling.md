# Unit 6: Templates and Exception Handling

> **Subject:** Object Oriented Programming with C++ (`MTCA23105`) — MCA I Semester 1
> **Teaching Hours:** 5 Hrs | **Module Weightage:** **11%** | **Course Outcome:** `CO-6` *(Apply the usage of templates, STL and exception handling mechanisms)*
> **Source Material:** `MTCA23105.pdf` *(Prepared directly from the official syllabus topics.)*

---

## 1. Templates (Generic Programming)

### Definition
**Templates** enable **generic programming**—writing type-independent functions (**Function Templates**) and classes (**Class Templates**) that operate on any data type (`int`, `float`, `double`, `string`) without duplicating code.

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

### Code
```cpp
#include <iostream>
using namespace std;

template <class T>
T findMax(T a, T b) {
    return (a > b) ? a : b;
}

template <class T>
class Box {
    T value;
public:
    Box(T v) : value(v) {}
    void show();
};

template <class T>
void Box<T>::show() {
    cout << "Value: " << value << endl;
}

int main() {
    cout << findMax(10, 20) << endl;   // 20
    cout << findMax(3.5, 2.1) << endl; // 3.5
    cout << findMax('A', 'Z') << endl; // Z

    Box<int> b1(100);
    Box<string> b2("C++");
    b1.show(); // Value: 100
    b2.show(); // Value: C++
    return 0;
}
```

### Important Points
- `template <class T>` and `template <typename T>` are interchangeable.
- Multiple generic types can be declared: `template <class T1, class T2>`.
- Template definitions must be visible at the point of instantiation.

### Advantages & Disadvantages
| Advantages | Disadvantages |
|---|---|
| Eliminates code duplication; type-safe at compile time | Increases compile time and binary size (code bloat) |
| Powers the entire C++ STL | Compiler error messages for templates can be verbose |

---

## 2. Introduction to Standard Template Library (STL)

### Definition
The **STL (Standard Template Library)** is a collection of generic C++ template classes and functions built around three core components:
1. **Containers:** Store data collections — **Sequence** (`vector`, `list`, `deque`), **Associative** (`set`, `multiset`, `map`, `multimap`), and **Adapters** (`stack`, `queue`, `priority_queue`).
2. **Algorithms:** Generic functions (`sort()`, `find()`, `binary_search()`, `reverse()`, `count()`) in `<algorithm>`.
3. **Iterators:** Pointer-like objects (`begin()`, `end()`) that traverse containers and connect algorithms to containers.

### Syntax
```cpp
#include <vector>
#include <algorithm>
vector<int> v = {30, 10, 20};
sort(v.begin(), v.end());
```

### Diagram
```text
[ Containers ] <--- [ Iterators ] ---> [ Algorithms ]
(vector, map)       (begin(), end())   (sort(), find())
```

### Code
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

### Important Points
- Iterators decouple algorithms from containers—the same `sort()` works on `vector`, `deque`, or raw arrays.
- `vector` grows dynamically in memory, unlike fixed-size arrays.

### Advantages & Disadvantages
| Advantages | Disadvantages |
|---|---|
| Tested, fast, reusable data structures & algorithms | Learning curve for iterator invalidation rules |

---

## 3. Exception Handling (`try`, `throw`, `catch`)

### Definition
**Exception Handling** is a structured runtime error-handling mechanism using **`try`** (monitored block), **`throw`** (raises an exception), and **`catch`** (handles the exception cleanly without crashing).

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

### Algorithm / Control Flow
1. Execution enters the `try` block.
2. When an error occurs, `throw` raises an exception object and jumps out of `try`.
3. Runtime searches matching `catch` blocks in order; `catch(...)` matches any remaining type.
4. Inside `catch`, `throw;` rethrows the exception to an outer handler.

### Diagram
```text
[ try { ... throw err; } ] ---> (Error Raised) ---> [ catch(type) ] ---> [ Recover & Continue ]
                                                          | (No Match)
                                                          v
                                                   std::terminate()
```

### Code
```cpp
#include <iostream>
using namespace std;

int main() {
    int a = 10, b = 0;
    try {
        if (b == 0) throw "Division by zero error!";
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
**Output:** `Caught Exception: Division by zero error!`

### Important Points
- If a thrown exception is **not caught**, `std::terminate()` aborts the program.
- Specific `catch` blocks must appear **before** `catch(...)`.

### Advantages & Disadvantages
| Advantages | Disadvantages |
|---|---|
| Separates normal logic from error-handling code | Slight runtime overhead when exceptions are thrown |

---

## 4. Exceptions in Constructors and Destructors

### Definition
- **Exceptions in Constructors:** Since constructors have **no return type**, throwing an exception is the standard way to signal construction failure.
- **Exceptions in Destructors:** Destructors must **never throw uncaught exceptions**, especially during stack unwinding.

### Code
```cpp
#include <iostream>
using namespace std;

class Account {
    double balance;
public:
    Account(double b) {
        if (b < 0) throw "Negative initial balance!";
        balance = b;
    }
    ~Account() { cout << "Account destroyed\n"; }
};

int main() {
    try {
        Account acc(-500);
    }
    catch (const char *msg) {
        cout << "Error: " << msg << endl; // Output: Error: Negative initial balance!
    }
    return 0;
}
```

### Important Points
- **Constructor Rule:** If a constructor throws, the object is incomplete and its **destructor is NOT called**—free any allocated memory before throwing.
- **Destructor Rule:** If a destructor throws during stack unwinding, C++ immediately calls `std::terminate()`. Always wrap cleanup in `try-catch` inside destructors.

---

## 5. Exceptions in Operator Overloaded Functions

### Definition
Overloaded operators (`[]`, `/`, `+`, `()`) can throw exceptions just like normal functions whenever invalid operations occur (e.g., array index out of bounds).

### Syntax
```cpp
ReturnType operator[](int index) {
    if (invalid) throw "Error message";
    return value;
}
```

### Code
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
        cout << "sa[2] = " << sa[2] << endl; // sa[2] = 40
        sa[10] = 50;                         // Triggers exception
    }
    catch (const char *err) {
        cout << "Error: " << err << endl;    // Error: Index out of bounds!
    }
    return 0;
}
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
> **Ans:** A function template uses `template <class T>` to define a single function that works for multiple data types (`int`, `double`, `char`). The compiler generates the appropriate type-specific version at compile time.
> ```cpp
> #include <iostream>
> using namespace std;
> template <class T>
> T findMax(T a, T b) { return (a > b) ? a : b; }
> int main() {
>     cout << findMax(10, 20) << endl;   // 20
>     cout << findMax(3.5, 2.1) << endl; // 3.5
>     return 0;
> }
> ```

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
> **Ans:** Constructors have no return type, so throwing an exception is the standard way to report construction failure. **Critical Rule:** If a constructor throws an exception, the object is incomplete and its **destructor is NOT called**, so any resources allocated prior to `throw` must be cleaned up manually.
> ```cpp
> #include <iostream>
> using namespace std;
> class Account {
>     double balance;
> public:
>     Account(double b) {
>         if (b < 0) throw "Negative initial balance!";
>         balance = b;
>     }
>     ~Account() { cout << "Account destroyed\n"; }
> };
> int main() {
>     try { Account acc(-500); }
>     catch (const char *msg) { cout << "Error: " << msg << endl; }
>     return 0;
> }
> ```

---

### 5 Marks Questions

**Q1. What is Exception Handling? Explain `try`, `throw`, `catch`, multiple `catch` blocks, and write a complete C++ program for Exceptions in Operator Overloaded Functions.**
> **Ans:**
> Exception handling uses **`try`** (monitored block), **`throw`** (raises an error), and **`catch`** (handles the error; `catch(...)` acts as a catch-all handler placed last).
> ```cpp
> #include <iostream>
> using namespace std;
> class SafeArray {
>     int arr[5];
> public:
>     int& operator[](int index) {
>         if (index < 0 || index >= 5) throw "Index out of bounds!";
>         return arr[index];
>     }
> };
> int main() {
>     SafeArray sa;
>     try {
>         sa[2] = 40; cout << sa[2] << endl; // 40
>         sa[10] = 50; // Triggers exception
>     }
>     catch (const char *err) { cout << "Error: " << err << endl; }
>     catch (...) { cout << "Unknown error\n"; }
>     return 0;
> }
> ```

**Q2. Explain the Standard Template Library (STL) and its three components in detail with a working C++ program.**
> **Ans:**
> The **STL** is a library of generic template classes and functions built around **Containers** (Sequence, Associative, Adapters), **Algorithms** (`sort()`, `find()`), and **Iterators** (`begin()`, `end()`).
> ```cpp
> #include <iostream>
> #include <vector>
> #include <algorithm>
> using namespace std;
> int main() {
>     vector<int> v = {30, 10, 20};
>     sort(v.begin(), v.end());
>     for (vector<int>::iterator it = v.begin(); it != v.end(); ++it)
>         cout << *it << " "; // Output: 10 20 30
>     return 0;
> }
> ```
