% Task signals assumed already computed:
% x1 (Task 5)
% x2 (Task 6)
% x  (Task 7)

[E1, P1] = energypower(x1);
[E2, P2] = energypower(x2);
[E3, P3] = energypower(x);

fprintf('--------------------------------------\n');
fprintf('Signal\t\tEnergy (E)\tPower (P)\n');
fprintf('--------------------------------------\n');
fprintf('Task 5\t\t%.4f\t\t%.4f\n', E1, P1);
fprintf('Task 6\t\t%.4f\t\t%.4f\n', E2, P2);
fprintf('Task 7\t\t%.4f\t\t%.4f\n', E3, P3);
fprintf('--------------------------------------\n');

n = 0:40;   % Task 7 range (adjust if needed)

energy_per_sample = abs(x).^2;

figure;
stem(n, energy_per_sample, 'filled');
xlabel('n');
ylabel('|x(n)|^2');
title('Aviskar Poudel (ACE079BCT013) | Energy Contribution per Sample (Task 7)');
grid on;



% Energy measures total signal strength over time.
% Power measures average energy per sample.
% Windowed signals have finite energy since they exist only in limited intervals.