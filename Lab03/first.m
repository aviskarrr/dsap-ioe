x = [1 2 3 4];
h = [2 1 2];

Nx = length(x);
Nh = length(h);
Ny = Nx + Nh - 1;

y_manual = zeros(1, Ny);

for n = 1:Ny              % index into output (1-based)
    for k = 1:Nx           % index into x (1-based)
        h_idx = n - k + 1; % corresponding index into h
        if h_idx >= 1 && h_idx <= Nh
            y_manual(n) = y_manual(n) + x(k) * h(h_idx);
        end
    end
end

y_built = conv(x, h);

figure;
subplot(2,1,1);
stem(y_manual, 'filled'); grid on;
title('Manual Convolution | Aviskar Poudel | ACE079BCT013'); xlabel('n'); ylabel('y[n]');

subplot(2,1,2);
stem(y_built, 'filled'); grid on;
title('conv() Result | Aviskar Poudel | ACE079BCT013'); xlabel('n'); ylabel('y[n]');