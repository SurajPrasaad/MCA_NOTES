# Unit 3: Object-Oriented Programming in C++

> **Subject:** Object Oriented Programming with C++ (`MTCA23105`) — MCA I Semester 1
> **Teaching Hours:** 15 Hrs | **Module Weightage:** **33% (Highest Weightage)** | **Course Outcome:** `CO-3` *(Implement object oriented programming methodology using C++)*
> **Source Material:** `ObjectOrientedProgrammingInC++.pdf` & `MTCA23105.pdf`

---

## 1. Classes, Objects & Access Specifiers

### Detailed Notes
- **Class:** A user-defined data type created using the `class` keyword (evolved from `struct` in C). It binds **data members** (variables) and **member functions** (methods) together into a single logical unit. A class is a **logical abstraction**—defining a class does not allocate memory.
- **Object:** A physical entity / **instance of a class**. Memory is allocated only when an object is created.
- **Access Specifiers & Data Hiding:**
  - **`private`:** Accessible **only within** the class (and by `friend` functions/classes). This is the **default** access specifier in a `class`. Outside code has no direct entry to private members (**Data Hiding**).
  - **`public`:** Accessible **from anywhere** outside the class using an object and the dot (`.`) operator. This is the **default** access specifier in a `struct`.
  - **`protected`:** Behaves like `private` for outside code, but is **accessible inside derived (child) classes** during inheritance.

### Syntax
```cpp
class ClassName {
    // private by default
    int privateData;

public:
    // accessible from outside
    void setData(int val);
    void display();

protected:
    // accessible in derived classes
    int protectedData;
}; // Semicolon is mandatory

// Object creation:
ClassName obj1, obj2;
obj1.setData(10); // Member access via dot (.) operator
```

### Example
```cpp
#include <iostream>
using namespace std;

class Product {
private:
    int pno;
    float cost;

public:
    void getData(int a, float b) {
        pno = a;
        cost = b;
    }
    void putData() {
        cout << "Product No: " << pno << ", Cost: " << cost << endl;
    }
};

int main() {
    Product p1, p2;
    p1.getData(101, 250.50);
    p2.getData(102, 499.00);
    p1.putData();
    p2.putData();
    return 0;
}
```
**Output:**
```text
Product No: 101, Cost: 250.5
Product No: 102, Cost: 499
```

### Important Points
- A class definition **must end with a semicolon (`;`)**.
- In C++, `class` defaults to `private`, whereas `struct` defaults to `public`.
- Outside code cannot directly access `private` data (`p1.pno = 5;` causes a compile error); it must go through `public` member functions.

---

## 2. Defining Member Functions & Memory Allocation

### Detailed Notes
Member functions can be defined in two ways:
1. **Inside the Class Definition:** Defined directly inside the `class { ... }` block. Such functions are automatically treated as **`inline`** by the compiler and are ideal for small, 1–3 line functions.
2. **Outside the Class Definition:** Only the prototype (declaration) is written inside the class; the full definition is written outside using the **scope resolution operator (`::`)** to tell the compiler which class the function belongs to.
3. **Private Member Functions:** Helper functions declared under `private:` that can only be called by other member functions of the same class (used for internal repeated tasks).
4. **Memory Allocation for Objects:**
   - **Member Functions** are stored **only once** in a common memory area shared by all objects of the class.
   - **Data Members** are allocated **separately for each object** (`p1`, `p2`, `p3` each get their own copy of `pno` and `cost`).

### Syntax
```cpp
// Outside class definition syntax:
return_type ClassName::functionName(parameter_list) {
    // function body
}
```

### Example
```cpp
#include <iostream>
using namespace std;

class Cube {
    int side;
    int calculate() { return side * side * side; } // Private member function (inline)

public:
    void setSide(int s) { side = s; } // Defined inside (inline)
    void showVolume();                // Declared inside
};

void Cube::showVolume() {             // Defined outside using ::
    cout << "Volume = " << calculate() << endl;
}

int main() {
    Cube c;
    c.setSide(4);
    c.showVolume();
    return 0;
}
```
**Output:**
```text
Volume = 64
```

