# Unit 4: Inheritance

> **Subject:** Object Oriented Programming with C++ (`MTCA23105`) â€” MCA I Semester 1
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
