clear;close all;clc;
% Anson Chan
% MECEE4520
% Oct 28th, 2024
load dryer2;
sampRate=.08;
t=(0:length(u2)-1).*sampRate;
na=3;
nb=1;
nk=0;
ud=detrend(u2);
yd=detrend(y2);
ude=ud(1:500);
yde=yd(1:500);
udv=ud(501:end);
ydv=yd(501:end);
sys=arx(ude,yde,[na nb nk]);
theta=[sys.A sys.B]';
for i=1+na:length(ude)
    y(i)=(sys.B.*ude(i))./(1+sys.A(1).*ude(i-na)+sys.A(2).*ude(i-na+1)+ ...
        sys.A(3).*ude(i-na+2)+sys.A(4).*ude(i))+1./(1+sys.A(1).* ...
        (yde(i-na)-ydv(i-na))+sys.A(2).*(yde(i-na+1)-yde(i-na+1))+ ...
        sys.A(3).*(yde(i-na+2)-ydv(i-na+2))+sys.A(4).*(yde(i)-ydv(i)));
end
figure (1)
plot(t(1:500),y)
hold on
plot(t(501:end),ydv,'g')
xlabel('Time (s)')
ylabel('Temp (C)')
title('na=3,nb=1')

na1=4;
nb1=4;
nk1=1;
sys1=arx(ude,yde,[na1 nb1 nk1]);
theta1=[sys1.A sys1.B]';
for i=1+na1:length(ude)
    y1(i)=(sys1.B(1)+sys1.B(2).*ude(i-na)+sys1.B(3).*ude(i-na+1)+ ...
        sys1.B(4).*ude(i-na+2)+sys1.B(5).*ude(i-na+3))./(1+sys1.A(2).* ...
        ude(i-na1)+sys1.A(3).*ude(i-na1+1)+sys1.A(4).*ude(i-na1+2)+ ...
        sys1.A(5).*ude(i))+1./(1+sys1.A(2).*(yde(i-na1)-ydv(i-na1))+ ...
        sys1.A(3).*(yde(i-na1+1)-yde(i-na1+1))+sys1.A(4).*(yde(i-na1+2)- ...
        ydv(i-na1+2))+sys1.A(5).*(yde(i)-ydv(i)));
end
figure (2)
subplot(2,1,1)
hold on
plot(t(1:500),y1)
plot(t(501:end),ydv,'g')
xlabel('Time (s)')
ylabel('Temp (C)')
title('na=nb=4')
subplot(2,1,2)
plot(t(1:500),y1'-ydv')
xlabel('Time(s)')
ylabel('Error')
title('Error graph')