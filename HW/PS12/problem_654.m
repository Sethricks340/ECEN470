% Problem 6.54
% 
% Consider a satellite attitude control system w/ G(s) = 0.05 (s + 25) / (s^2 * (s^2 + 0.1 * s + 4))
% amplitude-stabilize the system using lead compensation so that CM >= 2 (6
% dB) and PM >= 45 degrees, keeping bandwidth as high as possible with a
% single lead. 

s = tf('s');
K = 0.02; 
G = 0.05 * (s + 25) / (s^2 * (s^2 + 0.1 * s + 4));

wmax = 0.22;
phi = 55;
a = (1 - sind(phi))/(1 + sind(phi))
Td = 1/(wmax * sqrt(a))
Dc = (K * (Td*s + 1)) / (a * Td * s + 1);

clf;
figure(1);
% [GM, PM, Wcg, Wcp] = margin(G);
% [GM, PM, Wcg, Wcp] = margin(K * G);
[GM, PM, Wcg, Wcp] = margin(Dc * G);
% bode(G);
% bode(K * G);
bode(Dc * G);
title(sprintf('Bode Diagram | GM = %.2f, PM = %.2f deg, wmax = %.2f', GM, PM, Wcp));