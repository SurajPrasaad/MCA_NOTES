# Complete Exam MCQ Bank — OOP with C++ (`MTCA23105`)

> **Subject:** Object Oriented Programming with C++ (`MTCA23105`) — MCA I Semester 1
> **Total Questions:** **60 High-Yield Exam MCQs** *(weighted across all 6 units with Answers & Explanations)*

---

## Unit 1: Principles of Object-Oriented Programming (7% Weightage — Q1 to Q6)

1. Object-Oriented Programming (OOP) follows which program design approach?
   a) Top-down &nbsp; b) **Bottom-up** &nbsp; c) Linear &nbsp; d) Unstructured
   > **Ans: b)** OOP uses a bottom-up approach (designing objects first and combining them).

2. Wrapping up data and member functions into a single unit (`class`) is called:
   a) Inheritance &nbsp; b) Polymorphism &nbsp; c) **Encapsulation** &nbsp; d) Dynamic binding
   > **Ans: c)** Encapsulation binds data and functions together and enables data hiding.

3. Representing essential features without including background details is known as:
   a) **Data Abstraction** &nbsp; b) Overloading &nbsp; c) Message Passing &nbsp; d) Linking
   > **Ans: a)** Abstraction hides internal implementation details.

4. In `employee.salary(name);`, `salary` represents:
   a) Object &nbsp; b) Class &nbsp; c) **Message** &nbsp; d) Information
   > **Ans: c)** `employee` is the object, `salary` is the message, and `name` is the information.

5. Which of the following is **NOT** a feature of Procedural Programming (POP)?
   a) Top-down approach &nbsp; b) Global data sharing &nbsp; c) **Data hiding** &nbsp; d) Functions
   > **Ans: c)** POP lacks proper data hiding and access specifiers.

6. Linking a procedure call to the code to be executed at **run-time** is called:
   a) Static binding &nbsp; b) **Dynamic binding** &nbsp; c) Early binding &nbsp; d) Compile-time linking
   > **Ans: b)** Dynamic (late) binding resolves function calls at runtime.

---

## Unit 2: Introduction to C++ Programming Language (18% Weightage — Q7 to Q18)

7. C++ was developed by:
   a) Dennis Ritchie &nbsp; b) **Bjarne Stroustrup** &nbsp; c) James Gosling &nbsp; d) Guido van Rossum
   > **Ans: b)** Bjarne Stroustrup developed C++ in 1979.

8. In C++, `<<` used with `cout` is called the:
   a) Extraction operator &nbsp; b) **Insertion operator** &nbsp; c) Scope operator &nbsp; d) Dereference operator
   > **Ans: b)** `<<` is the insertion (put-to) operator; `>>` is the extraction operator.

9. Which header file replaces `<iostream.h>` in ANSI C++?
   a) `<stdio.h>` &nbsp; b) **`<iostream>`** &nbsp; c) `<stream>` &nbsp; d) `<conio.h>`
   > **Ans: b)** Standard ANSI C++ uses `<iostream>` with `std` namespace.

10. Which statement about Reference Variables (`int &b = a;`) is **TRUE**?
    a) Can be `NULL` &nbsp; b) Can be reassigned to another variable &nbsp; c) **Must be initialized at declaration** &nbsp; d) Occupies separate heap memory
    > **Ans: c)** A reference is an alias and must be initialized when declared.

11. What is the output of:
    ```cpp
    int x = 10;
    int& getX() { return x; }
    int main() { getX() = 50; cout << x; }
    ```
    a) `10` &nbsp; b) **`50`** &nbsp; c) Compile error &nbsp; d) Garbage value
    > **Ans: b)** Returning by reference allows direct modification of `x`.

12. Which operator is used to access a global variable when a local variable has the same name?
    a) `.` &nbsp; b) `->` &nbsp; c) **`::`** &nbsp; d) `.*`
    > **Ans: c)** The scope resolution operator (`::`) accesses global/namespace scope.

13. Which operator allocates memory on the heap and automatically computes object size?
    a) `malloc()` &nbsp; b) `calloc()` &nbsp; c) **`new`** &nbsp; d) `sizeof`
    > **Ans: c)** `new` computes size automatically, returns the exact pointer type, and can initialize objects.

14. Which of the following operators **CANNOT** be overloaded in C++?
    a) `+` &nbsp; b) `<<` &nbsp; c) **`::`** &nbsp; d) `new`
    > **Ans: c)** `.`, `.*`, `::`, `?:`, and `sizeof` cannot be overloaded.

