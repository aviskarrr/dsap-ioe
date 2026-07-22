x = [1 2 1];
h1 = [1 -1];
h2 = [2 1];

y_left = conv(x, h1 + h2);
y_right = conv(x, h1) + conv(x, h2);

figure;
stem(y_left, 'o'); hold on;
stem(y_right, 'x');
grid on; legend('LHS: conv(x, h1+h2)', 'RHS: conv(x,h1)+conv(x,h2)');
title('Distributive Property | Aviskar Poudel | ACE079BCT013'); xlabel('n'); ylabel('Amplitude');