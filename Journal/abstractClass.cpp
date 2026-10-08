//Create a C++ program to demonstrate an Abstract Class.
//- Create an abstract class Shape.
//- Declare a pure virtual function area().
//- Create a derived class Circle.
//- Add radius as a data member in Circle.
//- Take radius from the user.
//- Override area() in Circle.
//- Calculate and display the area of the circle.
#include <iostream>
using namespace std;

// Abstract Class
class Shape
{
public:
    virtual float area() = 0;   // Pure Virtual Function
};

// Derived Class
class Circle : public Shape
{
    float radius;

public:
    void getData()
    {
        cout << "Enter Radius: ";
        cin >> radius;
    }

    float area() override
    {
        return 3.14 * radius * radius;
    }
};

int main()
{
    Circle c;

    c.getData();

    cout << "Area of Circle = " << c.area() << endl;

    return 0;
}
