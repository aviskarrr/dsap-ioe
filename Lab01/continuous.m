clc;
clear;
close all;

A = 5;
f = 3;
t = 0:0.001:1;

y1 = A * sin(2*pi*f*t);
y2 = A * cos(2*pi*f*t);
y3 = A * square(2*pi*f*t, 50);
y4 = A * sawtooth(2*pi*f*t, 0.5);

figure;

subplot(2,2,1);
plot(t, y1, 'g', 'LineWidth', 2);
grid on;
xlabel('Time (s)');
ylabel('Amplitude');
title('Fig 1: Sine Wave / ACE079BCT013 / Aviskar Poudel');

subplot(2,2,2);
plot(t, y2, 'g', 'LineWidth', 2);
grid on;
xlabel('Time (s)');
ylabel('Amplitude');
title('Fig 2: Cosine Wave / ACE079BCT013 / Aviskar Poudel');

subplot(2,2,3);
plot(t, y3, 'r', 'LineWidth', 2);
grid on;
xlabel('Time (s)');
ylabel('Amplitude');
title('Fig 3: Square Wave / ACE079BCT013 / Aviskar Poudel');

subplot(2,2,4);
plot(t, y4, 'b', 'LineWidth', 2);
grid on;
xlabel('Time (s)');
ylabel('Amplitude');
title('Fig 4: Sawtooth Wave / ACE079BCT013 / Aviskar Poudel');

set(gcf,'Color','w');