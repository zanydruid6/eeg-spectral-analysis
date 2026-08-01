%% BBT.HTI.501 Processing of Biosignals
% Assignment 1: Spectral Analysis of EEG

clear; close all; clc;

%% Data Loading
% Load 360 seconds from the beginning of the Fpz-Cz channel (Channel 0)
[x, fs, ~, ~, ~, ~, ~, ~, ~] = readedf_EX1('sc4002e0.rec', 0, 0, 360);

% Pre-processing: Removing the mean helps if the data does not oscillate around zero
x = x - mean(x);

%% Task 1: Power Spectrum Estimation (Welch's Method)

% 1.1 High Variance Spectral Estimate (Noisy)
% To get high variance, use a long window or minimize averaging segments.
win1 = 1024; 
overlap1 = 0; 
nfft1 = 1024;

figure;
pwelch(x, win1, overlap1, nfft1, fs);
title('Task 1.1: High Variance Spectral Estimate (Long Window, No Overlap)');
xlabel('Frequency (Hz)');
ylabel('Power/Frequency (dB/Hz)');

% 1.2 Smooth Spectral Estimate
% To get a smoother result, use shorter windows to increase the number of averaged segments.
win2 = 128; 
overlap2 = 64; % 50% overlap
nfft2 = 128;

figure;
pwelch(x, win2, overlap2, nfft2, fs);
title('Task 1.1: Smooth Spectral Estimate (Short Window, 50% Overlap)');
xlabel('Frequency (Hz)');
ylabel('Power/Frequency (dB/Hz)');


%% Task 2: Time-Frequency Analysis (Spectrogram)

% 2.1 Better Time Resolution (Short Window)
win3 = 64; 
overlap3 = 32; 
nfft3 = 128;

figure;
spectrogram(x, win3, overlap3, nfft3, fs, 'yaxis');
set(gca, 'Clim', [-100 45]); % Adjust color scale as requested
title('Task 2.1: Spectrogram (High Time Resolution)');

% 2.2 Better Frequency Resolution (Long Window)
win4 = 512; 
overlap4 = 256; 
nfft4 = 512;

figure;
spectrogram(x, win4, overlap4, nfft4, fs, 'yaxis');
set(gca, 'Clim', [-100 45]); % Adjust color scale as requested
title('Task 2.1: Spectrogram (High Frequency Resolution)');