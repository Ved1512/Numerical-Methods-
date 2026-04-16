clc;
close all;
clear all;

epsilon = input('Enter the minimum error: ');
x0 = 1;
x1 = 0;

syms x;
fx = 3*x^3-2*x^2-5*x-10; 
temp_fx = fx;


fx = matlabFunction(fx); 

i = 1;



while abs(fx(x0)) >= epsilon 
    x_new = x0 - (((fx(x0))*(x1-x0)) /(fx(double(x1))- fx(double(x0)) )); 
    x1_values(i,1)= x1;
    x0_values(i,1)=x0;
    fx_x0_values(i,1)=fx(double(x0));
    fx_x1_values(i,1)=fx(double(x1));
    x0 = x1;
    x1 = x_new;
  
  
    n(i,1)= i-1;
    i = i+1;
end


   ta = table(n,x0_values,fx_x0_values,x1_values,fx_x1_values);
   disp(ta);


