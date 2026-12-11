# Unit 1: Principles of Object-Oriented Programming

> **Subject:** Object Oriented Programming with C++ (`MTCA23105`) — MCA I Semester 1
> **Teaching Hours:** 3 Hrs | **Module Weightage:** **7%** | **Course Outcome:** `CO-1` *(Understand the concepts of object oriented programming)*
> **Source Material:** `Unit-1 Introduction to Object Oriented Programming (1).pdf` & `MTCA23105.pdf`

---

## 1. Software Evolution & Programming Paradigms

Software programming evolved in layers from hardware-level instructions to modern object-oriented design:

```
[ Object-Oriented Language ]       (Outermost — Modern, data-centric)
  [ Procedure-Oriented Language ]  (C, Pascal, FORTRAN — function-centric)
    [ Assembly Language ]          (Symbolic mnemonics)
      [ Machine Language ]         (Binary 0s and 1s — hardware-native)
```

1. **Machine Language:** Lowest-level language; directly understood by the computer; consists purely of binary numbers, making it extremely difficult for humans to write or debug.
2. **Assembly Language:** Uses symbolic names (mnemonics) instead of raw numbers for instructions and variables, making it slightly easier than machine language.
3. **Programming:** The process of giving instructions to a computer to perform tasks and solve problems.
4. **Two Major Paradigms:**
   - **Procedural Programming (POP)**
   - **Object-Oriented Programming (OOP)**

---

## 2. Procedural Programming (POP)

**Definition:** A programming paradigm that focuses on **procedures or functions** (algorithms) that operate on data, following a **top-down approach**.

### Key Characteristics
- Emphasis is on **doing things** (algorithms and step-by-step instructions).
- Large programs are divided into smaller subprograms called **functions**.
- Most functions share **global data**; data moves openly around the system from function to function.
- Functions transform data from one form to another.
- Employs a **top-down** program design approach.

```
         [ Main Program ]
        /       |        \
  [Func-1]  [Func-2]  [Func-3]
    /   \                 \
[Func-4] [Func-5]       [Func-6]

[Global Data] <---> [Func-1 (Local)] , [Func-2 (Local)] , [Func-3 (Local)]
```

### Advantages & Disadvantages of POP
| Advantages | Disadvantages |
|---|---|
| Simple and easy to understand | Difficult to manage large, complex programs |
| Suitable for small programs and projects | Data is not well protected (exposed globally) |
| Faster execution for simple tasks | Limited code reusability |

**Examples:** C, Pascal, BASIC, FORTRAN.

### Sample POP Program (C)
```c
#include <stdio.h>

int add(int a, int b) {
    return a + b;
}

int main() {
    int result = add(5, 3);
    printf("Sum = %d", result);
    return 0;
}
```

---

## 3. Object-Oriented Programming (OOP)

**Definition:** A programming paradigm based on **objects**, which bundle **data (attributes)** and **methods (functions)** together into a single unit, following a **bottom-up approach**.

### Key Characteristics
- Emphasis is on **data** rather than procedure.
- Programs are divided into **objects**.
- Data structures are designed to characterize objects; functions operating on an object's data are tied together inside the same structure.
- **Data is hidden** and cannot be accessed directly by external functions.
- Objects communicate with each other through functions (**message passing**).
- New data and functions can be easily added whenever required.
- Follows a **bottom-up** design approach.

```
+-------------------+       Communication       +-------------------+
|     Object A      | <-----------------------> |     Object B      |
|  [Data] -> [Func] |                           |  [Data] -> [Func] |
+-------------------+                           +-------------------+
```

### Advantages & Disadvantages of OOP
| Advantages | Disadvantages |
|---|---|
| Better code organization and modularity | More complex to design than POP |
| High data security (data hiding) | Requires more memory |
| High code reusability (via inheritance) | Slightly slower for very small programs |
| Easy to maintain and upgrade large systems | Steeper learning curve initially |

**Examples:** C++, Java, Python, C#, .NET.

### Sample OOP Program (C++)
```cpp
#include <iostream>
using namespace std;

class Student {
private:
    int rollNo; // Data hiding

public:
    void setData(int r) {
        rollNo = r;
    }

    void showData() {
        cout << "Roll Number: " << rollNo << endl;
    }
};

int main() {
    Student s1;       // Object creation
    s1.setData(101);  // Calling member function
    s1.showData();
    return 0;
}
```