15. Which type of function is `inline` **NOT** suitable for (compiler ignores `inline`)?
    a) 1-line arithmetic function &nbsp; b) **Recursive function** &nbsp; c) Getter function &nbsp; d) Setter function
    > **Ans: b)** Recursive functions, loops, `switch`, and `static` variables cause the compiler to ignore `inline`.

16. Default arguments in a function prototype must be placed:
    a) At the beginning &nbsp; b) In the middle &nbsp; c) **From right to left (trailing parameters)** &nbsp; d) Anywhere
    > **Ans: c)** All parameters to the right of a default parameter must also have default values.

17. Function Overloading is an example of:
    a) Runtime polymorphism &nbsp; b) **Compile-time polymorphism** &nbsp; c) Inheritance &nbsp; d) Dynamic binding
    > **Ans: b)** Overloaded calls are resolved at compile time by parameter signature.

18. Which C++ typecast syntax is **INVALID**?
    a) `(int*)q` &nbsp; b) `int(q)` &nbsp; c) **`int*(q)`** &nbsp; d) `(int)q`
    > **Ans: c)** `int*(q)` is invalid in C++ without `typedef`.

---

## Unit 3: Object-Oriented Programming in C++ (33% Weightage — Q19 to Q36)

19. What is the **default** access specifier for members of a `class` in C++?
    a) `public` &nbsp; b) **`private`** &nbsp; c) `protected` &nbsp; d) `friend`
    > **Ans: b)** `class` defaults to `private`, whereas `struct` defaults to `public`.

20. Member functions defined **inside** a class are implicitly treated as:
    a) `static` &nbsp; b) `virtual` &nbsp; c) **`inline`** &nbsp; d) `friend`
    > **Ans: c)** Functions defined inside the class body are implicitly `inline`.

21. When multiple objects of a class are created, memory for **member functions** is allocated:
    a) Separately for each object &nbsp; b) **Once in a common area shared by all objects** &nbsp; c) On the heap &nbsp; d) Never
    > **Ans: b)** Data members are per-object; member functions are shared.

22. How many copies of a `static` data member exist for 5 objects of a class?
    a) 5 &nbsp; b) 0 &nbsp; c) **1** &nbsp; d) 10
    > **Ans: c)** A single copy of a `static` data member is shared across all objects.

23. A `static` member function can access:
    a) All data members &nbsp; b) Only `private` members &nbsp; c) **Only `static` members** &nbsp; d) Only `const` members
    > **Ans: c)** Static functions have no `this` pointer and can only access static data/functions.

24. A `const` object can invoke:
    a) Any public function &nbsp; b) **Only `const` member functions** &nbsp; c) Only `static` functions &nbsp; d) Only `friend` functions
    > **Ans: b)** Calling a non-`const` function on a `const` object causes a compile error.

25. Which statement about a **`friend` function** is **FALSE**?
    a) Can access `private` data &nbsp; b) Can be declared in `private` or `public` &nbsp; c) **Can be called using an object (`obj.func()`)** &nbsp; d) Usually takes objects as arguments
    > **Ans: c)** A friend function is not in the class scope and cannot be called using an object.

26. A Constructor has:
    a) `void` return type &nbsp; b) `int` return type &nbsp; c) **No return type (not even `void`)** &nbsp; d) Same return type as class
    > **Ans: c)** Constructors never specify a return type.

27. Which constructor initializes an object using an existing object of the same class?
    a) Default constructor &nbsp; b) Parameterized constructor &nbsp; c) **Copy constructor** &nbsp; d) Dynamic constructor
    > **Ans: c)** Copy constructor takes `const ClassName &obj`.

28. How many Destructors can a class have in C++?
    a) Unlimited &nbsp; b) 2 &nbsp; c) **Only 1 (cannot be overloaded)** &nbsp; d) 0
    > **Ans: c)** Destructors take no arguments and cannot be overloaded.

29. Which operator **CANNOT** be overloaded using a `friend` function (must be a member function)?
    a) `+` &nbsp; b) `-` &nbsp; c) `==` &nbsp; d) **`[]`**
    > **Ans: d)** `=`, `()`, `[]`, and `->` must be overloaded as member functions.

30. When overloading a **binary** operator using a **member function**, how many arguments does it take?
    a) 0 &nbsp; b) **1** &nbsp; c) 2 &nbsp; d) 3
    > **Ans: b)** Left operand is `this`; only the right operand is passed as 1 argument.

31. When overloading a **unary** operator using a **`friend` function**, how many arguments does it take?
    a) 0 &nbsp; b) **1** &nbsp; c) 2 &nbsp; d) 3
    > **Ans: b)** Friend functions have no `this` pointer, so unary takes 1 argument and binary takes 2.

