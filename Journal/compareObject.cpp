#include<iostream>
using namespace std; 

class Student{
	int rollno;
	float marks;
	static int count;
	public:
		Student(){
			count++;
		}
		static int getCount(){
			return count;
		}
		void setdata(){
			cout<<"Enter rollno : ";
			cin>>rollno;
			cout<<"Enter Marks : ";
			cin>>marks;
		}
		void dispaly(){
			cout<<"Roll no: "<<rollno<<endl;
			cout<<" Marks: "<<marks<<endl;
		}
		
		friend void compare(Student s1,Student s2);
};

int Student::count=0;
void compare(Student s1,Student s2){
	if(s1.marks>s2.marks){
		cout<<"Student 1 ";
	}else if(s2.marks>s1.marks){
		cout<<"Student 2 ";
	}else{
		cout<<"Both equal";
	}
}

int main(){
	Student s1,s2;
	s1.setdata();
	s1.dispaly();
	
	s2.setdata();
	s2.dispaly();
	
	compare(s1,s2);
	
    cout << "\nTotal Students: " << Student::getCount();
	return 0;
}
