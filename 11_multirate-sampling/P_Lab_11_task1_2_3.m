clc;
close all;
clear all;

% creating a signal 
f = 5 ;
fs = 100;
N = 100;
n = 0:N-1;
x = sin(2*pi*(f/fs)*n);

% taking fourier transform
X=fft(x);
fbin = n * (fs/N);

subplot(2,1,1)
stem(n,x), title('Original Signal in Time Domain');
xlabel('Sample Number (n)');
ylabel('Amplitude');

subplot(2,1,2)
stem(fbin,abs(X)), title('Spectrum of Original Signal');
xlabel('Frequency (Hz)');
ylabel('Magnitude');

% Task 2 - down sampling 
a = input('Enter value for down sampling: ');
fs_d = fs/a;
x_d = decimate(x,a);
N_d = length(x_d);
n_d = 0:N_d-1;

X_d = fft(x_d);
fbin_d = n_d * (fs_d/N_d);

figure
subplot(2,1,1)
stem(n_d,x_d);
title('Downsampled Signal in Time Domain');
xlabel('Sample Number (n)');
ylabel('Amplitude');

subplot(2,1,2)
stem(fbin_d,abs(X_d));
title('Spectrum of Downsampled Signal');
xlabel('Frequency (Hz)');
ylabel('Magnitude');

% Task 3 
b = input('Enter value for upsampling: ');
fs_u =  fs * b;
x_u = upsample(x,b);
N_u = length(x_u);
n_u = 0:N_u-1;

fbin_u = n_u * (fs_u/N_u);
X_u = fft(x_u);

figure
subplot(2,1,1)
stem(n_u,x_u);
title('Upsampled Signal in Time Domain');
xlabel('Sample Number (n)');
ylabel('Amplitude');

subplot(2,1,2)
stem(fbin_u,abs(X_u));
title('Spectrum of Upsampled Signal');
xlabel('Frequency (Hz)');
ylabel('Magnitude');