32. What is true about Operator Overloading?
    a) New operators like `**` can be created &nbsp; b) Precedence can be changed &nbsp; c) **At least one operand must be user-defined** &nbsp; d) `sizeof` can be overloaded
    > **Ans: c)** Precedence, associativity, and arity cannot change; only existing operators can be overloaded.

33. Converting **Basic type to Class type** (`Distance d = 50;`) is achieved using:
    a) Casting operator &nbsp; b) **Single-argument Constructor** &nbsp; c) Friend function &nbsp; d) Destructor
    > **Ans: b)** A single-argument constructor in the destination class handles Basic $\rightarrow$ Class.

34. Converting **Class type to Basic type** (`int m = t;`) is achieved using:
    a) Constructor &nbsp; b) **Casting (Conversion) operator** &nbsp; c) Copy constructor &nbsp; d) Static function
    > **Ans: b)** `operator int()` inside the source class handles Class $\rightarrow$ Basic.

35. A casting operator function (`operator double()`):
    a) Must return `void` &nbsp; b) Takes 1 argument &nbsp; c) **Must be a class member with no return type and no arguments** &nbsp; d) Must be `friend`
    > **Ans: c)** All 3 conditions are mandatory for a casting operator.

36. In `objX = objY;` (Class-to-Class conversion), if implemented in the **destination** class `X`, we use:
    a) Casting operator in `X` &nbsp; b) **Single-argument constructor in `X`** &nbsp; c) Destructor in `Y` &nbsp; d) Friend function
    > **Ans: b)** Constructor goes in destination class (`X`), or casting operator goes in source class (`Y`).

---

## Unit 4: Inheritance (13% Weightage — Q37 to Q44)

37. What is the **default** visibility mode in `class Derived : Base { ... };`?
    a) `public` &nbsp; b) **`private`** &nbsp; c) `protected` &nbsp; d) `virtual`
    > **Ans: b)** Without a specifier, C++ uses `private` inheritance.

38. Which members of a base class are **never** inherited directly in any visibility mode?
    a) `public` &nbsp; b) `protected` &nbsp; c) **`private`** &nbsp; d) All of them
    > **Ans: c)** Private members are never inherited directly by derived classes.

39. In `public` derivation, `protected` members of the base class become ______ in the derived class:
    a) `private` &nbsp; b) `public` &nbsp; c) **`protected`** &nbsp; d) Not inherited
    > **Ans: c)** `public` derivation preserves `public` as `public` and `protected` as `protected`.

40. Which inheritance type causes the **Diamond Problem** (duplicate base class copies)?
    a) Single &nbsp; b) Multilevel &nbsp; c) **Hybrid** &nbsp; d) Hierarchical
    > **Ans: c)** Hybrid inheritance forming a diamond hierarchy causes duplicate base members.

41. The Diamond Problem is solved using:
    a) `static` base class &nbsp; b) **`virtual` base class** &nbsp; c) `friend` class &nbsp; d) `inline` class
    > **Ans: b)** Inheriting `virtual public Base` ensures only one shared copy exists.

42. A class containing at least one pure virtual function (`= 0`) is called:
    a) Virtual class &nbsp; b) **Abstract class** &nbsp; c) Friend class &nbsp; d) Concrete class
    > **Ans: b)** Abstract classes cannot be instantiated.

43. In `class A : public B, virtual public C { };`, what is the order of constructor execution?
    a) `A()`, `B()`, `C()` &nbsp; b) `B()`, `C()`, `A()` &nbsp; c) **`C()`, `B()`, `A()`** &nbsp; d) `C()`, `A()`, `B()`
    > **Ans: c)** Virtual base class constructors (`C()`) always run before ordinary base classes (`B()`), followed by derived (`A()`).

44. Declaring an object of one class as a data member inside another class is called:
    a) Inheritance &nbsp; b) Polymorphism &nbsp; c) **Nesting of classes (Containership)** &nbsp; d) Overloading
    > **Ans: c)** Nesting of classes models a "has-a" relationship.

---

## Unit 5: Pointers and Polymorphism (18% Weightage — Q45 to Q54)

45. Which operator accesses class members using a **pointer to an object**?
    a) `.` &nbsp; b) **`->`** &nbsp; c) `::` &nbsp; d) `&`
    > **Ans: b)** `ptr->member` is used for object pointers.

