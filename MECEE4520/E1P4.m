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