clc;
close all;

% Generation of Sine Wave
fd = 1/50;   % frequency of sine wave (0.02 Hz)
n = 100;     % number of samples
N = 0:99;    % sample indices
x = sin(2*pi*fd*N);  % generation of sine wave

% Correlation of Sine Wave
rxx = xcorr(x);       % auto-correlation of the sine wave
m = -(n-1):(n-1);     % symmetric lags from -99 to 99 (total 199 elements)
subplot(2,2,1); 
stem(N, x);           % plot the original sine wave
title('Original Sine Wave');

subplot(2,2,2);
stem(m, rxx);         % plot the auto-correlation of the sine wave
title('correlation of Sine Wave');

% Manually Adding Noise to the Sine Wave
SNR = 15;             % desired SNR in dB
signal_power = var(x);  % power of the original sine wave signal
noise_power = signal_power / (10^(SNR/10));  % calculate noise power based on SNR
noise = sqrt(noise_power) * randn(size(x));  % generate Gaussian noise
w = x + noise;        % noisy signal

% Plot the Noisy Signal
subplot(2,2,3); 
stem(N, w);           % plot the noisy signal
title('Sine Wave with AWGN');

% Correlation of the Noisy Signal
rxw = xcorr(w);       % auto-correlation of the noisy signal
subplot(2,2,4);
stem(m, rxw);         % plot the auto-correlation of the noisy signal
title('correlation of Noisy Signal');

