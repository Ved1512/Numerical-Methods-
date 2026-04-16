clc;
clear;
close all;
xi = [0;0.183;0.36;0.5324;0.702;0.867;1.0244;1.1774;1.329;1.479;1.5;1.56;1.77;1.85;1.9];
yi = [35;298;614;883;1206;1432;1669;1964;2109;2365;2410;2562;2793;2887;3065];

n = 15;


sum_xi = 0;
sum_yi = 0;
sq_xi_sum = 0;
sum_xi_yi = 0;
for i = 1:n
    sum_xi = sum_xi + xi(i);
    sum_yi = sum_yi + yi(i);
    sq_xi_sum = sq_xi_sum + xi(i)^2;
    sum_xi_yi = sum_xi_yi + xi(i)*yi(i);
    
end
mat1 = [n sum_xi ; sum_xi sq_xi_sum];
mat2 = [sum_yi;sum_xi_yi];
mat3 = ((mat1)^-1 ) * mat2;
disp((mat3));
fprintf("The Final Equation is: Y = %d + %d *X",mat3(1),mat3(2) );

y_pred = mat3(1) + mat3(2) * xi;
SS_res = sum((yi - y_pred).^2); 
SS_tot = sum((yi - mean(yi)).^2); 
R_squared = 1 - (SS_res / SS_tot);
fprintf("\nR^2 = %.4f\n", R_squared);
