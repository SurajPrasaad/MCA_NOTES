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

---

## 6. Solved Problem Statements on Function & Class Templates (College Sheet)

> Complete solutions for all 8 problems from `Problem Statements on Function and Class Templates in C++.pdf`.

### Problem 1: `calculateDiscount()` Function Template
> Create a function template named `calculateDiscount()`. Accept original price and discount percentage, calculate and return final price, supporting `int`, `float`, and `double`.

```cpp
#include <iostream>
using namespace std;

template <typename T>
T calculateDiscount(T price, T discountPercent) {
    return price - (price * discountPercent / static_cast<T>(100));
}

int main() {
    cout << "Int final price: " << calculateDiscount<int>(1000, 10) << endl;
    cout << "Float final price: " << calculateDiscount<float>(499.50f, 15.0f) << endl;
    cout << "Double final price: " << calculateDiscount<double>(2500.75, 12.5) << endl;
    return 0;
}
```

### Problem 2: `findMaximum()` Function Template
> Create a function template named `findMaximum()`. Accept three values of the same data type, return the largest, and test with integer marks and floating-point scores.

```cpp
#include <iostream>
using namespace std;

template <typename T>
T findMaximum(T a, T b, T c) {
    T maxVal = a;
    if (b > maxVal) maxVal = b;
    if (c > maxVal) maxVal = c;
    return maxVal;
}

int main() {
    cout << "Max Marks (int): " << findMaximum(78, 92, 85) << endl;
    cout << "Max Score (float): " << findMaximum(88.5f, 91.25f, 89.75f) << endl;
    return 0;
}
```

### Problem 3: `BankAccount` Class Template
> Store account holder's name and balance (`float`, `double`). Implement `deposit()`, `withdraw()` (prevent overdraw), and `displayBalance()`.

```cpp
#include <iostream>
#include <string>
using namespace std;

template <typename T>
class BankAccount {
    string holderName;
    T balance;
public:
    BankAccount(string name = "", T initialBalance = 0)
        : holderName(name), balance(initialBalance) {}

    void deposit(T amount) {
        if (amount > 0) balance += amount;
    }

    void withdraw(T amount) {
        if (amount <= 0) {
            cout << "Invalid withdrawal amount.\n";
        } else if (amount > balance) {
            cout << "Insufficient balance! Withdrawal denied.\n";
        } else {
            balance -= amount;
        }
    }

    void displayBalance() const {
        cout << "Holder: " << holderName << " | Balance: " << balance << endl;
    }
};

int main() {
    BankAccount<double> acc("Rahul", 5000.50);
    acc.deposit(1500.25);
    acc.withdraw(7000.00); // Denied
    acc.withdraw(2000.00);
    acc.displayBalance();  // Holder: Rahul | Balance: 4500.75
    return 0;
}
```

### Problem 4: `Product` Class Template
> Store product name, quantity, and unit price (supporting different numeric types). Validate non-negative quantity and price, calculate total value, and display details.

```cpp
#include <iostream>
#include <string>
#include <stdexcept>
using namespace std;

template <typename Q, typename P>
class Product {
    string name;
    Q quantity;
    P unitPrice;
public:
    Product(string n, Q q, P p) : name(n) {
        if (q < 0 || p < 0)
            throw invalid_argument("Quantity and unit price must be non-negative!");
        quantity = q;
        unitPrice = p;
    }

    double totalValue() const {
        return static_cast<double>(quantity) * static_cast<double>(unitPrice);
    }

    void display() const {
        cout << "Product: " << name << " | Qty: " << quantity
             << " | Unit Price: " << unitPrice
             << " | Total: " << totalValue() << endl;
    }
};

int main() {
    try {
        Product<int, double> p1("Laptop", 3, 55000.50);
        p1.display();
        Product<double, float> p2("Rice (kg)", 2.5, 60.0f);
        p2.display();
    } catch (const exception &e) {
        cout << "Error: " << e.what() << endl;
    }
    return 0;
}
```

### Problem 5: `PatientRecord` Class Template
> Store `patientID` and numeric `PatientMeasurement` (`int`, `float`, `double`). Implement update, retrieve, and display with permitted range validation.

