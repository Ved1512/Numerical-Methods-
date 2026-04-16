clc
clear;
close all;
fxy = @(x,y)(50-y)/2;
h = input("h: ");
xf = input("The point at which the function is to be computed: ");
x0 = input("Initial x value: ");
y0 = input("Initial y value: ");
itr = (xf/h)+1;
sol = zeros(itr,3);
sol(1,:) = [1,x0,y0];

for i = 2:itr
    
    for j = 1:3
   if j == 1
   sol(i,j) = i;
   end
    if j == 2
        sol (i,j) = sol(i-1,j) + h;

    end
    if j == 3
        sol(i,j) = sol(i-1,j) + h*fxy(sol(i-1,j-1), sol((i-1),j));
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