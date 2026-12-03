clear;close all;clc;
% Anson Chan
% MECEE4520
% Sep 24, 2024

%% Question 1
clear;close all;clc;
A=imread('selfie.jpg');
X = double(rgb2gray(A));
colormap gray
nr = size(X,1); nc = size(X,2);
close all
[U,S,V] = svd(X);
i = 0; figure;
for r = [1 4 14 20 30 40] % 1 is bogus here
    i = i + 1;
    Xapprox = U(:,1:r)*S(1:r,1:r)*V(:,1:r)';
    if i == 1
        subplot(321);
        imagesc(X); colormap gray
        title('Original Image');
    else
        subplot(3,2,i);
        imagesc(Xapprox); colormap gray
        title(['r = ',num2str(r)]);
    end
end
figure;
r = 1:1100;
semilogy(r,S(r,r),'.')
grid on;
title('Singular Values vs. r')

%% Question 2
clear;close all;clc;
status=readtable('ovariancancer_grp.csv');
data=readcell('ovariancancer_obs.csv');
data=cell2mat(data);
[U,S,V]=svd(data,"econ");
for i=1:size(data)
    x=V(:,1)*data(i,:);
    y=V(:,2)*data(i,:);
    z=V(:,3)*data(i,:);
end
plot3(x,y,z,'rx')

%% Question 3
clear;close all;clc;
A = [91 82 82;74 84 90;90 90 90;71 91 87;78 86 93; 88 78 94];
deA=A-mean(A); %de-mean
covA=(deA'*deA)/(length(A(:,1))-1);
[V,d]=eig(covA); %d is eigen values, V is the eigen vectors
d=diag(d);
redDim=deA*V(:,2:3); %matches with score
redDim=flip(redDim,2);
redDim(:,1)=redDim(:,1)*-1;
% Ensure that code matches PCA
[V1, score, S2]=pca(deA);
redDim
score