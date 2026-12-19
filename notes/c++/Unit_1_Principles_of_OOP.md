# Unit 1: Principles of Object-Oriented Programming

> **Subject:** Object Oriented Programming with C++ (`MTCA23105`) — MCA I Semester 1
> **Teaching Hours:** 3 Hrs | **Module Weightage:** **7%** | **Course Outcome:** `CO-1` *(Understand the concepts of object oriented programming)*
> **Source Material:** `Unit-1 Introduction to Object Oriented Programming (1).pdf` & `MTCA23105.pdf`

---

## 1. Software Evolution & Programming Paradigms

### Definition
**Software Evolution** refers to the progression of programming languages from hardware-level binary instructions to human-friendly, modular **Object-Oriented Programming (OOP)** languages. A **Programming Paradigm** is a fundamental style or approach to structuring and writing computer programs.

### Working / Evolution Steps
1. **Machine Language:** Lowest-level language using binary `0`s and `1`s; directly executed by hardware, extremely hard to write and debug.
2. **Assembly Language:** Uses symbolic mnemonics (`MOV`, `ADD`) instead of raw binary; requires an assembler.
3. **Procedure-Oriented Programming (POP):** Organizes code around functions/procedures operating on global data (C, Pascal, FORTRAN).
4. **Object-Oriented Programming (OOP):** Organizes software around **objects** that bind data and functions together (C++, Java, Python, C#).

### Diagram
```text
[ Object-Oriented Language ]       (Outermost — Modern, data-centric)
  [ Procedure-Oriented Language ]  (C, Pascal, FORTRAN — function-centric)
    [ Assembly Language ]          (Symbolic mnemonics)
      [ Machine Language ]         (Binary 0s and 1s — hardware-native)
```

### Important Points
- Choosing the right paradigm depends on program size, complexity, and data security requirements.
- The two major high-level paradigms in this course are **Procedural Programming (POP)** and **Object-Oriented Programming (OOP)**.

---

## 2. Procedural Programming (POP)

### Definition
**Procedural Programming (POP)** is a programming paradigm that focuses on **procedures or functions** (algorithms) that operate on shared data, following a **top-down design approach**.

### Working / Characteristics
1. Emphasis is on **doing things** (step-by-step algorithms).
2. Large programs are broken down into smaller subprograms called **functions**.
3. Most functions share **global data**, which moves openly from function to function.
4. Functions transform data from one form to another.
5. Follows a **top-down** decomposition from `main()` down to helper functions.

### Diagram
```text
         [ Main Program ]
        /       |        \
  [Func-1]  [Func-2]  [Func-3]
    /   \                 \
[Func-4] [Func-5]       [Func-6]

[Global Data] <---> [Func-1 (Local)] , [Func-2 (Local)] , [Func-3 (Local)]
```

### Code
```c
#include <stdio.h>

int add(int a, int b) {
    return a + b;
}

int main() {
    int result = add(5, 3);
    printf("Sum = %d", result); // Output: Sum = 8
    return 0;
}
```

### Important Points
- **Examples:** C, Pascal, BASIC, FORTRAN.
- Global data is vulnerable to accidental modification by any function.

### Advantages & Disadvantages
| Advantages | Disadvantages |
|---|---|
| Simple and easy to understand | Difficult to manage large, complex programs |
| Suitable for small programs and scripts | Data is not protected (exposed globally) |
| Fast execution with minimal overhead | Limited code reusability; poor real-world modeling |

---

## 3. Object-Oriented Programming (OOP)

### Definition
**Object-Oriented Programming (OOP)** is a programming paradigm based on **objects**, which bundle **data (attributes)** and **methods (functions)** together into a single unit (`class`), following a **bottom-up design approach**.

### Syntax
```cpp
class ClassName {
private:
    // Hidden data members
public:
    // Public member functions (interface)
};
```

### Working / Characteristics
1. Emphasis is on **data** rather than procedure.
2. Programs are divided into **objects** (run-time entities).
3. Data and the functions that operate on it are tied together inside a `class`.
4. **Data is hidden** (`private`) and cannot be accessed directly by external functions.
5. Objects communicate with each other via **message passing** (calling member functions).
6. Follows a **bottom-up** design approach.

### Diagram
```text
+-------------------+       Message Passing       +-------------------+
|     Object A      | <-------------------------> |     Object B      |
|  [Data] -> [Func] |                             |  [Data] -> [Func] |
+-------------------+                             +-------------------+
```

### Code
```cpp
#include <iostream>
using namespace std;

class Student {
private:
    int rollNo; // Data hiding

public:
    void setData(int r) { rollNo = r; }
    void showData() { cout << "Roll Number: " << rollNo << endl; }
};

int main() {
    Student s1;       // Object creation
    s1.setData(101);  // Message passing
    s1.showData();    // Output: Roll Number: 101
    return 0;
}
```

### Important Points
- **Examples:** C++, Java, Python, C#, .NET.
- New data and functions can be easily added without rewriting existing modules.

### Advantages & Disadvantages
| Advantages | Disadvantages |
|---|---|
| High data security via data hiding | More complex to design than POP for trivial tasks |
| High code reusability (Inheritance & Templates) | Requires slightly more memory |
| Easy to maintain, debug, and scale large systems | Slightly slower for very small programs |
| Easy to partition work among teams | Steeper initial learning curve |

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

### 5.1 Class & Object
- **Definition:** A **Class** is a user-defined blueprint/prototype defining data members and member functions (no memory allocated). An **Object** is a physical, run-time **instance of a class** that occupies memory.
- **Syntax:** `ClassName obj;`
- **Diagram:**
  ```text
  Object: STUDENT
  +-------------------------+
  | DATA: Name, DOB, Marks  |
  | FUNCTIONS: Total, Avg   |
  +-------------------------+
  ```

### 5.2 Encapsulation & Data Hiding
- **Definition:** **Encapsulation** is wrapping data and the functions that operate on it into a single unit (`class`). Insulating data from direct external access is called **Data Hiding**.
- **Important Point:** Achieved in C++ using `private` and `protected` access specifiers.

### 5.3 Data Abstraction
- **Definition:** Representing essential features of an entity without exposing background implementation details (e.g., calling `s1.showData()` without knowing internal storage).

### 5.4 Inheritance
- **Definition:** The mechanism by which one class (derived/child) acquires the properties and behaviors of another class (base/parent), enabling **code reusability**.

### 5.5 Polymorphism
- **Definition:** Derived from Greek meaning *"ability to take more than one form."* The same function or operator behaves differently in different contexts (e.g., `Shape::Draw()` behaving differently for `Circle`, `Box`, and `Triangle`).

### 5.6 Dynamic Binding (Late Binding)
- **Definition:** Deferring the linking of a procedure call to the exact code to be executed until **run-time**, based on the actual object type (implemented via `virtual` functions).

### 5.7 Message Passing
- **Definition:** Objects communicate with one another by sending and receiving information through member function calls.
- **Syntax:** `employee.salary(name);` (`employee` = Object, `salary` = Message/Method, `name` = Information/Argument).

---

## 6. Applications of Object-Oriented Programming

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
> **Ans:**
> | Basis | Procedural Programming (POP) | Object-Oriented Programming (OOP) |
> |---|---|---|
> | **Approach** | Top-down approach | Bottom-up approach |
> | **Importance** | Focuses on functions/procedures | Focuses on data and objects |
> | **Data Security** | Less secure; global data exposed | High security via `private` data hiding |
> | **Access Modifiers** | None | `private`, `public`, `protected` |
> | **Inheritance** | Not supported | Supported (enables code reuse) |
> | **Examples** | C, FORTRAN, Pascal | C++, Java, Python, C# |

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
