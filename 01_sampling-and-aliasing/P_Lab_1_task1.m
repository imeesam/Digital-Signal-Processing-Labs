%Consider the following CT signal: x(t) = sin (2πFot). The sampled version will be:
%x(n) =sin (2π F0/Fs n), where n is a set of integers and sampling interval Ts=1/Fs
% Plot the signal x(n) for n = 0 to 99 for Fs = 5 kHz and F1 = 0.5, 2, 3 and 4.5 kHz. Explain the similarities
% and differences among various plots. Also mention that whether aliasing occurs or not. 




clc ;
close all;
clear all;

n = 0 :99;
Fs= 5000;
F0 = 0.5 * 1000
F1 = 2 * 1000
F2 = 3 * 1000
F3 = 4.5 * 1000

x_1 = sin(2*pi*F0/Fs* n );
x_2 = sin(2*pi*F1/Fs* n );
x_3 = sin(2*pi*F2/Fs* n );
x_4 = sin(2*pi*F3/Fs* n );

subplot(221)
stem(n,x_1)
title("Sampled Signal for 0.5khz");

subplot(222)
stem(n,x_2)
title("Sampled Signal for 2 khz");

subplot(223)
stem(n,x_3)
title("Sampled Signal for 3 khz");

subplot(224)
stem(n,x_4)
title("Sampled Signal for 4.5 khz");



N_F = Fs/2;
Freqs = [0.5 * 1000 , 2 * 1000 , 3 * 1000 , 4.5 * 1000 ];
Freq_names = {'0.5 kHz', '2 kHz', '3 kHz', '4.5 kHz'};

fprintf('Nyquist Frequency: %.2f Hz\n\n',N_F);

for i = 1:length(Freqs)
    F_7 = Freqs(i);
    fprintf('Comparing Signal with Frequency: %s (%.2f Hz)\n', Freq_names{i}, F_7);
    if F_7 > N_F
        disp('Aliasing Occurs!')
    else 
        disp('No Aliasing Occurs')
    end
        disp(' ')
end