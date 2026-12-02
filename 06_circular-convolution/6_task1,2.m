clc;
clear all;
close all;
% TASK 1
x = input('Enter Sequence 1: ');
h = input('Enter Sequence 2: ');
% Defining variables to check their lengths
N = length(x);
M = length(h);
% Zero padding
if N > M
    L = N;
    h = [h zeros(1, N-M)];
elseif M > N
    L = M;
    x = [x zeros(1, M-N)];
else 
    L = M;
end

% Circular convolution using cconv
y = cconv(x, h, L);

% Plot Task 1
subplot(2,1,1);
stem(y);
title("Circular Convolution using cconv");
xlabel('n');
ylabel('Amplitude');

% TASK 2: Using DFT/FFT method
X = fft(x);
H = fft(h);
P = X .* H;
y_dft = ifft(P);

% Plot Task 2
subplot(2,1,2);
stem(real(y_dft));  % Use real part to avoid small imaginary errors
title("Circular Convolution using DFT (FFT/IFFT)");
xlabel('n');
ylabel('Amplitude');
