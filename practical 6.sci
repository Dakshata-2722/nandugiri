/*function [I]=trapezoidal(a,b,n,f)
    h=(b-a)/n
    disp("h:"+string(h))
    mprintf("%6s %14s\n","x","f(x)")
    y0=f(a)
    disp([a y0])
    
    sum1=0
    for i=1:n-1
        a=a+h
        fi=f(a)
        disp([a fi])
        sum1=sum1+2*fi
    end
    yn=f(b)
    disp([b yn])
    
    I=(h/2)*((y0+yn)+sum1)
    disp("Integral Value="+string(I))
endfunction
deff('[y]=f(x)','y=4+2*sin(x)')
n=6
a=0
b=%pi
trapezoidal(a,b,n,f)*/




/*function [I]=simson_one_third(a,b,n,f)
    h=(b-a)/n
    disp("h:"+string(h))
    mprintf("%6s %14s\n","x","f(x)")
    y0=f(a)
    disp([a y0])
    
    sum1=0
    for i=1:n-1
        a=a+h
        fi=f(a)
        disp([a fi])
        if modulo(i,2)==0 then 
            sum1=sum1+2*fi
        else 
            sum1=sum1+4*fi 
        end  
    end
    yn=f(b)
    disp([b yn])
    
    I=(h/3)*((y0+yn)+sum1)
    disp("Integral Value="+string(I))
endfunction
deff('[y]=f(x)','y=4+2*sin(x)')
n=6
a=0
b=%pi
simson_one_third(a,b,n,f)*/








function [I]=simson_third_eight(a,b,n,f)
    h=(b-a)/n
    disp("h:"+string(h))
    mprintf("%6s %14s\n","x","f(x)")
    y0=f(a)
    disp([a y0])
    
    sum1=0
    for i=1:n-1
        a=a+h
        fi=f(a)
        disp([a fi])
        if modulo(i,3)==0 then 
            sum1=sum1+2*fi
        else 
            sum1=sum1+3*fi 
        end  
    end
    yn=f(b)
    disp([b yn])
    
    I=((3*h)/8)*((y0+yn)+sum1)
    disp("Integral Value="+string(I))
endfunction
deff('[y]=f(x)','y=4+2*sin(x)')
n=6
a=0
b=%pi
simson_third_eight(a,b,n,f)
