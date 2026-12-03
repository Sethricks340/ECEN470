% Problem 6.43 
% 
% For the open-loop system KG(s) = K(s+1) / (s^2 (s+10)^2 )
% determine the value of K that will yield PM >= 30 degrees and the maximum
% possible closed-loop bandwidth. Use MATLAB to find the bandwidth.

s = tf('s');
K = 53.9;
G = ( K * (s+1) ) / (s^2 * (s+10)^2 );

[GM, PM] = margin(G);

clf;
figure(1);
bode(G);
title(sprintf('Bode Diagram | GM = %.2f dB, PM = %.2f deg', GM, PM));