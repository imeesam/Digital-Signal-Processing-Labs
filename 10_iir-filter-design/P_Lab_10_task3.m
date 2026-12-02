clc;
clear all;
close all;

fs = 8000;
Wp = [1200 2800]/(fs/2);
Ws = [900 3100]/(fs/2);  

Rp = 1;  
Rs = 50; 

[N, Wn] = buttord(Wp, Ws, Rp, Rs);
[b, a] = butter(N, Wn, 'bandpass');
[H, w] = freqz(b, a, 512, fs);

figure;
subplot 211;
plot(w, abs(H));
title('Frequency Response of Band-Pass Butterworth Filter');
grid on;

% Plot pole-zero diagram
subplot 212;
zplane(b, a);
title('Pole-Zero Plot');

fvtool(b, a);
