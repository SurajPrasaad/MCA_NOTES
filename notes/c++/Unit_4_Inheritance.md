# Unit 4: Inheritance

> **Subject:** Object Oriented Programming with C++ (`MTCA23105`) — MCA I Semester 1
> **Teaching Hours:** 6 Hrs | **Module Weightage:** **13%** | **Course Outcome:** `CO-4` *(Implement the concept of inheritance)*
> **Source Material:** `Inheritance.pdf` & `MTCA23105.pdf`

---

## 1. Basics of Inheritance

- **Definition:** Deriving a new class from an existing class (already created, debugged, and tested) to achieve **code reusability** ("is-a" relationship).
- **Terminology:**
  - **Base Class (Parent / Superclass):** The existing class whose properties are inherited.
  - **Derived Class (Child / Subclass):** The new class created from the base class, which can also add its own data members and functions.

### Syntax
```cpp
class derived_class : visibility_mode base_class {
    // derived class members
};
```
- `visibility_mode` is optional: `public`, `private`, or `protected` (**default is `private`**).

---

## 2. Visibility Modes & `protected` Access Specifier

- **`protected` Access Specifier:** Members declared `protected` behave like `private` members to outside code, **except they are accessible by derived classes**.
- **Private Derivation (Default):** Public and protected members of the base class become `private` in the derived class.
- **Public Derivation:** Public members remain `public`, and protected members remain `protected` in the derived class.
- **Protected Derivation:** Both public and protected members become `protected` in the derived class.

### Member Visibility Table
| Base Class Visibility | `public` Derivation | `private` Derivation | `protected` Derivation |
|---|---|---|---|
| **`private`** | Not inherited | Not inherited | Not inherited |
| **`protected`** | `protected` | `private` | `protected` |
| **`public`** | `public` | `private` | `protected` |

---

## 3. Types of Inheritance (with Complete Examples)

### 1. Single Inheritance (`A -> B`)
One derived class inherits from one base class.
```cpp
#include <iostream>
using namespace std;

class Base {
protected:
    int a;
public:
    void setA(int x) { a = x; }
};

class Derived : public Base {
    int b;
public:
    void setB(int y) { b = y; }
    void sum() { cout << "Sum = " << a + b << endl; }
};

int main() {
    Derived d;
    d.setA(10);
    d.setB(20);
    d.sum(); // Output: Sum = 30
    return 0;
}
```

### 2. Multilevel Inheritance (`A -> B -> C`)
A class is derived from another derived class.
```cpp
#include <iostream>
using namespace std;

class Student {
protected:
    int rollNo;
public:
    void setRoll(int r) { rollNo = r; }
};

class Marks : public Student {
protected:
    int m1, m2;
public:
    void setMarks(int a, int b) { m1 = a; m2 = b; }
};

class Result : public Marks {
public:
    void display() {
        cout << "Roll: " << rollNo << ", Total: " << m1 + m2 << endl;
    }
};

int main() {
    Result res;
    res.setRoll(101);
    res.setMarks(45, 48);
    res.display(); // Output: Roll: 101, Total: 93
    return 0;
}
```

### 3. Multiple Inheritance (`B1, B2 -> D`) & Ambiguity Resolution
One derived class inherits from two or more base classes. If both base classes have a function with the same name, ambiguity is resolved using `BaseClass::func()`.
```cpp
#include <iostream>
using namespace std;

class Father {
public:
    void show() { cout << "Father's trait" << endl; }
};

class Mother {
public:
    void show() { cout << "Mother's trait" << endl; }
};

class Child : public Father, public Mother {
public:
    void display() {
        Father::show(); // Resolves ambiguity
        Mother::show();
    }
};

int main() {
    Child c;
    c.display();
    return 0;
}
```
**Output:**
```text
Father's trait
Mother's trait
```

### 4. Hierarchical Inheritance (`A -> B, C`)
Multiple derived classes inherit from a single base class.
```cpp
#include <iostream>
using namespace std;

class Shape {
public:
    void info() { cout << "This is a 2D shape." << endl; }
};

class Circle : public Shape {
public:
    void draw() { cout << "Drawing Circle" << endl; }
};

class Square : public Shape {
public:
    void draw() { cout << "Drawing Square" << endl; }
};

int main() {
    Circle c; Square s;
    c.info(); c.draw();
    s.info(); s.draw();
    return 0;
}
```

