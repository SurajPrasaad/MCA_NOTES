# Unit 5: Pointers and Polymorphism

> **Subject:** Object Oriented Programming with C++ (`MTCA23105`) — MCA I Semester 1
> **Teaching Hours:** 8 Hrs | **Module Weightage:** **18%** | **Course Outcome:** `CO-5` *(Understand types of polymorphism, use of pointers in polymorphism)*
> **Source Material:** `PointersAndVirtualFunctions.pdf` & `MTCA23105.pdf`

---

## 1. Introduction & Usages of Pointers

### Definition
A **Pointer** is a derived variable that stores the **memory address** of another variable or function. Using the **dereference (`*`) operator**, a pointer can directly read or modify the value at that address.

### Syntax
```cpp
data_type *pointer_var = &variable;     // Pointer declaration & initialization
return_type (*func_ptr)(param_types);   // Function pointer (callback)
```

### Diagram
```text
Variable i [ 25 ] (Addr: 0x100)  <---  Pointer ptri [ 0x100 ]
arr[3]: [ 10 | 20 | 30 ]
          ^ p   ^ p+1  ^ p+2   (p++ advances by sizeof(int) bytes)
```

### Code
```cpp
#include <iostream>
using namespace std;

int add(int a, int b) { return a + b; }
int multiply(int a, int b) { return a * b; }
void calculate(int x, int y, int (*op)(int, int)) {
    cout << "Result: " << op(x, y) << endl;
}

int main() {
    int i = 10, *ptri = &i;
    *ptri = 25;
    cout << "Updated i: " << i << endl; // 25

    int arr[3] = {10, 20, 30}, *p = arr;
    for (int k = 0; k < 3; k++) {
        cout << "arr[" << k << "] = " << *p << endl;
        p++;
    }

    calculate(5, 3, add);      // Output: Result: 8
    calculate(5, 3, multiply); // Output: Result: 15
    return 0;
}
```

### Important Points
- Always initialize pointers (or set to `nullptr`) to avoid wild/dangling pointers.
- Pointer arithmetic (`++`, `--`, `+ n`, `- n`) scales by `sizeof(data_type)`.
- Function pointers **cannot** use pointer arithmetic (`funcPtr++` is invalid); `static` and non-static member function pointers are incompatible.

### Advantages & Disadvantages
| Advantages | Disadvantages |
|---|---|
| Enables dynamic memory (`new`/`delete`) & callbacks | Dangling/null pointers can crash programs |
| Fast array & string traversal | Harder to debug memory corruption |

---

## 2. Pointers to Objects & `this` Pointer

### Definition
- **Pointer to Object:** A pointer holding the address of a class object; members are accessed using the **arrow operator (`->`)**.
- **`this` Pointer:** An **implicit pointer** passed to every non-static member function pointing to the **current calling object**, used to resolve parameter-vs-member name conflicts and enable method chaining (`return *this;`).

### Syntax
```cpp
ClassName *ptr = &obj;
ptr->memberFunction();         // Equivalent to (*ptr).memberFunction()
this->memberVariable = param;  // Inside member function
```

### Diagram
```text
ptr [ 0x200 ] ---> Object s1 (0x200): [ rollNo: 101 | name: "Aarav" ]
                     ^-- 'this' points here inside s1.setData()
```

### Code
```cpp
#include <iostream>
using namespace std;

class Student {
    int rollNo;
    string name;
public:
    void setData(int rollNo, string name) {
        this->rollNo = rollNo;
        this->name = name;
    }
    void display() {
        cout << "Roll No: " << this->rollNo << ", Name: " << this->name << endl;
    }
};

int main() {
    Student s1, *ptr = &s1;
    ptr->setData(101, "Aarav");
    ptr->display(); // Output: Roll No: 101, Name: Aarav

    Student *ptr2 = new Student;
    ptr2->setData(102, "Diya");
    ptr2->display(); // Output: Roll No: 102, Name: Diya
    delete ptr2;
    return 0;
}
```

### Important Points
- `static` member functions do **not** have a `this` pointer.

---

## 3. Pointers & Inheritance and Types of Polymorphism

