% Task 2: Remove the tone using a notch filter

% Step 1: Design a bandstop filter to remove the tone frequency
bw = 10;  % Bandwidth of the notch filter 
wo = toneFrequency/(fs/2);  % Normalize the tone frequency to the Nyquist frequency
[b, a] = iirnotch(wo, wo/bw);  % Design the notch filter
fvtool(b,a);

% Step 2: Apply the filter to the audio signal
filteredSignal = filter(b, a, audioData);

% Step 3: Listen to the filtered signal
sound(filteredSignal, fs); % Play the filtered signal

% Optionally, save the filtered signal to a new file
audiowrite('filtered_signal.wav', filteredSignal, fs);

% Step 4: Plot the filtered signal's spectrum for verification
filteredDFT = fft(filteredSignal);       % Compute DFT of the filtered signal
filteredSpectrum = abs(filteredDFT);     % Magnitude of the filtered signal's DFT

figure;
plot(f(1:N/2), filteredSpectrum(1:N/2)); % Plot up to Nyquist frequency
title('Amplitude Spectrum of Filtered Signal');
xlabel('Frequency (Hz)');
ylabel('Magnitude');
grid on;