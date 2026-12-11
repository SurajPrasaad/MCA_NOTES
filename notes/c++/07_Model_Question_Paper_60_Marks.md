# Model Question Paper with Complete Solutions — OOP with C++ (`MTCA23105`)

> **University:** Sarvajanik University (SCET) — MCA I Semester 1
> **Exam Type:** Term End Examination (TEE — External) | **Max Marks:** **60** | **Time:** 2.5 / 3 Hours
> **Coverage:** All 6 Units (`7% + 18% + 33% + 13% + 18% + 11% = 100%`)

---

## Marks Distribution Summary

| Section | Question Type | Marks per Q | No. of Qs | Total Marks |
|---|---|---|---|---|
| **A** | Multiple Choice Questions (MCQs) | 1 | 6 | **6** |
| **B** | Very Short Answer Questions | 1 | 4 | **4** |
| **C** | Short Answer Questions | 2 | 5 | **10** |
| **D** | Medium Answer Questions | 3 | 4 | **12** |
| **E** | Long Answer Questions | 4 | 2 | **8** |
| **F** | Comprehensive (Theory + Complete C++ Program) | 5 | 4 | **20** |
| — | **Grand Total** | — | **25** | **60 Marks** |

---

## Section A: Multiple Choice Questions (1 $\times$ 6 = 6 Marks)

1. *(Unit 1)* Object-Oriented Programming follows which design approach?
   a) Top-down &nbsp; b) Bottom-up &nbsp; c) Linear &nbsp; d) Sequential
   > **Answer:** **b) Bottom-up**

2. *(Unit 2)* Which operator is used to allocate memory dynamically in C++?
   a) `malloc` &nbsp; b) `alloc` &nbsp; c) `new` &nbsp; d) `create`
   > **Answer:** **c) `new`**

3. *(Unit 3)* Which of the following operators **cannot** be overloaded using a `friend` function?
   a) `+` &nbsp; b) `-` &nbsp; c) `==` &nbsp; d) `=`
   > **Answer:** **d) `=`** *(along with `()`, `[]`, `->`)*

4. *(Unit 4)* What is the **default** visibility mode when inheriting a class in C++?
   a) `public` &nbsp; b) `private` &nbsp; c) `protected` &nbsp; d) `friend`
   > **Answer:** **b) `private`**

5. *(Unit 5)* Which of the following is **not** allowed in C++?
   a) Virtual Destructor &nbsp; b) Pure Virtual Function &nbsp; c) Virtual Constructor &nbsp; d) Base pointer to Derived object
   > **Answer:** **c) Virtual Constructor**

6. *(Unit 6)* Which block must be placed **last** among multiple `catch` handlers?
   a) `catch(int)` &nbsp; b) `catch(char*)` &nbsp; c) `catch(...)` &nbsp; d) `catch(double)`
   > **Answer:** **c) `catch(...)`**

---

## Section B: 1 Mark Questions (1 $\times$ 4 = 4 Marks)

**Q1. *(Unit 1)* Define Encapsulation.**
> **Answer:** Encapsulation is the binding of data members and the member functions that operate on them into a single unit (`class`), insulating data from direct external access.

**Q2. *(Unit 2)* What is a Reference Variable in C++?**
> **Answer:** A reference variable is an alias (alternate name) for an already existing variable, declared using `&` (e.g., `int &b = a;`).

**Q3. *(Unit 3)* What is the default access specifier for members of a `class` vs. a `struct` in C++?**
> **Answer:** `private` for `class`, and `public` for `struct`.

**Q4. *(Unit 6)* Name the three core components of the Standard Template Library (STL).**
> **Answer:** **Containers**, **Algorithms**, and **Iterators**.

---

## Section C: 2 Marks Questions (2 $\times$ 5 = 10 Marks)

**Q1. *(Unit 1)* Write any four applications of OOP.**
> **Answer:** (1) Real-time systems, (2) Simulation and modeling, (3) AI and expert systems, (4) CAD / CAM / CIM systems.

**Q2. *(Unit 2)* Differentiate between `new` and `malloc()` (any 2 points).**
> **Answer:**
> 1. `new` is an operator that automatically computes size and returns the exact pointer type, whereas `malloc()` is a C function requiring `sizeof` and explicit typecasting from `void*`.
> 2. `new` can initialize objects/values directly and can be overloaded; `malloc()` cannot.

**Q3. *(Unit 3)* State the three mandatory conditions for a casting (conversion) operator function.**
> **Answer:** (1) It must be a class member function, (2) It must not specify any return type, (3) It must not take any arguments.