### Definition
- **Base Pointer to Derived Object:** A base-class pointer (`Base *bptr`) can point to any derived-class object (`bptr = &derivedObj;`), though the reverse is **not** allowed.
- **Polymorphism:** Derived from Greek meaning *"one name, multiple forms."*
  1. **Compile-Time Polymorphism (Early / Static Binding):** Resolved at compile time via **Function Overloading** and **Operator Overloading**.
  2. **Run-Time Polymorphism (Late / Dynamic Binding):** Resolved at run time based on the actual object pointed to, via **Virtual Functions**.

| Feature | Compile-Time Polymorphism | Run-Time Polymorphism |
|---|---|---|
| **Also Called** | Early / Static binding | Late / Dynamic binding |
| **Resolution Time** | Compile time | Run time |
| **Achieved By** | Function & Operator overloading | **Virtual Functions** |
| **Speed** | Faster (no Vtable lookup) | Slight overhead (Vtable lookup) |

### Important Points
- Never use pointer arithmetic (`bptr++`) on a base pointer pointing to a derived object array, because it advances by `sizeof(Base)` instead of `sizeof(Derived)`.

---

## 4. Virtual Functions & Virtual Tables (Vtable)

### Definition
A **Virtual Function** is a member function declared with `virtual` in a base class that can be overridden in derived classes to achieve **dynamic (late) binding** at runtime.

### Syntax
```cpp
class Base {
public:
    virtual return_type funcName(args) { ... }
};
```

### Algorithm / Working (Vtable Mechanism)
1. When a class has `virtual` functions, the compiler creates a **Vtable (Virtual Table)** of function pointers for that class.
2. Each object receives a hidden `vptr` pointing to its class's Vtable after creation.
3. Calling `bptr->virtualShow()` looks up `virtualShow` in the actual object's Vtable at runtime and invokes the derived override.

### Diagram
```text
Class B Vtable:  [ bar() -> B::bar() | qux() -> B::qux() ]
Class C Vtable:  [ bar() -> C::bar() | qux() -> B::qux() ]  (C overrides bar)
```

### Code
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
    bptr->nonVirtualShow(); // Output: Base: nonVirtualShow()
    bptr->virtualShow();    // Output: Derived: virtualShow()
    return 0;
}
```

### Important Points (9 Rules for Virtual Functions)
1. Must be class members; **cannot be `static`**.
2. Accessed via **object pointers** (or references).
3. Can be a **`friend`** of another class.
4. Prototypes in base and derived classes must be **identical**.
5. Remains **implicitly `virtual`** in derived classes.
6. **Cannot have virtual constructors**, but **can have virtual destructors**.
7. Base pointer can point to derived object, **not** vice versa.
8. Do not use pointer arithmetic on base pointers to traverse derived objects.
9. Overriding is optional; if omitted, the base version runs.

---

## 5. Pure Virtual Functions & Abstract Classes

### Definition
A **Pure Virtual Function** is a virtual function with no implementation in the base class (`= 0`), forcing every concrete derived class to override it. A class with at least one pure virtual function is an **Abstract Class**.

### Syntax
```cpp
virtual return_type funcName(args) = 0;
```

### Code
```cpp
#include <iostream>
using namespace std;

class Shape { // Abstract class
public:
    virtual void draw() = 0;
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
    Circle c; Rectangle r;
    s = &c; s->draw(); // Output: Drawing a Circle
    s = &r; s->draw(); // Output: Drawing a Rectangle
    return 0;
}
```

### Important Points
- `= 0` is called the **pure specifier**, not an assignment.
- You cannot create `Shape obj;`, but you can create `Shape *s;`.

---

## 6. Virtual Constructors and Destructors

### Definition
- **Virtual Constructors (Not Allowed):** A Vtable is created *after* the object is constructed, and the constructor itself creates the object; hence virtual dispatch cannot work during construction.
- **Virtual Destructor (`virtual ~Base()`):** Ensures that deleting a derived object via a base pointer (`delete b;`) invokes `~Derived()` first and then `~Base()`, preventing memory leaks.

### Syntax
```cpp
class Base {
public:
    virtual ~Base() { ... }
};
```

### Code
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
    Derived() { data = new int[5]; cout << "Derived Constructor (Memory allocated)" << endl; }
    ~Derived() { delete[] data; cout << "Derived Destructor (Memory freed)" << endl; }
};

int main() {
    Base *b = new Derived();
    delete b;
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
