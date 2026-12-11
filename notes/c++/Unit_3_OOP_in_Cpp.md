# Unit 3: Object-Oriented Programming in C++

> **Subject:** Object Oriented Programming with C++ (`MTCA23105`) — MCA I Semester 1
> **Teaching Hours:** 15 Hrs | **Module Weightage:** **33% (Highest Weightage)** | **Course Outcome:** `CO-3` *(Implement object oriented programming methodology using C++)*
> **Source Material:** `ObjectOrientedProgrammingInC++.pdf` & `MTCA23105.pdf`

---

## 1. Classes, Objects & Access Specifiers

- **Class:** A user-defined data type created using `class`. It binds data and functions together (logical abstraction).
- **Object:** Physical instance of a class. Members are accessed using the dot (`.`) operator.

| Specifier | Accessibility | Default For |
|---|---|---|
| `private` | Accessible **only within** the class (and `friend`s) | `class` |
| `public` | Accessible **outside** the class via object | `struct` |
| `protected` | Accessible within the class and **derived classes** | — |

---

## 2. Defining Member Functions (Inside vs. Outside Class)

1. **Inside the Class:** Treated as **`inline`** by default (best for small functions).
2. **Outside the Class:** Declared inside and defined outside using the **scope resolution operator (`::`)**.

```cpp
#include <iostream>
using namespace std;

class Cube {
    int side;
public:
    void setSide(int s) { side = s; } // Defined inside (inline)
    int volume();                     // Declared inside
};

int Cube::volume() {                  // Defined outside using ::
    return side * side * side;
}

int main() {
    Cube c;
    c.setSide(3);
    cout << "Volume: " << c.volume() << endl; // Output: Volume: 27
    return 0;
}
```

### Memory Allocation for Objects
- **Member Functions:** Stored in a **common memory area** shared by all objects of the class (one copy).
- **Data Members:** Allocated **separately for each object** (`c1`, `c2` each get their own `side`).

---

## 3. `static` Data Members and `static` Member Functions

- **`static` Data Member:** Only **one copy** is shared by all objects; lifetime is the entire program; must be defined outside the class using `::`.
- **`static` Member Function:** Can access **only static members** and can be called directly via `ClassName::funcName()`.

```cpp
#include <iostream>
using namespace std;

class Item {
    int number;
    static int count; // Shared by all objects
public:
    void getData(int a) {
        number = a;
        count++;
    }
    static void showCount() {
        cout << "Total objects: " << count << endl;
    }
};

int Item::count = 0; // Definition outside class

int main() {
    Item i1, i2, i3;
    i1.getData(100);
    i2.getData(200);
    i3.getData(300);
    Item::showCount(); // Output: Total objects: 3
    return 0;
}
```

---

## 4. `const` Objects and `const` Member Functions

A `const` object cannot be modified after initialization and can **only** call `const` member functions.

```cpp
#include <iostream>
using namespace std;

class Student {
    int rollNo;
    string name;
public:
    Student(int r, string n) : rollNo(r), name(n) {}
    void display() const { // const member function
        cout << "Roll: " << rollNo << ", Name: " << name << endl;
    }
};

int main() {
    const Student s(1, "Aarav");
    s.display(); // Output: Roll: 1, Name: Aarav
    return 0;
}
```

---

## 5. Arrays of Objects

```cpp
#include <iostream>
using namespace std;

class Employee {
    string name;
    int age;
public:
    void setData(string n, int a) { name = n; age = a; }
    void putData() { cout << name << " (" << age << ")" << endl; }
};

int main() {
    Employee manager[2]; // Array of 2 Employee objects
    manager[0].setData("Rahul", 30);
    manager[1].setData("Neha", 28);

    for (int i = 0; i < 2; i++) {
        manager[i].putData();
    }
    return 0;
}
```
**Output:**
```text
Rahul (30)
Neha (28)
```

---

## 6. Objects as Function Arguments & Returning Objects

