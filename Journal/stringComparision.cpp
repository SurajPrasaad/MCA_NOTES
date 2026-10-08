#include<iostream>
#include<string>
using namespace std;

class StringCompare{
	string str;
	public:
		void getData(){
			cout<<"String =";
			getline(cin,str);
		}
		void display(){
			cout<<" String "<<str<<endl;
		}
		
		bool operator==(StringCompare s){
			return str ==s.str;
		}
		
	void operator +=(StringCompare s)
{
    str += s.str;
}
		
		void operator =(StringCompare s){
			str = s.str;
		}
		 int length()
    	{
        	return str.length();
    	}
};
int main(){
 StringCompare s1, s2;

    cout << "Enter first string:" << endl;
    s1.getData();

    cout << "Enter second string:" << endl;
    s2.getData();

    // Comparison
    if (s1 == s2)
        cout << "Both strings are equal." << endl;
    else
        cout << "Strings are not equal." << endl;

    // Length
    cout << "Length of first string = " << s1.length() << endl;
    cout << "Length of second string = " << s2.length() << endl;

    // +=
    s1 += s2;

    cout << "After += operation:" << endl;
    s1.display();

    return 0;
}
