% Problem 6.46
% 
% For the G(s) = 5 / (s * (s+1) * (s / 5 + 1) )
% Use Bode plot sketches to design a lead compensation Dc(s) with unity DC
% gain so that PM >= 40 degrees. 
% Verify w/ MATLAB. What is bandwidth?

s = tf('s');
K = 1; % must stay 1
G = 5 / (s * (s+1) * (s / 5 + 1) );
[GM, PM, Wcg, Wcp] = margin(G);

% wmax = Wcp;
wmax = 4.3;
phi = 60;
a = (1 - sind(phi))/(1 + sind(phi));
Td = 1/(wmax * sqrt(a));
Dc = (K * (Td*s + 1)) / (a * Td * s + 1);

clf;
figure(1);
bode(G);
title(sprintf('Bode Diagram | GM = %.2f dB, PM = %.2f deg, wmax = %.2f', GM, PM, Wcp));

T = feedback(Dc * G, 1);
wbw = bandwidth(T);
[GMc, PMc, Wcgc, Wcpc] = margin(Dc * G);
figure(2);
bode(Dc* G);
title(sprintf('Bode Diagram | GM = %.2f dB, PM = %.2f deg, wmax = %.2f, bandwidth = %.2f', GMc, PMc, Wcpc, wbw));
sprintf('Td = %.2f, alpha = %.2f', Td, a)