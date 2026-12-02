clc
clear all
close all

% Read speech and audio signals
[speech, Fs_speech] = audioread('C:\Program Files\MATLAB\R2019a\examples\phased\cleanspeech_voice_8kHz.wav'); % Load a speech signal
[audio, Fs_audio] = audioread('C:\Program Files\MATLAB\R2019a\toolbox\dsp\dsp\dspafxf_8000.wav');   % Load an audio signal (other than speech)

% Get desired number of quantization levels from the user
L = input('Enter the desired number of quantization levels: ');

% Determine delta (quantization step size) for each signal
del_speech = (max(speech) - min(speech)) / (L - 1);
del_audio = (max(audio) - min(audio)) / (L - 1);

% Define partition and codebook for quantization
partition_speech = min(speech):del_speech:max(speech) - del_speech;
codebook_speech = min(speech):del_speech:max(speech);

partition_audio = min(audio):del_audio:max(audio) - del_audio;
codebook_audio = min(audio):del_audio:max(audio);

% Quantize both signals
[index_speech, quants_speech] = quantiz(speech, partition_speech, codebook_speech);
[index_audio, quants_audio] = quantiz(audio, partition_audio, codebook_audio);

% Ensure quants_speech and quants_audio have the same size as speech and audio respectively
quants_speech = quants_speech(:);
quants_audio = quants_audio(:);
speech = speech(:);
audio = audio(:);

% Plot original and quantized speech signal
figure
subplot(2, 1, 1)
plot(speech)
title('Original Speech Signal')
subplot(2, 1, 2)
plot(quants_speech)
title(['Quantized Speech Signal with ', num2str(L), ' Levels'])

% Plot original and quantized audio signal
figure
subplot(2, 1, 1)
plot(audio)
title('Original Audio Signal')
subplot(2, 1, 2)
plot(quants_audio)
title(['Quantized Audio Signal with ', num2str(L), ' Levels'])

% Save quantized signals to new files
audiowrite('quantized_speech.wav', quants_speech, Fs_speech);
audiowrite('quantized_audio.wav', quants_audio, Fs_audio);

% Calculate SQNR for both signals
N_speech = length(speech);
N_audio = length(audio);

Px_speech = mean(speech.^2);
Pe_speech = mean((quants_speech - speech).^2); % Corrected to calculate mean squared error
SQNR_speech = 10 * log10(Px_speech / Pe_speech);

Px_audio = mean(audio.^2);
Pe_audio = mean((quants_audio - audio).^2); % Corrected to calculate mean squared error
SQNR_audio = 10 * log10(Px_audio / Pe_audio);

% Display SQNR results
fprintf('SQNR for quantized speech signal: %.2f dB\n', SQNR_speech);
fprintf('SQNR for quantized audio signal: %.2f dB\n', SQNR_audio);
