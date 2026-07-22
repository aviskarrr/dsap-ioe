n = 0:3;
h = [0.5, 1, -0.5, 2];

delta = [1];              % unit impulse at n=0
y1 = conv(h, delta);       % should just return h itself

delta_shifted = [0 0 0 1]; % impulse at n=3
y2 = conv(h, delta_shifted);

figure;
subplot(3,1,1); stem(n, h, 'filled'); grid on; title('h[n] | Aviskar Poudel | ACE079BCT013');
subplot(3,1,2); stem(0:length(y1)-1, y1, 'filled'); grid on; title('h[n] * \delta[n] | Aviskar Poudel | ACE079BCT013');
subplot(3,1,3); stem(0:length(y2)-1, y2, 'filled'); grid on; title('h[n] * \delta[n-3] | Aviskar Poudel | ACE079BCT013');