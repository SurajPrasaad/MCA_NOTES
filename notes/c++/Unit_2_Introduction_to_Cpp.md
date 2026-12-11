# Unit 2: Introduction to C++ Programming Language

> **Subject:** Object Oriented Programming with C++ (`MTCA23105`) — MCA I Semester 1
> **Teaching Hours:** 8 Hrs | **Module Weightage:** **18%** | **Course Outcome:** `CO-2` *(Write basic programs using C++ programming language)*
> **Source Material:** `UNIT 2 Introduction to C++ Programming.pdf` & `MTCA23105.pdf`

---

## 1. Introduction, First Program & Compilation Workflow

- **C++** was developed by **Bjarne Stroustrup in 1979** as an extension of the C language.
- It is a multi-paradigm language supporting **procedural, object-oriented, and generic programming**.
- Commonly used in system software, game development, and large-scale applications.

### First C++ Program
```cpp
#include <iostream>
using namespace std;

int main() {
    cout << "Hello, World!";
    return 0;
}
```

### Compilation & Execution Steps
1. **Write Code:** Save source file with `.cpp` extension (e.g., `file.cpp`).
2. **Compile:** `g++ file.cpp -o output`
3. **Run:** `./output` (or `output.exe` on Windows)

---

## 2. I/O Streams, `iostream`, and Namespaces

### Output Operator (`cout` & `<<`)
- `cout` is a predefined object representing the **standard output stream** (screen).
- `<<` is the **insertion (put to) operator**; it inserts the value/variable on its right into `cout` on its left.
- **Cascading:** `cout << "Name = " << name;`
- **Flow:** `Variable ("C++") -> << (Insertion) -> cout -> Screen`

### Input Operator (`cin` & `>>`)
- `cin` is a predefined object representing the **standard input stream** (keyboard).
- `>>` is the **extraction (get from) operator**; it extracts input from the keyboard and stores it into the variable on its right.
- **Cascading:** `cin >> num1 >> num2;`
- **Flow:** `Keyboard -> cin -> >> (Extraction) -> Variable`

> Note: `<<` and `>>` are overloaded bitwise shift operators in C++.

### `iostream` Header & `namespace`
- `<iostream>` declares `cin`, `cout`, `<<`, `>>` (replaces legacy `<iostream.h>`).
- `namespace` defines a scope for identifiers to avoid naming collisions.
  - Explicit access: `std::cout << "Hi";`
  - Directive: `using namespace std;`

---

## 3. Keywords, Identifiers, Constants & Data Types

### Keywords
Reserved words with predefined meanings that **cannot** be used as identifiers (e.g., `asm`, `auto`, `bool`, `break`, `case`, `catch`, `char`, `class`, `const`, `const_cast`, `continue`, `default`, `delete`, `do`, `double`, `dynamic_cast`, `else`, `enum`, `explicit`, `export`, `extern`, `false`, `float`, `for`, `friend`, `goto`, `if`, `inline`, `int`, `long`, `mutable`, `namespace`, `new`, `operator`, `private`, `protected`, `public`, `register`, `reinterpret_cast`, `return`, `short`, `signed`, `sizeof`, `static`, `static_cast`, `struct`, `switch`, `template`, `this`, `throw`, `true`, `try`, `typedef`, `typeid`, `typename`, `union`, `unsigned`, `using`, `virtual`, `void`, `volatile`, `wchar_t`, `while`).

### Identifiers
Programmer-defined names for variables, functions, classes, and namespaces.
- **Rules:**
  1. Allowed characters: `A–Z`, `a–z`, `0–9`, `_` (underscore).
  2. Must begin with a letter or `_` (cannot start with a digit).
  3. Case-sensitive (`myVar` $\neq$ `MyVar`).
  4. Cannot be a keyword; no spaces or special symbols (`!`, `#`, `$`).

### Constants
Fixed values that cannot be altered during execution, defined using:
- `const` keyword: `const float PI = 3.14;`
- `#define` preprocessor: `#define MAX 100`

### Data Types Hierarchy
1. **Built-in (Basic) Types:**
   - Integral: `int`, `char`
   - `void`
   - Floating-point: `float`, `double`
2. **Derived Types:** Array, Function, Pointer, Reference
3. **User-Defined Types:** `struct`, `union`, `class`, `enum`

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

---

## 4. Reference Variables & Return by Reference

**Reference Variable:** An alias (alternate name) for an already existing variable.
- Must be initialized at the time of declaration.
- Cannot be reassigned to refer to another variable and cannot be `NULL`.
- **Syntax:** `datatype &ref_var = existing_var;`

