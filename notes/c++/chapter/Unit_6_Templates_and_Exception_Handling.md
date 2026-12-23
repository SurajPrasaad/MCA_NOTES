# Unit 6: Templates and Exception Handling

> **Subject:** Object Oriented Programming with C++ (`MTCA23105`) â€” MCA I Semester 1
> **Teaching Hours:** 5 Hrs | **Module Weightage:** **11%** | **Course Outcome:** `CO-6` *(Apply the usage of templates, STL and exception handling mechanisms)*
> **Source Material:** `Unit 6 Template and Exception Handling.pdf`, `Problem Statements on Function and Class Templates in C++.pdf`, & `MTCA23105.pdf`

---

## 1. Templates (Generic Programming)

### Definition
**Templates** enable **generic programming**â€”writing type-independent functions (**Function Templates**) and classes (**Class Templates**) that operate on any data type (`int`, `float`, `double`, `string`) without duplicating code.

### Key Features of Templates
- Avoids code duplication by allowing one function or class to work with multiple data types.
- Provides **compile-time type safety** (unlike `void*` pointers or `#define` macros).
- Can be **specialized** for specific data types when custom behavior is needed.
- Forms the foundation of the **C++ Standard Template Library (STL)** (`vector`, `map`, `sort`).

### Syntax
```cpp
// Function template:
template <typename T> // or: template <class T>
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
#include <string>
using namespace std;

// Function Template
template <typename T>
T add(T a, T b) {
    return a + b;
}

// Class Template with external member function
template <class T>
class Box {
    T value;
public:
    Box(T v) : value(v) {}
    void show();
};

template <class T>
void Box<T>::show() {
    cout << "Value: " << value << "\n";
}

int main() {
    cout << add<int>(5, 3) << "\n";       // 8
    cout << add<double>(2.5, 1.5) << "\n"; // 4

    Box<int> intBox(50);
    Box<string> strBox("Hello C++");
    intBox.show(); // Value: 50
    strBox.show(); // Value: Hello C++
    return 0;
}
```

### Important Points
- `template <class T>` and `template <typename T>` are completely interchangeable.
- Multiple generic types can be declared: `template <class T1, class T2>`.
- Template definitions must be visible to the compiler at the point of instantiation.

### Advantages & Disadvantages
| Advantages | Disadvantages |
|---|---|
| Eliminates code duplication; type-safe at compile time | Increases compile time and binary size (code bloat) |
| Powers the entire C++ STL | Compiler error messages for templates can be verbose |

---

## 2. Introduction to Standard Template Library (STL)

### Definition
The **STL (Standard Template Library)** is a collection of pre-built, generic C++ template classes and functions built around three core components that work in synergy:
1. **Containers:** Template classes that store data in organized structures.
2. **Algorithms:** Template functions (`<algorithm>`, `<numeric>`) that process container data (sorting, searching, modifying).
3. **Iterators:** Pointer-like objects (`<iterator>`) that traverse containers and connect algorithms to containers.

### Diagram
```text
[ Containers ] <--- [ Iterators ] ---> [ Algorithms ]
(vector, map)       (begin(), end())   (sort(), find())
```

### 2.1 STL Containers Overview
| Container | Category | Description | Header | Iterator |
|---|---|---|---|---|
| `vector` | Sequence | Dynamic array; fast random access | `<vector>` | Random access |
| `list` | Sequence | Doubly linked list; fast insert/delete anywhere | `<list>` | Bidirectional |
| `deque` | Sequence | Double-ended queue; fast insert/delete at both ends | `<deque>` | Random access |
| `set` | Associative | Stores unique sorted elements; fast lookup | `<set>` | Bidirectional |
| `multiset` | Associative | Stores sorted non-unique elements | `<set>` | Bidirectional |
| `map` | Associative | Unique key-value pairs, sorted by key (Red-Black Tree) | `<map>` | Bidirectional |
| `multimap` | Associative | Key-value pairs allowing duplicate keys (one-to-many) | `<map>` | Bidirectional |
| `stack` | Adapter | LIFO (Last-In-First-Out) | `<stack>` | None |
| `queue` | Adapter | FIFO (First-In-First-Out) | `<queue>` | None |
| `priority_queue` | Adapter | Highest-priority element is always at top | `<queue>` | None |

