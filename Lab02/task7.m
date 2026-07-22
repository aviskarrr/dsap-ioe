n = 0:40;

u1 = stepseq(0, 0, 40);     % u(n)
u2 = stepseq(20, 0, 40);    % u(n-20)
u3 = stepseq(40, 0, 40);    % u(n-40)

% First segment: cos(0.1πn) for 0 ≤ n < 20
x1 = cos(0.1*pi*n) .* (u1 - u2);

% Second segment: 0.5 sin(0.2πn) for 20 ≤ n < 40
x2 = 0.5 * sin(0.2*pi*n) .* (u2 - u3);

% Final signal
x = x1 + x2;

%reference signal
x_ref = cos(0.1*pi*n);

figure;

% Windowed signal
subplot(2,1,1);
stem(n, x, 'filled');
xlabel('n');
ylabel('x(n)');
title('Aviskar Poudel (ACE079BCT013) | Windowed Sinusoidal Signal');
grid on;

% Reference cosine
subplot(2,1,2);
stem(n, x_ref, 'filled');
xlabel('n');
ylabel('cos(0.1\pi n)');
title('Aviskar Poudel (ACE079BCT013) | Reference Cosine Signal');
grid on;

% Windowing limits a signal to specific time intervals.
% Here, the cosine exists only from n=0 to 19, and the sine
% exists only from n=20 to 39.
% This simulates switching between two different signals in time,
% and is commonly used in signal processing to isolate or segment data.