### Important Points
- Functions defined inside a class do **not** use `ClassName::` and are implicitly `inline`.
- Functions defined outside a class are **not** `inline` by default (unless explicitly prefixed with `inline`).
- A private member function cannot be called from `main()` using `c.calculate()`.

---

## 3. `static` Data Members and `static` Member Functions

### Detailed Notes
- **`static` Data Member:**
  - Declared inside the class with the `static` keyword.
  - **Only one copy** is created in memory and **shared by all objects** of that class.
  - Its visibility is within the class, but its **lifetime is the entire program** (initialized to `0` by default).
  - It **must be defined outside the class** using `::` so memory is allocated.
- **`static` Member Function:**
  - Declared inside the class with `static`.
  - Can access **only `static` data members and other `static` functions** (it has no `this` pointer).
  - Can be called directly using the **class name** (`ClassName::func()`) even if no object exists.

### Syntax
```cpp
class ClassName {
    static int count; // Declaration inside class
public:
    static void showCount(); // Static function
};

int ClassName::count = 0; // Mandatory definition outside class
// Call: ClassName::showCount();
```

### Example
```cpp
#include <iostream>
using namespace std;

class Item {
    int number;
    static int count; // Shared across all Item objects
public:
    void getData(int a) {
        number = a;
        count++;
    }
    void showNumber() {
        cout << "Number: " << number << endl;
    }
    static void showCount() {
        cout << "Total Objects Used: " << count << endl;
    }
};

int Item::count = 0; // Memory allocation

int main() {
    Item i1, i2, i3;
    i1.getData(100);
    i2.getData(200);
    i3.getData(300);

    Item::showCount(); // Called using class name
    return 0;
}
```
**Output:**
```text
Total Objects Used: 3
```

### Important Points
- Forgetting `int Item::count = 0;` outside the class causes a **linker error (undefined reference)**.
- A `static` member function **cannot** access non-static data members (e.g., `number`) directly.
- Static members exist independently of any object instances.

---

## 4. `const` Objects and `const` Member Functions

### Detailed Notes
- **`const` Object:** An object declared with the `const` keyword cannot have any of its data members modified after initialization.
- **`const` Member Function:** A member function declared with `const` after its parameter list guarantees it will **not modify any data member** of the object. A `const` object can **only** call `const` member functions.

### Syntax
```cpp
const ClassName obj(args);       // const object
void funcName() const { ... }    // const member function
```

### Example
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
    void changeRoll(int r) { // non-const function
        rollNo = r;
    }
};

int main() {
    const Student s(1, "Aarav");
    s.display();        // Valid: const object calling const function
    // s.changeRoll(2); // Compile Error: const object cannot call non-const function
    return 0;
}
```
**Output:**
```text
Roll: 1, Name: Aarav
```

### Important Points
- Calling a non-`const` function on a `const` object produces a **compile-time error**, even if that function doesn't actually modify any variable.
- Inside a `const` member function, attempting to assign a value to a non-mutable data member is a compile error.

---

## 5. Arrays of Objects

### Detailed Notes
Just like arrays of `int` or `struct`, we can create an array of objects of a class. Each element in the array is a complete object stored in **contiguous memory**, and its members are accessed using `arrayName[index].member`.

### Syntax
```cpp
ClassName arrayName[size];
arrayName[i].memberFunction();
```

### Example
```cpp
#include <iostream>
using namespace std;

class Employee {
    string name;
    int age;
public:
    void setData(string n, int a) {
        name = n;
        age = a;
    }
    void putData() {
        cout << "Name: " << name << ", Age: " << age << endl;
    }
};