Objects can be passed **by value** (copy) or **by reference** (original), and functions can **return objects**.

```cpp
#include <iostream>
using namespace std;

class Time {
    int hours, minutes;
public:
    void setTime(int h, int m) { hours = h; minutes = m; }
    void display() { cout << hours << " hrs " << minutes << " mins" << endl; }

    // Passing objects as parameters and returning an object
    Time addTime(Time t1, Time t2) {
        Time temp;
        temp.minutes = t1.minutes + t2.minutes;
        temp.hours = t1.hours + t2.hours + (temp.minutes / 60);
        temp.minutes %= 60;
        return temp;
    }
};

int main() {
    Time t1, t2, t3;
    t1.setTime(2, 45);
    t2.setTime(1, 30);
    t3 = t3.addTime(t1, t2);
    t3.display(); // Output: 4 hrs 15 mins
    return 0;
}
```

---

## 7. Friend Functions

A **non-member function** declared inside a class with `friend` so it can access `private` and `protected` members.
- Cannot be called using an object (`obj.func()` is invalid).
- Can be declared in `private` or `public` section without changing its meaning.

```cpp
#include <iostream>
using namespace std;

class B; // Forward declaration

class A {
    int x;
public:
    A(int val) : x(val) {}
    friend void findMax(A, B);
};

class B {
    int y;
public:
    B(int val) : y(val) {}
    friend void findMax(A, B);
};

void findMax(A objA, B objB) {
    cout << "Max = " << ((objA.x > objB.y) ? objA.x : objB.y) << endl;
}

int main() {
    A a(15);
    B b(25);
    findMax(a, b); // Output: Max = 25
    return 0;
}
```

---

## 8. Constructors, Types, Dynamic Initialization & Destructors

- **Constructor:** Same name as class, no return type (not even `void`), automatically called on object creation.
- **Types:**
  1. **Default Constructor:** No parameters.
  2. **Parameterized Constructor:** Accepts arguments.
  3. **Copy Constructor:** Takes a reference to an object of the same class.
- **Dynamic Constructor:** Allocates memory dynamically inside the constructor using `new`.
- **Destructor (`~ClassName`):** Takes no arguments, no return type; frees memory when the object is destroyed.

### Example: Default, Parameterized, Copy Constructors & Destructor
```cpp
#include <iostream>
using namespace std;

class Point {
    int x, y;
public:
    Point() { x = 0; y = 0; }                      // Default
    Point(int a, int b) { x = a; y = b; }          // Parameterized
    Point(const Point &p) { x = p.x; y = p.y; }    // Copy
    ~Point() { cout << "Destructor called\n"; }    // Destructor

    void show() { cout << "(" << x << ", " << y << ")" << endl; }
};

int main() {
    Point p1;          // Calls Default
    Point p2(10, 20);  // Calls Parameterized
    Point p3(p2);      // Calls Copy
    p1.show(); p2.show(); p3.show();
    return 0;
}
```

### Example: Dynamic Initialization of Objects (Dynamic Constructor)
```cpp
#include <iostream>
using namespace std;

class DynamicArray {
    int *arr, size;
public:
    DynamicArray(int n) {
        size = n;
        arr = new int[size]; // Dynamic allocation at runtime
        for (int i = 0; i < size; i++) arr[i] = (i + 1) * 10;
    }
    void show() {
        for (int i = 0; i < size; i++) cout << arr[i] << " ";
        cout << endl;
    }
    ~DynamicArray() {
        delete[] arr; // Frees dynamic memory
    }
};

int main() {
    DynamicArray d(4);
    d.show(); // Output: 10 20 30 40
    return 0;
}
```

---

## 9. Operator Overloading

Gives special meaning to existing C++ operators for user-defined types.

### Member Function vs. Friend Function Argument Count
| Operator Type | Member Function | Friend Function |
|---|---|---|
| **Unary** (e.g., `-x`) | **0** arguments | **1** argument |
| **Binary** (e.g., `x + y`) | **1** argument | **2** arguments |