```cpp
int a = 15;
int &b = a; // b is an alias for a
b = 30;     // a also becomes 30
```

### Pass by Reference & Return by Reference
```cpp
int x = 10;

void update(int &n) { // Pass by reference
    n += 5;
}

int& getX() {         // Return by reference
    return x;
}

int main() {
    update(x);        // x becomes 15
    getX() = 50;      // Direct modification: x becomes 50
    cout << x;
    return 0;
}
```

---

## 5. Operators, Memory Management & Precedence

### Special C++ Operators
1. **Scope Resolution (`::`):** Accesses global variables or namespace/class members (e.g., `TP::val` or `::globalVar`).
2. **Member Dereferencing Operators:**
   - `::*` — Declare a pointer to a class member.
   - `.*` — Access a member using an object and a pointer-to-member.
   - `->*` — Access a member using an object pointer and a pointer-to-member.

### Dynamic Memory Management (`new` and `delete`)
- **`new` (free store operator):** Allocates memory on the heap at runtime.
  ```cpp
  int *p = new int(10);          // Single int initialized to 10
  int *arr = new int[5];         // Array of 5 ints
  Student *s = new Student;      // Dynamic object
  ```
- **`delete`:** Deallocates memory allocated by `new`.
  ```cpp
  delete p;
  delete[] arr;
  ```

#### `new` vs `malloc()`
| Feature | `new` | `malloc()` |
|---|---|---|
| Type | C++ operator | C library function |
| Size calculation | Automatic (no `sizeof` needed) | Must specify `sizeof` manually |
| Return type | Exact pointer type (no typecast needed) | Returns `void*` (requires typecast) |
| Initialization | Can initialize object/value directly | Allocates uninitialized raw memory |
| Overloading | `new` and `delete` can be overloaded | Cannot be overloaded |

### Non-Overloadable Operators
- `.` (Member access)
- `.*` (Pointer-to-member access)
- `::` (Scope resolution)
- `?:` (Ternary conditional)
- `sizeof` (Size operator)

### Operator Precedence (Highest to Lowest)
1. `::` (L $\rightarrow$ R)
2. `->`, `.`, `()`, `[]`, postfix `++`, `--` (L $\rightarrow$ R)
3. prefix `++`, `--`, `~`, `!`, unary `+`, `-`, `*`, `&`, `(type)`, `sizeof`, `new`, `delete` (R $\rightarrow$ L)
4. `->*`, `.*` (L $\rightarrow$ R)
5. `*`, `/`, `%` (L $\rightarrow$ R)
6. `+`, `-` (L $\rightarrow$ R)
7. `<<`, `>>` (L $\rightarrow$ R)
8. `<`, `<=`, `>`, `>=` (L $\rightarrow$ R)
9. `==`, `!=` (L $\rightarrow$ R)
10. `&`, then `^`, then `|`, then `&&`, then `||` (L $\rightarrow$ R)
11. `?:`
12. `=`, `*=`, `/=`, `%=`, `+=`, `-=` (R $\rightarrow$ L)
13. `<<=`, `>>=`, `&=`, `^=`, `|=`
14. `,` (comma) (L $\rightarrow$ R)

---

## 6. Typecasting, Implicit Conversions & Expressions

### Explicit Typecasting
- **C-style:** `(data-type) expression` $\rightarrow$ `p = (int) q;`
- **C++-style:** `data-type(expression)` $\rightarrow$ `p = int(q);`
  - *(Note: `int *(q)` is invalid in C++; use `typedef int* int_ptr; p = int_ptr(q);`)*

### Implicit Type Conversion (Waterfall Model)
Smaller types automatically promote to wider types during mixed expressions:
`char / short` $\rightarrow$ `int` $\rightarrow$ `unsigned` $\rightarrow$ `long int` $\rightarrow$ `unsigned long int` $\rightarrow$ `float` $\rightarrow$ `double` $\rightarrow$ `long double`

### Types of Expressions
- **Constant:** `20 + 5 / 2.0`
- **Integral:** `m * n - 5`
- **Float:** `x + y / 2`
- **Pointer:** `&m`, `ptr + 1`
- **Relational / Boolean:** `x <= y`
- **Logical:** `m > n && o == 10`
- **Bitwise:** `x << 3`
- **Special Assignments:**
  - Chained: `x = y = 10;`
  - Embedded: `x = (y = 10) + 20;`
  - Compound: `x += 10;`

---

## 7. Control Structures

1. **Conditional / Branching:** `if`, `if-else`, `switch`
2. **Loop / Iteration:** `for`, `while`, `do-while`

---

## 8. Functions in C++, Overloading & Math Library

