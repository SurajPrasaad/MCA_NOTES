# Unit 5: Pointers and Polymorphism

> **Subject:** Object Oriented Programming with C++ (`MTCA23105`) — MCA I Semester 1
> **Teaching Hours:** 8 Hrs | **Module Weightage:** **18%** | **Course Outcome:** `CO-5` *(Understand types of polymorphism, use of pointers in polymorphism)*
> **Source Material:** `PointersAndVirtualFunctions.pdf` & `MTCA23105.pdf`

---

## 1. Introduction & Various Usages of Pointers

- **Pointer:** A derived data type that holds the **memory address** of another variable.
- **Syntax:** `data_type *pointer_variable;`
- **Indirection / Dereference Operator (`*`):** Accesses or modifies the value stored at the memory address held by the pointer.

### Example 1: Pointer Basics, Dereferencing & Pointer Arithmetic
```cpp
#include <iostream>
using namespace std;

int main() {
    int i = 10;
    int *ptri = &i; // Pointer initialization

    cout << "Value of i: " << i << endl;
    cout << "Address of i: " << ptri << endl;
    cout << "Value via *ptri: " << *ptri << endl;

    *ptri = 25; // Modifying value using dereference operator
    cout << "Updated i: " << i << endl;

    // Pointer arithmetic with arrays
    int arr[3] = {10, 20, 30};
    int *p = arr; // Points to arr[0]
    for (int k = 0; k < 3; k++) {
        cout << "arr[" << k << "] = " << *p << endl;
        p++; // Moves to next int (4 bytes ahead)
    }
    return 0;
}
```
**Output:**
```text
Value of i: 10
Address of i: 0x61ff08
Value via *ptri: 10
Updated i: 25
arr[0] = 10
arr[1] = 20
arr[2] = 30
```

### Example 2: Array of Pointers & Pointers with Strings
```cpp
#include <iostream>
using namespace std;

int main() {
    // Array of pointers to strings
    const char *subjects[3] = {"C++", "Java", "Python"};
    for (int i = 0; i < 3; i++) {
        cout << "Subject " << i + 1 << ": " << subjects[i] << endl;
    }

    // Traversing a string using a char pointer
    char str[] = "MCA";
    char *cptr = str;
    while (*cptr != '\0') {
        cout << *cptr << " ";
        cptr++;
    }
    return 0;
}
```
**Output:**
```text
Subject 1: C++
Subject 2: Java
Subject 3: Python
M C A
```

### Example 3: Pointer to Function (Callback Function)
Allows selecting and invoking a function dynamically at runtime, or passing a function as an argument to another function.
*(Note: Function pointers cannot be dereferenced with arithmetic, and pointers to static vs. non-static member functions are not compatible.)*

```cpp
#include <iostream>
using namespace std;

int add(int a, int b) { return a + b; }
int multiply(int a, int b) { return a * b; }

void calculate(int x, int y, int (*op)(int, int)) {
    cout << "Result: " << op(x, y) << endl;
}

int main() {
    int (*funcPtr)(int, int);

    funcPtr = add;
    calculate(5, 3, funcPtr); // Calls add(5, 3)

    funcPtr = multiply;
    calculate(5, 3, funcPtr); // Calls multiply(5, 3)
    return 0;
}
```
**Output:**
```text
Result: 8
Result: 15
```

---

## 2. Pointers to Objects & `this` Pointer

### Pointers to Objects
- Declared like pointers to basic types (`Student *ptr = &s1;` or `new Student;`).
- Members are accessed using the **arrow operator (`->`)** instead of the dot operator (`.`).

### `this` Pointer
- An **implicit pointer** automatically passed to all non-static member functions.
- Points to the **current object** on which the member function is invoked.

