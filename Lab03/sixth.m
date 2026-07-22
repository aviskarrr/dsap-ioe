n = 0:15;
h = (0.7).^n;
x = ones(1, 16);   % u[n]

y = conv(x, h);

figure;
subplot(3,1,1); stem(n, x, 'filled'); title('x[n] = u[n] | Aviskar Poudel | ACE079BCT013'); grid on;
subplot(3,1,2); stem(n, h, 'filled'); title('h[n] = 0.7^n u[n] | Aviskar Poudel | ACE079BCT013'); grid on;
subplot(3,1,3); stem(0:length(y)-1, y, 'filled'); title('y[n] = x*h | Aviskar Poudel | ACE079BCT013'); grid on;