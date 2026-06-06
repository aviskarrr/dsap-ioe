clc;
clear;
close all;
A = 5;
f = 5;
t = 0:0.02:1;
y1 = A * sawtooth(2*pi*f*t, 0.2);
y2 = A * sawtooth(2*pi*f*t, 0.5);
y3 = A * sawtooth(2*pi*f*t, 0.7);
y4 = A * sawtooth(2*pi*f*t, 0.9);

figure;
subplot(4,1,1);
plot(t,y1,'r','LineWidth',2);
grid on;
title('Cont Sawtooth (0.2)/ ACE079BCT013 / Aviskar Poudel');
xlabel('Time (s)'); ylabel('Amp');

subplot(4,1,2);
plot(t,y2,'r','LineWidth',2);
grid on;
title('Cont Sawtooth (0.5)/ ACE079BCT013 / Aviskar Poudel');
xlabel('Time (s)'); ylabel('Amp');

subplot(4,1,3);
plot(t,y3,'r','LineWidth',2);
grid on;
title('Cont Sawtooth (0.7)/ ACE079BCT013 / Aviskar Poudel');
xlabel('Time (s)'); ylabel('Amp');

subplot(4,1,4);
plot(t,y4,'r','LineWidth',2);
grid on;
title('Cont Sawtooth (0.9)/ ACE079BCT013 / Aviskar Poudel');
xlabel('Time (s)'); ylabel('Amp');