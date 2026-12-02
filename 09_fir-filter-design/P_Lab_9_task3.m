clc ;
clear all;
close all;
f1 = 100; 
f2 = 150;
Fs = 1000;

t = [0 : 1/Fs : 1]; % Time Vector 
F = Fs*[0:length(t)-1]/length(t); 
x = exp(j*2*pi*f1*t)+2*exp(j*2*pi*f2*t); 

b1 =  fir1(64,[75 125]/500);
b2 =  fir1(64,[125 175]/500);

[h1,w1]=freqz(b1,1,length(t),'whole');  
[h2,w2]=freqz(b2,1,length(t),'whole');

y1 = filtfilt(b1,1,x); 
y2 = filtfilt(b2,1,x); 

% Plotting 
figure 
plot(F,abs(fft(x)));
title("FFT of orginal signal")
xlim([0 Fs/2])

figure
subplot 221
plot(F,abs(h1))
xlim([0 Fs/2])
title("response of Filt 1")

subplot 222
plot(F,abs(fft(y1)))
xlim([0 Fs/2])
title("FFT of Filt Signalfrom Filter 1")

subplot 223
plot(F,abs(h2))
xlim([0 Fs/2])
title("response of Filt 2")

subplot 224
plot(F,abs(fft(y2)))
xlim([0 Fs/2])
title("FFT of Filt Signalfrom Filter 2")


% pole_zero
[b1,a1] = eqtflength(b1,1);
[z1,p1,k1] = tf2zp(b1,a1);

[b2,a2] = eqtflength(b2,1);
[z2,p2,k2] = tf2zp(b2,a2);

figure
subplot(1,2,1),
zplane(b1,a1);
xlim([-1.5 1.5]);
ylim([-1.5 1.5]);
title('Filter One');

subplot(1,2,2),
zplane(b2,a2);
xlim([-1.5 1.5]);
ylim([-1.5 1.5]);
title('Filter Two');