### Function Prototyping
`return-type function-name(argument-list);`
- Parameter names are optional in prototypes (`float volume(int, int, int);`), mandatory in definitions.
- `main()` returns `int` (`0` indicates success).

### Inline Functions
Requests the compiler to replace the function call with the actual function body at compile time, reducing call overhead.
```cpp
inline int square(int x) {
    return x * x;
}
```
- `inline` is a **request, not a command**. The compiler may ignore it for:
  - Recursive functions
  - Functions containing loops, `switch`, or `goto`
  - Functions with `static` variables
  - `void` functions with a `return` statement

### Default Arguments & `const` Arguments
- **Default Arguments:** Trailing parameters can have default values (e.g., `int add(int a, int b, int c = 0)`).
- **`const` Arguments:** Prevents the function from modifying the passed parameter (e.g., `void display(const int x)`).

### Recursion
A function calling itself with a base condition to terminate (e.g., `factorial(int n)`).

### Function Overloading
Multiple functions sharing the **same name** but having **different parameter signatures** (number, type, or order of arguments). Achieves **compile-time polymorphism**.
```cpp
int add(int a, int b) { return a + b; }
int add(int a, int b, int c) { return a + b + c; }
double add(double a, double b) { return a + b; }
```
- **Resolution steps:** (1) Exact match $\rightarrow$ (2) Implicit built-in conversion (multiple matches cause ambiguity error) $\rightarrow$ (3) User-defined conversions.

### `<cmath>` Library Functions
`ceil(x)`, `floor(x)`, `fabs(x)`, `sqrt(x)`, `pow(x, y)`, `exp(x)`, `log(x)`, `log10(x)`, `sin(x)`, `cos(x)`, `tan(x)`.

---

## 9. Friend Functions & Virtual Functions (Intro)

### Friend Function
A **non-member function** declared inside a class with the `friend` keyword, allowing it to access `private` and `protected` members of that class.
```cpp
class Box {
private:
    int length;
public:
    Box(int l) { length = l; }
    friend void printLength(Box b);
};

void printLength(Box b) {
    cout << "Length: " << b.length << endl;
}
```

### Virtual Function
A member function declared with `virtual` in the base class that can be **overridden** in a derived class to achieve **runtime polymorphism** (dynamic binding).
```cpp
class Base {
public:
    virtual void show() { cout << "Base class" << endl; }
};
class Derived : public Base {
public:
    void show() { cout << "Derived class" << endl; }
};

int main() {
    Base *ptr;
    Derived d;
    ptr = &d;
    ptr->show(); // Calls Derived::show() at runtime
    return 0;
}
```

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
> **Ans:** Explain reference variables as aliases (`int &b = a`), pass-by-reference (`void update(int &n)`), and return-by-reference (`int& getX() { return x; }`), showing how `getX() = 50;` directly modifies `x` in memory. Include the complete working program from Section 4.

**Q2. Explain Friend Function with its syntax and a C++ example.**
> **Ans:** A friend function is a non-member function declared inside a class using the `friend` keyword so it can access `private` and `protected` members. Explain that it is defined outside without `::`, cannot be called using an object (`obj.func()` is invalid), and takes objects as arguments. Include the `Box` and `printLength(Box b)` program from Section 9.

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
> **Complete Program:**
> ```cpp
> #include <iostream>
> using namespace std;
>
> int add(int a, int b) { return a + b; }
> int add(int a, int b, int c) { return a + b + c; }
> double add(double a, double b) { return a + b; }
>
> int main() {
>     cout << "Sum (2 ints): " << add(10, 20) << endl;          // Output: 30
>     cout << "Sum (3 ints): " << add(10, 20, 30) << endl;      // Output: 60
>     cout << "Sum (2 doubles): " << add(2.5, 3.7) << endl;     // Output: 6.2
>     return 0;
> }
> ```

**Q2. What is a Virtual Function? Explain how it enables runtime polymorphism with a C++ program.**
> **Ans:**
> A **virtual function** is a member function declared with `virtual` in a base class that can be overridden in a derived class. Instead of static (compile-time) binding based on pointer type, C++ performs **dynamic (late) binding** at runtime based on the actual object the base pointer points to.
>
> **Complete Program:**
> ```cpp
> #include <iostream>
> using namespace std;
>
> class Base {
> public:
>     virtual void show() { cout << "Base class function" << endl; }
> };
>
> class Derived : public Base {
> public:
>     void show() { cout << "Derived class function" << endl; }
> };
>
> int main() {
>     Base *basePtr;
>     Derived d;
>     basePtr = &d;
>     basePtr->show(); // Output: Derived class function
>     return 0;
> }
> ```
