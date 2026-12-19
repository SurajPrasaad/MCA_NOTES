# Unit 3: Object-Oriented Programming in C++

> **Subject:** Object Oriented Programming with C++ (`MTCA23105`) — MCA I Semester 1
> **Teaching Hours:** 15 Hrs | **Module Weightage:** **33% (Highest Weightage)** | **Course Outcome:** `CO-3` *(Implement object oriented programming methodology using C++)*
> **Source Material:** `ObjectOrientedProgrammingInC++.pdf` & `MTCA23105.pdf`

---

## 1. Classes, Objects & Access Specifiers

### Definition
- **Class:** A user-defined data type created using the `class` keyword that binds **data members** and **member functions** into a single logical unit. A class is a blueprint—no memory is allocated on definition.
- **Object:** A physical, run-time **instance of a class** that allocates memory and accesses class members.
- **Access Specifiers:** Keywords (`private`, `public`, `protected`) that enforce **data hiding** by controlling member visibility.

### Syntax
```cpp
class ClassName {
    int privateData;       // private by default
public:
    void setData(int val); // accessible everywhere
protected:
    int protectedData;     // accessible in derived classes
}; // Semicolon is mandatory

ClassName obj1;
obj1.setData(10);          // Access via dot (.) operator
```

### Diagram
```text
+-----------------------------------+
|         Class: Product            |
+-----------------------------------+
| private:   pno, cost  (Hidden)    |
| public:    getData(), putData()   |  <-- Accessed via obj.getData()
+-----------------------------------+
```

### Code
```cpp
#include <iostream>
using namespace std;

class Product {
private:
    int pno;
    float cost;
public:
    void getData(int a, float b) { pno = a; cost = b; }
    void putData() { cout << "Product No: " << pno << ", Cost: " << cost << endl; }
};

int main() {
    Product p1, p2;
    p1.getData(101, 250.50);
    p2.getData(102, 499.00);
    p1.putData(); // Output: Product No: 101, Cost: 250.5
    p2.putData(); // Output: Product No: 102, Cost: 499
    return 0;
}
```

### Important Points
- A class definition **must end with a semicolon (`;`)**.
- In C++, `class` defaults to `private`, whereas `struct` defaults to `public`.
- `private` data cannot be accessed directly from outside (`p1.pno = 5;` causes a compile error).

### Advantages & Disadvantages
| Advantages | Disadvantages |
|---|---|
| Enforces strong data hiding and modularity | Slight boilerplate (getters/setters) for simple data |

---

## 2. Defining Member Functions & Memory Allocation

### Definition
Member functions can be defined either **inside the class** (implicitly `inline`) or **outside the class** using the **scope resolution operator (`::`)**. **Private member functions** are internal helpers callable only by other member functions of the same class.

### Syntax
```cpp
return_type ClassName::functionName(parameter_list) {
    // function body
}
```

### Diagram (Object Memory Allocation)
```text
Common Code Segment (Shared):       [ setSide() ]  [ showVolume() ]
                                         ^               ^
Object c1 (Own Data Copy):          [ side = 4 ]
Object c2 (Own Data Copy):          [ side = 7 ]
```

### Code
```cpp
#include <iostream>
using namespace std;

class Cube {
    int side;
    int calculate() { return side * side * side; } // Private helper (inline)
public:
    void setSide(int s) { side = s; }              // Defined inside (inline)
    void showVolume();                             // Declared inside
};

void Cube::showVolume() {                          // Defined outside using ::
    cout << "Volume = " << calculate() << endl;
}

int main() {
    Cube c;
    c.setSide(4);
    c.showVolume(); // Output: Volume = 64
    return 0;
}
```

### Important Points
- Member functions are stored **once** in memory and shared across all objects; data members are allocated **separately** for each object.
- Functions defined outside a class are **not** `inline` unless explicitly prefixed with `inline`.

---

## 3. `static` Data Members and `static` Member Functions

### Definition
- **`static` Data Member:** A class-wide variable where **only one copy** exists in memory, shared by all objects of the class for the entire program lifetime (defaults to `0`).
- **`static` Member Function:** A function that has no `this` pointer, can access **only `static` members**, and can be called directly via `ClassName::func()`.

### Syntax
```cpp
class ClassName {
    static int count;        // Declaration inside class
public:
    static void showCount(); // Static function
};
int ClassName::count = 0;    // Mandatory definition outside class
```

### Diagram
```text
Object i1 [number: 100] --\
Object i2 [number: 200] ---+---> Shared Static Memory: [ count = 3 ]
Object i3 [number: 300] --/
```

