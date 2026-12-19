# Unit 2: Introduction to C++ Programming Language

> **Subject:** Object Oriented Programming with C++ (`MTCA23105`) — MCA I Semester 1
> **Teaching Hours:** 8 Hrs | **Module Weightage:** **18%** | **Course Outcome:** `CO-2` *(Write basic programs using C++ programming language)*
> **Source Material:** `UNIT 2 Introduction to C++ Programming.pdf` & `MTCA23105.pdf`

---

## 1. Introduction to C++ & Compilation Workflow

### Definition
**C++** is a general-purpose, middle-level, multi-paradigm programming language developed by **Bjarne Stroustrup in 1979** as an extension of C ("C with Classes"). It supports **procedural, object-oriented, and generic programming**.

### Syntax
```cpp
#include <iostream>
using namespace std;

int main() {
    // statements
    return 0;
}
```

### Algorithm / Compilation & Execution Steps
1. **Write Source Code:** Create and save the program with a `.cpp` extension (e.g., `file.cpp`).
2. **Preprocess & Compile:** Run `g++ file.cpp -o output` to translate C++ code into machine executable code.
3. **Execute:** Run `./output` (Linux/macOS) or `output.exe` (Windows).

### Diagram
```text
[file.cpp] ---> (Preprocessor & Compiler: g++) ---> [output.exe] ---> (OS Execution) ---> [Output]
```

### Code
```cpp
#include <iostream>
using namespace std;

int main() {
    cout << "Hello, World!";
    return 0;
}
```

### Important Points
- `main()` must return `int` (`0` indicates successful termination).
- Commonly used in system software, game engines, compilers, and high-performance applications.

### Advantages & Disadvantages
| Advantages | Disadvantages |
|---|---|
| High performance & low-level memory control | Manual memory management can cause leaks |
| Multi-paradigm (POP + OOP + Generic) | Complex syntax compared to Python/Java |
| Backward compatible with C | No built-in garbage collection |

---

## 2. I/O Streams (`cin`, `cout`) and Namespaces

### Definition
- **`cout`:** Predefined standard output stream object (screen) used with the **insertion operator (`<<`)**.
- **`cin`:** Predefined standard input stream object (keyboard) used with the **extraction operator (`>>`)**.
- **`namespace`:** A declarative region that provides a scope to identifiers to avoid naming collisions (e.g., `std`).

### Syntax
```cpp
cout << expression1 << expression2;   // Cascaded output
cin >> variable1 >> variable2;        // Cascaded input
std::cout << "Hi";                    // Explicit namespace access
using namespace std;                  // Namespace directive
```

### Diagram
```text
Output Flow:  Variable ("C++") ---> << (Insertion)  ---> cout ---> Screen
Input Flow:   Keyboard         ---> cin             ---> >> (Extraction) ---> Variable
```

### Code
```cpp
#include <iostream>
using namespace std;

int main() {
    int num1, num2;
    cout << "Enter two numbers: ";
    cin >> num1 >> num2;
    cout << "Sum = " << (num1 + num2) << endl;
    return 0;
}
```

### Important Points
- `<iostream>` declares `cin`, `cout`, `<<`, and `>>` (replaces legacy `<iostream.h>`).
- `<<` and `>>` are overloaded bitwise shift operators in C++.

---

## 3. Keywords, Identifiers, Constants & Data Types

### Definition
- **Keywords:** Reserved words with predefined compiler meanings that cannot be used as variable/function names (e.g., `class`, `virtual`, `template`, `const`, `try`, `catch`, `new`, `delete`).
- **Identifiers:** Programmer-defined names for variables, functions, classes, and namespaces.
- **Constants:** Fixed values that cannot be modified during program execution.

### Syntax
```cpp
const float PI = 3.14;    // Type-checked constant
#define MAX 100           // Preprocessor macro constant
```

