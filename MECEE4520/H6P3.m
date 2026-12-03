% Anson Chan DataScienceFA24 H6
clear; close all; clc;
freq=2;Ts=1/freq;
G=tf(1,[1 -1],Ts);
figure(1)
pzmap(G)
grid on
k = 0:Ts:20;
w = randn(size(k)); 
y = lsim(G, w, k);
figure (2)
stem(k, y, 'filled');
title('Response');
xlabel('Input');
ylabel('Output');
grid on;