### Complete Example: Overloading Binary `+` (Member) and Unary `-` (Friend)
```cpp
#include <iostream>
using namespace std;

class Vector {
    int x, y;
public:
    Vector(int a = 0, int b = 0) : x(a), y(b) {}

    // Binary + using member function (1 argument)
    Vector operator+(Vector v) {
        return Vector(x + v.x, y + v.y);
    }

    // Unary - using friend function (1 argument)
    friend Vector operator-(Vector v);

    void display() {
        cout << "(" << x << ", " << y << ")" << endl;
    }
};

Vector operator-(Vector v) {
    return Vector(-v.x, -v.y);
}

int main() {
    Vector v1(3, 4), v2(1, 2), v3, v4;
    v3 = v1 + v2; // Calls v1.operator+(v2)
    v4 = -v1;     // Calls operator-(v1)

    cout << "v1 + v2 = "; v3.display(); // (4, 6)
    cout << "-v1 = ";     v4.display(); // (-3, -4)
    return 0;
}
```

### Rules & Restrictions
1. Only existing operators can be overloaded; precedence, associativity, and arity cannot change.
2. At least one operand must be a user-defined type.
3. **Non-Overloadable Operators:** `.`, `.*`, `::`, `?:`, `sizeof`.
4. **Cannot Use `friend` (Must Be Member Functions):** `=`, `()`, `[]`, `->`.

---

## 10. Type Conversions

| Conversion Type | Where Logic Is Written | Mechanism Used |
|---|---|---|
| **Basic $\rightarrow$ Class** | Destination class | Single-argument **Constructor** |
| **Class $\rightarrow$ Basic** | Source class | **Casting (Conversion) Operator** |
| **Class $\rightarrow$ Class** | Source OR Destination class | Casting Operator (Source) **OR** Constructor (Destination) |

### 1. Basic Type to Class Type (via Constructor)
```cpp
#include <iostream>
using namespace std;

class Distance {
    int meters;
public:
    Distance(int m) { meters = m; } // Single-arg constructor
    void show() { cout << meters << " meters" << endl; }
};

int main() {
    Distance d = 50; // int (basic) -> Distance (class)
    d.show();        // Output: 50 meters
    return 0;
}
```

### 2. Class Type to Basic Type (via Casting Operator)
**Conditions:** Must be a class member, must **not** specify a return type, and must **not** take any arguments.
```cpp
#include <iostream>
using namespace std;

class Time {
    int hrs, mins;
public:
    Time(int h, int m) : hrs(h), mins(m) {}
    operator int() { // Casting operator: Time -> int (total minutes)
        return (hrs * 60) + mins;
    }
};

int main() {
    Time t(2, 30);
    int totalMins = t; // Class -> Basic (int)
    cout << "Total Minutes: " << totalMins << endl; // Output: 150
    return 0;
}
```

### 3. Class Type to Another Class Type
For `objX = objY;` (`objY` = source, `objX` = destination):
```cpp
#include <iostream>
using namespace std;

class Rupees {
    float rs;
public:
    Rupees(float r) : rs(r) {}
    float getRs() { return rs; }
};

class Paise {
    float p;
public:
    Paise() : p(0) {}
    // Method 1: Single-arg constructor in Destination class (Paise)
    Paise(Rupees r) {
        p = r.getRs() * 100;
    }
    void show() { cout << p << " paise" << endl; }
};

int main() {
    Rupees r(5.5);
    Paise p = r; // Class (Rupees) -> Class (Paise)
    p.show();    // Output: 550 paise
    return 0;
}
```

---

## Exam Question Bank (Unit 3 — 33% Weightage)

### 2 Marks Questions

**Q1. Differentiate between `struct` and `class` in C++.**
> **Ans:** In a `struct`, members are **`public`** by default, whereas in a `class`, members are **`private`** by default.

