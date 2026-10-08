//Ab inheritance ko constructor ke saath practice karo:
//Create a C++ program using inheritance for Person and Student.
//Base class Person
//- name
//- age
//- Parameterized constructor to initialize them
//- displayPerson()
//Derived class Student
//- rollNo
//- marks
//- Parameterized constructor to initialize all student details
//- displayStudent()

#include<iostream>
using namespace std;

class Person{
	protected:
	int age;
	string name;
	
	public:
		Person(int age,string name){
			this->age=age;
			this->name=name;
		}
		void displayPersonData(){
			cout<<"Name : "<<name<<endl;
			cout<<"Age : "<<age<<endl;
		}
	
};
class Student:public Person{
	int rollno;
    float marks;

public:
//	Student(string name,int age,int rollno,float marks){
//			this->name=name;
//			this->age=age;
//			this->rollno=rollno;
//			this->marks=marks;
//		}
Student(string name, int age, int rollno, float marks)
    : Person(age, name)
{
    this->rollno = rollno;
    this->marks = marks;
}

    void displayStudentData()
    {
        cout<<"Roll No : "<<rollno<<endl;
        cout<<"Name : "<<name<<endl;
        cout<<"Age : "<<age<<endl;
        cout<<"Marks : "<<marks<<endl;
    }
};

int main(){
	Student s("Suraj", 21, 101, 85.5);
	s.displayStudentData();
}