### Code
```cpp
#include <iostream>
using namespace std;

class Item {
    int number;
    static int count;
public:
    void getData(int a) { number = a; count++; }
    static void showCount() { cout << "Total Objects Used: " << count << endl; }
};

int Item::count = 0; // Mandatory memory allocation

int main() {
    Item i1, i2, i3;
    i1.getData(100);
    i2.getData(200);
    i3.getData(300);
    Item::showCount(); // Output: Total Objects Used: 3
    return 0;
}
```

### Important Points
- Forgetting `int Item::count = 0;` outside the class causes a **linker error (undefined reference)**.
- A `static` member function **cannot** access non-static data members directly.

---

## 4. `const` Objects and `const` Member Functions

### Definition
- **`const` Object:** An object whose data members cannot be modified after initialization.
- **`const` Member Function:** A function suffixed with `const` that promises not to modify any data member of the object.

### Syntax
```cpp
const ClassName obj(args);       // const object
void funcName() const { ... }    // const member function
```

### Code
```cpp
#include <iostream>
using namespace std;

class Student {
    int rollNo;
    string name;
public:
    Student(int r, string n) : rollNo(r), name(n) {}
    void display() const { cout << "Roll: " << rollNo << ", Name: " << name << endl; }
    void changeRoll(int r) { rollNo = r; }
};

int main() {
    const Student s(1, "Aarav");
    s.display();        // Valid -> Output: Roll: 1, Name: Aarav
    // s.changeRoll(2); // Compile Error: const object cannot call non-const function
    return 0;
}
```

### Important Points
- A `const` object can **only** call `const` member functions.
- Inside a `const` member function, modifying any non-`mutable` data member causes a compile error.

---

## 5. Arrays of Objects

### Definition
An **Array of Objects** is a contiguous collection of multiple objects of the same class, indexed like a standard array (`arrayName[i].member`).

### Syntax
```cpp
ClassName arrayName[size];
arrayName[i].memberFunction();
```

### Diagram
```text
manager: [ Employee 0 (Rahul, 30) | Employee 1 (Neha, 28) | Employee 2 (Karan, 35) ]
```

### Code
```cpp
#include <iostream>
using namespace std;

class Employee {
    string name;
    int age;
public:
    void setData(string n, int a) { name = n; age = a; }
    void putData() { cout << "Name: " << name << ", Age: " << age << endl; }
};

int main() {
    Employee manager[3];
    manager[0].setData("Rahul", 30);
    manager[1].setData("Neha", 28);
    manager[2].setData("Karan", 35);
    for (int i = 0; i < 3; i++) manager[i].putData();
    return 0;
}
```

### Important Points
- Declaring an array of objects automatically invokes the **default constructor** for each element.

---

## 6. Objects as Function Parameters & Returning Objects

### Definition
Objects can be passed to functions **by value** (copy passed; original unchanged) or **by reference** (original modified directly; no copy overhead), and functions can **return objects** back to the caller.

### Syntax
```cpp
ReturnClass funcName(ClassName objByValue, ClassName &objByRef);
```

### Code
```cpp
#include <iostream>
using namespace std;

class Time {
    int hours, minutes;
public:
    void setTime(int h, int m) { hours = h; minutes = m; }
    void display() { cout << hours << " hrs " << minutes << " mins" << endl; }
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

### Important Points
- Prefer `const ClassName &obj` for large objects to avoid unnecessary copying.

---

## 7. Friend Functions

### Definition
A **Friend Function** is a non-member function granted access to the `private` and `protected` members of one or more classes using the `friend` keyword.

### Syntax
```cpp
class ClassName {
    friend return_type funcName(ClassName obj);
};
return_type funcName(ClassName obj) { ... } // No :: or friend keyword
```

### Diagram
```text
[ Class A (private x) ] ---> \
                               +---> [ friend findMax(A, B) ] (Accesses both!)
[ Class B (private y) ] ---> /
```

### Code
```cpp
#include <iostream>
using namespace std;

class B;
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
    A a(15); B b(25);
    findMax(a, b); // Output: Max = 25
    return 0;
}
```

### Important Points
- Cannot be called using an object (`a.findMax()` is invalid); has no `this` pointer.
- Friendship is **not mutual** and **not inherited**.

### Advantages & Disadvantages
| Advantages | Disadvantages |
|---|---|
| Enables clean bridge operations between two classes | Slightly breaks strict encapsulation if overused |

---

## 8. Constructors, Types, Dynamic Initialization & Destructors

### Definition
- **Constructor:** A special member function with the same name as the class, automatically called at object creation to initialize data members:
  1. **Default Constructor:** Takes no parameters.
  2. **Parameterized Constructor:** Takes arguments for custom initialization.
  3. **Copy Constructor:** Initializes a new object from an existing object of the same class.
  4. **Dynamic Constructor:** Allocates memory dynamically at runtime using `new`.
- **Destructor (`~ClassName`):** Automatically invoked when an object goes out of scope or is deleted, freeing resources.

### Syntax
```cpp
class ClassName {
public:
    ClassName();                        // Default
    ClassName(int x);                   // Parameterized
    ClassName(const ClassName &obj);    // Copy
    ~ClassName();                       // Destructor
};
```

### Code (Constructors & Dynamic Initialization)
```cpp
#include <iostream>
using namespace std;