### Example 4: Pointer to Object & `this` Pointer
```cpp
#include <iostream>
using namespace std;

class Student {
    int rollNo;
    string name;
public:
    void setData(int rollNo, string name) {
        // 'this->' resolves ambiguity between parameter and data member
        this->rollNo = rollNo;
        this->name = name;
    }
    void display() {
        cout << "Roll No: " << this->rollNo << ", Name: " << this->name << endl;
    }
};

int main() {
    Student s1;
    Student *ptr = &s1; // Pointer to object

    ptr->setData(101, "Aarav");
    ptr->display();

    // Dynamic object using new
    Student *ptr2 = new Student;
    ptr2->setData(102, "Diya");
    ptr2->display();
    delete ptr2;
    return 0;
}
```
**Output:**
```text
Roll No: 101, Name: Aarav
Roll No: 102, Name: Diya
```

---

## 3. Pointers and Inheritance

- A **base class pointer can point to any derived class object** (`Base *bptr = &derivedObj;`).
- **Reverse is NOT allowed:** A derived class pointer **cannot** point to a base class object.
- **Default (Non-Virtual) Behavior:** Without `virtual`, `bptr->show()` calls the **base class** version because the compiler selects the function based on the **pointer's type**, ignoring the object it points to.
- **Pointer Arithmetic Warning:** Incrementing/decrementing a base pointer pointing to a derived object moves it by `sizeof(Base)`, **not** `sizeof(Derived)`. Never use pointer arithmetic on a base pointer to move to the next derived object.

---

## 4. Types of Polymorphism

**Polymorphism** means *"one name, multiple forms."*

```
                  [ Polymorphism ]
                 /                \
   [ Compile-Time ]              [ Run-Time ]
   (Early / Static Binding)      (Late / Dynamic Binding)
     /              \                      |
[Function         [Operator         [Virtual Functions]
 Overloading]      Overloading]
```

| Feature | Compile-Time Polymorphism | Run-Time Polymorphism |
|---|---|---|
| **Also Called** | Early binding / Static binding / Static linking | Late binding / Dynamic binding |
| **Resolution Time** | Determined at **compile time** (by argument types/count) | Determined at **run time** (by actual object type) |
| **Achieved By** | Function Overloading, Operator Overloading | **Virtual Functions** (with inheritance & base pointer) |
| **Speed** | Faster (no runtime lookup) | Slight overhead (Vtable lookup) |

---

## 5. Virtual Functions & Virtual Tables (Vtable)

Declaring a base class member function with `virtual` enables **dynamic binding**: at runtime, the function corresponding to the **actual object pointed to** (base or derived) is executed.

### Example 5: Non-Virtual vs. Virtual Function Behavior
```cpp
#include <iostream>
using namespace std;

class Base {
public:
    void nonVirtualShow() {
        cout << "Base: nonVirtualShow()" << endl;
    }
    virtual void virtualShow() {
        cout << "Base: virtualShow()" << endl;
    }
};

class Derived : public Base {
public:
    void nonVirtualShow() {
        cout << "Derived: nonVirtualShow()" << endl;
    }
    void virtualShow() {
        cout << "Derived: virtualShow()" << endl;
    }
};

int main() {
    Base *bptr;
    Derived d;
    bptr = &d;

    bptr->nonVirtualShow(); // Static binding -> calls Base version
    bptr->virtualShow();    // Dynamic binding -> calls Derived version
    return 0;
}
```
**Output:**
```text
Base: nonVirtualShow()
Derived: virtualShow()
```

### Virtual Table (Vtable)
When a class has `virtual` functions, a **Vtable** (table of function pointers) is created **after the object is created**:
- **Class `B`** (`virtual void bar()`, `virtual void qux()`):
  - `bar` $\rightarrow$ `B::bar()`
  - `qux` $\rightarrow$ `B::qux()`
- **Class `C : public B`** (overrides `bar()`):
  - `bar` $\rightarrow$ `C::bar()`
  - `qux` $\rightarrow$ `B::qux()`

### Rules for Virtual Functions
1. Must be members of a class; **cannot be `static`**.
2. Accessed using **object pointers** (or references) for runtime polymorphism.
3. A virtual function can be a **`friend`** of another class.
4. Prototypes in base and derived classes must be **identical** (otherwise treated as overloaded/hidden).
5. A function declared `virtual` in the base class remains **implicitly `virtual`** in all derived classes.
6. We **cannot have virtual constructors**, but we **can have virtual destructors**.
7. A base pointer can point to a derived object, **not** vice versa.
8. Do not use pointer arithmetic on base pointers to traverse derived objects.
9. Redefining a virtual function in a derived class is optional; if omitted, the base class version is called.

