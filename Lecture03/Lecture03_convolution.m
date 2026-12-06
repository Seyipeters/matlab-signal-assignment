clear;
close all;
clc;

rng(1);

n = 0:100;
clean = sin(0.1*pi*n);

noise = 0.4*randn(size(n));
measured = clean + noise;

outputFolder = fileparts(mfilename('fullpath'));

%% Task 1: Amplitude Scaling
scaled = 2 * measured;

figure('Name', 'Signal Operations');
plot(n, measured, 'Color', [0.6 0.6 0.6], 'LineWidth', 1.2); hold on;
plot(n, scaled, 'r-', 'LineWidth', 1.5);
hold off;
title('Amplitude Scaling of the Noisy Signal');
xlabel('Sample index n');
ylabel('Amplitude');
legend('Original Noisy Signal', 'Scaled by 2');
grid on;
print(fullfile(outputFolder, 'signal_operations.png'), '-dpng', '-r300');

%% Task 2: Signal Delay
delay = 5;
delayed = [zeros(1, delay), measured];

n_measured = 0:length(measured)-1;
n_delayed = 0:length(delayed)-1;

figure('Name', 'Delayed Signal');
plot(n_measured, measured, 'Color', [0.6 0.6 0.6], 'LineWidth', 1.2); hold on;
plot(n_delayed, delayed, 'b-', 'LineWidth', 1.5);
hold off;
title('Original and Delayed Noisy Signals');
xlabel('Sample index n');
ylabel('Amplitude');
legend('Original Noisy Signal', 'Delayed by 5 Samples');
grid on;

%% Task 3: Five-Point Moving-Average Filter
h5 = ones(1,5)/5;
filtered5 = conv(measured, h5, 'same');

figure('Name', 'Noise Filtering');
plot(n, clean, 'b-', 'LineWidth', 1.5); hold on;
plot(n, measured, 'Color', [0.65 0.65 0.65], 'LineWidth', 0.8);
plot(n, filtered5, 'r-', 'LineWidth', 1.8);
hold off;
title('Clean, Noisy, and Five-Point Filtered Signals');
xlabel('Sample index n');
ylabel('Amplitude');
legend('Clean Signal', 'Noisy Signal', '5-Point Filtered');
grid on;
print(fullfile(outputFolder, 'noise_filtering.png'), '-dpng', '-r300');

%% Task 4: Compare Two Filter Lengths
h15 = ones(1,15)/15;
filtered15 = conv(measured, h15, 'same');

figure('Name', 'Filter Comparison');
plot(n, clean, 'b-', 'LineWidth', 1.5); hold on;
plot(n, measured, 'Color', [0.72 0.72 0.72], 'LineWidth', 0.7);
plot(n, filtered5, 'r--', 'LineWidth', 1.5);
plot(n, filtered15, 'k-', 'LineWidth', 1.8);
hold off;
title('Comparison of 5-Point and 15-Point Moving-Average Filters');
xlabel('Sample index n');
ylabel('Amplitude');
legend('Clean Signal', 'Noisy Signal', '5-Point Filter', '15-Point Filter');
grid on;
print(fullfile(outputFolder, 'filter_comparison.png'), '-dpng', '-r300');