int main() {
    Employee manager[3]; // Array of 3 objects
    manager[0].setData("Rahul", 30);
    manager[1].setData("Neha", 28);
    manager[2].setData("Karan", 35);

    for (int i = 0; i < 3; i++) {
        manager[i].putData();
    }
    return 0;
}
```
**Output:**
```text
Name: Rahul, Age: 30
Name: Neha, Age: 28
Name: Karan, Age: 35
```

### Important Points
- When an array of objects is declared, the **default constructor** is automatically called for each element.
- Useful for managing records of multiple entities (students, employees, products) in memory.

---

## 6. Objects as Function Parameters & Returning Objects

### Detailed Notes
Objects can be passed to functions and returned from functions just like built-in data types:
1. **Pass by Value:** A **copy** of the object is passed to the function. Modifications inside the function do **not** affect the original object.
2. **Pass by Reference (`&`):** The **reference/address** of the original object is passed. Modifications inside the function **directly affect** the original object (also avoids copying overhead).
3. **Returning an Object:** A function can create a temporary object, compute a result, and return it to the caller.

### Syntax
```cpp
ReturnClass funcName(ClassName objByValue, ClassName &objByRef);
```

### Example
```cpp
#include <iostream>
using namespace std;

class Time {
    int hours, minutes;
public:
    void setTime(int h, int m) { hours = h; minutes = m; }
    void display() { cout << hours << " hrs " << minutes << " mins" << endl; }

    // Passing objects by value & returning an object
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
    t3.display();
    return 0;
}
```
**Output:**
```text
4 hrs 15 mins
```

### Important Points
- Prefer **pass by reference (`const ClassName &obj`)** for large objects to save memory and copy time.
- Returning an object by value is common in operator overloading (e.g., `c3 = c1 + c2`).

---

## 7. Friend Functions

### Detailed Notes
A **friend function** is a **non-member function** that is granted special permission (using the `friend` keyword inside the class) to access `private` and `protected` members of one or more classes.

### Syntax
```cpp
class ClassName {
    int privateVar;
public:
    friend return_type funcName(ClassName obj); // Declaration inside class
};

return_type funcName(ClassName obj) {         // Definition outside (no :: or friend)
    // Can access obj.privateVar directly
}
```

### Example (Bridge Between Two Classes)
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
    if (objA.x > objB.y)
        cout << "Max = " << objA.x << endl;
    else
        cout << "Max = " << objB.y << endl;
}

int main() {
    A a(15);
    B b(25);
    findMax(a, b); // Called like a normal function, NOT a.findMax()
    return 0;
}
```
**Output:**
```text
Max = 25
```

### Important Points
1. It is **not in the scope** of the class where it is declared, so it **cannot be called using an object** (`a.findMax()` is invalid).
2. It must use an object and dot operator (`objA.x`) to access private members (it has no `this` pointer).
3. It can be declared in either `private` or `public` section without changing its behavior.
4. Usually takes objects as arguments.
5. **Friendship is not mutual or inherited:** If A is a friend of B, B is not automatically a friend of A.

---

## 8. Constructors, Types, Dynamic Initialization & Destructors

### Detailed Notes
- **Constructor:** A special member function with the **same name as the class**, automatically invoked when an object is created to **initialize data members**.
- **Types of Constructors:**
  1. **Default Constructor:** Takes **no parameters** (or all parameters have default values).
  2. **Parameterized Constructor:** Accepts arguments to initialize objects with custom values.
  3. **Copy Constructor:** Takes a `const` reference to an object of the same class to create a copy of an existing object.
- **Dynamic Initialization (Dynamic Constructor):** Memory for array/pointer members is allocated dynamically at runtime inside the constructor using `new` (useful when size is decided at runtime).
- **Destructor (`~ClassName`):** A special member function automatically called when an object goes out of scope or is deleted with `delete`. Used to **deallocate memory** and release resources.

### Syntax
```cpp
class ClassName {
public:
    ClassName();                        // Default constructor
    ClassName(int x);                   // Parameterized constructor
    ClassName(const ClassName &obj);    // Copy constructor
    ~ClassName();                       // Destructor
};
```

### Example 1: Default, Parameterized, Copy Constructors & Destructor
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
    Point p3(p2);      // Calls Copy (also Point p3 = p2;)

    p1.show();
    p2.show();
    p3.show();
    return 0;          // Destructor runs 3 times in reverse order (p3, p2, p1)
}
```
**Output:**
```text
(0, 0)
(10, 20)
(10, 20)
Destructor called
Destructor called
Destructor called
```

### Example 2: Dynamic Initialization of Objects
```cpp
#include <iostream>
using namespace std;

