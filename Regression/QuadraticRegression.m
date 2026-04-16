clc;
clear;
close all;
xi = [30;33;34;35;39;44;45;48;50;52;55];
yi = [1.10;1.21;1.25;1.23;1.30;1.40;1.42;1.45;1.5;1.8;2.3];
n = 11;


sum_xi = 0;
sum_yi = 0;
sq_xi_sum = 0;
cube_xi_sum = 0;
quad_xi_sum = 0;
sum_xi_yi = 0;
sum_yi_xi_sq = 0;

for i = 1:n
    sum_xi = sum_xi + xi(i);
    sum_yi = sum_yi + yi(i);
    sq_xi_sum = sq_xi_sum + xi(i)^2;
   cube_xi_sum = cube_xi_sum + xi(i)^3;
   quad_xi_sum = quad_xi_sum + xi(i)^4;
    sum_xi_yi = sum_xi_yi + xi(i)*yi(i);
    sum_yi_xi_sq = sum_yi_xi_sq  + ((xi(i))^2)*yi(i);
    
end
mat1 = [n sum_xi sq_xi_sum; sum_xi sq_xi_sum cube_xi_sum ; sq_xi_sum cube_xi_sum quad_xi_sum];
mat2 = [sum_yi;sum_xi_yi;sum_yi_xi_sq];
mat3 = ((mat1)^-1 ) * mat2;
disp(mat3);
fprintf("The Final Equation is: Y = %d + %d *X + %d X^2",mat3(1),mat3(2),mat3(3) );
a0 = mat3(1);
a1 = mat3(2);
a2 = mat3(3);