---

## 4. Procedural Programming (POP) vs. Object-Oriented Programming (OOP)

| S.No. | Basis | Procedural Programming (POP) | Object-Oriented Programming (OOP) |
|---|---|---|---|
| 1 | **Definition** | Based on calling procedures/functions step-by-step | Organizes software around objects and data |
| 2 | **Approach** | Top-down approach | Bottom-up approach |
| 3 | **Importance** | Gives importance to **functions** over data | Gives importance to **data** over functions |
| 4 | **Program Division** | Divided into small parts called **functions** | Divided into small parts called **objects** |
| 5 | **Data Security** | Less secure; no proper data hiding | More secure; supports **data hiding** via abstraction |
| 6 | **Data Movement** | Data moves freely from function to function | Objects communicate via member functions |
| 7 | **Access Modifiers** | None | `private`, `public`, `protected` |
| 8 | **Inheritance** | No concept of inheritance | Supports inheritance |
| 9 | **Code Reusability** | Limited / no built-in reusability | High reusability via inheritance and templates |
| 10 | **Virtual Classes** | No virtual classes | Supports virtual classes in inheritance |
| 11 | **Complex Problems** | Not suitable for large/complex problems | Well-suited for large, complex problems |
| 12 | **Examples** | C, FORTRAN, Pascal, BASIC | C++, Java, Python, C#, VB.NET |

---

## 5. Principles (Basic Concepts) of OOP

1. **Class:** A user-defined blueprint or prototype from which objects are created. It defines data members and member functions.
2. **Object:** An **instance of a class** and the basic run-time entity in an OOP system. Represents real-world entities (e.g., `Student`, `BankAccount`) or user-defined types (e.g., `Vector`, `Time`).
   ```
   Object: STUDENT
   +-------------------------+
   | DATA: Name, DOB, Marks  |
   | FUNCTIONS: Total, Avg   |
   +-------------------------+
   ```
3. **Encapsulation:** Wrapping up data and the functions that operate on it into a single unit (a `class`). The data is insulated from direct external access — known as **data hiding** or **information hiding**.
4. **Abstraction:** Representing essential features without including background implementation details. Classes use abstraction to expose only relevant interfaces.
5. **Inheritance:** The mechanism by which one class (derived/child) acquires the properties and behaviors of another class (base/parent), enabling **code reusability**.
6. **Polymorphism:** Derived from Greek meaning *"ability to take more than one form."* The same function or operator behaves differently in different contexts (e.g., `Shape::Draw()` behaving differently for `Circle`, `Box`, and `Triangle`).
7. **Dynamic Binding (Late Binding):** Linking a procedure call to the code to be executed is deferred until **run-time**, based on the actual object type.
8. **Message Passing:** Objects communicate with one another by sending and receiving information through member function calls.
   - **Syntax:** `employee.salary(name);`
     - `employee` $\rightarrow$ Object
     - `salary` $\rightarrow$ Message (method)
     - `name` $\rightarrow$ Information (argument)

---

## 6. Advantages of Object-Oriented Programming

- Eliminates redundant code through inheritance.
- Saves development time and increases programmer productivity.
- Produces secure programs using data hiding.
- Allows multiple instances of an object to co-exist without interference.
- Easy to partition work among teams based on objects.
- Software can be easily upgraded from small to large systems.
- Message passing makes interface descriptions with external systems simple.
- Software complexity can be easily managed.

---

## 7. Applications of Object-Oriented Programming

- Real-time systems
- Simulation and modeling
- Object-oriented databases
- Hypertext, hypermedia, and expertext
- Artificial Intelligence (AI) and expert systems
- Neural networks and parallel programming
- Decision support and office automation systems
- CIM / CAM / CAD systems

---

## Exam Question Bank (Unit 1 — 7% Weightage)

### 2 Marks Questions

**Q1. Define Object-Oriented Programming (OOP).**
> **Ans:** Object-Oriented Programming (OOP) is a programming paradigm based on the concept of **objects**, which bundle data (attributes) and functions (methods) into a single unit called a class. It emphasizes data security, modularity, and a bottom-up design approach.

**Q2. What is Encapsulation and Data Hiding?**
> **Ans:** **Encapsulation** is the wrapping up of data and member functions into a single unit (a class). Because the internal data is inaccessible directly to the outside world and can only be accessed by class functions, this insulation is called **data hiding**.

