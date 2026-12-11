# Unit 5: Pointers and Polymorphism

> **Subject:** Object Oriented Programming with C++ (`MTCA23105`) — MCA I Semester 1
> **Teaching Hours:** 8 Hrs | **Module Weightage:** **18%** | **Course Outcome:** `CO-5` *(Understand types of polymorphism, use of pointers in polymorphism)*
> **Source Material:** `PointersAndVirtualFunctions.pdf` & `MTCA23105.pdf`

---

## 1. Introduction & Various Usages of Pointers

### Detailed Notes
- **Pointer:** A derived data type that stores the **memory address** of another variable.
- **Indirection / Dereference Operator (`*`):** Accesses or modifies the value stored at the memory address held by a pointer.
- **Pointer Arithmetic:** Supports increment (`++`), decrement (`--`), integer addition (`ptr + n`), and integer subtraction (`ptr - n`). Incrementing a pointer advances it by `sizeof(data_type)` bytes.
- **Arrays & Strings with Pointers:** An array name acts as a constant pointer to its first element. Dynamic arrays can be allocated at runtime using `new`. A C-style string (`char[]`) can be traversed using `char*`.
- **Array of Pointers:** Stores addresses of multiple variables or strings (e.g., `const char *subjects[3]`).
- **Pointers to Functions (Callbacks):** Stores the address of a function, allowing dynamic function selection at runtime or passing a function as an argument to another function.

### Syntax
```cpp
data_type *pointer_var = &variable;     // Pointer declaration & initialization
return_type (*func_ptr)(param_types);   // Function pointer
```

### Example 1: Pointer Basics, Arithmetic & Arrays
```cpp
#include <iostream>
using namespace std;

int main() {
    int i = 10;
    int *ptri = &i;

    cout << "Value of i: " << i << endl;
    cout << "Address of i: " << ptri << endl;
    cout << "Value via *ptri: " << *ptri << endl;

    *ptri = 25; // Modifying value via dereference
    cout << "Updated i: " << i << endl;

    int arr[3] = {10, 20, 30};
    int *p = arr;
    for (int k = 0; k < 3; k++) {
        cout << "arr[" << k << "] = " << *p << endl;
        p++;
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

### Example 2: Pointer to Function (Callback)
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
    calculate(5, 3, funcPtr);      // Output: Result: 8
    funcPtr = multiply;
    calculate(5, 3, funcPtr);      // Output: Result: 15
    return 0;
}
```

### Important Points
- Always initialize pointers (or set to `nullptr`) to avoid wild/dangling pointers.
- Function pointers **cannot be dereferenced** with arithmetic (`funcPtr++` is invalid).
- Pointers to **static** and **non-static member functions** are **not compatible** with each other.

---

## 2. Pointers to Objects & `this` Pointer

### Detailed Notes
- **Pointers to Objects:** Declared just like pointers to basic types (`ClassName *ptr = &obj;` or `new ClassName;`). Members are accessed using the **arrow operator (`->`)** instead of `.`.
- **`this` Pointer:** An **implicit pointer** automatically passed to every non-static member function. It points to the **current object** on which the member function was called, helping resolve parameter-vs-member name conflicts and enabling method chaining (`return *this;`).

### Syntax
```cpp
ClassName *ptr = &obj;
ptr->memberFunction();

// Inside a member function:
this->memberVariable = param;
```

### Example
```cpp
#include <iostream>
using namespace std;

class Student {
    int rollNo;
    string name;
public:
    void setData(int rollNo, string name) {
        this->rollNo = rollNo; // 'this->' resolves naming conflict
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

    Student *ptr2 = new Student; // Dynamic object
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

### Important Points
- `ptr->display()` is equivalent to `(*ptr).display()`.
- `static` member functions do **not** have a `this` pointer because they belong to the class, not an object.

---

## 3. Pointers and Inheritance & Types of Polymorphism

### Detailed Notes
- **Pointers and Inheritance:** A **base class pointer can point to any derived class object** (`Base *bptr = &derivedObj;`). However, the **reverse is NOT allowed** (a derived pointer cannot point to a base object).
- **Default (Non-Virtual) Behavior:** Without `virtual`, `bptr->show()` calls the **base class** version because the compiler uses the **pointer's type** (`Base*`) rather than the object it points to.
- **Polymorphism:** Means *"one name, multiple forms."*
  1. **Compile-Time Polymorphism (Early / Static Binding):** Function call is resolved at compile time based on argument types/count. Achieved via **Function Overloading** and **Operator Overloading**.
  2. **Run-Time Polymorphism (Late / Dynamic Binding):** Function call is resolved at runtime based on the actual object type pointed to. Achieved via **Virtual Functions**.

| Feature | Compile-Time Polymorphism | Run-Time Polymorphism |
|---|---|---|
| **Also Called** | Early / Static binding | Late / Dynamic binding |
| **Resolution Time** | Compile time | Run time |
| **Achieved By** | Function & Operator overloading | **Virtual Functions** |
| **Speed** | Faster (no Vtable lookup) | Slight overhead (Vtable lookup) |

### Important Points
- Never use pointer arithmetic (`bptr++`) on a base pointer pointing to a derived object array, because it increments by `sizeof(Base)`, not `sizeof(Derived)`.

---

## 4. Virtual Functions & Virtual Tables (Vtable)

### Detailed Notes
Declaring a member function with `virtual` in the base class tells the compiler to perform **dynamic binding** at runtime. When a class contains `virtual` functions, the compiler creates a **Vtable (Virtual Table)** of function pointers **after the object is created**:
- **Class `B`** (`virtual void bar()`, `virtual void qux()`): `bar` $\rightarrow$ `B::bar()`, `qux` $\rightarrow$ `B::qux()`
- **Class `C : public B`** (overrides `bar()`): `bar` $\rightarrow$ `C::bar()`, `qux` $\rightarrow$ `B::qux()`

### Syntax
```cpp
class Base {
public:
    virtual return_type funcName(args) { ... }
};
```

### Example: Non-Virtual vs. Virtual Function
```cpp
#include <iostream>
using namespace std;

