clear;close all;clc;
% Anson Chan
% MECEE4520
% Oct 16th, 2024

%% Question 1
clear;close all;clc;
data=load('H5P1.mat');
inputMag=5;
H=tf(data.y(1:2)',data.t(1:2)',1/inputMag);

%% Question 2
clear;close all;clc;
data=load('H5P2.mat');
Freq=50;
figure(1)
stem(data.t,data.y,"filled")
title('Stem Plot')
xlabel('Time')
ylabel('y(t)')

H=tf(data.y(1:4)',data.t(1:4)',1/Freq);

G=d2c(H,'zoh');

%% Question 4
clear;close all;clc;
samp=10;

H=tf([3,2],[1,0.2,-0.4],1/samp);
figure (1)
pzmap(H)
grid on
figure (2)
stem(step(H))
grid on
title('Stem of Step Response')

dcgain(H)