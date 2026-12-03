% HW6 P1
% Linear equation code bc i can’t copy and paste from the pdf
% Solving Linear eqns.
%AX = B % vectors or matrices or scalars
%m:rows - n:columns
%m=n, exact sol'n - what does sol'n mean
%m>n overdet'd sys - seek LS sol'n
%m<n undetermined sys - seek basic sol'n w/ at
%most m non-zero elements
%Applications: KVL, KCL, Stiffness, LS(model fit),...
clear; clc; close all;
a = [1 1 1; 1 2 3; 1 3 6]; u = [3 1 4]';
x = a\u %ax = u
x = pinv(a)*u
b = [8 1 6; 3 5 7; 4 9 2];
a\b %both square and same size
t=[0 0.3 0.8 1.1 1.6 2.3];
y=[0.82 0.72 0.63 0.6 0.55 0.5]';
E = [1 1 1 1 1 1;1 0.74 0.45 0.33 0.2 0.1]';
c=E\y;

figure (1)
plot (t,y,'o')
figure (2)
hold on
plot (t,y,'g')
tt=(0:0.1:2.5)';
yy=[ones(size(tt)) exp(-tt)]'.*c;
plot(tt,yy,'c')