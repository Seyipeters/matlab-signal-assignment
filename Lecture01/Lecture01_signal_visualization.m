%% MATLAB Signal Assignment - Lecture 01
% This script generates sine waves, compares frequencies and amplitudes,
% adds random noise, and saves the three required figures.

clear; clc; close all;

fs = 1000;              % Sampling frequency (Hz)
t = 0:1/fs:1;           % Duration: 1 second

% Create an output folder beside this MATLAB script.
scriptFile = mfilename('fullpath');
outputFolder = fileparts(scriptFile);

%% Task 1: Create a sine wave
amplitude = 1;
frequency = 5;
sineWave = amplitude * sin(2*pi*frequency*t);

figure('Name', '5 Hz Sine Wave');
plot(t, sineWave, 'LineWidth', 1.5);
title('5 Hz Sine Wave');
xlabel('Time (s)');
ylabel('Amplitude');
ylim([-1.2 1.2]);
grid on;

%% Task 2: Compare different frequencies
frequencies = [2, 5, 10];
figure('Name', 'Frequency Comparison', 'Position', [100 100 800 600]);

for k = 1:length(frequencies)
    signal = sin(2*pi*frequencies(k)*t);

    subplot(3, 1, k);
    plot(t, signal, 'LineWidth', 1.5);
    title(sprintf('Frequency = %d Hz', frequencies(k)));
    ylabel('Amplitude');
    ylim([-1.2 1.2]);
    xlim([0 1]);
    grid on;
end
xlabel('Time (seconds)');
print(fullfile(outputFolder, 'frequency_comparison.png'), '-dpng', '-r300');

%% Task 3: Compare different amplitudes
amplitudes = [0.5, 1, 2];
fixedFrequency = 5;
figure('Name', 'Amplitude Comparison', 'Position', [100 100 800 600]);

for k = 1:length(amplitudes)
    signal = amplitudes(k) * sin(2*pi*fixedFrequency*t);

    subplot(3, 1, k);
    plot(t, signal, 'LineWidth', 1.5);
    title(sprintf('Amplitude = %.1g', amplitudes(k)));
    ylabel('Amplitude');
    ylim([-2.2 2.2]);
    xlim([0 1]);
    grid on;
end
xlabel('Time (seconds)');
print(fullfile(outputFolder, 'amplitude_comparison.png'), '-dpng', '-r300');

%% Task 4: Add noise
cleanSignal = sin(2*pi*5*t);
rng(1);                         % Reproducible random noise
noise = 0.3 * randn(size(t));
noisySignal = cleanSignal + noise;

figure('Name', 'Clean vs. Noisy Signal', 'Position', [100 100 800 600]);

subplot(2, 1, 1);
plot(t, cleanSignal, 'LineWidth', 1.5);
title('Clean Signal');
xlabel('Time (seconds)');
ylabel('Amplitude');
ylim([-1.8 1.8]);
grid on;

subplot(2, 1, 2);
plot(t, noisySignal, 'LineWidth', 1.5);
title('Noisy Signal');
xlabel('Time (seconds)');
ylabel('Amplitude');
ylim([-1.8 1.8]);
grid on;

print(fullfile(outputFolder, 'clean_vs_noisy_signal.png'), '-dpng', '-r300');

fprintf('MATLAB signal assignment completed.\n');