class Point {
    int x, y;
public:
    Point() { x = 0; y = 0; }
    Point(int a, int b) { x = a; y = b; }
    Point(const Point &p) { x = p.x; y = p.y; }
    ~Point() { cout << "Destructor called\n"; }
    void show() { cout << "(" << x << ", " << y << ")" << endl; }
};

class DynamicArray {
    int *arr, size;
public:
    DynamicArray(int n) {
        size = n;
        arr = new int[size];
        for (int i = 0; i < size; i++) arr[i] = (i + 1) * 10;
    }
    void show() {
        for (int i = 0; i < size; i++) cout << arr[i] << " ";
        cout << endl;
    }
    ~DynamicArray() { delete[] arr; cout << "Memory freed" << endl; }
};

int main() {
    Point p1, p2(10, 20), p3(p2);
    p1.show(); p2.show(); p3.show();
    DynamicArray d(4);
    d.show(); // Output: 10 20 30 40
    return 0;
}
```

### Important Points
- Constructors have **no return type** (not even `void`) and **can be overloaded**.
- A class can have **only one destructor** (no parameters, cannot be overloaded).
- Destructors run in **reverse order** of object creation (LIFO).

---

## 9. Operator Overloading

### Definition
**Operator Overloading** allows standard C++ operators (`+`, `-`, `*`, `==`, `++`, etc.) to operate on **user-defined class objects**, achieving **compile-time polymorphism**.

### Syntax
```cpp
return_type operator op(argument_list); // Inside class
```

### Member vs. Friend Function Argument Count
| Operator Type | Member Function | Friend Function |
|---|---|---|
| **Unary** (`-x`, `++x`) | **0** arguments | **1** argument |
| **Binary** (`x + y`) | **1** argument | **2** arguments |

### Code
```cpp
#include <iostream>
using namespace std;

class Vector {
    int x, y;
public:
    Vector(int a = 0, int b = 0) : x(a), y(b) {}
    Vector operator+(Vector v) { return Vector(x + v.x, y + v.y); } // Binary member
    friend Vector operator-(Vector v);                              // Unary friend
    void display() { cout << "(" << x << ", " << y << ")" << endl; }
};

Vector operator-(Vector v) { return Vector(-v.x, -v.y); }

int main() {
    Vector v1(3, 4), v2(1, 2), v3, v4;
    v3 = v1 + v2; // (4, 6)
    v4 = -v1;     // (-3, -4)
    v3.display();
    v4.display();
    return 0;
}
```

### Important Points (Rules & Restrictions)
- **Cannot overload:** `.`, `.*`, `::`, `?:`, `sizeof`.
- **Must be member functions (cannot be `friend`):** `=`, `()`, `[]`, `->`.
- Precedence, associativity, and arity of operators cannot be changed.

### Advantages & Disadvantages
| Advantages | Disadvantages |
|---|---|
| Makes class operations intuitive (`c3 = c1 + c2`) | Misusing operators (e.g., `+` to subtract) hurts readability |

---

## 10. Type Conversions

### Definition
Explicit conversion routines that convert between **Basic types** and **User-defined Class types** across three cases:

| Conversion | Where Written | Mechanism |
|---|---|---|
| **Basic $\rightarrow$ Class** | Destination class | Single-argument **Constructor** |
| **Class $\rightarrow$ Basic** | Source class | **Casting Operator** (`operator type()`) |
| **Class $\rightarrow$ Class** | Source or Destination | Casting Operator (Source) or Constructor (Dest) |

### Syntax
```cpp
ClassName(basic_type val);   // Basic -> Class
operator target_type();      // Class -> Basic
```

### Code
```cpp
#include <iostream>
using namespace std;

class Distance {
    int meters;
public:
    Distance(int m) : meters(m) {}         // Basic -> Class
    operator int() { return meters; }      // Class -> Basic
    void show() { cout << meters << " meters" << endl; }
};

class Rupees {
    float rs;
public:
    Rupees(float r) : rs(r) {}
    float getRs() { return rs; }
};
class Paise {
    float p;
public:
    Paise(Rupees r) { p = r.getRs() * 100; } // Class -> Class
    void show() { cout << p << " paise" << endl; }
};

