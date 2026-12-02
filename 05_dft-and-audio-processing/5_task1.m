clear all
close all
clc

% Task 1: Analyze the frequency content of an audio signal

% Step 1: Load the audio file
[audioSignal, samplingRate] = audioread('real.mp3');  % Read the audio file
y = audioSignal;  % Store the original audio data
toneFreq = 10000;  % Set the frequency of the tone to add (10 kHz, within Nyquist limit)
n = 0:length(y)-1;  % Create a time index vector

% Step 2: Create a cosine wave and add it to the original audio signal
cosineWave = cos(2 * pi * toneFreq / samplingRate * n);  % Generate a cosine wave
modifiedSignal = y + cosineWave;  % Combine the original signal with the cosine wave
sound(modifiedSignal, samplingRate);  % Play the modified audio signal

% Step 3: Calculate the Fast Fourier Transform (FFT) of the modified signal
numSamples = length(modifiedSignal);  % Get the total number of samples
fftResult = fft(modifiedSignal);  % Perform the FFT to analyze frequency content

% Step 4: Create a frequency vector for plotting
frequencyVector = (0:numSamples-1) * (samplingRate / numSamples);  % Generate frequency vector

% Step 5: Calculate the magnitude spectrum of the FFT result
magnitudeSpectrum = abs(fftResult);  % Compute the magnitude of each frequency component

% Step 6: Plot the single-sided amplitude spectrum
figure;
plot(frequencyVector(1:numSamples/2), magnitudeSpectrum(1:numSamples/2));  % Plot the spectrum up to Nyquist frequency
title('Amplitude Spectrum of Modified Signal');
xlabel('Frequency (Hz)');
ylabel('Magnitude');
grid on;

% Step 7: Identify the peak frequency in the spectrum
[~, peakIndex] = max(magnitudeSpectrum(1:numSamples/2));  % Find the index of the maximum magnitude
identifiedToneFreq = frequencyVector(peakIndex);  % Get the corresponding frequency for the peak

% Display the identified tone frequency
disp(['The frequency of the added tone is: ', num2str(identifiedToneFreq), ' Hz']);

























% Task 2: Remove the tone using a notch filter

% Step 1: Design a bandstop filter using designfilt to remove the tone frequency
bw = 100;  % Bandwidth of the notch filter in Hz
notchFilter = designfilt('bandstopiir', 'FilterOrder', 2, ...
    'HalfPowerFrequency1', toneFreq - bw/2, ...
    'HalfPowerFrequency2', toneFreq + bw/2, ...
    'SampleRate', samplingRate);

% Step 2: Apply the filter to the modified audio signal
filteredSignal = filtfilt(notchFilter, modifiedSignal);  % Apply the notch filter

% Step 3: Listen to the filtered signal
sound(filteredSignal, samplingRate);  % Play the filtered signal

% Optionally, save the filtered signal to a new file
audiowrite('filtered_signal.wav', filteredSignal, samplingRate);

% Step 4: Calculate the FFT of the filtered signal
filteredDFT = fft(filteredSignal);  % Compute DFT of the filtered signal
filteredSpectrum = abs(filteredDFT);  % Magnitude of the filtered signal's DFT

% Step 5: Plot the amplitude spectrum of the filtered signal
figure;
plot(frequencyVector(1:numSamples/2), filteredSpectrum(1:numSamples/2));  % Plot the spectrum up to Nyquist frequency
title('Amplitude Spectrum of Filtered Signal');
xlabel('Frequency (Hz)');
ylabel('Magnitude');
grid on;
