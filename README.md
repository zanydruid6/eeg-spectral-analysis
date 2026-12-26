![EEG Spectral Analysis cover](cover.png)

# EEG Spectral Analysis

![MATLAB](https://img.shields.io/badge/MATLAB-EEG%20Analysis-0076CB?style=for-the-badge&logo=mathworks&logoColor=white)
![Welch PSD](https://img.shields.io/badge/Welch-PSD%20Estimation-6D28D9?style=for-the-badge)
![Spectrogram](https://img.shields.io/badge/Spectrogram-Time--Frequency-0891B2?style=for-the-badge)
![Author](https://img.shields.io/badge/Author-Hafizur%20Rahman%20Chowdhury-111827?style=for-the-badge)

> Spectral and time-frequency analysis of EEG signals using Welch's method and spectrograms in MATLAB.

**Repository:** [zanydruid6/eeg-spectral-analysis](https://github.com/zanydruid6/eeg-spectral-analysis)

## Overview

This project analyses EEG signals in MATLAB, comparing how Welch power spectral density (PSD) settings and spectrogram window lengths affect the result. The DC offset is removed first by subtracting the mean from the raw signal, preventing a power spike at 0 Hz.

## Features

- **Preprocessing:** mean removal to eliminate the DC offset and the 0 Hz power spike.
- **Welch PSD comparison:** a high-variance estimate (window 128 samples, overlap 64, NFFT 128) against a smooth estimate (window 512 samples, overlap 256, NFFT 1024), showing the variance and resolution trade-off.
- **Spectrograms:** high time resolution (64-sample window) versus high frequency resolution (512-sample window), both on a standardised colour scale of -100 to 45 dB/Hz.
- **Spectral entropy:** dedicated scripts (`entropy_eeg.m`, `spectral_entropy.m`) alongside the main analysis code.
- **EDF reading:** `readedf_EX1.m` for working with EDF EEG recordings.

## Key Results

- The smooth PSD estimate clearly identified dominant rhythmic peaks, for example the alpha rhythm around 10 Hz, while the high-variance estimate appeared jagged with random fluctuations.
- The smooth spectrogram revealed stable, continuous horizontal bands; the high-variance version showed noise that obscured frequency trends.
- The EEG showed non-stationary characteristics, with visible changes in frequency distribution over the 360-second interval, typical of sleep-stage transitions.

## Tech Stack

| Area | Tools |
|---|---|
| Language | MATLAB |
| Methods | Welch's method, PSD estimation, spectrograms, spectral entropy |
| Data | EEG recordings, including EDF files and the included `.mat` data |

## Repository Contents

| File | Description |
|---|---|
| `A1.m`, `Assignment 1.m` | Assignment analysis scripts |
| `A2code.m`, `A2_template (2).m` | Second assignment code and template |
| `A2_data (1).mat` | EEG data file used by the analysis |
| `entropy_eeg.m`, `spectral_entropy.m` | Spectral entropy calculations |
| `readedf_EX1.m` | EDF file reader example |

## How to Run

1. Clone the repository:
   ```bash
   git clone https://github.com/zanydruid6/eeg-spectral-analysis.git
   ```
2. Open the folder in MATLAB.
3. Run the analysis scripts, for example `A2code.m` with `A2_data (1).mat` in the same folder, and compare the high-variance and smooth PSD and spectrogram outputs.

## Author

**Hafizur Rahman Chowdhury**

- GitHub: [@zanydruid6](https://github.com/zanydruid6)
