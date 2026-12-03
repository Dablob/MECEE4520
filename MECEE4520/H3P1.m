% H3P1
%% Question 3

% fft example - Data Science class (MECE E4520) FA24 - Lect3 & H3
% N.Chbat - modf'd Sep2024
close all;clear;clc
Ts = 0.001; % sampling period
Fs = 1/Ts; % sampling frequency (in Hz)
len = 1000; % length of signal, say 1000 points
t = (0:len-1)*Ts; % time sig so it'll be of length 100 even
% generate signal so to analyze it later
% freq(rad/s) = 2*pi*freq(Hz), say now we have:
a = cos(2*pi*20*t); % sinusoid w/ ampl 1 and freq 20Hz
b = sin(2*pi*30*t); % sinusoid w/ ampl 1 and freq 30Hz
noise = 0.5*cos(2*pi*200*t); % noise w/ ampl 0.5 and hi freq 200Hz
f = a + b + noise; %2*randn(size(t)); % w/ noise added
figure; % plot f then forget how it was made
subplot(411); plot(t,a),title('a..'); grid
subplot(412); plot(t,b),title('b..'); grid
subplot(413); plot(t,noise),title('noise..'); grid
subplot(414); plot(t,f),title('f..'); grid
% 
f_tr = fft(f); % Fourier transform of the fcn(sig) f
f_tr = abs(f_tr/len);
freq_axis = 0:Fs/2; lf = length(freq_axis);
figure(2); plot(freq_axis,f_tr(1:lf)); grid
title('FFT plot (of f)..');
% Reconstruct signal using ifft (inverse fast fourier transform)
f_itr = ifft(f_tr);
figure(3); plot(t,len*f_itr); title('Sig reconst using ifft..'); grid
%
% Now, let's reconstruc signal without ifft - READ from fft plot
f_reconst1 = 2*0.5*cos(2*pi*20*t); % 0.5 from fft plot - Fourier coef 
f_reconst2 = 2*0.5*cos(2*pi*30*t); % 0.5 also fft plot - Four. coef*cosine
f_reconst3 = 2*0.25*cos(2*pi*200*t); % 0.25 from the fft plot
f_reconst = f_reconst1 + f_reconst2 + f_reconst3;
figure(4); subplot(411); plot(t,f_reconst1); grid; title('a\_reconst..');
subplot(412); plot(t,f_reconst2); grid; title('b\_reconst..');
subplot(413); plot(t,f_reconst3); grid; title('noise\_reconst..');
subplot(414); plot(t,f_reconst); grid
title("Sig reconst from adding upper sigs"); 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% Question 3
close all;clear;clc
t=0:.1:10;
t2=4*t;
f=(1-exp(-t))+0.25*(1-exp(-t2));
figure (1)
hold on
grid on
plot(t,f)
xlabel('time')
ylabel('magnitude')
title('ODE Response')
hold off