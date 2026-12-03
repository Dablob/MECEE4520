clear;close all;clc;

t=0:.1:99.9;
y=sin(1.5*t);
y(501:511)=0;
figure(1)
plot(t,y)
title('t V. y')
xlabel('t')
ylabel('y')

figure(2)
C = cwt(y, 1:50, 'db4', 'plot'); % the function is cwt

[c,l]= wavedec(y,5,'db4');

% reconstruct
A5=wrcoef('a',c,l,'db4',5);
D5=wrcoef('d',c,l,'db4',5);
D4=wrcoef('d',c,l,'db4',4);
D3=wrcoef('d',c,l,'db4',3);
D2=wrcoef('d',c,l,'db4',2);
D1=wrcoef('d',c,l,'db4',1);

met1=A5+D5+D4+D3+D2+D1;
figure (3)
subplot(1,2,1)
plot(t,y)
title('Noisy')
xlabel('Time')
ylabel('Y')
subplot(1,2,2)
plot(t,met1)
title('De-Noised')
xlabel('Time')
ylabel('Y')