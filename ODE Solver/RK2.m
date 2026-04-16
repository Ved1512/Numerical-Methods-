clc
clear;
close all;
fxy = @(x,y)((50-y)/2);

x0 = input("Initial x value: ");
y0 = input("Initial y value: ");
h = input("h: ");
xf = input("The point at which the function is to be computed: ");

itr = (xf-x0)/h+1;
sol = zeros(itr,3);
sol(1,:) = [1,x0,y0];
sol(2,1) = 2;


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
      x_next = sol(i-1,j);
      k1 = fxy(x_prev,y_prev);
      k2 = fxy(x_prev + h,(y_prev + h*fxy(x_prev,y_prev)));
   y_next = y_prev + h*(k1 + k2)/2;
   sol(i,j) = y_next;
 
   
    
  

end

    end


end
fprintf("   n             x             y");
fprintf("\n");
fprintf("   ________ ________      ________");
fprintf("\n");
disp(sol);