int main() {
    Distance d = 50;  // Basic -> Class
    int m = d;        // Class -> Basic (50)
    Rupees r(5.5);
    Paise p = r;      // Class -> Class (550 paise)
    d.show(); p.show();
    return 0;
}
```

### Important Points
- Casting operator (`operator typename()`) **must** be a member function, have **no return type**, and take **no arguments**.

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
> - **Copy Constructor:** Initializes a new object from an existing object (`Point p3(p2);`).
> - **Dynamic Constructor:** Allocates memory at runtime using `new` inside the constructor and frees it in the destructor.
> ```cpp
> #include <iostream>
> using namespace std;
> class Point {
>     int x, y;
> public:
>     Point(int a = 0, int b = 0) : x(a), y(b) {}
>     Point(const Point &p) { x = p.x; y = p.y; } // Copy constructor
>     void show() { cout << "(" << x << ", " << y << ")" << endl; }
> };
> class DynArr {
>     int *arr, n;
> public:
>     DynArr(int size) { n = size; arr = new int[n]; for (int i=0; i<n; i++) arr[i]=i*10; }
>     ~DynArr() { delete[] arr; }
>     void show() { for (int i=0; i<n; i++) cout << arr[i] << " "; cout << endl; }
> };
> int main() {
>     Point p1(10, 20), p2(p1); p2.show();
>     DynArr d(3); d.show();
>     return 0;
> }
> ```

**Q2. Explain `static` data members and `static` member functions with a complete C++ program.**
> **Ans:** Static data members maintain a single shared copy across all objects (`int Item::count = 0;`), while static member functions (`static void showCount()`) can access only static members and are called via `Item::showCount();`.
> ```cpp
> #include <iostream>
> using namespace std;
> class Item {
>     int number;
>     static int count;
> public:
>     void getData(int a) { number = a; count++; }
>     static void showCount() { cout << "Total Objects: " << count << endl; }
> };
> int Item::count = 0;
> int main() {
>     Item i1, i2;
>     i1.getData(100); i2.getData(200);
>     Item::showCount(); // Output: Total Objects: 2
>     return 0;
> }
> ```

**Q3. Explain the rules for Operator Overloading in C++.**
> **Ans:** Only existing operators can be overloaded; at least one operand must be user-defined; precedence/associativity/arity cannot change; `.`, `.*`, `::`, `?:`, `sizeof` cannot be overloaded; `=`, `()`, `[]`, `->` must be member functions; unary member takes 0 args (friend takes 1), binary member takes 1 arg (friend takes 2).

---

### 5 Marks Questions

**Q1. Explain all three types of Type Conversions in C++ with complete C++ programs.**
> **Ans:**
> 1. **Basic $\rightarrow$ Class:** Single-argument constructor in destination class (`Distance(int m)`).
> 2. **Class $\rightarrow$ Basic:** Casting operator in source class (`operator int()`).
> 3. **Class $\rightarrow$ Class:** Constructor in destination class (`Paise(Rupees r)`).
> ```cpp
> #include <iostream>
> using namespace std;
> class Distance {
>     int meters;
> public:
>     Distance(int m) : meters(m) {}    // Basic -> Class
>     operator int() { return meters; } // Class -> Basic
> };
> class Rupees {
>     float rs;
> public:
>     Rupees(float r) : rs(r) {}
>     float getRs() { return rs; }
> };
> class Paise {
>     float p;
> public:
>     Paise(Rupees r) { p = r.getRs() * 100; } // Class -> Class
>     void show() { cout << p << " paise" << endl; }
> };
> int main() {
>     Distance d = 50; int m = d;
>     Rupees r(5.5); Paise p = r;
>     cout << m << " meters\n"; p.show(); // 50 meters \n 550 paise
>     return 0;
> }
> ```

**Q2. Write a complete C++ program to overload binary `+` (using member function) and unary `-` (using friend function) for a `Vector` class.**
> **Ans:** Binary member operator takes 1 argument (left operand is `this`); unary friend operator takes 1 argument.
> ```cpp
> #include <iostream>
> using namespace std;
> class Vector {
>     int x, y;
> public:
>     Vector(int a = 0, int b = 0) : x(a), y(b) {}
>     Vector operator+(Vector v) { return Vector(x + v.x, y + v.y); }
>     friend Vector operator-(Vector v);
>     void display() { cout << "(" << x << ", " << y << ")" << endl; }
> };
> Vector operator-(Vector v) { return Vector(-v.x, -v.y); }
> int main() {
>     Vector v1(3, 4), v2(1, 2), v3, v4;
>     v3 = v1 + v2; v4 = -v1;
>     v3.display(); // (4, 6)
>     v4.display(); // (-3, -4)
>     return 0;
> }
> ```
