# Digital Signal Processing Labs

A collection of MATLAB scripts, lab handouts, and theory notes for 12 Digital Signal Processing (DSP) labs. Topics progress from sampling and convolution to transforms, filter design, and multirate processing.

## Folder Structure

```text
SNS/
├── README.md
└── labs/
    ├── 01_sampling-and-aliasing/
    ├── 02_discrete-time-convolution/
    ├── 03_quantization-effects/
    ├── 04_correlation/
    ├── 05_dft-and-audio-processing/
    ├── 06_circular-convolution/
    ├── 07_windowing-zero-padding-and-fft/
    ├── 08_laplace-dtft-z-transform-relations/
    ├── 09_fir-filter-design/
    ├── 10_iir-filter-design/
    ├── 11_multirate-sampling/
    └── 12_fir-vs-iir-filter-design/
```

Each lab folder keeps its scripts, handout PDFs, and any theory notes together.

## Lab Index

| Lab | Folder | Main topics |
| --- | --- | --- |
| 1 | [`01_sampling-and-aliasing`](labs/01_sampling-and-aliasing/) | Continuous- and discrete-time signals, sampling frequency, Nyquist rate, and aliasing |
| 2 | [`02_discrete-time-convolution`](labs/02_discrete-time-convolution/) | Linear convolution and commutative, associative, and distributive properties |
| 3 | [`03_quantization-effects`](labs/03_quantization-effects/) | Quantization methods, quantization error, SQNR, and effects on audio/image signals |
| 4 | [`04_correlation`](labs/04_correlation/) | Auto/cross-correlation, periodicity, and noise |
| 5 | [`05_dft-and-audio-processing`](labs/05_dft-and-audio-processing/) | Audio spectra, DFT, tone addition, and notch filtering |
| 6 | [`06_circular-convolution`](labs/06_circular-convolution/) | Circular convolution using direct and FFT-based methods |
| 7 | [`07_windowing-zero-padding-and-fft`](labs/07_windowing-zero-padding-and-fft/) | Windowing, spectral leakage, zero padding, and FFT |
| 8 | [`08_laplace-dtft-z-transform-relations`](labs/08_laplace-dtft-z-transform-relations/) | Relationships among Laplace, DTFT, and Z transforms |
| 9 | [`09_fir-filter-design`](labs/09_fir-filter-design/) | FIR filter design using window methods and frequency/pole-zero analysis |
| 10 | [`10_iir-filter-design`](labs/10_iir-filter-design/) | Butterworth and other IIR filter designs and response analysis |
| 11 | [`11_multirate-sampling`](labs/11_multirate-sampling/) | Downsampling, upsampling, decimation, and spectral changes |
| 12 | [`12_fir-vs-iir-filter-design`](labs/12_fir-vs-iir-filter-design/) | Equiripple FIR and Butterworth IIR comparison |

## Getting Started

1. Open MATLAB and set the current folder to the lab you want to run.
2. Read that lab's PDF handout and any accompanying theory notes.
3. Run the relevant `.m` script from the MATLAB editor or Command Window.
4. Follow any prompts shown by the script.

Several scripts use functions from the Signal Processing Toolbox, such as `freqz`, `butter`, `xcorr`, `quantiz`, `decimate`, and `designfilt`. Some functions or APIs may differ across MATLAB releases.

## Data Dependencies and Notes

- Lab 5's `5_task1.m` reads `real.mp3`, which is not included in this collection. Provide an audio file with that name in the lab folder or update the script path before running it.
- Lab 3 scripts refer to sample audio files in a MATLAB R2019a installation. Those absolute paths may not exist on other computers or MATLAB versions.
- Lab 12 currently contains its assignment PDF; no MATLAB scripts are included in that folder.
- Some labs include duplicate handout PDFs with suffixes such as `(1)`. They are preserved as supplied.
- The scripts are coursework examples and have not been comprehensively tested across MATLAB versions.
