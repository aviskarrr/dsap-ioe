clc; clear all; close all;

[u,n] = stepseq(0,-5,10);   % u[n]
[u3,n] = stepseq(3,-5,10);  % u[n-3]

subplot(2,1,1);
stem(n,u,'filled');

xlabel('n');
ylabel('Amplitude');
title('Aviskar Poudel (ACE079BCT013) | u[n]');
grid on;

subplot(2,1,2);

stem(n,u3,'filled');

xlabel('n');
ylabel('Amplitude');
title('Aviskar Poudel (ACE079BCT013) | u[n-3]');
grid on;