**Q2. What is a `static` data member?**
> **Ans:** A `static` data member is shared by all objects of a class (only one copy exists for the entire program lifetime) and must be defined outside the class using `::` (e.g., `int Item::count = 0;`).

**Q3. What is a Destructor? State its syntax.**
> **Ans:** A destructor is a special member function with the same name as the class preceded by `~` (e.g., `~Point()`). It takes no arguments, has no return type, and frees resources when an object is destroyed.

**Q4. List the operators that cannot be overloaded as `friend` functions.**
> **Ans:** `=` (assignment), `()` (function call), `[]` (subscript), and `->` (member access via pointer).

**Q5. State the three conditions for a casting (conversion) operator function.**
> **Ans:** (1) Must be a class member function, (2) Must not specify a return type, (3) Must not take any arguments.

---

### 3 Marks Questions

**Q1. Explain how memory is allocated for objects of a class in C++.**
> **Ans:** Member functions are stored once in a common memory area shared by all objects. Data members are allocated separate memory for each individual object (`p1`, `p2`, `p3`), except `static` data members which have only one shared copy.

**Q2. Explain `const` objects and `const` member functions with an example.**
> **Ans:** A `const` object (e.g., `const Student s(1, "Aarav");`) cannot be modified after creation and can **only** invoke `const` member functions (`void display() const`), which guarantee not to modify any data member.

**Q3. Differentiate between Constructors and Destructors.**
> **Ans:**
> | Feature | Constructor | Destructor |
> |---|---|---|
> | **Purpose** | Initializes data members | Deallocates memory / cleanup |
> | **Name** | `ClassName` | `~ClassName` |
> | **Overloading** | Can take args & be overloaded | No args; cannot be overloaded |

---

### 4 Marks Questions

**Q1. Explain Copy Constructor and Dynamic Constructor with C++ code examples.**
> **Ans:**
> - **Copy Constructor:** `Point(const Point &p) { x = p.x; y = p.y; }` initializes a new object from an existing object (`Point p3(p2);`).
> - **Dynamic Constructor:** Allocates memory at runtime using `new` inside the constructor (`arr = new int[n];`) and releases it in the destructor (`delete[] arr;`). *(See Section 8 for full runnable programs.)*

**Q2. Explain `static` data members and `static` member functions with a complete C++ program.**
> **Ans:** Static data members maintain class-wide shared state (`int Item::count = 0;`), while static member functions (`static void showCount()`) can only access static members and are invoked via `Item::showCount();`. *(Include the complete `Item` program from Section 3.)*

**Q3. Explain the rules for Operator Overloading in C++.**
> **Ans:** Only existing operators can be overloaded; at least one operand must be user-defined; precedence/associativity/arity cannot change; `.`, `.*`, `::`, `?:`, `sizeof` cannot be overloaded; `=`, `()`, `[]`, `->` must be member functions; unary member takes 0 args (friend takes 1), binary member takes 1 arg (friend takes 2).

---

### 5 Marks Questions

**Q1. Explain all three types of Type Conversions in C++ with complete C++ programs.**
> **Ans:**
> 1. **Basic $\rightarrow$ Class:** Single-argument constructor in destination class (`Distance(int m)`).
> 2. **Class $\rightarrow$ Basic:** Casting operator in source class (`operator int()`).
> 3. **Class $\rightarrow$ Class:** Constructor in destination class (`Paise(Rupees r)`) or casting operator in source class.
> Include the complete runnable programs from Section 10.

**Q2. Write a complete C++ program to overload binary `+` (using member function) and unary `-` (using friend function) for a `Vector` class.**
> **Ans:** Explain member vs. friend argument counts (binary member = 1 arg; unary friend = 1 arg) and provide the complete `Vector` program from Section 9 with `v3 = v1 + v2;` and `v4 = -v1;` producing `(4, 6)` and `(-3, -4)`.
