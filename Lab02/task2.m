clc; clear all; close all;

[d1,n] = impseq(-2,-5,5);   % delta(n+2)
[d2,n] = impseq(4,-5,5);    % delta(n-4)

x = 2*d1 - d2;

stem(n,x,'filled');
hold on;

% Mark non-zero samples
% stem(-2,2,'r','filled');
% stem(4,-1,'r','filled');
% 
% text(-2,2.2,'(-2,2)');
% text(4,-0.8,'(4,-1)');

xlabel('n');
ylabel('Amplitude');
title('Aviskar Poudel (ACE079BCT013) | x(n) = 2\delta(n+2) - \delta(n-4)');
grid on;