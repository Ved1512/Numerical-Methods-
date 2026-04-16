clc;
clear;
close all;
xi = [0; 0.5; 1; 1.5; 2; 2.5; 3; 3.5; 4; 4.5; 5; 5.5; 6];
yi = [5.0000; 6.9242; 9.1040; 11.4357; 13.7931; 16.0465; 18.0742; 19.7821; 19.9346; 19.9826; 19.9954; 19.9987; 19.9997];

a = max(yi) + 0.01;

if any((a ./ yi - 1) <= 0)
    disp("Invalid log input detected.");
    return;
end

Y_trans = log((a ./ yi) - 1);
X = xi;

n = length(X);
sum_X = sum(X);
sum_Y = sum(Y_trans);
sum_XY = sum(X .* Y_trans);
sum_X2 = sum(X.^2);

slope = (n * sum_XY - sum_X * sum_Y) / (n * sum_X2 - sum_X^2);
intercept = (sum_Y - slope * sum_X) / n;

ln_b = intercept;
b = exp(ln_b);

fprintf("Estimated parameters:\n");
fprintf("a = %.4f (assumed as max(y) + 0.01)\n", a);
fprintf("b = %.4f\n", b);
fprintf("Final equation: y = %.4f / (1 + %.4f * exp(-x))\n", a, b);

y_pred = a ./ (1 + b * exp(-xi));
SS_res = sum((yi - y_pred).^2);
SS_tot = sum((yi - mean(yi)).^2);
R_squared = 1 - SS_res / SS_tot;
fprintf("R^2 = %.4f\n", R_squared);
