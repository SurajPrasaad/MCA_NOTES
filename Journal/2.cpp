#include <iostream>
using namespace std;

// Base Class 1
class Student
{
protected:
    int rollNo;
    string studentName;
    float academicMarks;

public:
    // Parameterized Constructor
    Student(int r, string n, float marks)
    {
        rollNo = r;
        studentName = n;
        academicMarks = marks;
    }
};

// Base Class 2
class Sports
{
protected:
    string sportsName;
    float sportsScore;

public:
    // Parameterized Constructor
    Sports(string sName, float score)
    {
        sportsName = sName;
        sportsScore = score;
    }
};

// Derived Class
class Result : public Student, public Sports
{
private:
    float finalScore;

public:
    // Parameterized Constructor
    Result(int r, string n, float marks,
           string sName, float score)
        : Student(r, n, marks),
          Sports(sName, score)
    {
        finalScore = academicMarks + sportsScore;
    }

    // Display Function
    void display()
    {
        cout << "\n===== Student Result =====" << endl;

        cout << "Roll No        : " << rollNo << endl;
        cout << "Student Name   : " << studentName << endl;
        cout << "Academic Marks : " << academicMarks << endl;
        cout << "Sports Name    : " << sportsName << endl;
        cout << "Sports Score   : " << sportsScore << endl;
        cout << "Final Score    : " << finalScore << endl;
    }

    // Friend Function
    friend void compare(Result r1, Result r2);
};

// Friend Function Definition
void compare(Result r1, Result r2)
{
    cout << "\n===== Comparison =====" << endl;

    if (r1.finalScore > r2.finalScore)
    {
        cout << r1.studentName
             << " has higher final score." << endl;
    }
    else if (r2.finalScore > r1.finalScore)
    {
        cout << r2.studentName
             << " has higher final score." << endl;
    }
    else
    {
        cout << "Both students have equal final score."
             << endl;
    }
}

int main()
{
    // First Student
    Result r1(
        101,
        "Rahul",
        80,
        "Cricket",
        15
    );

    // Second Student
    Result r2(
        102,
        "Amit",
        75,
        "Football",
        25
    );

    // Display details
    r1.display();
    r2.display();

    // Compare final scores
    compare(r1, r2);

    return 0;
}