**Q4. *(Unit 4)* What is an Abstract Class? Give syntax.**
> **Answer:** An abstract class is a class containing at least one pure virtual function (`= 0`). Its objects cannot be created; it acts only as a base class.
> ```cpp
> class Vehicle { public: virtual void spec() = 0; };
> ```

**Q5. *(Unit 5)* What is the `this` pointer?**
> **Answer:** `this` is an implicit pointer passed to every non-static member function of a class, storing the memory address of the current object on which the function was invoked.

---

## Section D: 3 Marks Questions (3 $\times$ 4 = 12 Marks)

**Q1. *(Unit 2)* Explain Inline Functions and state 3 cases where the compiler may ignore an `inline` request.**
> **Answer:** An `inline` function (`inline int square(int x) { return x * x; }`) requests the compiler to replace the function call with its body at compile time to reduce call overhead. Since it is a request (not a command), the compiler may ignore it when the function:
> 1. Is **recursive**.
> 2. Contains **loops**, `switch`, or `goto`.
> 3. Contains **`static` variables**.

**Q2. *(Unit 3)* Differentiate between Constructors and Destructors.**
> **Answer:**
> | Feature | Constructor | Destructor |
> |---|---|---|
> | **Purpose** | Initializes data members | Frees memory / cleanup |
> | **Name** | `ClassName` | `~ClassName` |
> | **Arguments & Overloading** | Can take args & be overloaded | No args; cannot be overloaded |
> | **When called** | At object creation | When object goes out of scope / deleted |

**Q3. *(Unit 4)* Explain the effect of `public`, `private`, and `protected` visibility modes in Inheritance.**
> **Answer:**
> - `private` members of a base class are **never inherited** directly.
> - **`public` derivation:** `public` $\rightarrow$ `public`, `protected` $\rightarrow$ `protected`.
> - **`private` derivation (default):** `public` $\rightarrow$ `private`, `protected` $\rightarrow$ `private`.
> - **`protected` derivation:** `public` $\rightarrow$ `protected`, `protected` $\rightarrow$ `protected`.

**Q4. *(Unit 6)* Why should destructors NOT throw uncaught exceptions?**
> **Answer:** During **stack unwinding** (when an earlier exception is active and local objects are being destroyed), if a destructor throws another uncaught exception, C++ immediately calls `std::terminate()` and **aborts the program**. Therefore, any risky cleanup inside a destructor should be wrapped in a local `try-catch` block.

---

## Section E: 4 Marks Questions (4 $\times$ 2 = 8 Marks)

**Q1. *(Unit 3)* Explain `static` data members and `static` member functions with a complete C++ program.**
> **Answer:**
> A `static` data member has only **one copy** shared by all objects of the class and must be defined outside the class using `::`. A `static` member function can access **only static members** and can be called via `ClassName::func()`.
> ```cpp
> #include <iostream>
> using namespace std;
>
> class Item {
>     int number;
>     static int count;
> public:
>     void getData(int a) { number = a; count++; }
>     static void showCount() { cout << "Count: " << count << endl; }
> };
> int Item::count = 0;
>
> int main() {
>     Item i1, i2;
>     i1.getData(10); i2.getData(20);
>     Item::showCount(); // Output: Count: 2
>     return 0;
> }
> ```

**Q2. *(Unit 5)* Explain Virtual Destructors and why Virtual Constructors are not allowed, with an example.**
> **Answer:**
> - **No Virtual Constructors:** A Vtable is created *after* the object is created, and the object is created *after* the constructor runs—so virtual dispatch cannot work during construction.
> - **Virtual Destructors:** When `Base *b = new Derived(); delete b;` executes, a non-virtual destructor only calls `~Base()`, causing a memory leak. Declaring `virtual ~Base()` ensures `~Derived()` runs first, then `~Base()`.
> ```cpp
> #include <iostream>
> using namespace std;
>
> class Base {
> public:
>     virtual ~Base() { cout << "Base Destructor\n"; }
> };
> class Derived : public Base {
> public:
>     ~Derived() { cout << "Derived Destructor\n"; }
> };
>
> int main() {
>     Base *b = new Derived();
>     delete b; // Output: Derived Destructor \n Base Destructor
>     return 0;
> }
> ```

---

## Section F: 5 Marks Questions (5 $\times$ 4 = 20 Marks)

