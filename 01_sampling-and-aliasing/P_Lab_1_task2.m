% Consider the given CT signal: x(t) = sin (2πFot). Suppose that F0 = 2 kHz and Fs = 50 kHz.
% i) Plot the signal x(n). What will be the discrete frequency fd of the signal x(n)?
% ii) Plot the signal y(n) created by taking the even numbered samples of x(n). Is this a sinusoidal signal?
% Why? If so, what is the frequency?



clc;
clear all;
close all;
n= 0 : 99;
F0 = 2 * 1000;
Fs = 50*1000;

% t = 0:1/Fs:0.2;
% x_t = sin(2 * pi * F0 * t);
% 
% figure;
% plot(t, x_t);

x_n = sin(2* pi*F0/Fs*n)
figure
stem(n ,x_n)
title('2000khz signal sampled at 50khz')
fprintf('The normalised frequnecy is (%.2f)', F0/Fs);

n_e = 0:2:99;
y_n = x_n(1:2:end)
figure
stem(n_e ,y_n)
title('Even Samples from x_n')

Fy = F0/2;
fprintf('The even signal frequnecy is (%.2f)', Fy);

