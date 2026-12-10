s = tf('s');
K = 0.4; 
G = (10 * K ) / (s * (s / 10 + 1) * (s / 100 + 1)^2);
[GM, PM, Wcg, Wcp] = margin(G);

rlocus(G);
grid on;

figure(2);
bode(G);
title(sprintf('Bode Diagram | GM = %.2f dB, PM = %.2f deg, wmax = %.2f', GM, PM, Wcp));