### Diagram (Data Types Hierarchy)
```text
                    C++ Data Types
         _________________|_________________
        |                 |                 |
    Built-in           Derived         User-Defined
  (int, char,      (Array, Function,  (struct, union,
  float, double,    Pointer, Ref)      class, enum)
     void)
```

### Data Type Sizes & Minimal Ranges
| Type | Bits | Minimal Range |
|---|---|---|
| `char` / `signed char` | 8 | `-127` to `127` |
| `unsigned char` | 8 | `0` to `255` |
| `int` / `short int` | 16 or 32 | `-32,767` to `32,767` |
| `unsigned int` / `unsigned short` | 16 or 32 | `0` to `65,535` |
| `long int` | 32 | `-2,147,483,647` to `2,147,483,647` |
| `unsigned long int` | 32 | `0` to `4,294,967,295` |
| `long long int` | 64 | $-(2^{63}-1)$ to $2^{63}-1$ |
| `unsigned long long int` | 64 | $0$ to $2^{64}-1$ |
| `float` | 32 | `1E-37` to `1E+37` (6 digits precision) |
| `double` | 64 | `1E-37` to `1E+37` (10 digits precision) |
| `long double` | 80 | `1E-37` to `1E+37` (10 digits precision) |

### Important Points (Identifier Rules)
1. Allowed characters: `A–Z`, `a–z`, `0–9`, `_` (underscore).
2. Must begin with a letter or `_` (cannot start with a digit).
3. Case-sensitive (`myVar` $\neq$ `MyVar`).
4. Cannot be a keyword; no spaces or special symbols (`!`, `#`, `$`).

---

## 4. Reference Variables & Return by Reference

### Definition
A **Reference Variable** is an alias (alternate name) for an already existing variable. **Return by Reference** allows a function to return a reference to a variable so the function call itself can appear on the left-hand side of an assignment.

### Syntax
```cpp
datatype &ref_var = existing_var;   // Reference declaration
datatype& funcName();               // Return by reference
```

### Diagram
```text
Memory Address 0x100: [  30  ]  <--- Both 'a' and 'b' refer to the same location
```

### Code
```cpp
#include <iostream>
using namespace std;

int x = 10;

void update(int &n) { // Pass by reference
    n += 5;
}

int& getX() {         // Return by reference
    return x;
}

int main() {
    int a = 15;
    int &b = a;       // b is an alias for a
    b = 30;           // a also becomes 30

    update(x);        // x becomes 15
    getX() = 50;      // Direct modification: x becomes 50
    cout << "a = " << a << ", x = " << x << endl; // Output: a = 30, x = 50
    return 0;
}
```

### Important Points
- A reference **must be initialized** at the time of declaration.
- It **cannot be reassigned** to refer to another variable and **cannot be `NULL`**.
- Never return a reference to a local variable inside a function (it is destroyed on return).

### Advantages & Disadvantages
| Advantages | Disadvantages |
|---|---|
| Avoids copying large objects in function calls | Cannot be `NULL` or reseated to another variable |
| Cleaner syntax than pointers (`n` vs `*n`) | Can hide whether a function modifies an argument |

---

## 5. Operators, Dynamic Memory Management & Precedence

### Definition
- **Scope Resolution (`::`):** Accesses global variables or namespace/class members hidden by local scope.
- **Member Dereferencing Operators (`::*`, `.*`, `->*`):** Used to declare and access pointers to class members.
- **`new` and `delete`:** C++ dynamic memory operators for allocating and freeing heap memory at runtime.

### Syntax
```cpp
int *p = new int(10);          // Single int initialized to 10
int *arr = new int[5];         // Dynamic array of 5 ints
delete p;                      // Free single variable
delete[] arr;                  // Free dynamic array
```

### `new` vs `malloc()`
| Feature | `new` | `malloc()` |
|---|---|---|
| Type | C++ operator | C library function |
| Size calculation | Automatic (no `sizeof` needed) | Must specify `sizeof` manually |
| Return type | Exact pointer type (no typecast needed) | Returns `void*` (requires typecast) |
| Initialization | Can initialize object/value directly | Allocates uninitialized raw memory |
| Overloading | `new` and `delete` can be overloaded | Cannot be overloaded |

