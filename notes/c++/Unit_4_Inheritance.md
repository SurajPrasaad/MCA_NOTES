# Unit 4: Inheritance

> **Subject:** Object Oriented Programming with C++ (`MTCA23105`) — MCA I Semester 1
> **Teaching Hours:** 6 Hrs | **Module Weightage:** **13%** | **Course Outcome:** `CO-4` *(Implement the concept of inheritance)*
> **Source Material:** `Inheritance.pdf` & `MTCA23105.pdf`

---

## 1. Basics of Inheritance & Visibility Modes

### Definition
**Inheritance** is the OOP mechanism of deriving a new class (**Derived / Child Class**) from an existing class (**Base / Parent Class**) to achieve **code reusability** and model an **"is-a"** relationship.

### Syntax
```cpp
class DerivedClass : visibility_mode BaseClass {
    // derived class members
};
// visibility_mode: public, private (default), or protected
```

### Diagram (Member Visibility Table)
```text
[ Base Class ] --(public / protected / private derivation)--> [ Derived Class ]
```

| Base Class Visibility | `public` Derivation | `private` Derivation | `protected` Derivation |
|---|---|---|---|
| **`private`** | Not inherited | Not inherited | Not inherited |
| **`protected`** | `protected` | `private` | `protected` |
| **`public`** | `public` | `private` | `protected` |

### Important Points
- `private` members of a base class are **never inherited** directly in any visibility mode.
- `protected` members behave like `private` to outside code, but are **accessible inside derived classes**.
- If no visibility mode is specified (`class D : B`), C++ defaults to **`private`** inheritance.

### Advantages & Disadvantages
| Advantages | Disadvantages |
|---|---|
| Eliminates duplicate code (reusability) | Tightly couples derived classes to base class internals |
| Establishes clear hierarchical relationships | Deep hierarchies increase debugging complexity |

---

## 2. Types of Inheritance

### 2.1 Single Inheritance
- **Definition:** One derived class inherits from a single base class.
- **Syntax:** `class B : public A { ... };`
- **Diagram:** `[ Base ] ---> [ Derived ]`
- **Code:**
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
      d.setA(10); d.setB(20);
      d.sum(); // Output: Sum = 30
      return 0;
  }
  ```

### 2.2 Multilevel Inheritance
- **Definition:** A class is derived from another derived class, forming a chain.
- **Syntax:** `class B : public A {}; class C : public B {};`
- **Diagram:** `[ Student ] ---> [ Marks ] ---> [ Result ]`
- **Code:**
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
      void display() { cout << "Roll: " << rollNo << ", Total: " << m1 + m2 << endl; }
  };

  int main() {
      Result res;
      res.setRoll(101); res.setMarks(45, 48);
      res.display(); // Output: Roll: 101, Total: 93
      return 0;
  }
  ```

### 2.3 Multiple Inheritance & Ambiguity Resolution
- **Definition:** One derived class inherits from two or more base classes simultaneously.
- **Syntax:** `class D : public B1, public B2 { ... };`
- **Diagram:**
  ```text
  [ Father ]     [ Mother ]
       \             /
        v           v
         [  Child  ]
  ```
- **Code:**
  ```cpp
  #include <iostream>
  using namespace std;

  class Father { public: void show() { cout << "Father's trait" << endl; } };
  class Mother { public: void show() { cout << "Mother's trait" << endl; } };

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
- **Important Point:** If two base classes define a member with the same name (`show()`), calling `c.show()` directly causes a compile-time ambiguity error; resolve it using `BaseClassName::memberName()`.

### 2.4 Hierarchical Inheritance
- **Definition:** Multiple derived classes inherit common features from a single base class.
- **Syntax:** `class D1 : public B {}; class D2 : public B {};`
- **Diagram:**
  ```text
        [ Shape ]
        /       \
       v         v
  [ Circle ]  [ Square ]
  ```
- **Code:**
  ```cpp
  #include <iostream>
  using namespace std;

  class Shape { public: void info() { cout << "This is a 2D shape." << endl; } };
  class Circle : public Shape { public: void draw() { cout << "Drawing Circle" << endl; } };
  class Square : public Shape { public: void draw() { cout << "Drawing Square" << endl; } };

  int main() {
      Circle c; Square s;
      c.info(); c.draw();
      s.info(); s.draw();
      return 0;
  }
  ```

### 2.5 Hybrid Inheritance
- **Definition:** Combines two or more inheritance types (e.g., Hierarchical + Multiple, forming a diamond hierarchy).

---

## 3. Virtual Base Classes (Solving Diamond Ambiguity)

### Definition
A **Virtual Base Class** (declared using `virtual` in intermediate classes) ensures that when a class inherits from a common grandparent via multiple paths, only **one shared copy** of the grandparent's members is inherited, eliminating **diamond ambiguity**.

### Syntax
```cpp
class Test : virtual public Student { ... };
class Sports : public virtual Student { ... };
```

### Diagram
```text
      [ Grandparent (Student) ]
         /               \
   (virtual)           (virtual)
       /                   \
[ Parent 1 (Test) ]   [ Parent 2 (Sports) ]
       \                   /
        v                 v
        [ Child (Result) ]  <-- Receives only ONE copy of Student!
```

### Code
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
    r.setRoll(105); r.setMarks(80); r.setScore(15);
    r.display(); // Output: Roll No: 105 \n Total: 95
    return 0;
}
```

### Important Points
- `virtual public` and `public virtual` are identical.
- The `virtual` keyword must be placed in the intermediate classes (`Test` and `Sports`), not in `Result`.

---

## 4. Abstract Classes

