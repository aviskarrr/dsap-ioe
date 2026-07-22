function [E, P] = energypower(x)
% Computes energy and average power of discrete signal x
% E = sum(|x(n)|^2)
% P = E / N

x = x(:);              % ensure column vector (safe handling)
N = length(x);

E = sum(abs(x).^2);
P = E / N;

end