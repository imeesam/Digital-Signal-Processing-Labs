clc;
clear all;
close all;

fs = 8000;

Wp = 1500 / (fs/2); 
Ws = 1200 / (fs/2); 
Rp = 1;  
Rs = 50; 

[N, Wn] = buttord(Wp, Ws, Rp, Rs);
[b, a] = butter(N, Wn, 'high');
[H, w] = freqz(b, a, 512, fs);

figure;
subplot 211;
plot(w, abs(H));
title('Frequency Response of High-Pass Butterworth Filter');
grid on;
subplot 212;
zplane(b, a);
title('Pole-Zero Plot');
fvtool(b, a);
