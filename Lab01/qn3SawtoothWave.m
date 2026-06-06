clc;
clear;
close all;
A = 5;
f = 5;
t = 0:0.02:1;
y4 = A * sawtooth(2*pi*f*t, 0.1);

figure;
plot(t,y4,'k','LineWidth',2);
grid on;
title('Cont Sawtooth / ACE079BCT013 / Aviskar Poudel');
xlabel('Time (s)'); ylabel('Amp');