class DynamicArray {
    int *arr, size;
public:
    DynamicArray(int n) {
        size = n;
        arr = new int[size]; // Dynamic allocation at runtime
        for (int i = 0; i < size; i++)
            arr[i] = (i + 1) * 10;
    }
    void show() {
        for (int i = 0; i < size; i++)
            cout << arr[i] << " ";
        cout << endl;
    }
    ~DynamicArray() {
        delete[] arr; // Prevents memory leak
        cout << "Memory freed" << endl;
    }
};

int main() {
    DynamicArray d(4);
    d.show();
    return 0;
}
```
**Output:**
```text
10 20 30 40
Memory freed
```

### Important Points
- Constructors have **no return type**—not even `void`.
- Constructors **can be overloaded**, whereas a class can have **only one destructor** (cannot take arguments or be overloaded).
- Constructors must be declared in the `public` section (otherwise objects cannot be created from outside).
- If you define a parameterized constructor and **no** default constructor, `Point p1;` will fail to compile.
- Destructors are invoked in **reverse order** of object creation (LIFO).

---

## 9. Operator Overloading

### Detailed Notes
**Operator Overloading** allows C++ operators (`+`, `-`, `*`, `==`, `++`, etc.) to work on **user-defined data types (classes)** using the same familiar syntax as built-in types. It is a form of **compile-time polymorphism**.

### Syntax
```cpp
// Inside class (Member Function):
return_type operator op(argument_list);

// Outside class definition:
return_type ClassName::operator op(argument_list) {
    // logic
}
```

### Member Function vs. Friend Function Argument Count
| Operator Type | Using Member Function | Using Friend Function |
|---|---|---|
| **Unary** (e.g., `-x`, `++x`) | **0** arguments *(left/only operand is `this`)* | **1** argument |
| **Binary** (e.g., `x + y`) | **1** argument *(left operand is `this`, right is arg)* | **2** arguments *(left & right operands)* |

### Example: Overloading Binary `+` (Member) and Unary `-` (Friend)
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
    v3 = v1 + v2; // Invokes v1.operator+(v2)
    v4 = -v1;     // Invokes operator-(v1)

    cout << "v1 + v2 = "; v3.display();
    cout << "-v1     = "; v4.display();
    return 0;
}
```
**Output:**
```text
v1 + v2 = (4, 6)
-v1     = (-3, -4)
```

### Important Points (Rules & Restrictions)
1. Only **existing** C++ operators can be overloaded; new symbols (like `**` or `@`) cannot be created.
2. At least one operand must be a **user-defined type** (you cannot overload `int + int`).
3. **Syntax, arity (number of operands), precedence, and associativity cannot be changed.**
4. **5 Operators that CANNOT be overloaded:**
   - `.` (Class member access)
   - `.*` (Pointer-to-member access)
   - `::` (Scope resolution)
   - `?:` (Ternary conditional)
   - `sizeof` (Size operator)
5. **4 Operators that CANNOT use `friend` functions (must be member functions):**
   - `=` (Assignment)
   - `()` (Function call)
   - `[]` (Subscripting)
   - `->` (Pointer member access)
6. Binary arithmetic operators (`+`, `-`, `*`, `/`) should return a new value without modifying the original operands.

---

## 10. Type Conversions

### Detailed Notes
Automatic conversions work for built-in types (`int` $\rightarrow$ `float`), but conversions involving user-defined classes require explicit conversion routines across **three situations**:

| Conversion Required | Where Logic Is Written | Mechanism Used |
|---|---|---|
| **Basic $\rightarrow$ Class** | Destination class | Single-argument **Constructor** |
| **Class $\rightarrow$ Basic** | Source class | **Casting (Conversion) Operator** |
| **Class $\rightarrow$ Class** | Source OR Destination class | Casting Operator (Source) **OR** Constructor (Destination) |

### 1. Basic Type to Class Type
- **Syntax:** `ClassName(basic_type var) { ... }` (single-argument constructor in destination class).
```cpp
#include <iostream>
using namespace std;

class Distance {
    int meters;
public:
    Distance(int m) { meters = m; } // Basic -> Class
    void show() { cout << meters << " meters" << endl; }
};

int main() {
    Distance d = 50; // Calls Distance(50)
    d.show();
    return 0;
}
```
**Output:** `50 meters`