**Q1. *(Unit 2)* What is Function Overloading? Explain how the compiler resolves overloaded calls with a complete C++ program.**
> **Answer:**
> **Function Overloading** allows multiple functions with the **same name** and **different parameter signatures** (number, type, or order of arguments), achieving **compile-time polymorphism**.
> **Resolution Steps:** (1) Exact match $\rightarrow$ (2) Implicit built-in conversions (multiple matches cause ambiguity error) $\rightarrow$ (3) User-defined conversions.
> ```cpp
> #include <iostream>
> using namespace std;
>
> int add(int a, int b) { return a + b; }
> int add(int a, int b, int c) { return a + b + c; }
> double add(double a, double b) { return a + b; }
>
> int main() {
>     cout << add(10, 20) << endl;      // 30
>     cout << add(10, 20, 30) << endl;  // 60
>     cout << add(2.5, 3.7) << endl;    // 6.2
>     return 0;
> }
> ```

---

**Q2. *(Unit 3)* Explain Operator Overloading rules and write a C++ program to overload binary `+` (member function) and unary `-` (friend function) for a `Vector` class.**
> **Answer:**
> **Rules:** Only existing operators can be overloaded; at least one operand must be user-defined; precedence, associativity, and arity cannot change; `.`, `.*`, `::`, `?:`, `sizeof` cannot be overloaded; `=`, `()`, `[]`, `->` cannot use `friend`.
> ```cpp
> #include <iostream>
> using namespace std;
>
> class Vector {
>     int x, y;
> public:
>     Vector(int a = 0, int b = 0) : x(a), y(b) {}
>     Vector operator+(Vector v) { return Vector(x + v.x, y + v.y); }
>     friend Vector operator-(Vector v);
>     void display() { cout << "(" << x << ", " << y << ")\n"; }
> };
>
> Vector operator-(Vector v) { return Vector(-v.x, -v.y); }
>
> int main() {
>     Vector v1(3, 4), v2(1, 2), v3, v4;
>     v3 = v1 + v2; // (4, 6)
>     v4 = -v1;     // (-3, -4)
>     v3.display();
>     v4.display();
>     return 0;
> }
> ```

---

**Q3. *(Unit 4)* What is the Diamond Problem in Hybrid Inheritance? Write a complete C++ program using a Virtual Base Class (`Student`, `Test`, `Sports`, `Result`).**
> **Answer:**
> When `Result` inherits from both `Test` and `Sports`, and both inherit from `Student`, `Result` receives **two duplicate copies** of `Student` members, causing ambiguity. Declaring `Student` as **`virtual public`** in `Test` and `Sports` ensures only **one shared copy** is inherited.
> ```cpp
> #include <iostream>
> using namespace std;
>
> class Student {
> protected:
>     int rollNo;
> public:
>     void setRoll(int r) { rollNo = r; }
> };
>
> class Test : virtual public Student {
> protected:
>     int marks;
> public:
>     void setMarks(int m) { marks = m; }
> };
>
> class Sports : public virtual Student {
> protected:
>     int score;
> public:
>     void setScore(int s) { score = s; }
> };
>
> class Result : public Test, public Sports {
> public:
>     void display() {
>         cout << "Roll: " << rollNo << ", Total: " << marks + score << endl;
>     }
> };
>
> int main() {
>     Result r;
>     r.setRoll(105); r.setMarks(80); r.setScore(15);
>     r.display(); // Output: Roll: 105, Total: 95
>     return 0;
> }
> ```

---

**Q4. *(Unit 5)* State the Rules for Virtual Functions and write a complete C++ program demonstrating Runtime Polymorphism.**
> **Answer:**
> **Rules:**
> 1. Must be class members; cannot be `static`.
> 2. Accessed using object pointers or references.
> 3. Can be a `friend` of another class.
> 4. Base and derived prototypes must be identical.
> 5. Remain implicitly `virtual` in derived classes.
> 6. Cannot have virtual constructors; can have virtual destructors.
> 7. Base pointer can point to derived object, not vice versa.
> ```cpp
> #include <iostream>
> using namespace std;
>
> class Base {
> public:
>     virtual void show() { cout << "Base class show()\n"; }
> };
>
> class Derived : public Base {
> public:
>     void show() { cout << "Derived class show()\n"; }
> };
>
> int main() {
>     Base b, *bptr;
>     Derived d;
>     bptr = &b; bptr->show(); // Output: Base class show()
>     bptr = &d; bptr->show(); // Output: Derived class show()
>     return 0;
> }
> ```