### Important Points
- **Non-Overloadable Operators:** `.` (member access), `.*` (pointer-to-member), `::` (scope resolution), `?:` (ternary), and `sizeof`.
- **Operator Precedence (Highest to Lowest):**
  1. `::` (L $\rightarrow$ R)
  2. `->`, `.`, `()`, `[]`, postfix `++`, `--` (L $\rightarrow$ R)
  3. prefix `++`, `--`, `~`, `!`, unary `+`, `-`, `*`, `&`, `(type)`, `sizeof`, `new`, `delete` (R $\rightarrow$ L)
  4. `->*`, `.*` (L $\rightarrow$ R)
  5. `*`, `/`, `%` $\rightarrow$ `+`, `-` $\rightarrow$ `<<`, `>>` $\rightarrow$ `<, <=, >, >=` $\rightarrow$ `==, !=` $\rightarrow$ `&`, `^`, `|`, `&&`, `||` $\rightarrow$ `?:` $\rightarrow$ `=`, compound `+=` (R $\rightarrow$ L) $\rightarrow$ `,`

---

## 6. Typecasting, Implicit Conversions & Control Structures

### Definition
- **Implicit Type Conversion (Waterfall Model):** Automatic promotion of smaller data types to wider types in mixed expressions.
- **Explicit Typecasting:** Programmer-forced conversion of an expression from one type to another.

### Syntax
```cpp
p = (int) q;    // C-style cast
p = int(q);     // C++-style functional cast
```

### Diagram (Implicit Type Conversion Waterfall)
```text
char / short -> int -> unsigned -> long int -> unsigned long -> float -> double -> long double
```

### Important Points
- `int *(q)` is invalid in C++; use `typedef int* int_ptr; p = int_ptr(q);`.
- **Control Structures:** Conditional (`if`, `if-else`, `switch`) and Loops (`for`, `while`, `do-while`).

---

## 7. Functions, Inline Functions, Default Arguments & Function Overloading

### Definition
- **Function Prototyping:** Declaring a function's return type, name, and parameter types before its call.
- **Inline Function:** A function prefixed with `inline`, requesting the compiler to substitute the function body directly at the call site to remove call overhead.
- **Default Arguments:** Trailing parameters assigned default values used when the caller omits them.
- **Function Overloading:** Defining multiple functions with the **same name** but **different parameter signatures** (count, type, or order of parameters), achieving **compile-time polymorphism**.

### Syntax
```cpp
inline int square(int x) { return x * x; }        // Inline function
int add(int a, int b, int c = 0);                 // Default argument
void display(const int x);                        // const argument
```

### Algorithm (Overload Resolution Steps)
1. **Exact Match:** Compiler checks for exact match in argument count, types, and order.
2. **Implicit Built-in Conversion:** Promotes `char`/`short` $\rightarrow$ `int`, `float` $\rightarrow$ `double` (multiple equal matches cause an ambiguity error).
3. **User-Defined Conversions:** Applied if no built-in match succeeds.

### Code
```cpp
#include <iostream>
using namespace std;

inline int square(int x) { return x * x; }

int add(int a, int b) { return a + b; }
int add(int a, int b, int c) { return a + b + c; }
double add(double a, double b) { return a + b; }

int main() {
    cout << "Square(5): " << square(5) << endl;           // 25
    cout << "Sum (2 ints): " << add(10, 20) << endl;      // 30
    cout << "Sum (3 ints): " << add(10, 20, 30) << endl;  // 60
    cout << "Sum (doubles): " << add(2.5, 3.7) << endl;   // 6.2
    return 0;
}
```