---

## 6. Pure Virtual Functions & Abstract Classes

Used when a base class has no meaningful implementation for a virtual function, forcing derived classes to override it.

### Example 6: Pure Virtual Function & Runtime Polymorphism
```cpp
#include <iostream>
using namespace std;

class Shape { // Abstract class (cannot create Shape objects)
public:
    virtual void draw() = 0; // Pure virtual function
};

class Circle : public Shape {
public:
    void draw() {
        cout << "Drawing a Circle" << endl;
    }
};

class Rectangle : public Shape {
public:
    void draw() {
        cout << "Drawing a Rectangle" << endl;
    }
};

int main() {
    Shape *s;
    Circle c;
    Rectangle r;

    s = &c;
    s->draw();

    s = &r;
    s->draw();
    return 0;
}
```
**Output:**
```text
Drawing a Circle
Drawing a Rectangle
```

---

## 7. Virtual Constructors and Destructors

### Why Virtual Constructors Are NOT Allowed
- A **Vtable is created *after* the object is created**, and the object is created *after* the constructor is called. Hence dynamic dispatch via a Vtable is impossible during construction.

### Virtual Destructors (Recommended)
If a base pointer points to a dynamically allocated derived object (`Base *b = new Derived;`) and `delete b;` is executed:
- **Without `virtual` destructor:** Only `~Base()` runs $\rightarrow$ `~Derived()` is skipped $\rightarrow$ **memory leak**.
- **With `virtual ~Base()`:** `~Derived()` runs first, followed by `~Base()`.

### Example 7: Virtual Destructor
```cpp
#include <iostream>
using namespace std;

class Base {
public:
    Base() { cout << "Base Constructor" << endl; }
    virtual ~Base() { cout << "Base Destructor" << endl; }
};

class Derived : public Base {
    int *data;
public:
    Derived() {
        data = new int[5];
        cout << "Derived Constructor (Memory allocated)" << endl;
    }
    ~Derived() {
        delete[] data;
        cout << "Derived Destructor (Memory freed)" << endl;
    }
};

int main() {
    Base *b = new Derived();
    delete b; // Calls Derived destructor first, then Base destructor
    return 0;
}
```
**Output:**
```text
Base Constructor
Derived Constructor (Memory allocated)
Derived Destructor (Memory freed)
Base Destructor
```

---

## Exam Question Bank (Unit 5 — 18% Weightage)

### 2 Marks Questions

**Q1. What is the `this` pointer?**
> **Ans:** `this` is an implicit pointer passed to every non-static member function of a class. It holds the memory address of the current object for which the member function was called (e.g., `this->rollNo = rollNo;`).

**Q2. What is a Pure Virtual Function? Give syntax.**
> **Ans:** A pure virtual function is a virtual function declared in a base class with `= 0` and no body, forcing derived classes to override it.
> **Syntax:** `virtual void fun() = 0;`

**Q3. Why can't we have a Virtual Constructor in C++?**
> **Ans:** Because the Vtable is created *after* the object is constructed, and the constructor itself creates the object; therefore, virtual dispatch cannot work during construction.

**Q4. Differentiate between `.` (dot) and `->` (arrow) operators.**
> **Ans:** The dot operator (`.`) accesses class members using a normal object (`s1.display()`), whereas the arrow operator (`->`) accesses class members using a pointer to an object (`ptr->display()`).

---

### 3 Marks Questions

**Q1. Explain Pointer to Function (Callback) with an example.**
> **Ans:** A function pointer stores the address of a function, allowing dynamic selection of functions at runtime or passing a function as an argument to another function.
> ```cpp
> int add(int a, int b) { return a + b; }
> int (*fp)(int, int) = add;
> cout << fp(5, 3); // Output: 8
> ```
> Function pointers cannot be dereferenced with pointer arithmetic, and static vs. non-static member function pointers are incompatible.

