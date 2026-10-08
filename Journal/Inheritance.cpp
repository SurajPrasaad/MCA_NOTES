//Create a C++ program using inheritance for a Person and Student.
//Requirements:
//Base class: Person
//- Data members:
//  - name
//  - age
//- Function:
//  - getPersonData()
//  - displayPersonData()
//Derived class: Student
//- Data members:
//  - rollNo
//  - marks
//- Function:
//  - getStudentData()
//  - displayStudentData()
//Main mein:
//1. Student ka object create karo.
//2. Person ki details input karo.
//3. Student ki details input karo.
//4. Saari details display karo.

#include<iostream>
#include<string>
using namespace std;

class Person{
	protected:
	int age;
	string name;
	
	public:
		void getPersonData(){
			cout<<"Enter Name :  ";
			getline(cin,name);
			cout<<"Enter Age : ";
			cin>>age;
		}
		void displayPersonData(){
			cout<<"Name : "<<name<<endl;
			cout<<"Age : "<<age<<endl;
		}
};

class Student: public Person{
	int rollNo;
    float marks;

public:

    void getStudentData()
    {
        	cout<<"Enter rollno :  ";
			cin>>rollNo;
			cout<<"Enter Marks : ";
			cin>>marks;
    }

    void displayStudentData()
    {
        cout<<"Roll No : "<<rollNo<<endl;
        cout<<"Name : "<<name<<endl;
        cout<<"Age : "<<age<<endl;
        cout<<"Marks : "<<marks<<endl;
    }
};

int main(){
	Student s1;
	s1.getPersonData();
	s1.displayPersonData();
	s1.getStudentData();
	s1.displayStudentData();
	return 0;
}
