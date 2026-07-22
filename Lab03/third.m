y1 = conv(x, h);
y2 = conv(h, x);

if max(abs(y1 - y2)) < 1e-12
    disp('Commutative property verified: x*h = h*x');
else
    disp('Mismatch found!');
end

figure;
stem(ny, y1, 'o'); hold on;
stem(ny, y2, 'x');
grid on; legend('y1 = conv(x,h)', 'y2 = conv(h,x)');
title('Commutative Property | Aviskar Poudel | ACE079BCT013'); xlabel('n'); ylabel('Amplitude');