### 2.2 Common Container Methods
- **`vector`:** `push_back()`, `pop_back()`, `emplace_back()`, `size()`, `capacity()`, `empty()`, `at(i)`, `v[i]`, `front()`, `back()`, `insert()`, `erase()`, `clear()`, `resize()`, `reserve()`.
- **`list`:** `push_front()`, `push_back()`, `pop_front()`, `pop_back()`, `remove()`, `sort()`, `reverse()`, `unique()`, `merge()`, `splice()`.
- **`deque`:** `push_front()`, `push_back()`, `pop_front()`, `pop_back()`, `front()`, `back()`, `at(i)`.
- **`map`:** `insert({k, v})`, `m[k] = v`, `at(k)`, `find(k)`, `count(k)`, `erase(k)`, `lower_bound(k)`, `upper_bound(k)`, `size()`, `empty()`, `clear()`.

### 2.3 STL Iterators & Algorithms
- **5 Iterator Categories:** Input, Output, Forward, Bidirectional (`list`, `set`, `map`), Random Access (`vector`, `deque`).
- **Common `<algorithm>` & `<numeric>` Functions:** `sort()`, `binary_search()`, `find()`, `count()`, `reverse()`, `accumulate()`, `unique()`, `lower_bound()`, `upper_bound()`, `replace()`, `max()`, `min()`.

### Code (Vector, Map, Stack & Algorithms)
```cpp
#include <iostream>
#include <vector>
#include <map>
#include <stack>
#include <algorithm>
using namespace std;

int main() {
    // 1. Vector + Sort + Binary Search
    vector<int> v = {30, 10, 20, 40};
    sort(v.begin(), v.end()); // 10 20 30 40
    for (vector<int>::iterator it = v.begin(); it != v.end(); ++it)
        cout << *it << " ";
    cout << "\nFound 20? " << (binary_search(v.begin(), v.end(), 20) ? "Yes" : "No") << "\n";

    // 2. Map (Ordered Key-Value Store)
    map<int, string> m;
    m[101] = "Alice";
    m.insert({102, "Bob"});
    cout << "101: " << m.at(101) << "\n";

    // 3. Stack (LIFO)
    stack<string> s;
    s.push("Volvo");
    s.push("BMW");
    s.pop();
    cout << "Top: " << s.top() << "\n"; // Volvo
    return 0;
}
```

### Advantages & Disadvantages of STL
| Advantages | Disadvantages |
|---|---|
| Tested, fast, reusable data structures & algorithms | Learning curve for iterator invalidation rules |

---

## 3. Exception Handling (`try`, `throw`, `catch`)

### Definition
Program errors fall into three categories:
1. **Syntax Errors:** Language rule violations caught at compile time.
2. **Logical Errors:** Program runs but produces wrong results.
3. **Runtime Errors:** Unexpected errors during execution (e.g., division by zero, invalid memory/index, file I/O failure).

**Exception Handling** manages runtime errors cleanly by separating error-handling logic from normal logic using **`try`**, **`throw`**, and **`catch`**.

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
2. When an error occurs, `throw` raises an exception object (built-in type, standard `<stdexcept>` object, or custom class) and jumps out of `try`.
3. Runtime searches matching `catch` blocks in order; `catch(...)` matches any remaining type.
4. Inside `catch`, `throw;` rethrows the exception to an outer handler.

### Diagram
```text
[ try { ... throw err; } ] ---> (Error Raised) ---> [ catch(type) ] ---> [ Recover & Continue ]
                                                          | (No Match)
                                                          v
                                                   std::terminate()
```

### Standard Exception Hierarchy (`<stdexcept>`)
Instead of throwing raw integers or `const char*`, `<stdexcept>` provides ready-made classes derived from `std::exception` (message retrieved via `.what()`):
```text
std::exception
â”œâ”€â”€ logic_error
â”‚   â”œâ”€â”€ domain_error
â”‚   â”œâ”€â”€ invalid_argument
â”‚   â”œâ”€â”€ length_error
â”‚   â””â”€â”€ out_of_range
â””â”€â”€ runtime_error
    â”œâ”€â”€ range_error
    â”œâ”€â”€ overflow_error
    â””â”€â”€ underflow_error
```

### Code (Multiple Catch Blocks & `<stdexcept>`)
```cpp
#include <iostream>
#include <stdexcept>
using namespace std;

int main() {
    int a = 10, b = 0;
    try {
        if (b == 0)
            throw runtime_error("Division by zero error!");
        cout << a / b << endl;
    }
    catch (const runtime_error &e) {
        cout << "Runtime Exception: " << e.what() << endl;
    }
    catch (int code) {
        cout << "Error code: " << code << endl;
    }
    catch (...) {
        cout << "Unknown exception!" << endl;
    }
    return 0;
}
```
**Output:** `Runtime Exception: Division by zero error!`