### 5. Hybrid Inheritance
Combines two or more types of inheritance (e.g., Hierarchical + Multiple, forming a diamond hierarchy).

---

## 4. Virtual Base Classes (Solving Diamond Ambiguity)

### The Problem
```
      [ Grandparent (Student) ]
         /               \
   [ Parent 1 (Test) ]  [ Parent 2 (Sports) ]
         \               /
        [ Child (Result) ]
```
If `Test` and `Sports` both inherit from `Student`, `Result` receives **two duplicate copies** of `Student`'s members, causing ambiguity.

### Solution: Complete `VirtualBaseClass` Example
```cpp
#include <iostream>
using namespace std;

class Student {
protected:
    int rollNo;
public:
    void setRoll(int r) { rollNo = r; }
};

class Test : virtual public Student {
protected:
    int marks;
public:
    void setMarks(int m) { marks = m; }
};

class Sports : public virtual Student {
protected:
    int score;
public:
    void setScore(int s) { score = s; }
};

class Result : public Test, public Sports {
public:
    void display() {
        // Only ONE copy of rollNo exists (no ambiguity)
        cout << "Roll No: " << rollNo << endl;
        cout << "Total: " << marks + score << endl;
    }
};

int main() {
    Result r;
    r.setRoll(105);
    r.setMarks(80);
    r.setScore(15);
    r.display();
    return 0;
}
```
**Output:**
```text
Roll No: 105
Total: 95
```

---

## 5. Abstract Classes

- Acts **only as a base class**; **objects of an abstract class cannot be created**.
- Contains **at least one pure virtual function** (`= 0`).

```cpp
#include <iostream>
using namespace std;

class Vehicle { // Abstract class
public:
    virtual void spec() = 0; // Pure virtual function
};

class Car : public Vehicle {
public:
    void spec() {
        cout << "Car: 4 wheels, Petrol/EV" << endl;
    }
};

int main() {
    // Vehicle v; // ERROR: cannot instantiate abstract class
    Vehicle *v = new Car();
    v->spec(); // Output: Car: 4 wheels, Petrol/EV
    delete v;
    return 0;
}
```

---

## 6. Constructors in Derived Classes & Initialization Lists

### Rules
1. If the base class has only a default constructor, defining a constructor in the derived class is **not mandatory**.
2. If the base class constructor takes arguments, it is **mandatory** for the derived class to define a constructor and pass arguments via an **initialization list**.
3. **Order of Execution:**
   - Base class constructor executes **first**, then derived class constructor.
   - **Multiple Inheritance:** Base constructors execute in the **order listed** in the class header.
   - **Virtual Base Class Precedence:** Constructors for **virtual base classes** are invoked **before** non-virtual base class constructors.

### Constructor Execution Order Table
| Declaration | Order of Constructor Execution |
|---|---|
| `class B : public A { };` | `A()` $\rightarrow$ `B()` |
| `class A : public B, public C { };` | `B()` $\rightarrow$ `C()` $\rightarrow$ `A()` |
| `class A : public B, virtual public C { };` | `C()` *(virtual)* $\rightarrow$ `B()` *(ordinary)* $\rightarrow$ `A()` |

### Example: Derived Class Constructors & Initialization List
```cpp
#include <iostream>
using namespace std;

class B {
    int b;
public:
    B(int x) : b(x) { cout << "B constructor: " << b << endl; }
};

class C {
    int c;
public:
    C(int y) : c(y) { cout << "C constructor (virtual): " << c << endl; }
};

class A : public B, virtual public C {
    int a;
public:
    A(int x, int y, int z) : C(y), B(x), a(z) {
        cout << "A constructor: " << a << endl;
    }
};

int main() {
    A obj(10, 20, 30);
    return 0;
}
```
**Output:**
```text
C constructor (virtual): 20
B constructor: 10
A constructor: 30
```

---

## 7. Nesting of Classes (Containership / "Has-a" Relationship)

*(Included from `MTCA23105.pdf` syllabus; not covered in `Inheritance.pdf`)*

When a class contains an object of another class as its **data member**, it is called **nesting of classes** (representing a **"has-a"** relationship).

```cpp
#include <iostream>
using namespace std;

class Engine {
public:
    void start() { cout << "Engine started" << endl; }
};

class Car {
    Engine eng; // Object of Engine nested inside Car
public:
    void drive() {
        eng.start();
        cout << "Car is moving" << endl;
    }
};

int main() {
    Car c;
    c.drive();
    return 0;
}
```
**Output:**
```text
Engine started
Car is moving
```

