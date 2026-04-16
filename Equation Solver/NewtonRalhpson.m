clc;
close all;
clear all;
%format long;

epsilon = 10e-6;
x0 = 0.1;

syms x;
fx =  (-1000) / (1 + x)^(0) +   (150)/(1 + x)^(15 / 365) +  (150) / (1 + x)^(30 / 365) + (150) / (1 + x)^(45 / 365)+ (150) / (1 + x)^(60 / 365) + (150) / (1 + x)^(75 / 365) + (150) / (1 + x)^(90 / 365)+ (150) / (1 + x)^(105 / 365)+ (150) / (1 + x)^(120 / 365)+ (150) / (1 + x)^(135 / 365);
temp_fx = fx;

dfx = diff(fx, x); 
fx = matlabFunction(temp_fx, 'vars', {x});

dfx = matlabFunction(dfx, 'vars', {x});

i = 1;



while abs(fx(x0)) >= epsilon 
    x1 = x0 - (fx(x0) / dfx((x0))); 
    x1_values(i,1)= x1;
    x0_values(i,1)=x0;
    fx_x0_values(i,1)=fx(double(x0));
    fx_x1_values(i,1)=fx(double(x0));
    x0 = x1;
  
  
    n(i,1)= i-1;
    i = i+1;
end


   ta = table(n,x0_values,fx_x0_values,x1_values,fx_x1_values);
   disp(ta);


