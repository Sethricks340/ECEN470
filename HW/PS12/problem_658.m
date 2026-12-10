% Problem 6.58
% 
% Unity-feedback system: G(s) = 1 / (s * (s/20 + 1) * (s^2/100^2 + 0.5*s/100 + 1))

s = tf('s');
G = 1 / (s * (s/20 + 1) * (s^2/100^2 + 0.5*s/100 + 1));

% (a)
K = 30.6;
T = 1/20;
a = 1/5;
Dlead = K*(T * s + 1) / (a * T * s + 1);

[GM, PM, Wcg, Wcp] = margin(G * Dlead);

figure(1);
bode(G * Dlead);
title(sprintf('Bode Diagram | GM = %.2f dB, PM = %.2f deg', GM, PM));

figure(2);
b = 3.27;
TI = 0.097;
Dlag = b * (TI * s + 1) / (b * TI * s + 1);
bode(G * Dlead, G * Dlead * Dlag);
[GMd, PMd, Wcgd, Wcpd] = margin(G * Dlead * Dlag);
legend('Lead Compensated', 'Lead-Lag Compensated');
title(sprintf('Bode Diagram | GM = %.2f , PM = %.2f deg', GMd, PMd));
