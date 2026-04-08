#include <reg51.h>
 void delay(){
	 unsigned int i;
	 for(i=0;i<30000;i++);
 }
 void main(){
	 unsigned char count=0;
	 while(1){
		 P1=count;
		 count++;
		 delay();
	 }
 }
 