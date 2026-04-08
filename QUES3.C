#include <reg51.h>
void timer0_ISR(void) interrupt 1{
	P1=~P1;
	TF0=0;
}
void main(){
	TMOD=0X01;
	TH0=0XFC;
	TL0=0X66;
	IE=0X82;
	TR0=1;
	while(1);
}
