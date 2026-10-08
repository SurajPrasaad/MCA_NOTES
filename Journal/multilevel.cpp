
//Create a C++ program to demonstrate Multilevel Inheritance.
//- Create a base class Person having:
//  - name
//  - age
//  - getPersonData()
//- Create a class Student that inherits from Person.
//  - Add rollNo
//  - Add getStudentData()
//- Create a class Result that inherits from Student.
//  - Add marks
//  - Add getResultData()
//  - Display all details.
#include<iostream>
using namespace std;

class Person{
	string name;
	int age;
	public:
		void getPersonData(){
			
		}
};

class Student:public Person{
	int rollno;
	public:
		void getStudentData(){
			
		}
};

class Result:public Student{
	int marks;
	public:
		void getResultData(){
			
		}
};
