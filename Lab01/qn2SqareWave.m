clc;
clear;
close all;
A = 5;
f = 5;
t = 0:0.02:1;

y3 = A * square(2*pi*f*t, 20);
y4 = A * square(2*pi*f*t, 50);
y5 = A * square(2*pi*f*t, 90);


figure;


subplot(3,1,1);
plot(t,y3,'k','LineWidth',2);
grid on;
title('Cont. Square / ACE079BCT013 / Aviskar Poudel');
xlabel('Time (s)'); 
ylabel('Amp');


subplot(3,1,2);
plot(t,y4,'k','LineWidth',2);
grid on;
title('Cont. Square / ACE079BCT013 / Aviskar Poudel');
xlabel('Time (s)'); 
ylabel('Amp');


subplot(3,1,3);
plot(t,y5,'k','LineWidth',2);
grid on;
title('Cont. Square / ACE079BCT013 / Aviskar Poudel');
xlabel('Time (s)'); 
ylabel('Amp');