### Important Points
- `inline` is a **request, not a command**. The compiler ignores it for: recursive functions, functions with loops/`switch`/`goto`, `static` variables, or `void` functions with `return`.
- **`<cmath>` Library Functions:** `ceil(x)`, `floor(x)`, `fabs(x)`, `sqrt(x)`, `pow(x, y)`, `exp(x)`, `log(x)`, `log10(x)`, `sin(x)`, `cos(x)`, `tan(x)`.

### Advantages & Disadvantages (Inline & Overloading)
| Feature | Advantages | Disadvantages |
|---|---|---|
| **Inline Functions** | Eliminates function-call overhead; faster for tiny functions | Increases executable code size (code bloat) if overused |
| **Function Overloading** | Improves readability; one name for similar operations | Ambiguity errors if conversions overlap |

---

## 8. Friend Functions & Virtual Functions (Intro)

### Definition
- **Friend Function:** A non-member function declared inside a class with `friend`, granting it access to `private` and `protected` members.
- **Virtual Function:** A base-class member function declared with `virtual` that can be overridden in derived classes to achieve **runtime polymorphism** (dynamic binding).

### Syntax
```cpp
friend void printLength(Box b);   // Inside class
virtual void show() { ... }       // Inside Base class
```

### Code
```cpp
#include <iostream>
using namespace std;

class Box {
    int length;
public:
    Box(int l) : length(l) {}
    friend void printLength(Box b);
};
void printLength(Box b) { cout << "Length: " << b.length << endl; }

class Base {
public:
    virtual void show() { cout << "Base class" << endl; }
};
class Derived : public Base {
public:
    void show() { cout << "Derived class" << endl; }
};

int main() {
    Box b(15);
    printLength(b);       // Output: Length: 15
    Base *ptr = new Derived();
    ptr->show();          // Output: Derived class
    delete ptr;
    return 0;
}
```

### Important Points
- A friend function is defined outside the class **without `::`** and is called directly (not via `obj.func()`).
- Virtual functions enable dynamic binding when accessed through a base-class pointer or reference.

---

## Exam Question Bank (Unit 2 — 18% Weightage)

### 2 Marks Questions

**Q1. What are `cin` and `cout` in C++?**
> **Ans:** `cout` is the predefined standard output stream object used with the insertion operator (`<<`) to display output on the screen. `cin` is the predefined standard input stream object used with the extraction operator (`>>`) to read input from the keyboard. Both are declared in `<iostream>`.

**Q2. What is a Reference Variable? Give syntax.**
> **Ans:** A reference variable is an alias (alternate name) for an existing variable. It must be initialized at declaration and cannot be `NULL`.
> **Syntax:** `datatype &ref_name = var_name;` (e.g., `int &b = a;`).

**Q3. List any four operators that cannot be overloaded in C++.**
> **Ans:** `.` (dot), `.*` (pointer-to-member), `::` (scope resolution), `?:` (conditional), and `sizeof`.

**Q4. What is an Inline Function?**
> **Ans:** An inline function is a function prefixed with the `inline` keyword, requesting the compiler to insert the function's code directly at the call site during compilation to eliminate function-call overhead.

**Q5. What is a `const` argument in a function?**
> **Ans:** A `const` argument (e.g., `void display(const int x)`) prevents the function from modifying the value of that parameter inside its body; any attempt to alter it results in a compile-time error.

---

### 3 Marks Questions

**Q1. Differentiate between `new` and `malloc()`.**
> **Ans:**
> 1. `new` is an operator in C++; `malloc()` is a standard library function in C.
> 2. `new` automatically computes the required memory size and returns the exact pointer type, whereas `malloc()` requires `sizeof` and explicit typecasting from `void*`.
> 3. `new` can initialize objects/values directly and can be overloaded; `malloc()` allocates raw uninitialized memory and cannot be overloaded.

**Q2. Explain Default Arguments with a C++ example.**
> **Ans:** Default arguments allow trailing function parameters to have predefined values that are used automatically if the caller omits them.
> ```cpp
> int add(int a, int b, int c = 0) {
>     return a + b + c;
> }
> // add(10, 20) -> 30 | add(10, 20, 30) -> 60
> ```
> This avoids writing multiple overloaded functions for similar logic.

