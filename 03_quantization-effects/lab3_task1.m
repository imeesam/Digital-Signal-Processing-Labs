clc
clear all
close all

% Parameters
f = 1/50;
n = 0:499; 
L = 64;
x = cos(2*pi*f*n);
del = (max(x) - min(x)) / (L-1);
partition = -1:del:1-del;
codebook = -1:del:1;

% Quantize
[index, quants] = quantiz(x, partition, codebook);

% User input for quantization method
method = input('Choose quantization method: (1) Round-off, (2) Floor, (3) Ceiling: ');

% Plot original and quantized signal
figure
subplot(2,1,1)
stem(n, x)
title('Original Signal')

N=200;
Px=mean(x(1:N).^2);
Pe=(1/N)*sum((quants(1:200)-x(1:200)).^2);

% Quantize based on user choice
if method == 1
    x_r = round(x/del)*del;
    method_name = 'Round-off';
    subplot(2,1,2)
    stem(n, x_r)
    title('Quantized Signal using Round-off')
    
    e_r=max(abs(x-x_r));
    Pe_r=(1/N)*sum((x_r(1:200)-x(1:200)).^2);
    SQNR_r=10*log(Px/Pe_r);
    fprintf('SQNR for Round-off quantization: %.2f dB\n', SQNR_r);
    
elseif method == 2
    x_f = floor(x/del)*del;
    subplot(2,1,2)
    stem(n, x_f)
    title('Quantized Signal using Floor')
    
    e_f=max(abs(x-x_f));
    Pe_f=(1/N)*sum((x_f(1:200)-x(1:200)).^2);
    SQNR_f=10*log(Px/Pe_f);
    fprintf('SQNR for Floor quantization: %.2f dB\n', SQNR_f);
    
elseif method == 3
    x_c = ceil(x/del)*del;
    subplot(2,1,2)
    stem(n, x_c)
    title('Quantized Signal using Ceiling')
    
    e_c=max(abs(x-x_c));
    Pe_c=(1/N)*sum((x_c(1:200)-x(1:200)).^2);
    SQNR_c=10*log(Px/Pe_c);
    fprintf('SQNR for Ceiling quantization: %.2f dB\n', SQNR_c);
    
else
    error('Invalid choice. Please choose 1, 2, or 3.');
end
