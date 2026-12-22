# Solved Problem Statements: Function and Class Templates in C++

> **Subject:** Object Oriented Programming with C++ (`MTCA23105`) — Unit 6 (`CO-6`)
> **Source:** `Problem Statements on Function and Class Templates in C++.pdf`
> **Related Chapter Notes:** [Unit_6_Templates_and_Exception_Handling.md](file:///c:/Users/Lenovo/Desktop/notes/notes/c++/chapter/Unit_6_Templates_and_Exception_Handling.md)

---

## Problem 1: `calculateDiscount()` Function Template

**Problem Statement:**
Create a function template named `calculateDiscount()`. Accept the original price and discount percentage. Calculate and return the final price after the discount. Support different numeric data types, such as `int`, `float`, and `double`.

### Solution
```cpp
#include <iostream>
using namespace std;

template <typename T>
T calculateDiscount(T originalPrice, T discountPercent) {
    return originalPrice - (originalPrice * discountPercent / static_cast<T>(100));
}

int main() {
    cout << "Final Price (int): " << calculateDiscount<int>(1000, 10) << endl;
    cout << "Final Price (float): " << calculateDiscount<float>(499.50f, 15.0f) << endl;
    cout << "Final Price (double): " << calculateDiscount<double>(2500.75, 12.5) << endl;
    return 0;
}
```
**Sample Output:**
```text
Final Price (int): 900
Final Price (float): 424.575
Final Price (double): 2188.16
```

---

## Problem 2: `findMaximum()` Function Template

**Problem Statement:**
Create a function template named `findMaximum()`. Accept three values of the same data type. Return the largest value. Test the function with integer marks and floating-point scores.

### Solution
```cpp
#include <iostream>
using namespace std;

template <typename T>
T findMaximum(T a, T b, T c) {
    T maxVal = a;
    if (b > maxVal) maxVal = b;
    if (c > maxVal) maxVal = c;
    return maxVal;
}

int main() {
    cout << "Highest Integer Marks: " << findMaximum(78, 92, 85) << endl;
    cout << "Highest Floating-Point Score: " << findMaximum(88.5f, 91.25f, 89.75f) << endl;
    return 0;
}
```
**Sample Output:**
```text
Highest Integer Marks: 92
Highest Floating-Point Score: 91.25
```

---

## Problem 3: `BankAccount` Class Template

**Problem Statement:**
Create a class template named `BankAccount`. Store the account holder's name and account balance. Implement `deposit()`, `withdraw()`, and `displayBalance()` member functions. Prevent withdrawals that exceed the available balance. Support account balances using types such as `float` and `double`.

### Solution
```cpp
#include <iostream>
#include <string>
using namespace std;

template <typename T>
class BankAccount {
private:
    string holderName;
    T balance;
public:
    BankAccount(string name = "", T initialBalance = 0)
        : holderName(name), balance(initialBalance) {}

    void deposit(T amount) {
        if (amount > 0) {
            balance += amount;
            cout << "Deposited " << amount << " to " << holderName << endl;
        } else {
            cout << "Invalid deposit amount!\n";
        }
    }

    void withdraw(T amount) {
        if (amount <= 0) {
            cout << "Invalid withdrawal amount!\n";
        } else if (amount > balance) {
            cout << "Insufficient balance! Withdrawal of " << amount << " denied.\n";
        } else {
            balance -= amount;
            cout << "Withdrawn " << amount << " from " << holderName << endl;
        }
    }

    void displayBalance() const {
        cout << "Account Holder: " << holderName << " | Balance: " << balance << endl;
    }
};

int main() {
    BankAccount<float> acc1("Aarav", 2500.50f);
    acc1.deposit(500.25f);
    acc1.withdraw(4000.00f); // Denied
    acc1.displayBalance();

    BankAccount<double> acc2("Priya", 10000.75);
    acc2.withdraw(2500.25);
    acc2.displayBalance();
    return 0;
}
```
**Sample Output:**
```text
Deposited 500.25 to Aarav
Insufficient balance! Withdrawal of 4000 denied.
Account Holder: Aarav | Balance: 3000.75
Withdrawn 2500.25 from Priya
Account Holder: Priya | Balance: 7500.5
```

---

## Problem 4: `Product` Class Template

**Problem Statement:**
Create a class template named `Product`. Store the product name, quantity, and unit price. Implement functions to display product details and calculate the total value. Support different numeric types for quantity and price where appropriate. Validate that quantity and price are non-negative.

### Solution
```cpp
#include <iostream>
#include <string>
#include <stdexcept>
using namespace std;

template <typename Q, typename P>
class Product {
private:
    string name;
    Q quantity;
    P unitPrice;
public:
    Product(string n, Q q, P p) : name(n) {
        if (q < 0 || p < 0)
            throw invalid_argument("Quantity and unit price must be non-negative!");
        quantity = q;
        unitPrice = p;
    }

    double calculateTotalValue() const {
        return static_cast<double>(quantity) * static_cast<double>(unitPrice);
    }

    void displayDetails() const {
        cout << "Product: " << name
             << " | Qty: " << quantity
             << " | Unit Price: " << unitPrice
             << " | Total Value: " << calculateTotalValue() << endl;
    }
};

int main() {
    try {
        Product<int, double> p1("Laptop", 3, 55000.50);
        p1.displayDetails();

        Product<double, float> p2("Rice (kg)", 2.5, 60.0f);
        p2.displayDetails();

        Product<int, double> p3("InvalidItem", -2, 100.0); // Throws exception
    } catch (const exception &e) {
        cout << "Validation Error: " << e.what() << endl;
    }
    return 0;
}
```
**Sample Output:**
```text
Product: Laptop | Qty: 3 | Unit Price: 55000.5 | Total Value: 165002
Product: Rice (kg) | Qty: 2.5 | Unit Price: 60 | Total Value: 150
Validation Error: Quantity and unit price must be non-negative!
```

---

## Problem 5: `PatientRecord` Class Template

**Problem Statement:**
Create a class template named `PatientRecord`. Store a `patientID` and a numeric `PatientMeasurement`. Implement functions to update, retrieve, and display the measurement. Support numeric types such as `int`, `float`, and `double`. Validate measurements according to the chosen measurement type and its permitted range.

### Solution
```cpp
#include <iostream>
#include <stdexcept>
using namespace std;

template <typename T>
class PatientRecord {
private:
    int patientID;
    T patientMeasurement;
    T minRange, maxRange;
public:
    PatientRecord(int id = 0, T val = 0, T minR = 0, T maxR = 200)
        : patientID(id), minRange(minR), maxRange(maxR) {
        updateMeasurement(val);
    }

    void updateMeasurement(T newVal) {
        if (newVal < minRange || newVal > maxRange)
            throw out_of_range("Measurement out of permitted range!");
        patientMeasurement = newVal;
    }

    T getMeasurement() const {
        return patientMeasurement;
    }

    void display() const {
        cout << "Patient ID: " << patientID
             << " | Measurement: " << patientMeasurement
             << " (Permitted: " << minRange << " - " << maxRange << ")" << endl;
    }
};

int main() {
    try {
        PatientRecord<int> heartRate(101, 72, 40, 180);
        heartRate.display();

        PatientRecord<double> bodyTemp(102, 98.6, 95.0, 106.0);
        bodyTemp.updateMeasurement(99.2);
        cout << "Retrieved Temp: " << bodyTemp.getMeasurement() << endl;
        bodyTemp.display();

        bodyTemp.updateMeasurement(110.0); // Throws exception
    } catch (const exception &e) {
        cout << "Error: " << e.what() << endl;
    }
    return 0;
}
```
**Sample Output:**
```text
Patient ID: 101 | Measurement: 72 (Permitted: 40 - 180)
Retrieved Temp: 99.2
Patient ID: 102 | Measurement: 99.2 (Permitted: 95 - 106)
Error: Measurement out of permitted range!
```

---

## Problem 6: `BankAccount` with `map<int, BankAccount<double>>`

**Problem Statement:**
Create a class template `BankAccount` to store an account holder's name and balance. Implement `deposit()`, `withdraw()`, and `displayBalance()`. Use `map<int, BankAccount<double>>` to manage multiple accounts and prevent withdrawals exceeding the available balance.

### Solution
```cpp
#include <iostream>
#include <map>
#include <string>
using namespace std;

template <typename T>
class BankAccount {
private:
    string holderName;
    T balance;
public:
    BankAccount(string name = "", T bal = 0)
        : holderName(name), balance(bal) {}

    void deposit(T amount) {
        if (amount > 0) balance += amount;
    }

    void withdraw(T amount) {
        if (amount <= 0) {
            cout << "Invalid amount.\n";
        } else if (amount > balance) {
            cout << "Insufficient balance for " << holderName << "! Withdrawal denied.\n";
        } else {
            balance -= amount;
        }
    }

    void displayBalance() const {
        cout << "Holder: " << holderName << " | Balance: " << balance << endl;
    }
};

int main() {
    map<int, BankAccount<double>> accounts;
    accounts[1001] = BankAccount<double>("Aarav", 10000.0);
    accounts[1002] = BankAccount<double>("Priya", 25000.0);
    accounts[1003] = BankAccount<double>("Rohan", 5000.0);

    accounts[1001].deposit(2500.0);
    accounts[1002].withdraw(30000.0); // Exceeds balance -> prevented
    accounts[1003].withdraw(1500.0);

    cout << "\n--- All Accounts ---\n";
    for (const auto &entry : accounts) {
        cout << "Acc #" << entry.first << " -> ";
        entry.second.displayBalance();
    }
    return 0;
}
```
**Sample Output:**
```text
Insufficient balance for Priya! Withdrawal denied.

--- All Accounts ---
Acc #1001 -> Holder: Aarav | Balance: 12500
Acc #1002 -> Holder: Priya | Balance: 25000
Acc #1003 -> Holder: Rohan | Balance: 3500
```

---

## Problem 7: `Product` with `vector` and STL `sort()`

**Problem Statement:**
Create a class template `Product` to store a product name, quantity, and unit price. Implement functions to display product details and calculate total value. Store multiple products in a `vector`, validate non-negative values, and sort products by total value using STL algorithms.

### Solution
```cpp
#include <iostream>
#include <vector>
#include <string>
#include <algorithm>
#include <stdexcept>
using namespace std;

template <typename Q, typename P>
class Product {
private:
    string name;
    Q quantity;
    P unitPrice;
public:
    Product(string n, Q q, P p) : name(n) {
        if (q < 0 || p < 0)
            throw invalid_argument("Quantity and unit price must be non-negative!");
        quantity = q;
        unitPrice = p;
    }

    double totalValue() const {
        return static_cast<double>(quantity) * static_cast<double>(unitPrice);
    }

    void display() const {
        cout << name << " | Qty: " << quantity
             << " | Unit Price: " << unitPrice
             << " | Total Value: " << totalValue() << endl;
    }
};

int main() {
    try {
        vector<Product<int, double>> products;
        products.push_back(Product<int, double>("Mouse", 10, 500.0));     // 5000
        products.push_back(Product<int, double>("Monitor", 2, 12000.0));  // 24000
        products.push_back(Product<int, double>("Keyboard", 5, 1200.0));  // 6000

        // Sort ascending by totalValue() using STL sort()
        sort(products.begin(), products.end(),
             [](const Product<int, double> &a, const Product<int, double> &b) {
                 return a.totalValue() < b.totalValue();
             });

        cout << "--- Products Sorted by Total Value ---\n";
        for (const auto &p : products) {
            p.display();
        }
    } catch (const exception &e) {
        cout << "Error: " << e.what() << endl;
    }
    return 0;
}
```
**Sample Output:**
```text
--- Products Sorted by Total Value ---
Mouse | Qty: 10 | Unit Price: 500 | Total Value: 5000
Keyboard | Qty: 5 | Unit Price: 1200 | Total Value: 6000
Monitor | Qty: 2 | Unit Price: 12000 | Total Value: 24000
```

---

## Problem 8: `PatientRecord` with `map<int, PatientRecord<double>>`

**Problem Statement:**
Create a class template `PatientRecord` to store a patient ID and a numeric measurement. Implement functions to update, retrieve, and display measurements. Use `map<int, PatientRecord<double>>` to manage patient records and validate measurements according to the permitted range.

### Solution
```cpp
#include <iostream>
#include <map>
#include <stdexcept>
using namespace std;

template <typename T>
class PatientRecord {
private:
    int patientID;
    T measurement;
    T minRange, maxRange;
public:
    PatientRecord(int id = 0, T val = 0, T minR = 95.0, T maxR = 106.0)
        : patientID(id), minRange(minR), maxRange(maxR) {
        updateMeasurement(val);
    }

    void updateMeasurement(T newVal) {
        if (newVal < minRange || newVal > maxRange)
            throw out_of_range("Measurement outside permitted range!");
        measurement = newVal;
    }

    T getMeasurement() const {
        return measurement;
    }

    void display() const {
        cout << "Patient ID: " << patientID
             << " | Measurement: " << measurement << endl;
    }
};

int main() {
    map<int, PatientRecord<double>> records;
    try {
        records[1] = PatientRecord<double>(1, 98.4, 95.0, 106.0);
        records[2] = PatientRecord<double>(2, 101.2, 95.0, 106.0);

        records[1].updateMeasurement(99.1);
        cout << "Patient 1 updated measurement: " << records[1].getMeasurement() << endl;

        cout << "\n--- All Patient Records ---\n";
        for (const auto &kv : records) {
            kv.second.display();
        }
    } catch (const exception &e) {
        cout << "Validation Error: " << e.what() << endl;
    }
    return 0;
}
```
**Sample Output:**
```text
Patient 1 updated measurement: 99.1

--- All Patient Records ---
Patient ID: 1 | Measurement: 99.1
Patient ID: 2 | Measurement: 101.2
```
