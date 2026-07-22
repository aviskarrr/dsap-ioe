
n = -2:10;
x = [1:7, 6:-1:1];

% fold x(n)
[x_fold, n_fold] = sigfold(x, n);

% shift by 3 → x(3-n)
[x1_term, n1] = sigshift(x_fold, n_fold, 3);

[x_shift2, n_shift2] = sigshift(x, n, 2);
[x2_term, n2] = sigmult(x, n, x_shift2, n_shift2);

[x2, nx2] = sigadd(x1_term, n1, x2_term, n2);

stem(nx2, x2, 'filled');
xlabel('n');
ylabel('x_2(n)');
title('Aviskar Poudel (ACE079BCT013) | x_2(n) = x(3-n) + x(n)x(n-2)');
grid on;