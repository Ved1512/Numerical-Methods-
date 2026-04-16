clc;
clear;
close all;

xi = [4;2.25;1.45;1;0.65;0.25;0.006;0.001];
yi = [0.398;0.298;0.238;0.198;0.158;0.098;0.048;0.025];

n = 6;

log_yi = log(yi); 

sum_xi = 0;
sum_log_yi = 0;
sq_xi_sum = 0;
sum_xi_log_yi = 0;

for i = 1:n
    sum_xi = sum_xi + xi(i);
    sum_log_yi = sum_log_yi + log_yi(i);
    sq_xi_sum = sq_xi_sum + xi(i)^2;
    sum_xi_log_yi = sum_xi_log_yi + xi(i)*log_yi(i);
end

mat1 = [n sum_xi ; sum_xi sq_xi_sum];
mat2 = [sum_log_yi; sum_xi_log_yi];
mat3 = inv(mat1) * mat2;

a = exp(mat3(1));  
b = mat3(2);       

fprintf("The Final Exponential Equation is: Y = %.4f * e^(%.4f * X)\n", a, b);


y_pred = a * exp(b * xi);
SS_res = sum((yi - y_pred).^2); 
SS_tot = sum((yi - mean(yi)).^2); 
R_squared = 1 - (SS_res / SS_tot);
fprintf("R^2 = %.4f\n", R_squared);