### Important Points
- If a thrown exception is **not caught**, `std::terminate()` aborts the program.
- Specific `catch` blocks must appear **before** `catch(...)`.

---

## 4. Exceptions in Constructors and Destructors

### Definition
- **Exceptions in Constructors:** Since constructors have **no return type**, throwing an exception is the standard way to signal object construction failure.
- **Exceptions in Destructors:** Destructors must **never allow exceptions to escape**, especially during stack unwinding.

### Key Rules
- **Constructor Rule:** If a constructor throws, the object is considered never to have existed, so its **destructor is NOT called**. Any successfully constructed member variables or base classes are destroyed automatically in reverse order, **but** raw memory allocated with `new` inside that constructor before `throw` will leak unless cleaned up first.
- **Destructor Rule:** If a destructor throws during **stack unwinding** (while handling another active exception), C++ immediately calls `std::terminate()`, crashing the program. Always catch exceptions locally inside destructors.

### Code
```cpp
#include <iostream>
#include <stdexcept>
using namespace std;

class Robot {
    int battery;
public:
    Robot(int batteryLevel) {
        if (batteryLevel <= 0)
            throw runtime_error("Robot: No power to start!");
        battery = batteryLevel;
        cout << "Robot is awake!\n";
    }
    ~Robot() {
        cout << "Robot is sleeping.\n"; // Never runs if constructor throws
    }
};

int main() {
    try {
        Robot r(0);
    }
    catch (const exception &e) {
        cout << "Error: " << e.what() << endl; // Error: Robot: No power to start!
    }
    return 0;
}
```

---

## 5. Exceptions in Operator Overloaded Functions

### Definition
Overloaded operators (`=`, `+`, `-`, `[]`, `/`) can throw exceptions when invalid operations occur. Designing them properly requires **Exception Safety** so objects are never left in a half-modified or corrupted state.

### Levels of Exception Safety
1. **No-throw Guarantee (`noexcept`):** Guaranteed never to fail/throw (e.g., `swap`, destructors, comparison operators `==`, `<`).
2. **Strong Exception Guarantee:** All-or-nothing; if an operation fails, the program state rolls back to exactly what it was before (e.g., `operator=` using Copy-and-Swap).
3. **Basic Guarantee:** No memory is leaked if it fails, though the object may be in a different valid state.

### Strategy Summary Table
| Operator | Risk | Best Strategy |
|---|---|---|
| Assignment (`=`) | High: Object corruption if copy fails after `delete` | Use **Copy-and-Swap** idiom |
| Arithmetic (`+`, `-`) | Medium: Overflow / division by zero | Validate inputs before returning new object |
| Comparison (`==`, `!=`) | Low: Rarely fails | Mark as `noexcept` |
| Subscript (`[]`) | Medium: Out-of-bounds access | Throw `std::out_of_range` before accessing data |

### Code (`operator[]` & Copy-and-Swap `operator=`)
```cpp
#include <iostream>
#include <stdexcept>
#include <algorithm>
using namespace std;

class SafeArray {
    int *data;
    int size;
public:
    SafeArray(int s = 5) : size(s) { data = new int[size](); }
    SafeArray(const SafeArray &other) : size(other.size) {
        data = new int[size];
        copy(other.data, other.data + size, data);
    }
    ~SafeArray() { delete[] data; }

    friend void swap(SafeArray &a, SafeArray &b) noexcept {
        std::swap(a.data, b.data);
        std::swap(a.size, b.size);
    }

    // Strong Exception Guarantee via Copy-and-Swap
    SafeArray& operator=(SafeArray other) {
        swap(*this, other);
        return *this;
    }

    int& operator[](int index) {
        if (index < 0 || index >= size)
            throw out_of_range("Index out of bounds!");
        return data[index];
    }
};

int main() {
    SafeArray sa(5);
    try {
        sa[2] = 40;
        cout << "sa[2] = " << sa[2] << endl; // sa[2] = 40
        sa[10] = 50;                         // Throws out_of_range
    }
    catch (const out_of_range &err) {
        cout << "Error: " << err.what() << endl; // Error: Index out of bounds!
    }
    return 0;
}
```
