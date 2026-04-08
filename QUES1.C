#include <reg51.h>

void delay(){
	TMOD=0X01;
	TH0=0XFC;
	TL0=0X66;
	TR0=1;
	while(TF0==0);
}
	void main(){
	while(1){
		P1=0XFF;
		delay();
		P1=0X00;
		delay();
	}
}
	
