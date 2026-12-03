clear;close all;clc;
% Anson Chan
% MECEE4520
% Oct 28th, 2024

load dryer2;
sampRate=.08;
t=(0:length(u2)-1).*sampRate;
figure (1)
subplot(2,1,1)
plot(t,u2)
title('u2')
xlabel('Time (s)')
ylabel('u2')
subplot(2,1,2)
plot(t,y2)
title('y2')
xlabel('Time (s)')
ylabel('y2')
%%
ud=detrend(u2);
yd=detrend(y2);
figure (2)
subplot(2,1,1)
plot(t,ud)
title('ud')
xlabel('Time (s)')
ylabel('ud')
subplot(2,1,2)
plot(t,yd)
title('yd')
xlabel('Time (s)')
ylabel('yd')
%%
ude=ud(1:500);
yde=yd(1:500);
udv=ud(501:end);
ydv=yd(501:end);

figure (3)
%y is temp, u is power
subplot(2,1,1)
plot(t(1:length(ude)),ude,'r')
ylabel('Power')
xlabel('Time (s)')
hold on
subplot(2,1,1)
plot(t(length(ude)+1:end),udv,'g')
subplot(2,1,1)
plot(t,ud+5,'b')
hold off
subplot(2,1,2)
plot(t(1:length(yde)),yde,'r')
ylabel('Temp')
xlabel('Time (s)')
hold on
subplot(2,1,2)
plot(t(length(ude)+1:end),ydv,'g')
plot(t,yd+5,'b')