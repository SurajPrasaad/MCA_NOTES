#include<iostream>
using namespace std;

class Overloading{
	int x,y,z;
	public:
		//Binary
		
		Overloading(){
		}
		Overloading(int a,int b,int c){
			x =a;
			y=b;
			z=c;
		}
		void display(){
			cout<<" X="<<x<<" Y="<<y<<" Z="<<z<<endl;
		}
		void operator-(){
			x=-x;
			y=-y;
			z=-z;
		}
		
		//++,/=,==
		
		void operator++(){
			x++;
			y++;
			z++;
		}
		
		void operator--(){
			x--;
			y--;
			z--;
		}
		
		void operator /=(Overloading o){
			x = x/o.x;
			y= y/o.y;
			z= z/o.z;
		}
		
		bool operator ==(Overloading o){
			return o.x && o.y && o.z;
		}
		Overloading operator +(Overloading o){
			Overloading temp;
			temp.x = x + o.x;
			temp.y = y + o.y;
			temp.z = z + o.z;
			
			return temp;
		}
		
};

int main(){
	Overloading ov3;
	Overloading ov(10,-20,30);
	Overloading ov2(10,-20,30);
	ov.display();
	
	if(ov==ov2){
		cout<<"equal"<<endl;
	}else{
		cout<<"not equal";
	}
	ov /= ov2;
	ov.display();
	-ov;
	ov.display();
	
	++ov;
	ov.display();
	
	ov3 = ov + ov2;
	ov3.display();
	
	
	return 0;
}
