clc;
clear;
close all;
xi = [0;0.183;0.36;0.5324;0.702;0.867;1.0244;1.1774;1.329;1.479;1.5;1.56;1.77;1.85;1.9];
yi = [35;298;614;883;1206;1432;1669;1964;2109;2365;2410;2562;2793;2887;3065];

n = length(xi);


degree = input('Enter the degree of the polynomial: ');


X = zeros(n, degree + 1);
for i = 0:degree
    X(:, i + 1) = xi.^i;
end


A = (X' * X) \ (X' * yi);

ta = table(A);
disp('Polynomial Coefficients (lowest to highest degree):');
disp(ta);


fprintf('The Final Equation is:\nY = ');
for i = 0:degree
    if i == 0
        fprintf('%.4f ', A(i+1));
    else
        fprintf('+ %.4f*X^%d ', A(i+1), i);
    end
end
fprintf('\n');


y_pred = X * A;

SS_res = sum((yi - y_pred).^2);
SS_tot = sum((yi - mean(yi)).^2);
R_squared = 1 - (SS_res / SS_tot);
fprintf('R^2 = %.4f\n', R_squared);