46. The `this` pointer is implicitly passed to:
    a) `static` member functions &nbsp; b) `friend` functions &nbsp; c) **Non-static member functions** &nbsp; d) Global functions
    > **Ans: c)** `static` and `friend` functions do not have a `this` pointer.

47. Which statement is **TRUE** about pointers in inheritance?
    a) Derived pointer can point to Base object &nbsp; b) **Base pointer can point to Derived object** &nbsp; c) Both can point to each other &nbsp; d) Neither can point to the other
    > **Ans: b)** Upcasting (`Base *b = &d;`) is valid; the reverse is not allowed.

48. Without `virtual`, if a Base pointer points to a Derived object and calls `bptr->show()`, which version runs?
    a) Derived's `show()` &nbsp; b) **Base's `show()`** &nbsp; c) Compile error &nbsp; d) Both
    > **Ans: b)** Non-virtual calls use static binding based on the pointer's declared type (`Base*`).

49. Runtime polymorphism in C++ is achieved using:
    a) Function overloading &nbsp; b) Operator overloading &nbsp; c) **Virtual functions** &nbsp; d) Inline functions
    > **Ans: c)** Virtual functions + base pointer/reference enable runtime polymorphism.

50. A Virtual Table (**Vtable**) is created:
    a) Before `main()` starts &nbsp; b) **After the object is created** &nbsp; c) Inside the constructor &nbsp; d) Only for `static` functions
    > **Ans: b)** Vtable/vptr linkage is established after object creation.

51. Why are **Virtual Constructors** NOT allowed in C++?
    a) Constructors have no return type &nbsp; b) **Vtable is created after the object is created** &nbsp; c) Constructors cannot be overloaded &nbsp; d) Syntax is unsupported
    > **Ans: b)** Dynamic dispatch via Vtable cannot happen before the object exists.

52. If a Base class destructor is **NOT** `virtual` and `delete basePtr;` (pointing to Derived) runs, what happens?
    a) Both destructors run &nbsp; b) **Only Base destructor runs (potential memory leak)** &nbsp; c) Only Derived destructor runs &nbsp; d) Compile error
    > **Ans: b)** A virtual destructor in Base is required for proper Derived cleanup.

53. A virtual function **CANNOT** be:
    a) `public` &nbsp; b) `friend` of another class &nbsp; c) **`static`** &nbsp; d) Overridden in derived class
    > **Ans: c)** Virtual functions must be non-static class members.

54. Syntax of a **Pure Virtual Function** is:
    a) `virtual void fun();` &nbsp; b) **`virtual void fun() = 0;`** &nbsp; c) `pure virtual void fun();` &nbsp; d) `void fun() = 0;`
    > **Ans: b)** `= 0` marks a virtual function as pure virtual.

---

## Unit 6: Templates and Exception Handling (11% Weightage — Q55 to Q60)

55. Which keyword(s) can declare a template type parameter?
    a) `struct` or `class` &nbsp; b) **`class` or `typename`** &nbsp; c) `template` or `void` &nbsp; d) `auto` or `var`
    > **Ans: b)** `template <class T>` and `template <typename T>` are equivalent.

56. Which of the following is **NOT** one of the 3 core components of STL?
    a) Containers &nbsp; b) Algorithms &nbsp; c) Iterators &nbsp; d) **Exceptions**
    > **Ans: d)** STL consists of Containers, Algorithms, and Iterators.

57. `vector`, `list`, and `deque` belong to which category of STL containers?
    a) **Sequence Containers** &nbsp; b) Associative Containers &nbsp; c) Container Adapters &nbsp; d) Unordered Containers
    > **Ans: a)** `vector`, `list`, and `deque` store elements linearly.

58. Which three keywords form the C++ exception handling mechanism?
    a) `if`, `else`, `throw` &nbsp; b) **`try`, `throw`, `catch`** &nbsp; c) `try`, `catch`, `finally` &nbsp; d) `error`, `catch`, `exit`
    > **Ans: b)** C++ uses `try`, `throw`, and `catch` (C++ has no `finally` keyword).

59. If a **constructor** throws an exception, what happens to the object's destructor?
    a) Destructor runs immediately &nbsp; b) **Destructor is NOT called** &nbsp; c) Destructor runs after `main()` &nbsp; d) Compile error
    > **Ans: b)** Since construction failed, the object was never fully built, so its destructor is not invoked.

60. If a **destructor** throws an uncaught exception during stack unwinding, C++ calls:
    a) `catch(...)` &nbsp; b) `main()` &nbsp; c) **`std::terminate()`** &nbsp; d) `delete`
    > **Ans: c)** Throwing an uncaught exception during stack unwinding immediately terminates the program.
