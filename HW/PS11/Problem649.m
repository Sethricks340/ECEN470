% Problem 6.49
% 
% The inverted pendulum has TF: G(s) = K / (s * (s / 5 + 1) * (s / 50 + 1))
% (i) The steady-state error to a unit-ramp input reference input is less
% than 0.01
% (ii) For the dominant closed-loop poles, the damping ratio PM >= 40
% degrees

s = tf('s');
K = 1; 
G = K / (s * (s / 5 + 1) * (s / 50 + 1));

a = 100;
TI = 10;

Dlag = a * (TI * s + 1) / (a * TI * s + 1);

[GM, PM, Wcg, Wcp] = margin(G * Dlag);

figure(2);
clf;
bode(Dlag * G);
title(sprintf('Bode Diagram | GM = %.2f dB, PM = %.2f deg', GM, PM));