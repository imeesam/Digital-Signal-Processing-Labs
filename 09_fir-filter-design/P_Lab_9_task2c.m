clc ;
clear all ;
close all;

f1 = 1500;
f2 = 1550;
fs = 8000 ;
N = 1024;
t = 0:1/fs:1;
Wn1 = f1/(fs/2);
Wn2 = f2/(fs/2);

b = fir1(N,[Wn1,Wn2],"stop")
[H,w] = freqz(b,1,N,fs);
plot(w,abs(H))
xlim([0 fs/2])
title("Frequecny of Notch Filter")
xlabel("Frequency");
ylabel("Magnitude");

[b,a] = eqtflength(b,1);
[z,p,k] = tf2zp(b,a);
figure
zplane(z,p);
title("Pole-zero plot of Notch Filter")