```cpp
#include <iostream>
#include <stdexcept>
using namespace std;

template <typename T>
class PatientRecord {
    int patientID;
    T measurement;
    T minAllowed, maxAllowed;
public:
    PatientRecord(int id = 0, T val = 0, T minR = 0, T maxR = 200)
        : patientID(id), minAllowed(minR), maxAllowed(maxR) {
        updateMeasurement(val);
    }

    void updateMeasurement(T val) {
        if (val < minAllowed || val > maxAllowed)
            throw out_of_range("Measurement outside permitted range!");
        measurement = val;
    }

    T getMeasurement() const { return measurement; }

    void display() const {
        cout << "Patient ID: " << patientID
             << " | Measurement: " << measurement << endl;
    }
};

int main() {
    try {
        PatientRecord<double> pr(101, 98.6, 95.0, 106.0);
        pr.display();
        pr.updateMeasurement(99.4);
        cout << "Updated: " << pr.getMeasurement() << endl;
    } catch (const exception &e) {
        cout << "Validation Error: " << e.what() << endl;
    }
    return 0;
}
```

### Problem 6: Managing Accounts with `map<int, BankAccount<double>>`
```cpp
#include <iostream>
#include <map>
#include <string>
using namespace std;

template <typename T>
class BankAccount {
    string holderName;
    T balance;
public:
    BankAccount(string name = "", T bal = 0) : holderName(name), balance(bal) {}
    void deposit(T amt) { if (amt > 0) balance += amt; }
    void withdraw(T amt) {
        if (amt > 0 && amt <= balance) balance -= amt;
        else cout << "Withdrawal failed for " << holderName << "!\n";
    }
    void displayBalance() const {
        cout << holderName << " -> Balance: " << balance << endl;
    }
};

int main() {
    map<int, BankAccount<double>> accounts;
    accounts[1001] = BankAccount<double>("Aarav", 10000.0);
    accounts[1002] = BankAccount<double>("Priya", 25000.0);

    accounts[1001].deposit(2500.0);
    accounts[1002].withdraw(30000.0); // Prevented

    for (auto &entry : accounts) {
        cout << "Acc #" << entry.first << ": ";
        entry.second.displayBalance();
    }
    return 0;
}
```

### Problem 7: Sorting `vector<Product<int, double>>` Using STL `sort()`
```cpp
#include <iostream>
#include <vector>
#include <algorithm>
#include <stdexcept>
using namespace std;

template <typename Q, typename P>
class Product {
    string name;
    Q quantity;
    P unitPrice;
public:
    Product(string n, Q q, P p) : name(n) {
        if (q < 0 || p < 0) throw invalid_argument("Negative values not allowed!");
        quantity = q; unitPrice = p;
    }
    double totalValue() const { return static_cast<double>(quantity) * unitPrice; }
    void display() const {
        cout << name << " | Qty: " << quantity << " | Price: " << unitPrice
             << " | Total: " << totalValue() << endl;
    }
};

int main() {
    vector<Product<int, double>> inventory;
    inventory.push_back(Product<int, double>("Mouse", 10, 500.0));
    inventory.push_back(Product<int, double>("Monitor", 2, 12000.0));
    inventory.push_back(Product<int, double>("Keyboard", 5, 1200.0));

    sort(inventory.begin(), inventory.end(),
         [](const Product<int, double> &a, const Product<int, double> &b) {
             return a.totalValue() < b.totalValue();
         });

    for (const auto &p : inventory) p.display();
    return 0;
}
```

### Problem 8: Managing Records with `map<int, PatientRecord<double>>`
```cpp
#include <iostream>
#include <map>
#include <stdexcept>
using namespace std;

template <typename T>
class PatientRecord {
    int patientID;
    T measurement;
    T minR, maxR;
public:
    PatientRecord(int id = 0, T m = 0, T lo = 0, T hi = 200)
        : patientID(id), minR(lo), maxR(hi) {
        updateMeasurement(m);
    }
    void updateMeasurement(T m) {
        if (m < minR || m > maxR) throw out_of_range("Measurement out of range!");
        measurement = m;
    }
    T getMeasurement() const { return measurement; }
    void display() const {
        cout << "ID: " << patientID << " | Measurement: " << measurement << endl;
    }
};

int main() {
    map<int, PatientRecord<double>> records;
    try {
        records[1] = PatientRecord<double>(1, 98.4, 95.0, 106.0);
        records[2] = PatientRecord<double>(2, 101.2, 95.0, 106.0);
        records[1].updateMeasurement(99.0);
        for (const auto &kv : records) kv.second.display();
    } catch (const exception &e) {
        cout << "Error: " << e.what() << endl;
    }
    return 0;
}
```