### 2. Class Type to Basic Type
- **Syntax:** `operator target_type() { return value; }` (casting operator inside source class).
```cpp
#include <iostream>
using namespace std;

class Time {
    int hrs, mins;
public:
    Time(int h, int m) : hrs(h), mins(m) {}
    operator int() { // Class -> Basic (int)
        return (hrs * 60) + mins;
    }
};

int main() {
    Time t(2, 30);
    int totalMins = t; // Invokes operator int()
    cout << "Total Minutes: " << totalMins << endl;
    return 0;
}
```
**Output:** `Total Minutes: 150`

### 3. One Class Type to Another Class Type
For `objX = objY;` (`objY` = source, `objX` = destination):
- **Method A:** Single-argument constructor `X(Y obj)` in destination class `X`.
- **Method B:** Casting operator `operator X()` in source class `Y`.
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
    Paise(Rupees r) { // Constructor in Destination class (Paise)
        p = r.getRs() * 100;
    }
    void show() { cout << p << " paise" << endl; }
};

int main() {
    Rupees r(5.5);
    Paise p = r; // Class (Rupees) -> Class (Paise)
    p.show();
    return 0;
}
```
**Output:** `550 paise`

### Important Points
- **3 Mandatory Conditions for a Casting Operator (`operator typename()`):**
  1. Must be a **class member** function (cannot be a `friend`).
  2. Must **not** specify any return type (not even `void`).
  3. Must **not** take any arguments.

---

## Exam Question Bank (Unit 3 — 33% Weightage)

### 2 Marks Questions

**Q1. Differentiate between `struct` and `class` in C++.**
> **Ans:** In a `struct`, members are **`public`** by default, whereas in a `class`, members are **`private`** by default. Both can contain data members and member functions.

**Q2. What is a `static` data member?**
> **Ans:** A `static` data member is shared by all objects of a class (only one copy exists in memory for the entire program lifetime) and must be defined outside the class using `::` (e.g., `int Item::count = 0;`).

**Q3. What is a Destructor? State its syntax.**
> **Ans:** A destructor is a special member function with the same name as the class preceded by `~` (e.g., `~Point()`). It takes no arguments, has no return type, cannot be overloaded, and frees resources when an object is destroyed.

**Q4. List the operators that cannot be overloaded as `friend` functions.**
> **Ans:** `=` (assignment), `()` (function call), `[]` (subscript), and `->` (member access via pointer).

**Q5. State the three conditions for a casting (conversion) operator function.**
> **Ans:** (1) Must be a class member function, (2) Must not specify a return type, (3) Must not take any arguments.

---

### 3 Marks Questions

**Q1. Explain how memory is allocated for objects of a class in C++.**
> **Ans:** Member functions are stored once in a common memory area shared by all objects. Data members are allocated separate memory for each individual object (`p1`, `p2`, `p3`), except `static` data members which have only one shared copy across all objects.

**Q2. Explain `const` objects and `const` member functions with an example.**
> **Ans:** A `const` object (e.g., `const Student s(1, "Aarav");`) cannot be modified after creation and can **only** invoke `const` member functions (`void display() const { ... }`), which guarantee not to modify any data member.

**Q3. Differentiate between Constructors and Destructors.**
> **Ans:**
> | Feature | Constructor | Destructor |
> |---|---|---|
> | **Purpose** | Initializes data members | Deallocates memory / cleanup |
> | **Name** | `ClassName` | `~ClassName` |
> | **Overloading** | Can take args & be overloaded | No args; cannot be overloaded |
> | **When called** | At object creation | When object goes out of scope / deleted |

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
> Include the complete runnable programs and outputs from Section 10.

**Q2. Write a complete C++ program to overload binary `+` (using member function) and unary `-` (using friend function) for a `Vector` class.**
> **Ans:** Explain member vs. friend argument counts (binary member = 1 arg; unary friend = 1 arg) and provide the complete `Vector` program from Section 9 with `v3 = v1 + v2;` and `v4 = -v1;` producing `(4, 6)` and `(-3, -4)`.
