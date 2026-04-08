#include <reg51.h>
void delay(){
	int i;
	for (i=0;i<1000;i++);
}
void main(){
	unsigned char wave[]={23,154,134,18,127,43,131,34,134,167,289,169,241,123,124,32};
	int i;
	while(1){
	for (i=0;i<16;i++){
		P1=wave[i];
		delay();
	}
}
	}