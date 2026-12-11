# Unit 4: Inheritance

> **Subject:** Object Oriented Programming with C++ (`MTCA23105`) — MCA I Semester 1
> **Teaching Hours:** 6 Hrs | **Module Weightage:** **13%** | **Course Outcome:** `CO-4` *(Implement the concept of inheritance)*
> **Source Material:** `Inheritance.pdf` & `MTCA23105.pdf`

---

## 1. Basics of Inheritance & Visibility Modes

### Detailed Notes
- **Inheritance:** The mechanism of deriving a new class from an existing class (already created, debugged, and tested) to achieve **code reusability** and model an **"is-a"** relationship.
- **Base Class (Parent / Superclass):** The existing class whose properties and methods are inherited.
- **Derived Class (Child / Subclass):** The new class created from the base class; it inherits base members and can also add its own data members and functions.
- **`protected` Access Specifier:** Members declared `protected` behave like `private` members to outside code, **except they are directly accessible inside derived classes**.
- **Visibility Modes:**
  - **`private` (Default):** Public and protected members of the base class become `private` in the derived class.
  - **`public`:** Public members remain `public`, and protected members remain `protected` in the derived class.
  - **`protected`:** Both public and protected members become `protected` in the derived class.

### Syntax
```cpp
class DerivedClass : visibility_mode BaseClass {
    // derived class members
};
// visibility_mode can be: public, private (default), or protected
```

### Member Visibility Table
| Base Class Visibility | `public` Derivation | `private` Derivation | `protected` Derivation |
|---|---|---|---|
| **`private`** | Not inherited | Not inherited | Not inherited |
| **`protected`** | `protected` | `private` | `protected` |
| **`public`** | `public` | `private` | `protected` |

### Important Points
- `private` members of a base class are **never inherited** directly in any visibility mode (they can only be accessed via inherited `public`/`protected` base functions).
- If no visibility mode is specified (`class D : B`), C++ defaults to **`private`** inheritance.

---

## 2. Types of Inheritance (with Syntax, Examples & Important Points)

### 1. Single Inheritance (`A -> B`)
- **Notes:** One derived class inherits from a single base class.
- **Syntax:** `class B : public A { ... };`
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
- **Notes:** A class is derived from another derived class, forming a chain of inheritance.
- **Syntax:** `class B : public A { ... }; class C : public B { ... };`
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
- **Notes:** One derived class inherits from two or more base classes.
- **Syntax:** `class D : public B1, public B2 { ... };`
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
        Father::show(); // Scope resolution resolves ambiguity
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
- **Notes:** Multiple derived classes inherit common features from a single base class.
- **Syntax:** `class D1 : public B { ... }; class D2 : public B { ... };`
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
- **Notes:** Combines two or more types of inheritance together (e.g., Hierarchical + Multiple, forming a diamond hierarchy).

### Important Points
- In Multiple Inheritance, if two base classes have a member with the **same name**, calling it directly on the derived object causes an **ambiguity error**. Resolve it using `BaseClassName::memberName()`.

---

## 3. Virtual Base Classes (Solving Diamond Ambiguity)

### Detailed Notes
In Hybrid Inheritance (diamond structure):
```
      [ Grandparent (Student) ]
         /               \
   [ Parent 1 (Test) ]  [ Parent 2 (Sports) ]
         \               /
        [ Child (Result) ]
```
If `Test` and `Sports` both inherit normally from `Student`, `Result` inherits **two duplicate copies** of `Student`'s members, causing ambiguity. Declaring `Student` as a **`virtual` base class** ensures `Result` receives only **one shared copy**.

### Syntax
```cpp
class Test : virtual public Student { ... };
class Sports : public virtual Student { ... };
```

### Example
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

### Important Points
- `virtual public` and `public virtual` are identical in meaning.
- The `virtual` keyword must be used in the intermediate classes (`Test` and `Sports`), not in `Result`.

---

## 4. Abstract Classes

### Detailed Notes
An **Abstract Class** is designed **only to act as a base class** for other derived classes to define a common interface. A class becomes abstract if it contains **at least one pure virtual function (`= 0`)**.

### Syntax
```cpp
class AbstractClass {
public:
    virtual void funcName() = 0; // Pure virtual function
};
```

### Example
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

### Important Points
- **Objects of an abstract class cannot be created**, though **pointers and references** to an abstract class are allowed.
- If a derived class fails to override the pure virtual function, the derived class **also becomes abstract**.

---

## 5. Constructors in Derived Classes & Initialization Lists

### Detailed Notes
- If the base class has only a default constructor, defining a constructor in the derived class is **not mandatory**.
- If the base class constructor takes arguments, it is **mandatory** for the derived class to define a constructor and pass arguments to the base constructor using an **initialization list**.
- **Execution Order:**
  - Base class constructor executes **first**, then the derived class constructor.
  - **Multiple Inheritance:** Base constructors execute in the **order listed** in the class declaration (`class A : public B, public C` $\rightarrow$ `B()` then `C()` then `A()`).
  - **Virtual Base Class Precedence:** Constructors for **virtual base classes** are always invoked **before** non-virtual base class constructors.

### Syntax
```cpp
class Derived : public Base1, virtual public Base2 {
    int d;
public:
    Derived(int x, int y, int z) : Base1(x), Base2(y), d(z) {
        // assignment section
    }
};
```

### Example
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

### Important Points
- Destructors execute in the **exact reverse order** of constructors (`~A()` $\rightarrow$ `~B()` $\rightarrow$ `~C()`).
- Initialization lists are also required for initializing `const` and reference data members.

---

## 6. Nesting of Classes (Containership / "Has-a" Relationship)

*(Included from `MTCA23105.pdf` syllabus; not covered in `Inheritance.pdf`)*

### Detailed Notes
When a class contains an object of another class as its **data member**, it is called **nesting of classes** (or **containership / composition**). It models a **"has-a"** relationship (e.g., a `Car` *has an* `Engine`), whereas inheritance models an **"is-a"** relationship.

### Syntax
```cpp
class Inner { ... };
class Outer {
    Inner obj; // Nested object
};
```

### Example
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

### Important Points
- The inner object's constructor (`Engine()`) runs **before** the outer class constructor (`Car()`).
- The outer class can only access `public` members of the nested object.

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
> **Ans:** When a derived class inherits from two base classes that both define a function with the same name (`show()`), calling `obj.show()` causes a compiler ambiguity error. It is resolved using the scope resolution operator (`Father::show();` and `Mother::show();`) as shown in Section 2 (Example 3).

---

### 5 Marks Questions

**Q1. Explain all five types of Inheritance in C++ with diagrams and a working program.**
> **Ans:** Explain all 5 types:
> 1. **Single** (`A -> B`)
> 2. **Multilevel** (`A -> B -> C`)
> 3. **Multiple** (`B1, B2 -> D`)
> 4. **Hierarchical** (`A -> B, C, D`)
> 5. **Hybrid** (Combination, e.g., diamond)
> Include the complete Multilevel Inheritance C++ program (`Student -> Marks -> Result`) from Section 2 demonstrating `setRoll()`, `setMarks()`, and `display()`.

**Q2. What is the Diamond Problem? Write a complete C++ program demonstrating a Virtual Base Class (`Student`, `Test`, `Sports`, `Result`).**
> **Ans:** Explain how `Result` inheriting from `Test` and `Sports` (both inheriting `Student`) receives duplicate copies of `Student`'s members. Marking `Student` as `virtual public` in `Test` and `Sports` ensures only one shared copy exists. Include the complete `Student -> Test, Sports -> Result` C++ program and output from Section 3.
