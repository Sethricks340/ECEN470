% Problem 6.51
% 
% A DC motor with a negligible armature inductance is to be used in a
% position control system. Its open-loop TF is given by: G(s) = 50 / (s * (s / 5 + 1))
%
% Use Bode plot to design compensator so closed loop:
% (i) ess to unit ramp less than 1200
% (ii) unit-step response overshoot less than 20%
% (iii) bandwidth of compensated is no less than uncompensated 

%% Uncompensated System
s = tf('s');
G = 50 / (s * (s / 5 + 1));
[GM, PM, Wcg, Wcp] = margin(G);

figure(1);
bode(G);
title(sprintf('Uncompensated Bode Diagram | GM = %.2f dB, PM = %.2f deg', GM, PM));

T = feedback(G, 1);
info = stepinfo(T);
os_percent = info.Overshoot;
figure(2);
step(T);
grid on;
title(sprintf('Uncompensated Unit Step Response| Mp = %.2f%%', os_percent));

%% Compensated System

% lead compensator
K = 1; 
wmax = 15;
phi = 75;
a = (1 - sind(phi))/(1 + sind(phi));
Td = 1/(wmax * sqrt(a));
Dc = (K * (Td*s + 1)) / (a * Td * s + 1);
[GMc, PMc, Wcgc, Wcpc] = margin(G * Dc);

figure(3);
bode(G * Dc);
title(sprintf('Compensated Bode Diagram | GM = %.2f dB, PM = %.2f deg, wmax = %.2f', GMc, PMc, Wcpc));



% lag compensator (assuming that there is a typo, ess < 1/200)
b = 5; 
figure(5);
bode(b * G);
title(sprintf('Bode Diagram with only K | GM = %.2f dB, PM = %.2f deg', GM, PM));

TI = 0.286;

Dlag = b * (TI * s + 1) / (b * TI * s + 1);

[GM, PM, Wcg, Wcp] = margin(G * Dlag);

figure(6);
bode(G * Dlag * Dc);
title(sprintf('Bode Diagram of Completed| GM = %.2f dB, PM = %.2f deg', GM, PM));

Tc = feedback(G*Dc*Dlag, 1);
info = stepinfo(Tc);
os_percentc = info.Overshoot;
figure(7);
step(Tc);
grid on;
title(sprintf('Compensated Unit Step Response| Mp = %.2f%%', os_percentc));


sprintf('Dc = (%.2f * (%.2f*s + 1)) / (%.2f * %.2f * s + 1)', K, Td, a, Td)
sprintf('Dlag = %.2f * (%.2f * s + 1) / (%.2f * %.2f * s + 1)', b, TI, b, TI)

