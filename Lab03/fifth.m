% Case 1: equal lengths
x = ones(1,6);   % n=0..5
h1 = ones(1,6);  % n=0..5
y1 = conv(x, h1);

% Case 2: unequal lengths
h2 = ones(1,3);  % n=0..2
y2 = conv(x, h2);

figure;
subplot(4,1,1); stem(x); title('x[n] | Aviskar Poudel | ACE079BCT013'); grid on;
subplot(4,1,2); stem(h1); title('h[n] (len 6) | Aviskar Poudel | ACE079BCT013'); grid on;
subplot(4,1,3); stem(y1); title('y = conv (Triangle) | Aviskar Poudel | ACE079BCT013'); grid on;
subplot(4,1,4); stem(y2); title('y = conv (Trapezoid, h len 3) | Aviskar Poudel | ACE079BCT013'); grid on;