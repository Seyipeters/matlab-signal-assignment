%% Lecture 02 - Sampling and Aliasing
% Investigates how sampling frequency affects representation of a 10 Hz sine wave.

clear; clc; close all;

outputFolder = fileparts(mfilename('fullpath'));

signalFrequency = 10;       % Hz
duration = 1;               % seconds

% Dense grid used to represent the original continuous-time signal.
continuousFs = 1000;
tContinuous = 0:1/continuousFs:duration;
originalSignal = sin(2*pi*signalFrequency*tContinuous);

figure('Name', 'Original 10 Hz Signal', 'Position', [100 100 800 450]);
plot(tContinuous, originalSignal, 'b-', 'LineWidth', 1.5);
title('Original 10 Hz Sine Wave');
xlabel('Time (seconds)');
ylabel('Amplitude');
legend('10 Hz continuous representation', 'Location', 'northeast');
ylim([-1.2 1.2]);
grid on;
print(fullfile(outputFolder, 'original_signal.png'), '-dpng', '-r300');

samplingFrequencies = [15, 20, 25, 50, 100];

for k = 1:length(samplingFrequencies)
    fs = samplingFrequencies(k);
    tSampled = 0:1/fs:duration;
    sampledSignal = sin(2*pi*signalFrequency*tSampled);

    figure('Name', sprintf('Sampling at %d Hz', fs), 'Position', [100 100 800 450]);

    % Overlay continuous signal and sampled points.
    plot(tContinuous, originalSignal, 'b-', 'LineWidth', 1.2); hold on;
    stem(tSampled, sampledSignal, 'r', 'filled', 'LineWidth', 1.2);

    title(sprintf('10 Hz Signal Sampled at %d Hz', fs));
    xlabel('Time (seconds)');
    ylabel('Amplitude');
    legend('Original 10 Hz signal', 'Sampled points', 'Location', 'northeast');
    ylim([-1.2 1.2]);
    grid on;
    hold off;

    fileName = sprintf('sampling_%dHz.png', fs);
    print(fullfile(outputFolder, fileName), '-dpng', '-r300');
end

minimumFs = 2*signalFrequency;
fprintf('Nyquist minimum sampling frequency: %d Hz\n', minimumFs);

for fs = samplingFrequencies
    if fs >= minimumFs
        fprintf('%d Hz satisfies Nyquist criterion.\n', fs);
    else
        fprintf('%d Hz does not satisfy Nyquist criterion.\n', fs);
    end
end