**Q3. When does the compiler ignore an `inline` request?**
> **Ans:** Since `inline` is a request and not a command, the compiler may ignore it when:
> 1. The function is recursive.
> 2. The function contains loops (`for`, `while`), `switch`, or `goto` statements.
> 3. The function contains `static` variables.

---

### 4 Marks Questions

**Q1. Explain Reference Variables and Return by Reference with a complete C++ program.**
> **Ans:** A reference variable is an alias for an existing variable (`int &b = a;`). Passing by reference modifies the original argument directly, and returning by reference lets a function call appear on the left side of `=`.
> ```cpp
> #include <iostream>
> using namespace std;
> int x = 10;
> void update(int &n) { n += 5; }
> int& getX() { return x; }
> int main() {
>     int a = 15; int &b = a; b = 30; // a becomes 30
>     update(x);   // x becomes 15
>     getX() = 50; // x becomes 50
>     cout << "a = " << a << ", x = " << x << endl;
>     return 0;
> }
> ```

**Q2. Explain Friend Function with its syntax and a C++ example.**
> **Ans:** A friend function is a non-member function declared inside a class using `friend` so it can access `private` and `protected` members. It is defined outside without `::`, cannot be called using an object, and takes objects as arguments.
> ```cpp
> #include <iostream>
> using namespace std;
> class Box {
>     int length;
> public:
>     Box(int l) : length(l) {}
>     friend void printLength(Box b);
> };
> void printLength(Box b) { cout << "Length: " << b.length << endl; }
> int main() {
>     Box b(15);
>     printLength(b); // Output: Length: 15
>     return 0;
> }
> ```

**Q3. Explain Implicit Type Conversion (Waterfall Model) and Explicit Typecasting in C++.**
> **Ans:** Show the promotion hierarchy (`char/short -> int -> unsigned -> long -> float -> double -> long double`) and explain C-style `(int)q` vs C++-style `int(q)` explicit casting with examples.

---

### 5 Marks Questions

**Q1. What is Function Overloading? Explain how the compiler resolves overloaded function calls with a complete C++ program.**
> **Ans:**
> **Function Overloading** allows multiple functions to have the **same name** with **different parameter signatures** (number, type, or order of arguments), achieving **compile-time polymorphism**.
>
> **Compiler Resolution Steps:**
> 1. **Exact Match:** Matches argument count, types, and order.
> 2. **Implicit Built-in Conversion:** Promotes `char/short -> int`, `float -> double`, etc. (multiple equal matches produce an ambiguity error).
> 3. **User-Defined Conversions:** Applied if no built-in match succeeds.
>
> ```cpp
> #include <iostream>
> using namespace std;
> int add(int a, int b) { return a + b; }
> int add(int a, int b, int c) { return a + b + c; }
> double add(double a, double b) { return a + b; }
> int main() {
>     cout << add(10, 20) << endl;      // 30
>     cout << add(10, 20, 30) << endl;  // 60
>     cout << add(2.5, 3.7) << endl;    // 6.2
>     return 0;
> }
> ```

**Q2. What is a Virtual Function? Explain how it enables runtime polymorphism with a C++ program.**
> **Ans:**
> A **virtual function** is a member function declared with `virtual` in a base class that can be overridden in a derived class. Instead of static (compile-time) binding based on pointer type, C++ performs **dynamic (late) binding** at runtime based on the actual object the base pointer points to.
> ```cpp
> #include <iostream>
> using namespace std;
> class Base {
> public:
>     virtual void show() { cout << "Base class" << endl; }
> };
> class Derived : public Base {
> public:
>     void show() { cout << "Derived class" << endl; }
> };
> int main() {
>     Base *ptr; Derived d;
>     ptr = &d;
>     ptr->show(); // Output: Derived class
>     return 0;
> }
> ```
