%% *Computer Assignment 1: Spectral Analysis of EEG*
%% 
% Task 1: Calculate the power spectrum estimates of the EEG signal using the 
% Welch's method 

% Use two different sets of parameters:% 
% 1) One yielding a spectral estimate of relatively high variance, i.e. the 
% signal looks noisy
 
% 2) One yielding a considerably more smooth spectral estimate. 
 
% Useful commands

% Welch's method: pwelch(x, window, noverlap, nfft, fs)
% e.g. pwelch[x, 128, 64, 128, fs]
% x = input signal; window = Hamming window length; noverlap = number of overlapping 
% samples; nfft = number of discrete DFT points


% Plotting, e.g.: figure, plot, title, xlabel, ylabel

% Note: If your data is not oscillating around zero, you can shift it by 
% substracting the mean values from the data, e.g. EEG - mean(EEG)


% ADD YOUR CODE HERE
fs = ;  


%% 
% Task 2: Perform time-frequency analysis on the EEG signal

% Use again two sets of parameters, similarly to Task 1. 

% Useful commands

% spectrogram(x, window, noverlap, f, fs)| 
% e.g. spectrogram(x, 128, 64, 128, fs)|
% Color scale manipulation |set(gca, 'Clim', [-100 45]);|
 
% Plotting, e.g.: |figure, plot, title, xlabel, ylabel|


% ADD YOUR CODE HERE
fs = ;

