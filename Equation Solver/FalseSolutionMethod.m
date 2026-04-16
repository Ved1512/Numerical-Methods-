clc;
close all;
clear all;
a = input('Enter the lower limit: ');
b = input('Enter the upper limit: ');
epsilon = input('Enter the minimum error: ');


fx = @(x)(cos(x) - exp(x));
prev_c = 0;
next_c = (( a*fx(b)- b*fx(a) ) / ( fx(b) - fx(a) ));
i = 1;
iteration = 0;

 while abs( fx(next_c)  ) >= epsilon
     
  
     next_c = (( a*fx(b)- b*fx(a) ) / ( fx(b) - fx(a) ));
    
    if (fx(a)*fx(next_c) < 0)
         b = next_c;
     else
         a = next_c;
    end
     
       c_values(i,1) = next_c;
     a0_values(i,1) = a;
    b0_values(i,1) = b;
iteration(i,1) = i;
i = i+1;
 end
   ta = table(iteration,c_values,a0_values,b0_values);
   disp(ta);
   disp('Therefore the root is: ');
disp(next_c);
        
        
    