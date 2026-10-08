#include<iostream>
#include<string>
using namespace std;

class Student{
	private:
	int rollno;
	string name;
	char className;
	
	public:
		friend istream& operator>>(istream& in,Student& s){
			cout<<"Enter Roll no :";
			in >>s.rollno;
			cout<<"Enter name : ";
			in.ignore();
			getline(in,s.name);
			cout<<"Enter class :";
			in>>s.className;
			
			return in;
		} 
		friend ostream& operator<<(ostream& out,Student& s){
			out<<"Rollno = "<<s.rollno<<endl;
			out<<"Name = "<<s.name<<endl;
			out<<"Class = "<<s.className<<endl;
		} 
};

int main(){
	Student s;
	cin>>s;
	cout<<s;
}
