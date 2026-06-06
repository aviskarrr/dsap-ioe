clc;
clear;
close all;

A = 5;
f = 3;
t = 0:0.02:1;  


y1 = A * sin(2*pi*f*t);
y2 = A * cos(2*pi*f*t);
y3 = A * square(2*pi*f*t, 50);
y4 = A * sawtooth(2*pi*f*t, 0.5);

figure;

subplot(2,2,1);
stem(t, y1, 'g', 'LineWidth', 1.5);
grid on;
title('Fig 1: Sine Wave / ACE079BCT013 / Aviskar Poudel');
xlabel('n (samples)');
ylabel('Amplitude');

subplot(2,2,2);
stem(t, y2, 'g', 'LineWidth', 1.5);
grid on;
title('Fig 2: Cosine Wave / ACE079BCT013 / Aviskar Poudel');
xlabel('n (samples)');
ylabel('Amplitude');

subplot(2,2,3);
stem(t, y3, 'r', 'LineWidth', 1.5);
grid on;
title('Fig 3: Square Wave / ACE079BCT013 / Aviskar Poudel');
xlabel('n (samples)');
ylabel('Amplitude');

subplot(2,2,4);
stem(t, y4, 'b', 'LineWidth', 1.5);
grid on;
title('Fig 4: Sawtooth Wave / ACE079BCT013 / Aviskar Poudel');
xlabel('n (samples)');
ylabel('Amplitude');

set(gcf,'Color','w');