# EEG Spectral Analysis

Spectral analysis of EEG signals using Welch's method and spectrograms in MATLAB.

### 2. Preprocessing
The DC offset was removed by subtracting the mean from the raw signal to prevent a power spike at 0 Hz.

### 3. Welch's Method (PSD Estimation)
Two parameter sets were compared to demonstrate the variance-resolution trade-off:

| Parameter | High Variance | Smooth Estimate |
|-----------|---------------|-----------------|
| Window Length | 128 samples | 512 samples |
| Overlap | 64 samples | 256 samples |
| NFFT | 128 | 1024 |
| Characteristics | Noisy, high variance | Clean, stable |

### 4. Spectrogram (Time-Frequency Analysis)
Time-frequency representation was generated using two configurations:
- **High Time Resolution**: Short window (64 samples)
- **High Frequency Resolution**: Long window (512 samples)

Both spectrograms use a standardized color scale of -100 to 45 dB/Hz.

## Results

### Power Spectral Density
- The **smooth estimate** clearly identified dominant rhythmic peaks (e.g., alpha rhythm around 10 Hz)
- The **high-variance estimate** appeared "jagged" with random fluctuations

### Spectrograms
- The **smooth spectrogram** revealed stable, continuous horizontal bands
- The **high-variance version** showed noise that obscured frequency trends

### Stationarity
Based on the spectrograms, the EEG signal showed non-stationary characteristics, with visible changes in frequency distribution over the 360-second interval, typical of sleep-stage transitions.

## Figures

### Figure 1: PSD Comparison (Welch's Method)
![PSD Comparison](results/psd_comparison.png)

### Figure 2: Spectrogram Comparison
![Spectrogram Comparison](results/spectrogram_comparison.png)

## Usage

1. Clone this repository:
```bash
git clone https://github.com/zanydruid6/eeg-spectral-analysis.git
