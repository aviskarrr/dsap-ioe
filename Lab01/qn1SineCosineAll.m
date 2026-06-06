clc;
clear;
close all;
A = 5;
f = 3;
t = 0:0.02:1;
%n = 0:1/12:1;

y1 = A * sin(2*pi*f*t);
y2 = A * cos(2*pi*f*t);
y3 = A * square(2*pi*f*t, 50);
y4 = A * sawtooth(2*pi*f*t, 0.5);


figure;


%cont
subplot(2,2,1);
plot(t,y1,'g','LineWidth',2);
grid on;
title('Cont Sine / ACE079BCT013 / Aviskar Poudel');
xlabel('Time (s)'); 
ylabel('Amp');

subplot(2,2,2);
plot(t,y2,'r','LineWidth',2);
grid on;
title('Cont Cosine / ACE079BCT013 / Aviskar Poudel');
xlabel('Time (s)'); ylabel('Amp');

% subplot(2,4,3);
% plot(t,y3,'r','LineWidth',2);
% grid on;
% title('Cont Square / ACE079BCT013 / Aviskar Poudel');
% xlabel('Time (s)'); ylabel('Amp');
% 
% subplot(2,4,4);
% plot(t,y4,'b','LineWidth',2);
% grid on;
% title('Cont Sawtooth / ACE079BCT013 / Aviskar Poudel');
% xlabel('Time (s)'); ylabel('Amp');

%disc
subplot(2,2,3);
stem(t,y1,'g','filled','LineWidth',1.2);
grid on;
title('Disc Sine / ACE079BCT013 / Aviskar Poudel');
xlabel('n (samples)'); ylabel('Amp');

subplot(2,2,4);
stem(t,y2,'r','filled','LineWidth',1.2);
grid on;
title('Disc Cosine / ACE079BCT013 / Aviskar Poudel');
xlabel('n (samples)'); ylabel('Amp');

% subplot(2,4,7);
% stem(t,y3,'r','filled','LineWidth',1.2);
% grid on;
% title('Disc Square / ACE079BCT013 / Aviskar Poudel');
% xlabel('n (samples)'); ylabel('Amp');
% 
% subplot(2,4,8);
% stem(t,y4,'b','filled','LineWidth',1.2);
% grid on;
% title('Disc Sawtooth / ACE079BCT013 / Aviskar Poudel');
% xlabel('n (samples)'); ylabel('Amp');

set(gcf,'Color','w');