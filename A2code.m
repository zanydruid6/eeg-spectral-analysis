%% BBT.HTI.501 Processing of Biosignals - Assignment 2
% Author: Hafizur Rahman Chowdhury
%% Preliminary Steps
load('A2_data.mat'); % Load variables: eeg_ch, eeg_time, before, after, etc. [cite: 16, 17]
%% Task 1: Plot EEG signal, before, and after annotations
figure;
plot(eeg_time, eeg_ch); hold on;
% Scale annotations by 100 to make them visible [cite: 25]
plot(annot_time, before * 100, 'r', 'LineWidth', 1.5);
plot(annot_time, after * 100, 'g', 'LineWidth', 1.5);
xlabel('Time (seconds)'); ylabel('Voltage (\muV)');
legend('EEG', 'Before (Awake)', 'After (Waking up)');
title('Task 1: EEG Signal and Clinical Annotations');
%% Task 2: Calculate sampling frequency of EEG signal
dt = mean(diff(eeg_time)); % Average time between two consecutive samples [cite: 30]
fs_eeg = round(1 / dt); % Calculate fs and round up [cite: 29, 133]
%% Task 3: Design a highpass filter (0.5 Hz)
fc = 0.5; % Cut-off frequency [cite: 33]
% Using a 2nd order Butterworth IIR filter for efficiency [cite: 98, 134]
[b, a] = butter(2, fc/(fs_eeg/2), 'high');
% Apply zero-phase filtering using filtfilt to correct phase shift [cite: 36, 37]
eeg_f = filtfilt(b, a, eeg_ch);
% Plot frequency response [cite: 35]
figure;
freqz(b, a, 1024, fs_eeg);
title('Task 3: Filter Frequency Response');
%% Task 4: Plot original and filtered EEG signal
figure;
subplot(2,1,1); plot(eeg_time, eeg_ch); title('Original EEG');
subplot(2,1,2); plot(eeg_time, eeg_f); title('Filtered EEG (Highpass 0.5 Hz)');
%% Task 5 & 6: Calculate spectral entropy
% Run the provided entropy_eeg function [cite: 49]
[H, H_t] = entropy_eeg(eeg_f, fs_eeg);
%% Task 7: Plot scaled entropy with BIS and annotations
figure;
plot(H_t, H * 100, 'b', 'LineWidth', 1); hold on; % Scale entropy to 0-100 [cite: 50]
plot(bis_time, bis_ch, 'k', 'LineWidth', 1); % BIS monitor values [cite: 50]
plot(annot_time, before * 100, 'r--'); % Awake annotation [cite: 51]
plot(annot_time, after * 100, 'g--'); % Waking up annotation [cite: 51]
xlabel('Time (seconds)'); ylabel('Index Value (0-100)');
legend('Spectral Entropy (Scaled)', 'BIS Index', 'Before', 'After');
title('Task 7: Comparison of Spectral Entropy and BIS Index');