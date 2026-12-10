% Problem 6.48
% 
% The inverted pendulum has TF: G(s) = 1 / (s^2 - 1)
% (a) Use Body plot to design lead compensator w/ PM = 30 degrees
% (b) Sketch root locus and correlate it with Bode plot
% (c) Could you obtain the frequency response experimentally?

s = tf('s');
K = 2; 
G = 1 / (s^2 - 1);
[GM, PM, Wcg, Wcp] = margin(G);

figure(1);
clf;
rlocus(G);
grid on;
title('Uncompensated Root Locus of G(s) = 1 / (s^2 - 1)');

% wmax = Wcp;
wmax = 2;
phi = 31.5;
a = (1 - sind(phi))/(1 + sind(phi));
Td = 1/(wmax * sqrt(a));
Dc = (K * (Td*s + 1)) / (a * Td * s + 1);

figure(2);
bode(G);
title(sprintf('Bode Diagram | GM = %.2f dB, PM = %.2f deg, wmax = %.2f', GM, PM, Wcp));

T = feedback(Dc * G, 1);
wbw = bandwidth(T);
[GMc, PMc, Wcgc, Wcpc] = margin(Dc * G);
figure(3);
bode(Dc* G);
title(sprintf('Bode Diagram | GM = %.2f dB, PM = %.2f deg, wmax = %.2f, bandwidth = %.2f', GMc, PMc, Wcpc, wbw));
sprintf('Td = %.2f, alpha = %.2f', Td, a)

figure(4);
rlocus(Dc* G);
grid on;
title('Root Locus of Dc(s) * G(s)');