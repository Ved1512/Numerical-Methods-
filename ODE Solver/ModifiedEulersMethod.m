clc
clear;
close all;
fxy = @(x,y)3 - (y/x);

x0 = input("Initial x value: ");
y0 = input("Initial y value: ");
h = input("h: ");
xf = input("The point at which the function is to be computed: ");
epsilon = input("Enter the minimum relative error value: ");

itr = (xf-x0)/h+1;
sol = zeros(itr,3);
sol(1,:) = [1,x0,y0];
sol(2,1) = 2;
%sol(2,2) = x0 + h;
%sol(2,3) = y0 + h*fxy(x0,y0);

for i = 2:itr
    
    for j = 1:3
   if j == 1
   sol(i,j) = i;
   end
    if j == 2
        sol (i,j) = sol(i-1,j) + h;

    end
  if j == 3
    y_prev = sol(i-1,j);
    x_prev = sol(i-1,j-1);
    x_next = sol(i,j-1);   

  
    y_next_1 = y_prev + h * fxy(x_prev, y_prev);
    
  
    y_next_0 = y_next_1;
    
   
    while abs((y_next_1 - y_next_0) / y_next_1) > epsilon
        y_next_0 = y_next_1;
        y_next_1 = y_prev + (h/2) * (fxy(x_prev, y_prev) + fxy(x_next, y_next_0));
    end
    
  
    sol(i,j) = y_next_1;
end

    end


end
disp("The Function is: ");
disp(fxy);
fprintf("   n             x             y");
fprintf("\n");
fprintf("   ________ ________      ________");
fprintf("\n");
disp(sol);