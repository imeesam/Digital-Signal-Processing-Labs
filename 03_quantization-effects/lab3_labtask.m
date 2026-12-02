clc
clear all
close all
f=1/50;
n=0:499; L=64;
x=cos(2*pi*f*n);
del=(max(x)-min(x))/(L-1);
partition = -1:del:1-del ;
codebook = -1:del:1;
[index,quants] = quantiz(x,partition,codebook); % Quantize.
subplot(2,1,1)
stem(n,x)
title('Original Signal');
subplot(2,1,2)
stem(n,quants)
title('Quantized Signal');
figure
x_r=round(x/del)*del;
subplot(3,1,1)
stem(n,x_r)
title('Round-off Quantized Signal');

x_f=floor(x/del)*del;
subplot(3,1,2)
stem(n,x_f)
title('Floor Quantized Signal');

x_c=ceil(x/del)*del;
subplot(3,1,3)
stem(n,x_c)
title('Ceiling Quantized Signal');

% e = error calculated by MATLAB
e=max(abs(x-quants));   e_r=max(abs(x-x_r)); e_f=max(abs(x-x_f)); e_c=max(abs(x-x_c));

figure
xe=(abs(x-quants));   xe_r=(abs(x-x_r)); xe_f=(abs(x-x_f)); xe_c=(abs(x-x_c));
subplot(2,2,1)
stem(n,xe);
title('Error signal');
subplot(2,2,2)
stem(n,xe_r);
title('Round-off Error signal');
subplot(2,2,3)
stem(n,xe_f);
title('Floor Error signal');
subplot(2,2,4)
stem(n,xe_c);
title('Ceiling signal');
sgtitle('Error Signals');

N=200;
Px=mean(x(1:N).^2);
Pe=(1/N)*sum((quants(1:200)-x(1:200)).^2);
Pe_r=(1/N)*sum((x_r(1:200)-x(1:200)).^2);
Pe_f=(1/N)*sum((x_f(1:200)-x(1:200)).^2);
Pe_c=(1/N)*sum((x_c(1:200)-x(1:200)).^2);
SQNR=10*log(Px/Pe);
SQNR_r=10*log(Px/Pe_r);
SQNR_f=10*log(Px/Pe_f);
SQNR_c=10*log(Px/Pe_c);
b=log2(L);
SQNR_th = 1.76 + 6.02*b;

fprintf('SQNR for quantization: %.2f dB\n', SQNR);
fprintf('SQNR for Round-off quantization: %.2f dB\n', SQNR_r);
fprintf('SQNR for Floor quantization: %.2f dB\n', SQNR_f);
fprintf('SQNR for Ceiling quantization: %.2f dB\n', SQNR_c);
fprintf('SQNR theoretical: %.2f dB\n', SQNR_th);
