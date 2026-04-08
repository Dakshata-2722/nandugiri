/*Ques1*/
/*yes=1
while yes==1
    x=poly(0,'x')
    f=input("Enter the polynimial : ")
    disp("Polyinomial is  : ",f)
    disp("Poly is  : ",x)
    a=input("Enter the value of a : ")
    b=input("Enter the value of b : ")
    c=input("Enter the value of c : ")
    if a==0 then
        disp("A should not be 0")
    else 
        x1=(-b+sqrt((b^2)-4*a*c))/(2*a)
        x2=(-b-sqrt((b^2)-4*a*c))/(2*a)
        disp("Value of X1 is : ",x1)
        disp("Value of X2 is : ",x2)
    end
    
    yes=input("1 or 0 : ")
        
end*/






/*Ques2*/
x=double(input("Enter the value of X : "))
n=int(input("Enter the Terms : "))
true=exp(x)
f(1)=1
for i=2:n
    f(i)=f(i-1)+(x^(i-1))/factorial(i-1)
    approx=abs(f(i))
end
disp("True value : "+string(true))
disp("Approx value : "+string(approx))
true_error=true-approx
disp("True Error : "+string(true_error))
relative_error=true_error/true
disp("Relative Error : "+string(relative_error))
per_true=true_error*100
disp("% True Error : "+string(per_true))
per_relative=relative_error*100
disp("% Realtive Error : "+string(per_relative))