class Base {
public:
    void nonVirtualShow() { cout << "Base: nonVirtualShow()" << endl; }
    virtual void virtualShow() { cout << "Base: virtualShow()" << endl; }
};

class Derived : public Base {
public:
    void nonVirtualShow() { cout << "Derived: nonVirtualShow()" << endl; }
    void virtualShow() { cout << "Derived: virtualShow()" << endl; }
};

int main() {
    Base *bptr;
    Derived d;
    bptr = &d;

    bptr->nonVirtualShow(); // Static binding -> Base version
    bptr->virtualShow();    // Dynamic binding -> Derived version
    return 0;
}
```
**Output:**
```text
Base: nonVirtualShow()
Derived: virtualShow()
```

### Important Points (9 Rules for Virtual Functions)
1. Virtual functions must be members of some class; they **cannot be `static`**.
2. They are accessed using **object pointers** (or references).
3. A virtual function can be a **`friend`** of another class.
4. Prototypes in base and derived classes must be **identical** (otherwise treated as overloaded/hidden).
5. A `virtual` function remains **implicitly `virtual`** in derived classes.
6. We **cannot have virtual constructors**, but we **can have virtual destructors**.
7. A base pointer can point to a derived object, **not** vice versa.
8. Do not use pointer arithmetic on base pointers to traverse derived objects.
9. Redefining a virtual function in a derived class is optional; if omitted, the base version executes.

---

## 5. Pure Virtual Functions & Abstract Classes

### Detailed Notes
Used when a base class has no meaningful implementation for a virtual function, forcing every concrete derived class to override it. A class with at least one pure virtual function is an **abstract class** and cannot be instantiated.

### Syntax
```cpp
virtual return_type funcName(args) = 0;
```

### Example
```cpp
#include <iostream>
using namespace std;

class Shape { // Abstract class
public:
    virtual void draw() = 0; // Pure virtual function
};

class Circle : public Shape {
public:
    void draw() { cout << "Drawing a Circle" << endl; }
};

class Rectangle : public Shape {
public:
    void draw() { cout << "Drawing a Rectangle" << endl; }
};

int main() {
    Shape *s;
    Circle c;
    Rectangle r;

    s = &c; s->draw();
    s = &r; s->draw();
    return 0;
}
```
**Output:**
```text
Drawing a Circle
Drawing a Rectangle
```

### Important Points
- `= 0` is called the **pure specifier**, not an assignment.
- You cannot create `Shape obj;`, but you can create `Shape *s;`.

---

## 6. Virtual Constructors and Destructors

### Detailed Notes
- **Virtual Constructors (Not Allowed):** A **Vtable is created *after* the object is created**, and the object is created *after* the constructor is called. Hence dynamic dispatch cannot work during construction.
- **Virtual Destructors (Recommended):** If a base pointer points to a dynamically allocated derived object (`Base *b = new Derived;`) and `delete b;` is called:
  - **Without `virtual`:** Only `~Base()` runs $\rightarrow$ `~Derived()` is skipped $\rightarrow$ **memory leak**.
  - **With `virtual ~Base()`:** `~Derived()` runs first, followed by `~Base()`.

### Syntax
```cpp
class Base {
public:
    virtual ~Base() { ... } // Virtual destructor
};
```

### Example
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

### Important Points
- Always declare the base class destructor `virtual` whenever a class has at least one `virtual` function.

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
