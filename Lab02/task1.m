clc; clear all; close all;

n = -5 : 1 : 10;

[delta, n] = impseq(0, -5, 10); % delta[n]

subplot(1, 2, 1);
stem(n, delta, 'k', 'filled');
xlabel('n');
ylabel('Amplitude');
title('Aviskar Poudel (ACE079BCT013)\delta[n]');
grid on;

% delta[n-4]
[delta_shift, n] = impseq(4, -5, 10);

subplot(1, 2, 2);
stem(n, delta_shift, 'k', 'filled');
xlabel('n');
ylabel('Amplitude');
title('Aviskar Poudel (ACE079BCT013)\delta[n-4]');
grid on;