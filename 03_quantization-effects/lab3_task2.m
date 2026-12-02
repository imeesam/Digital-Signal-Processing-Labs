clc
clear all
close all
f=1/50;
n=0:499; L=64; L1=128; L2=256;
x=sin(2*pi*f*n);
del=(max(x)-min(x))/(L-1);
del1=(max(x)-min(x))/(L1-1);
del2=(max(x)-min(x))/(L2-1);
partition = -1:del:1-del ;
codebook = -1:del:1;
[index,quants] = quantiz(x,partition,codebook); % Quantize.

x_f=floor(x/del)*del;
e_f=max(abs(x-x_f));
xe_f=abs(x-x_f);

x_f1=floor(x/del1)*del1;
e_f1=max(abs(x-x_f1));
xe_f1=abs(x-x_f1);

x_f2=floor(x/del2)*del2;
e_f2=max(abs(x-x_f2));
xe_f2=abs(x-x_f2);

figure
subplot(3,1,1)
stem(n,x)
title('Original Signal');
subplot(3,1,2)
stem(n,x_f) 
title('Quantized Signal using Floor');
subplot(3,1,3)
stem(n,xe_f);
title('Error signal of Floor');
sgtitle('When quantization level L = 64');

figure
subplot(3,1,1)
stem(n,x)
title('Original Signal');
subplot(3,1,2)
stem(n,x_f1) 
title('Quantized Signal using Floor');
subplot(3,1,3)
stem(n,xe_f1);
title('Error signal of Floor');
sgtitle('When quantization level L = 128');

figure
subplot(3,1,1)
stem(n,x)
title('Original Signal');
subplot(3,1,2)
stem(n,x_f2) 
title('Quantized Signal using Floor');
subplot(3,1,3)
stem(n,xe_f2);
title('Error signal of Floor');
sgtitle('When quantization level L = 256');

N=200;
Px=mean(x(1:N).^2);
Pe=(1/N)*sum((quants(1:200)-x(1:200)).^2);
Pe_f=(1/N)*sum((x_f(1:200)-x(1:200)).^2);
Pe_f1=(1/N)*sum((x_f1(1:200)-x(1:200)).^2);
Pe_f2=(1/N)*sum((x_f2(1:200)-x(1:200)).^2);
SQNR=10*log(Px/Pe);
SQNR_f=10*log(Px/Pe_f);
SQNR_f1=10*log(Px/Pe_f1);
SQNR_f2=10*log(Px/Pe_f2);
b=log2(L);
SQNR_th = 1.76 + 6.02*b;

fprintf('SQNR for quantization: %.2f dB\n', SQNR);
fprintf('SQNR for Floor quantization at L = 64: %.2f dB\n', SQNR_f);
fprintf('SQNR for Floor quantization at L = 128: %.2f dB\n', SQNR_f1);
fprintf('SQNR for Floor quantization at L = 256: %.2f dB\n', SQNR_f2);
fprintf('SQNR theoretical: %.2f dB\n', SQNR_th);
