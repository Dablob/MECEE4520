clear;close all;clc;
% Anson Chan
% MECEE4520
% Oct 16th, 2024

%% Question 1
clear;close all;clc;

Y = rand(1,100)*100;
X = 1:100;

mu=mean(Y);
sig=std(Y);
H = pdf('Normal',X,mu,sig);

figure (1)
plot(X,H)
title('pdf')
xlabel('X')
ylabel('Y')

%% Question 2
clear;close all;clc;
% Load data
status=readtable('ovariancancer_grp.csv');
data=readcell('ovariancancer_obs.csv');
data=cell2mat(data);

% Organize Data
vec1=data(:,909);
vec2=data(:,1591);

%Create gold standard
gold=[ones(1,121),zeros(1,95)];

% Column 909

% Find min, max, and range
min909=min(vec1);
max909=max(vec1);
range909=range(vec1);

% Find the number of steps there are in the iterations
tlength=length(min909:range909/1000:max909);

% Make arrays to hold values for each threshold
TP1=zeros(1,tlength);
FP1=zeros(1,tlength);
FN1=zeros(1,tlength);
TN1=zeros(1,tlength);
t1=1;

TPR1=[];
FPR1=[];
PPV1=[];
% Start from the minimum and go to the maximum with iterative steps of size
% range/1000
for thresh=min909:range909/1000:max909
    % Determine if any values correspond to the right gold standard and
    % threshold using if and ifelse
    for i=1:length(vec1)
        if gold(i)==1&&vec1(i)>=thresh
            TP1(t1)=TP1(t1)+1;
        elseif gold(i)==0&&vec1(i)>=thresh
            FP1(t1)=FP1(t1)+1;
        elseif gold(i)==1&&vec1(i)<thresh
            FN1(t1)=FN1(t1)+1;
        elseif gold(i)==0&&vec1(i)<thresh
            TN1(t1)=TN1(t1)+1;
        end
    end
    TPR1(t1)=TP1(t1)/(TP1(t1)+FN1(t1));
    FPR1(t1)=1-(TN1(t1)/(TN1(t1)+FP1(t1)));
    PPV1(t1)=TP1(t1)/(TP1(t1)+FP1(t1));
    t1=t1+1;
end

aUnd1=trapz(TPR1,FPR1);
% The knee point finds where the curve levels off
kneeP1=max(TPR1-FPR1);

% For Column 1591
min1591=min(vec1);
max1591=max(vec1);
range1591=range(vec1);

tlength=length(min1591:range1591/1000:max1591);
TP2=zeros(1,tlength);
FP2=zeros(1,tlength);
FN2=zeros(1,tlength);
TN2=zeros(1,tlength);
t2=1;

TPR2=[];
FPR2=[];
PPV2=[];
for thresh=min1591:range1591/1000:max1591
    for i=1:length(vec2)
        if gold(i)==1&&vec2(i)>=thresh
            TP2(t2)=TP2(t2)+1;
        elseif gold(i)==0&&vec2(i)>=thresh
            FP2(t2)=FP2(t2)+1;
        elseif gold(i)==1&&vec2(i)<thresh
            FN2(t2)=FN2(t2)+1;
        elseif gold(i)==0&&vec2(i)<thresh
            TN2(t2)=TN2(t2)+1;
        end
    end
    TPR2(t2)=TP2(t2)/(TP2(t2)+FN2(t2));
    FPR2(t2)=1-(TN2(t2)/(TN2(t2)+FP2(t2)));
    PPV2(t2)=TP2(t2)/(TP2(t2)+FP2(t2));
    t2=t2+1;
end

aUnd2=trapz(TPR2,FPR2);
kneeP2=max(TPR2-FPR2);

figure(1)
hold on
plot(TPR1,FPR1)
title('ROC Curve Col 909 and 1591')
xlabel('TPR')
ylabel('FPR')
plot(TPR2,FPR2)
legend('909','1591')

%% Question 3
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
met2=waverec(c,l,'db4');
figure(3)
hold on
subplot(1,2,1)
plot(t,met1)
title('Method 1 (wrcoef)')
xlabel('t')
ylabel('sin(1.5*t)')
subplot(1,2,2)
plot(t,met2)
title('Method 2 (waverec)')
xlabel('t')
ylabel('sin(1.5*t)')

figure (4)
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

%% 
clear;close all;clc;
t=0:.1:99.9;
freq=10;
y=sin(1.5*t);
y(501:511)=0;
[c,l]= wavedec(y,5,'db4');

A5=wrcoef('a',c,l,'db4',5);

figure(1)
plot(t,A5)