---

## Exam Question Bank (Unit 4 — 13% Weightage)

### 2 Marks Questions

**Q1. What is Inheritance? Name its types.**
> **Ans:** Inheritance is the mechanism by which a new class (derived class) acquires the properties and behaviors of an existing class (base class) for code reusability. Its five types are: **Single, Multilevel, Multiple, Hierarchical, and Hybrid**.

**Q2. What is the role of the `protected` access specifier?**
> **Ans:** Members declared as `protected` behave like `private` members to external code, but they are **directly accessible inside derived classes**.

**Q3. What is an Abstract Class? Give a short example.**
> **Ans:** An abstract class contains at least one pure virtual function (`= 0`) and cannot be instantiated; it acts only as a base class.
> ```cpp
> class Vehicle { public: virtual void spec() = 0; };
> ```

**Q4. What is Nesting of Classes?**
> **Ans:** Nesting of classes (containership) occurs when an object of one class is declared as a data member inside another class, representing a **"has-a"** relationship (e.g., `Car` has an `Engine`).

---

### 3 Marks Questions

**Q1. Explain the effect of `public`, `private`, and `protected` visibility modes on inherited members.**
> **Ans:**
> - `private` members of a base class are **never inherited** directly in any mode.
> - In **`public` derivation**, `public` $\rightarrow$ `public` and `protected` $\rightarrow$ `protected`.
> - In **`private` derivation** (default), both `public` and `protected` $\rightarrow$ `private`.
> - In **`protected` derivation**, both `public` and `protected` $\rightarrow$ `protected`.

**Q2. Explain the order of constructor execution in derived classes with examples.**
> **Ans:**
> 1. Base constructor runs **before** derived constructor (`class B : public A` $\rightarrow$ `A()`, then `B()`).
> 2. In multiple inheritance (`class A : public B, public C`), `B()` runs first, then `C()`, then `A()`.
> 3. **Virtual base classes** always execute **before** non-virtual base classes (`class A : public B, virtual public C` $\rightarrow$ `C()`, then `B()`, then `A()`).

---

### 4 Marks Questions

**Q1. Explain Constructor Initialization Lists in derived classes with a complete C++ program.**
> **Ans:** When a base class has a parameterized constructor, the derived class must define a constructor and forward arguments to the base constructor using an initialization list:
> ```cpp
> #include <iostream>
> using namespace std;
>
> class Base {
>     int b;
> public:
>     Base(int x) : b(x) { cout << "Base: " << b << endl; }
> };
>
> class Derived : public Base {
>     int d;
> public:
>     Derived(int x, int y) : Base(x), d(y) {
>         cout << "Derived: " << d << endl;
>     }
> };
>
> int main() {
>     Derived obj(10, 20); // Output: Base: 10 \n Derived: 20
>     return 0;
> }
> ```

**Q2. What is Ambiguity in Multiple Inheritance and how is it resolved? Give an example.**
> **Ans:** When a derived class inherits from two base classes that both define a function with the same name (`show()`), calling `obj.show()` causes a compiler ambiguity error. It is resolved using the scope resolution operator (`Father::show();` and `Mother::show();`) as shown in Section 3 (Example 3).

---

### 5 Marks Questions

**Q1. Explain all five types of Inheritance in C++ with diagrams and a working program.**
> **Ans:** Explain all 5 types:
> 1. **Single** (`A -> B`)
> 2. **Multilevel** (`A -> B -> C`)
> 3. **Multiple** (`B1, B2 -> D`)
> 4. **Hierarchical** (`A -> B, C, D`)
> 5. **Hybrid** (Combination, e.g., diamond)
> Include the complete Multilevel Inheritance C++ program (`Student -> Marks -> Result`) from Section 3 demonstrating `setRoll()`, `setMarks()`, and `display()`.

**Q2. What is the Diamond Problem? Write a complete C++ program demonstrating a Virtual Base Class (`Student`, `Test`, `Sports`, `Result`).**
> **Ans:** Explain how `Result` inheriting from `Test` and `Sports` (both inheriting `Student`) receives duplicate copies of `Student`'s members. Marking `Student` as `virtual public` in `Test` and `Sports` ensures only one shared copy exists. Include the complete `Student -> Test, Sports -> Result` C++ program and output from Section 4.
