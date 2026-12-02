clc;
close all;

% Generation of Sine Wave
fd1 = 1/50;
fd2 = 1/40;
% frequency of sine wave (0.02 Hz)
n = 100;     % number of samples
N = 0:99;    % sample indices
x = sin(2*pi*fd*N);  % generation of sine wave

% Correlation of Sine Wave
rxx = xcorr(x);       % auto-correlation of the sine wave
m = -(n-1):(n-1);     % symmetric lags from -99 to 99 (total 199 elements)
subplot(2,2,1); 
stem(N, x);           % plot the original sine wave
title('X Wave');

subplot(2,2,2);
stem(m, rxx);         % plot the auto-correlation of the sine wave
title('correlation of X Wave');

y = (4*sin(2*pi*fd1*N)) + (6*sin(2*pi*fd2*N));  % generation of sine wave

% Correlation of Sine Wave
rxy = xcorr(y);       % auto-correlation of the sine wave
m = -(n-1):(n-1);     % symmetric lags from -99 to 99 (total 199 elements)
subplot(2,2,3); 
stem(N, y);           % plot the original sine wave
title('Y Wave');

subplot(2,2,4);
stem(m, rxy);         % plot the auto-correlation of the sine wave
title('correlation of Y Wave');