### Definition
An **Abstract Class** is a class containing **at least one pure virtual function (`= 0`)** that cannot be instantiated and serves strictly as a base interface for derived classes.

### Syntax
```cpp
class AbstractClass {
public:
    virtual void funcName() = 0; // Pure virtual function
};
```

### Code
```cpp
#include <iostream>
using namespace std;

class Vehicle { // Abstract class
public:
    virtual void spec() = 0;
};

class Car : public Vehicle {
public:
    void spec() { cout << "Car: 4 wheels, Petrol/EV" << endl; }
};

int main() {
    // Vehicle v; // ERROR: cannot instantiate abstract class
    Vehicle *v = new Car();
    v->spec();    // Output: Car: 4 wheels, Petrol/EV
    delete v;
    return 0;
}
```

### Important Points
- Objects of an abstract class **cannot be created**, though **pointers and references** to it are valid.
- If a derived class does not override all pure virtual functions, it **also becomes abstract**.

---

## 5. Constructors in Derived Classes & Initialization Lists

### Definition
When a base class has a parameterized constructor, the derived class must explicitly pass arguments to it using a **Member Initialization List**.

### Syntax
```cpp
class Derived : public Base1, virtual public Base2 {
    int d;
public:
    Derived(int x, int y, int z) : Base1(x), Base2(y), d(z) { }
};
```

### Algorithm / Execution Order
1. **Virtual Base Classes** execute first (in declaration order).
2. **Non-Virtual Base Classes** execute next (in declaration order, NOT initialization-list order).
3. **Derived Class** constructor body executes last.
4. **Destructors** execute in the exact **reverse order**.

### Code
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
    // Output: C constructor (virtual): 20 -> B constructor: 10 -> A constructor: 30
    return 0;
}
```

### Important Points
- Initialization lists are mandatory for initializing `const` and reference data members.

---

## 6. Nesting of Classes (Containership / "Has-a" Relationship)

### Definition
When a class contains an object of another class as a **data member**, it is called **Nesting of Classes** (Containership / Composition), modeling a **"has-a"** relationship (e.g., `Car` *has an* `Engine`).

### Syntax
```cpp
class Inner { ... };
class Outer {
    Inner obj; // Nested object
};
```

### Diagram
```text
+-----------------------------------+
| Outer Class: Car                  |
|  +-----------------------------+  |
|  | Inner Object: Engine eng    |  |
|  +-----------------------------+  |
+-----------------------------------+
```

### Code
```cpp
#include <iostream>
using namespace std;

class Engine {
public:
    void start() { cout << "Engine started" << endl; }
};

class Car {
    Engine eng; // Nested object
public:
    void drive() {
        eng.start();
        cout << "Car is moving" << endl;
    }
};

int main() {
    Car c;
    c.drive(); // Output: Engine started \n Car is moving
    return 0;
}
```

### Important Points
- The inner object's constructor (`Engine()`) executes **before** the outer class constructor (`Car()`).
- The outer class can access only `public` members of the nested object.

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
> **Ans:** When a derived class inherits from two base classes that both define a function with the same name (`show()`), calling `obj.show()` causes a compiler ambiguity error. It is resolved using the scope resolution operator (`Father::show();` and `Mother::show();`):
> ```cpp
> class Father { public: void show() { cout << "Father\n"; } };
> class Mother { public: void show() { cout << "Mother\n"; } };
> class Child : public Father, public Mother {
> public:
>     void display() { Father::show(); Mother::show(); }
> };
> ```

---

### 5 Marks Questions

**Q1. Explain all five types of Inheritance in C++ with diagrams and a working program.**
> **Ans:**
> 1. **Single** (`A -> B`)
> 2. **Multilevel** (`A -> B -> C`)
> 3. **Multiple** (`B1, B2 -> D`)
> 4. **Hierarchical** (`A -> B, C, D`)
> 5. **Hybrid** (Combination, e.g., diamond)
>
> **Complete Multilevel Inheritance Program:**
> ```cpp
> #include <iostream>
> using namespace std;
> class Student {
> protected: int rollNo;
> public: void setRoll(int r) { rollNo = r; }
> };
> class Marks : public Student {
> protected: int m1, m2;
> public: void setMarks(int a, int b) { m1 = a; m2 = b; }
> };
> class Result : public Marks {
> public: void display() { cout << "Roll: " << rollNo << ", Total: " << m1 + m2 << endl; }
> };
> int main() {
>     Result res; res.setRoll(101); res.setMarks(45, 48);
>     res.display(); // Output: Roll: 101, Total: 93
>     return 0;
> }
> ```

**Q2. What is the Diamond Problem? Write a complete C++ program demonstrating a Virtual Base Class (`Student`, `Test`, `Sports`, `Result`).**
> **Ans:** When `Result` inherits from `Test` and `Sports` (both inheriting `Student`), `Result` receives duplicate copies of `Student`'s members. Marking `Student` as `virtual public` in `Test` and `Sports` ensures only one shared copy exists.
> ```cpp
> #include <iostream>
> using namespace std;
> class Student {
> protected: int rollNo;
> public: void setRoll(int r) { rollNo = r; }
> };
> class Test : virtual public Student {
> protected: int marks;
> public: void setMarks(int m) { marks = m; }
> };
> class Sports : public virtual Student {
> protected: int score;
> public: void setScore(int s) { score = s; }
> };
> class Result : public Test, public Sports {
> public: void display() { cout << "Roll: " << rollNo << ", Total: " << marks + score << endl; }
> };
> int main() {
>     Result r; r.setRoll(105); r.setMarks(80); r.setScore(15);
>     r.display(); // Output: Roll: 105, Total: 95
>     return 0;
> }
> ```
