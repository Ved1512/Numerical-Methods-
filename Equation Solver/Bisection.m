clc;
close all;
clear all;
a = input('Enter the lower limit: ');
b = input('Enter the upper limit: ');
epsilon = input('Enter the minimum error: ');
c = (a+b)/2;
fx = @(x)(x^2 + 2*x - 16 + 15);
i = 1;
iteration = 0;
c0_values = zeros();
c0_values = zeros();
c0_values = zeros();
 while (abs(fx(c))) >= epsilon
     c0_values(i,1) = c;
     a0_values(i,1) = a;
    b0_values(i,1) = b;
iteration(i,1) = i;

     c = (b+a)/2;
     if (fx(a)*fx(c) < 0)
         b = c;
     else
         a = c;
     end
     i=i+1;
 end
  ta = table(iteration,c0_values,a0_values,b0_values);
   disp(ta);
   disp('Therefore the root is: ');
disp(c);
        
        
    