% 1. Simulate and plot two continuous time (CT) sinusoids of 10 Hz and 110 Hz for 0 < t < 0.2 sec.
% 2. Sample both sinusoids at Fs = 100 samples/sec and plot them in discrete form.
% 3. Observe and note the aliasing effects.
% 4. Explore and learn.

clc ;
clear all;
close all;

f1 = 10 ;
f2 = 110;
fs = 100;

t = 0 :0.0001:0.2 ;  % time axis 
y1 = sin(2*pi*f1*t);
y2 = sin(2*pi*f2*t);

subplot(211)
plot(t,y1);
grid on 
subplot(212)
plot(t,y2);
grid on 

fs = 100;
n = 0 :100 ;
y3 = sin(2*pi*f1/fs*n);
y4 = sin(2*pi*f2/fs*n);

% y3 = sin(2*pi*f1*n/fs);
% y4 = sin(2*pi*f2*n/fs);

figure
subplot(211)
stem(n,y3)
grid on 
subplot(212)
stem(n,y4)
grid on

