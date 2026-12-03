% H7P1
%
% Program to find sol'n using SD with a 3 pt-quadratic Line Search
% Data Science class FA24 (MECE E4520); SD: Steepest Descent
% CU - MECE - N.Chbat Oct 2024
clear; close all;
% Objective Function (say, known)
function f = ObjFcn(x,y) % x is theta(1), y is theta(2)
         f = 3*x.^2 + 4*y.^2;
end
% Contour plot
x = -50:0.1:50;
y = x';
f = ObjFcn(x,y); 
figure; mesh(x,y,f); grid on; title('Surf of ObjFcn f(x,y) = 2x^2+3y^2')
xlabel('x'); ylabel('y'); zlabel('ObjFcn');
figure; contour(x,y,f); grid on
title('Contour plot of Obj Fcn f(x,y) = 2x^2 + 3y^2');
xlabel('x'); ylabel('y'); hold on
%
% SD
% Initialize
etainit = 10; xinit = -20; yinit = 20; % can chg init design vetcor
thetanow = [xinit yinit]'; desvar = [xinit yinit]; %init design vec
for k = 1:40
    g = [4*thetanow(1) 6*thetanow(2)]'; % gradient(f);
    d = -g; eta = etainit/2, k, d
    X1 = eta; X2 = eta-eta/2; X3 = eta+eta/2;
    thetanew1 = thetanow + X1*d;
    thetanew2 = thetanow + X2*d;
    thetanew3 = thetanow + X3*d;
    F1 = ObjFcn(thetanew1(1),thetanew1(2));
    F2 = ObjFcn(thetanew2(1),thetanew2(2));
    F3 = ObjFcn(thetanew3(1),thetanew3(2));
    eta = quadratic3pt_LS(X1,X2,X3,F1,F2,F3)
    thetanext = thetanow + eta*d % SD w/ LS(line search)
    %%% Newton-Raphson
    H = [4 0;0 6]; iH = inv(H); % H:Hessian, i:inverse
    thetanext = thetanow + iH*d; % Newton Step (no LS nec.)
    if k == 1, plot(thetanow(1),thetanow(2),'*g'); end % beginning
    %plot(thetanext(1),thetanext(2),'.b'); 
    hold on;
    desvar = [desvar; thetanext']; % design vars vector
    if (norm(g) <= 1e-3 && abs(ObjFcn(thetanext(1),thetanext(2))) < 0.1)...
            || k >= length(x), break; end % stopping criterion
    %
    thetanow = thetanext;
end
%keyboard
figure(2); plot(desvar(:,1),desvar(:,2),'k.-');
plot(thetanext(1),thetanext(2),'*r'); % final point   
xlim = ([-xinit xinit]); ylim = ([-yinit yinit]);
figure(1); hold on; if k == 1, plot(thetanow(1),thetanow(2),'*g'); end
plot(desvar(:,1),desvar(:,2),'c.-');
plot(thetanext(1),thetanext(2),'*r'); % final point 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ansCheck=[roots([3 0 0]);roots([4 0 0])];