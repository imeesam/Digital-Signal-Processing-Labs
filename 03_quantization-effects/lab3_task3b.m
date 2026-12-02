clc
clear all
close all

% Define source and destination paths
source_speech = 'C:\Program Files\MATLAB\R2019a\examples\phased\cleanspeech_voice_8kHz.wav';
source_audio = 'C:\Program Files\MATLAB\R2019a\toolbox\dsp\dsp\dspafxf_8000.wav';
destination = pwd; % Current working directory

% Copy files to the working directory
copyfile(source_speech, destination);
copyfile(source_audio, destination);

% Read speech and audio signals
[speech, Fs_speech] = audioread('cleanspeech_voice_8kHz.wav'); % Load a speech signal
[audio, Fs_audio] = audioread('dspafxf_8000.wav');   % Load an audio signal (other than speech)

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

% Rounding and floor quantization
speech_rounded = round(speech / del_speech) * del_speech;
audio_rounded = round(audio / del_audio) * del_audio;

speech_floored = floor(speech / del_speech) * del_speech;
audio_floored = floor(audio / del_audio) * del_audio;

% Play original and quantized speech signals
disp('Playing original speech signal...');
sound(speech, Fs_speech);
pause(length(speech) / Fs_speech + 1);

disp('Playing rounded quantized speech signal...');
sound(speech_rounded, Fs_speech);
pause(length(speech_rounded) / Fs_speech + 1);

disp('Playing floored quantized speech signal...');
sound(speech_floored, Fs_speech);
pause(length(speech_floored) / Fs_speech + 1);

% Play original and quantized audio signals
disp('Playing original audio signal...');
sound(audio, Fs_audio);
pause(length(audio) / Fs_audio + 1);

disp('Playing rounded quantized audio signal...');
sound(audio_rounded, Fs_audio);
pause(length(audio_rounded) / Fs_audio + 1);

disp('Playing floored quantized audio signal...');
sound(audio_floored, Fs_audio);
pause(length(audio_floored) / Fs_audio + 1);

% Calculate SQNR for both signals
N_speech = length(speech);
N_audio = length(audio);

Px_speech = mean(speech.^2);
Pe_speech_rounded = mean((speech_rounded - speech).^2);
Pe_speech_floored = mean((speech_floored - speech).^2);
SQNR_speech_rounded = 10 * log10(Px_speech / Pe_speech_rounded);
SQNR_speech_floored = 10 * log10(Px_speech / Pe_speech_floored);

Px_audio = mean(audio.^2);
Pe_audio_rounded = mean((audio_rounded - audio).^2);
Pe_audio_floored = mean((audio_floored - audio).^2);
SQNR_audio_rounded = 10 * log10(Px_audio / Pe_audio_rounded);
SQNR_audio_floored = 10 * log10(Px_audio / Pe_audio_floored);

% Display SQNR results
fprintf('SQNR for rounded quantized speech signal: %.2f dB\n', SQNR_speech_rounded);
fprintf('SQNR for floored quantized speech signal: %.2f dB\n', SQNR_speech_floored);
fprintf('SQNR for rounded quantized audio signal: %.2f dB\n', SQNR_audio_rounded);
fprintf('SQNR for floored quantized audio signal: %.2f dB\n', SQNR_audio_floored);

% Plot original and quantized speech signal
figure
subplot(3, 1, 1)
plot(speech)
title('Original Speech Signal')
subplot(3, 1, 2)
plot(speech_rounded)
title(['Rounded Quantized Speech Signal with ', num2str(L), ' Levels'])
subplot(3, 1, 3)
plot(speech_floored)
title(['Floored Quantized Speech Signal with ', num2str(L), ' Levels'])

% Plot original and quantized audio signal
figure
subplot(3, 1, 1)
plot(audio)
title('Original Audio Signal')
subplot(3, 1, 2)
plot(audio_rounded)
title(['Rounded Quantized Audio Signal with ', num2str(L), ' Levels'])
subplot(3, 1, 3)
plot(audio_floored)
title(['Floored Quantized Audio Signal with ', num2str(L), ' Levels'])
