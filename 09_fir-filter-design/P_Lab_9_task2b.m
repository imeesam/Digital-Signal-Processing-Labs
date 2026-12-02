clc ; 
clear all;
close all;

fs = 8000;
N = 64;
f1 = 1200;
f2 = 1800;

t = 1 : 1/fs :0;
Wn1 = f1/(fs/2);
Wn2 = f2/(fs/2);
b = fir1(N,[Wn1,Wn2]);
[H,w] = freqz(b,1,N,fs)
plot(w,abs(H));
xlim([0 fs/2]);

title("Frequecny Response of Band Pass filter");
xlabel('Magnitude');
ylabel('Frequency');


[b,a] = eqtflength(b,1);
[z,p,k] = tf2zp(b,a);
figure
zplane(b,a);
title("Pole-Zero plot of BPF")