**Q3. Differentiate between Class and Object.**
> **Ans:** A **class** is a logical blueprint or user-defined data type that defines properties and behaviors (no memory is allocated for data). An **object** is a physical, run-time instance of a class that occupies memory and interacts with other objects.

**Q4. What is Dynamic Binding?**
> **Ans:** Binding is the linking of a procedure call to the code to be executed. In **dynamic binding** (late binding), the exact code to be executed for a function call is determined at **run-time** rather than compile-time, typically using virtual functions.

**Q5. Write any four applications of OOP.**
> **Ans:**
> 1. Real-time systems
> 2. Simulation and modeling
> 3. AI and expert systems
> 4. CAD / CAM / CIM systems

---

### 3 Marks Questions

**Q1. Explain Message Passing in OOP with an example.**
> **Ans:** In OOP, a program consists of a set of objects that communicate with each other by sending and receiving information.
> - **Steps:** (1) Create classes defining objects and behaviors, (2) Create objects from classes, (3) Establish communication among objects.
> - **Example:** `employee.salary(name);`
>   - `employee` is the **Object**
>   - `salary` is the **Message** (member function)
>   - `name` is the **Information** (argument passed)
> - Communication is valid as long as the object is alive in its life cycle.

**Q2. List and explain any three advantages of OOP.**
> **Ans:**
> 1. **Code Reusability:** Through inheritance, existing tested classes can be extended without rewriting code, eliminating redundancy.
> 2. **Data Security:** Encapsulation and access specifiers (`private`, `protected`) prevent unauthorized external access to sensitive data.
> 3. **Maintainability & Scalability:** Modular object-based design makes it easy to partition work, debug, and upgrade systems from small to large scale.

**Q3. Explain Data Abstraction and Polymorphism briefly.**
> **Ans:**
> - **Data Abstraction:** Representing essential features of an entity without exposing background implementation details (e.g., calling `s1.showData()` without knowing how `rollNo` is stored internally).
> - **Polymorphism:** Meaning *"one name, multiple forms,"* it allows a single interface/function name to perform different tasks depending on context (e.g., `Draw()` drawing a circle for a `Circle` object and a box for a `Box` object).

---

### 4 Marks Questions

**Q1. Compare Procedural Programming (POP) and Object-Oriented Programming (OOP) on at least 6 parameters.**
> **Ans:** *(Present the structured comparison table from Section 4 covering: Definition, Design Approach [Top-down vs Bottom-up], Importance [Functions vs Data], Data Security/Hiding, Access Modifiers, Inheritance & Reusability, and Examples.)*

**Q2. Explain the characteristics of Procedural Programming (POP) along with its limitations.**
> **Ans:**
> - **Characteristics:** Focuses on functions/algorithms; top-down design; large programs broken into functions; global data shared openly across functions; functions transform data from one form to another.
> - **Limitations:**
>   1. Global data is vulnerable to accidental modification by any function.
>   2. Poor representation of real-world entities.
>   3. Difficult to maintain and scale for large, complex software.
>   4. Lack of inheritance and data hiding limits code reuse.

---

### 5 Marks Questions

**Q1. Explain all the basic principles (concepts) of Object-Oriented Programming in detail with a neat diagram/example.**
> **Ans:** Explain all 7 core concepts clearly:
> 1. **Class & Object** (with `Student` class & `s1` object example)
> 2. **Encapsulation** (wrapping data + functions, data hiding)
> 3. **Data Abstraction** (essential features without background details)
> 4. **Inheritance** (reusability, parent-child relationship)
> 5. **Polymorphism** (one name, multiple forms — `Shape::Draw()` diagram)
> 6. **Dynamic Binding** (run-time linking of procedure call)
> 7. **Message Passing** (`employee.salary(name);` syntax breakdown)
> Include the short C++ `Student` class example showing encapsulation and object creation.

**Q2. Explain the evolution of programming paradigms and compare POP vs OOP with suitable code examples in C and C++.**
> **Ans:**
> 1. Briefly trace evolution: Machine Language $\rightarrow$ Assembly Language $\rightarrow$ POP $\rightarrow$ OOP.
> 2. Provide the POP vs OOP comparison table (8+ points).
> 3. Show the C `add(a, b)` POP example vs the C++ `class Student` OOP example to illustrate function-centric vs object-centric design.
