% H9P1
%
% Data Science class - CU MECE E4520 - FA24
clear; close all
% Preparatory steps
xi = linspace(-10,10,400);
t = linspace(0,15,200);
dt = t(2)-t(1);
[xgrid,T] = meshgrid(xi,t);
%
% f1 = xgrid.*exp(4i*T); % x * [cos(4T) + i.sin(4T)]
% f2 = xgrid.^3.*exp(6i*T)./100; % .01 * x^3 * [cos(6T)+i.sin(6T)]
% f = f1 + f2; % sum of 2 spatiotemporal fcns (hide f1&f2 - deal with f)
% X = f'; % Matrix of snapshots in time - ea. snapshot is a column
%%

% Modify spatiotemporal functions
f1 = xgrid .* exp(2i * T);        % Adjusted frequency: 2 instead of 4
f2 = xgrid.^2 .* exp(8i * T) / 50; % Adjusted frequency: 8 instead of 6
f = f1 + f2; % Sum of modified spatiotemporal functions
X = f'; % Matrix of snapshots in time - each snapshot is a column

%%
%
% Plot f1, f2, f
figure(1);
subplot(221) % first subplot 1 out of 4 (1o4)
surf(real(f1)); title ('f1'); xlabel('x');ylabel('t'); grid
shading interp; colormap(gray); %view(-20,60);
subplot(222); surf(real(f2)); % 2nd subplot out of 4 (2o4)
xlabel('x'); ylabel('t'); title('f2');
shading interp; colormap(gray); %view(-20,60);
% 3rd subplot (3o4)
subplot(223) %
surf(real(f)); xlabel('space (x)'); ylabel('time (t)');
shading interp; colormap(gray); title('f (=f1+f2)'); %view(-20,60);
%
% Now, let's reconstruct f using Dynamic (spatial & temporal) Modes
% Kick off DMD (dynamic mode decomposition) alg. in Steps 0 through 4.
% define X1 & its time shifted version (STEP 0)
X1 = X(:,1:end-1);
X2 = X(:,2:end);
% svd of X1 (STEP 1)
r = 2; % only 2 significant singular values - see figure(2) 
[U,S,V] = svd(X1,'econ');
Ur = U(:,1:r);
Sr = S(1:r,1:r);
Vr = V(:,1:r);
figure(2); semilogy(diag(S),'k*'); title('Singular Values'); grid
% Eigendecomposition of reduced A (STEP 2)
Atilde = Ur'*X2*Vr/Sr;
[W,L] = eig(Atilde); % eigendecomposition of reduced A
Phi = X2*(Vr/Sr)*W; % spatial modes
% eigvals (freqs of temporal part) (STEP 3)
lamda = diag(L);
om = log(lamda)/dt;
% Init. Conds.
x1 = X1(:,1); % IC
b = Phi\x1; % transformed IC (into b) - project IC unto eigvec space
% Reconstruct (STEP 4)
y = zeros(r,length(t));
for i = 1:length(t)
    y(:,i) = b.*exp(om*t(i)); % reconstructed temporal part
end
xdmd = Phi*y; % Phi:spatial part, y:temporal part
figure(1); subplot(224) % (4o4)
surf(real(xdmd'));
shading interp; colormap(gray); %view(-20,60);
xlabel('x'); ylabel('t'); title('DMD Reconstructed f');
whos
% end of assignment but let's plot modes anyway..
% first, however, let's do pca via svd
% [u,s,v] = svd(X);
% pc1 = u(:,1);
% pc2 = u(:,2);
% time_evol_pc1 = v(:,1);
% time_evol_pc2 = v(:,2);
% Now, fast ICA (not in reg. matlab)
%[IC,ICt,~] = fastica(real(X)');
%IC1 = IC(1,:);
%IC2 = IC(2,:);
%time_evol_ic1 = ICt(:,1);
%time_evol_ic2 = ICt(:,2);
% Plot figure(3)  <<------------
figure(3); subplot(221)
plot(t,real(y(1,:))); grid; %hold on; plot(t,time_evol_pc1,'k');
title('Temporal Mode 1'); % close to time part of f1 (recall om=2*pi*f)
%plot(time_evol_ic1,'r');
subplot(222)
plot(t,real(y(2,:))); grid; %hold on; plot(t,time_evol_pc2,'k');
title('Temporal Mode 2'); % close to time part of f2
%plot(time_evol_ic2,'r');
subplot(223)
plot(xi,real(Phi(:,1))); grid; %hold on; plot(xi,pc1,'k'); %plot(IC1,'r');
title('Spatial Mode 1');
subplot(224); % close to spatial part of f1 (x:linear)
plot(xi,real(Phi(:,2))); grid; %hold on, plot(xi,pc2,'k'); %plot(IC2,'r');
title('Spatial Mode 2'); % close to spatial part of f2 (x^3:cubic)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
