x = [3 -1 2];
nx = -1:1;

% h[n] defined only at n = -2, 3, 4, 5 with values 1, 2, 1, 4
% Fill the gaps (n = -1, 0, 1, 2) with zeros
nh = -2:5;                  % full continuous time vector: -2 -1 0 1 2 3 4 5
h  = zeros(1, length(nh));  % start with all zeros

h(nh == -2) = 1;
h(nh ==  3) = 2;
h(nh ==  4) = 1;
h(nh ==  5) = 4;

% h now = [1 0 0 0 0 2 1 4]

y = conv(x, h);

ny_start = nx(1) + nh(1);
ny_end   = nx(end) + nh(end);
ny = ny_start : ny_end;

figure;
subplot(3,1,1); stem(nx, x, 'filled'); grid on; title('x[n]'); xlabel('n'); ylabel('Amplitude');
subplot(3,1,2); stem(nh, h, 'filled'); grid on; title('h[n]'); xlabel('n'); ylabel('Amplitude');
subplot(3,1,3); stem(ny, y, 'filled'); grid on; title('y[n] = x[n] * h[n] | Aviskar Poudel | ACE079BCT013'); xlabel('n'); ylabel('Amplitude');