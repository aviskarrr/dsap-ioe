% given 
n = -2:10;
x = [1:7, 6:-1:1];

% shifting part
% x(n - 5)
[x1_shift, n1] = sigshift(x, n, 5);
x1_shift = 2 * x1_shift;

% x(n + 4) = x(n - (-4))
[x2_shift, n2] = sigshift(x, n, -4);
x2_shift = -3 * x2_shift;

% adding part
[x1, nx1] = sigadd(x1_shift, n1, x2_shift, n2);

% Plot result
stem(nx1, x1, 'filled');
xlabel('n');
ylabel('x_1(n)');
title('Aviskar Poudel (ACE079BCT013) | x_1(n) = 2x(n-5) - 3x(n+4)');
grid on;

% Find x1(0)
idx = find(nx1 == 0);
x1_at_0 = x1(idx)