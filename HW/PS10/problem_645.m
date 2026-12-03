% Problem 6.45
% 
% For the open-loop system KG(s) = 500,000 / (s * (s+10) * (s + 50) )
% Design lead compensation Pc(s) w/ unity DC gain so that PM >= 50 degrees,
% and wBW >= 20 rad / sec.
% Verify w/ MATLAB. What is bandwidth?

s = tf('s');
K = 0.2;
G = 50000 / (s * (s+10) * (s + 50) );
Td = 0.203;
a = 0.0295;
Dc = (K * (Td*s + 1)) / (a * Td * s + 1);

[GM, PM] = margin(G);

clf;
figure(1);
bode(G * Dc);
title(sprintf('Bode Diagram | GM = %.2f dB, PM = %.2f deg', GM, PM));