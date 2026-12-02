%FIR filter
clc ;
clear all;
close all;

fs = 8000 ;
fc = 2500;
N= 64;
t = 0:1/fs:1;
Wn = fc/(fs/2); %  cutoff frequency normalized by nyquist frequency 

b = fir1(N,Wn,"High");
[H,w] = freqz(b,1,N,fs);
plot(w,abs(H))
xlim([0 fs/2])

title("Frequency Response of HPF")
xlabel("Frequency")
ylabel("Magnitude")

[b,a] = eqtflength(b,1);
[z,p,k] = tf2zp(b,a);
figure
zplane(b,a);
title("Pole - Zero Plot of HPF")


