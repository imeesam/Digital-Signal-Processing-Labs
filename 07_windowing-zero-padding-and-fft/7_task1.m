clc;
clear all;
close all;

F = 1500 * pi;          
Fs = 8000;              
Ts = 1/Fs;              
N = 64;                 
n = 0:N-1;              

x = sin(2*pi*F*n*Ts + pi/4); 

w_rectangular = rectwin(N);          
xw_rectangular = x .* w_rectangular;  

zero_padding_factor = 2;                  
xzp_rectangular = [xw_rectangular, zeros(1, (zero_padding_factor-1)*N)];  

X = abs(fft(x, N*zero_padding_factor));         
Xw_rectangular = abs(fft(xzp_rectangular));     
W_rectangular = abs(fft(w_rectangular, N*zero_padding_factor));  
f = (0:N*zero_padding_factor-1)*(Fs/(N*zero_padding_factor));  


figure;
subplot(321); 
plot(n*Ts, x, 'r'); hold on;
stem(n*Ts, x, 'filled');
xlabel('Time (sec)');
ylabel('Amplitude');
title('Original Signal');
grid on;

% Plot Rectangular Window
subplot(322); 
plot(n*Ts, w_rectangular, 'r'); hold on;
stem(n*Ts, w_rectangular, 'filled');
xlabel('Time (sec)');
ylabel('Window Magnitude');
title('Rectangular Window');
grid on;

% Plot Windowed Signal
subplot(323); 
plot(n*Ts, xw_rectangular, 'r'); hold on;
stem(n*Ts, xw_rectangular, 'filled');
xlabel('Time (sec)');
ylabel('Amplitude');
title('Rectangular Windowed Signal');
grid on;

% Discrete Spectrum of Original Signal
subplot(324); 
stem(f, X);
xlabel('Frequency (Hz)');
ylabel('DFT Magnitude');
title('Discrete Spectrum of Original Signal');
grid on;

% Discrete Spectrum of Rectangular Window
subplot(325); 
stem(f, W_rectangular, 'r');
xlabel('Frequency (Hz)');
ylabel('DFT Magnitude');
title('Discrete Spectrum of Rectangular Window');
grid on;

% Discrete Spectrum of Windowed Signal
subplot(326); 
stem(f, Xw_rectangular, 'r');
xlabel('Frequency (Hz)');
ylabel('DFT Magnitude');
title('Discrete Spectrum of Rectangular Windowed Signal');
grid on;