**Q2. Differentiate between Compile-time Polymorphism and Run-time Polymorphism.**
> **Ans:**
> | Feature | Compile-Time | Run-Time |
> |---|---|---|
> | **Binding** | Early / Static binding | Late / Dynamic binding |
> | **Resolution** | At compile time | At run time |
> | **Mechanism** | Function & Operator overloading | Virtual functions |

**Q3. Explain why Virtual Destructors are important with a short example.**
> **Ans:** When `Base *b = new Derived(); delete b;` runs, a non-virtual destructor only calls `~Base()`, skipping `~Derived()` and causing a memory leak. Declaring `virtual ~Base()` ensures `~Derived()` runs first, followed by `~Base()`.

---

### 4 Marks Questions

**Q1. Explain how Vtable (Virtual Table) works in C++ with an example.**
> **Ans:** When a class declares `virtual` functions, the compiler builds a Vtable (table of function pointers) once an object is created.
> ```cpp
> class B {
> public:
>     virtual void bar() { cout << "B::bar\n"; }
>     virtual void qux() { cout << "B::qux\n"; }
> };
> class C : public B {
> public:
>     void bar() { cout << "C::bar\n"; } // Overrides bar()
> };
> ```
> - **Vtable of `B`:** `bar -> B::bar()`, `qux -> B::qux()`
> - **Vtable of `C`:** `bar -> C::bar()`, `qux -> B::qux()` (inherited)
> Calling `bptr->bar()` when `bptr = &cObj` looks up `C`'s Vtable at runtime and invokes `C::bar()`.

**Q2. Explain `this` pointer and Pointer to Object with a complete C++ program.**
> **Ans:**
> ```cpp
> #include <iostream>
> using namespace std;
>
> class Box {
>     int length;
> public:
>     void setLength(int length) {
>         this->length = length; // 'this' resolves parameter vs member name
>     }
>     void show() { cout << "Length: " << length << endl; }
> };
>
> int main() {
>     Box b;
>     Box *ptr = &b;      // Pointer to object
>     ptr->setLength(15); // Arrow operator
>     ptr->show();        // Output: Length: 15
>     return 0;
> }
> ```

---

### 5 Marks Questions

**Q1. State the Rules for Virtual Functions in C++ and write a complete program demonstrating Runtime Polymorphism.**
> **Ans:**
> **Rules:**
> 1. Must be class members; cannot be `static`.
> 2. Accessed via object pointers/references.
> 3. Can be a `friend` of another class.
> 4. Base and derived prototypes must be identical.
> 5. Remain implicitly `virtual` in derived classes.
> 6. Virtual constructors are not allowed; virtual destructors are allowed.
> 7. Base pointer can point to derived object, not vice versa.
>
> **Program:**
> ```cpp
> #include <iostream>
> using namespace std;
>
> class Base {
> public:
>     virtual void show() { cout << "Base class show()" << endl; }
> };
>
> class Derived : public Base {
> public:
>     void show() { cout << "Derived class show()" << endl; }
> };
>
> int main() {
>     Base b, *bptr;
>     Derived d;
>
>     bptr = &b;
>     bptr->show(); // Output: Base class show()
>
>     bptr = &d;
>     bptr->show(); // Output: Derived class show()
>     return 0;
> }
> ```

**Q2. What is Polymorphism? Explain its types with complete C++ examples of both Compile-Time and Run-Time polymorphism.**
> **Ans:**
> Polymorphism means *"one name, multiple forms."*
> 1. **Compile-Time Polymorphism (Function Overloading):**
>    ```cpp
>    class Print {
>    public:
>        void show(int x) { cout << "Int: " << x << endl; }
>        void show(double x) { cout << "Double: " << x << endl; }
>    };
>    ```
> 2. **Run-Time Polymorphism (Pure Virtual Function):**
>    ```cpp
>    class Shape {
>    public:
>        virtual void draw() = 0; // Pure virtual
>    };
>    class Circle : public Shape {
>    public:
>        void draw() { cout << "Drawing Circle" << endl; }
>    };
>    int main() {
>        Shape *s = new Circle();
>        s->draw(); // Output: Drawing Circle
>        delete s;
>        return 0;
>    }
>    ```
