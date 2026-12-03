clear;close all;clc;
% Anson Chan
% MECEE4520
% Oct 28th, 2024
load dryer2;
na=3;
nb=1;
nk=1;
ud=detrend(u2);
yd=detrend(y2);
ude=ud(1:500);
yde=yd(1:500);
udv=ud(501:end);
ydv=yd(501:end);
sys=arx(ude,yde,[na nb nk])
theta=[sys.A sys.B]'
