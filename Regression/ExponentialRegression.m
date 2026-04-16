clc;
clear;
close all;

xi = [0;1;3;5;7;9];
yi = [1.00;0.891;0.708;0.562;0.447;0.355];
l1 = -0.110;
l2 = -0.120;
n = 6;
lamda = (l1 + l2)/2;

sum_xi = 0;
sum_yi = 0;
sum_yi_ex = 0;
sum_e_2_bxi = 0;
sum_xi_e_2_bxi = 0;
sum_yi_xi_ex_bxi = 0;

for i = 1:n
    sum_xi = sum_xi + xi(i);
    sum_yi = sum_yi + yi(i);

    sum_yi_ex = sum_yi_ex  + yi(i) * exp(lamda*xi(i));
    sum_e_2_bxi = sum_e_2_bxi + exp(2*lamda*xi(i));
    sum_xi_e_2_bxi = sum_xi_e_2_bxi + xi(i)*exp(2*lamda*xi(i));
    sum_yi_xi_ex_bxi = sum_yi_xi_ex_bxi + yi(i) * xi(i) * exp(lamda*xi(i));  % FIXED
end

function ave = calculateAverage(a,b)
    epsilon = 0.05;
    n = round(log((b-a)/epsilon)/log(2));
    c = (a+b)/2;

    i = 1;
    iteration = 0;

    while (abs(fx(c)) >= epsilon)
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
        i = i + 1;
    end

    ta = table(iteration,c0_values,a0_values,b0_values);
    disp(ta);
    disp('Therefore lamda is: ');
    disp(c);

    ave = c;  
end

function val = fx(lamda)
    xi = [0;1;3;5;7;9];
    yi = [1.00;0.891;0.708;0.562;0.447;0.355];
    n = 6;

    sum_yi_ex = 0;
    sum_e_2_bxi = 0;
    sum_xi_e_2_bxi = 0;
    sum_yi_xi_ex_bxi = 0;

    for i = 1:n
        sum_yi_ex = sum_yi_ex + yi(i) * exp(lamda * xi(i));
        sum_e_2_bxi = sum_e_2_bxi + exp(2 * lamda * xi(i));
        sum_xi_e_2_bxi = sum_xi_e_2_bxi + xi(i) * exp(2 * lamda * xi(i));
        sum_yi_xi_ex_bxi = sum_yi_xi_ex_bxi + yi(i) * xi(i) * exp(lamda * xi(i));
    end

    val = sum_yi_xi_ex_bxi - (sum_yi_ex / sum_e_2_bxi) * sum_xi_e_2_bxi;
end

temp = (sum_yi_xi_ex_bxi) - ((sum_yi_ex)/(sum_e_2_bxi))*sum_xi_e_2_bxi;

while(abs(temp) > 0.005)
    lamda = calculateAverage(l1,l2);  

 
    sum_yi_ex = 0;
    sum_e_2_bxi = 0;
    sum_xi_e_2_bxi = 0;
    sum_yi_xi_ex_bxi = 0;

    for i = 1:n
        sum_yi_ex = sum_yi_ex + yi(i) * exp(lamda * xi(i));
        sum_e_2_bxi = sum_e_2_bxi + exp(2 * lamda * xi(i));
        sum_xi_e_2_bxi = sum_xi_e_2_bxi + xi(i) * exp(2 * lamda * xi(i));
        sum_yi_xi_ex_bxi = sum_yi_xi_ex_bxi + yi(i) * xi(i) * exp(lamda * xi(i));  % FIXED
    end

    temp = sum_yi_xi_ex_bxi - (sum_yi_ex / sum_e_2_bxi) * sum_xi_e_2_bxi;
end


a = (sum_yi_ex)/(sum_e_2_bxi);
fprintf("Therefore the final function is: y = 1.35843 * e ^ 0.01357x \n", a , lamda);

i_vals = (1:n)';
yi_ex = yi .* exp(lamda * xi);
e_2_bxi = exp(2 * lamda * xi);
yi_xi_ex = yi .* xi .* exp(lamda * xi);
xi_e2bxi = xi .* e_2_bxi;

T = table(i_vals, xi, yi, yi_xi_ex, yi_ex, e_2_bxi, xi_e2bxi, ...
    'VariableNames', {'i','xi','yi','yi_xi_exp_lxi','yi_exp_lxi','exp_2_lxi','xi_exp_2_lxi'});

disp(T);
