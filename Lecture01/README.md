# MATLAB Signal Assignment — Lecture 01

This project demonstrates basic sine-wave generation, frequency and amplitude comparisons, and the effect of random noise in MATLAB.

## Files

- `Lecture01_signal_visualization.m` — MATLAB script for all five tasks
- `frequency_comparison.png` — 2 Hz, 5 Hz, and 10 Hz sine waves
- `amplitude_comparison.png` — 0.5, 1, and 2 amplitude sine waves
- `clean_vs_noisy_signal.png` — clean 5 Hz sine wave and noisy version

## Task 1: Sine Wave

The script generates a 1-second sine wave with:

- Amplitude: `1`
- Frequency: `5 Hz`
- Sampling frequency: `1000 Hz`
- Formula: `y(t) = A sin(2πft)`

The first figure includes a title, time and amplitude labels, and a grid.

## Task 2: Frequency Comparison

**1. Which signal changes fastest?**
The 10 Hz signal changes fastest.

**2. Which signal has the lowest frequency?**
The 2 Hz signal has the lowest frequency.

**3. How can you see the difference in the plots?**
The plots show the number of cycles completed in one second. Higher-frequency signals have more cycles and more closely spaced peaks and zero crossings.

## Task 3: Amplitude Comparison

**1. Which signal has the largest amplitude?**
The signal with amplitude 2 has the largest amplitude.

**2. Does changing amplitude change frequency?**
No. Changing amplitude changes the vertical height of the wave but does not change how many cycles occur per second.

**3. Give one real-world example where amplitude is important.**
In an audio system, amplitude affects sound loudness.

## Task 4: Add Noise

**1. What changed after adding noise?**
The noisy signal became less smooth and contained small random variations around the clean sine wave.

**2. Can you still recognize the original signal?**
Yes. With a noise level of 0.3, the underlying 5 Hz sine-wave pattern remains recognizable.

**3. Give one real-world source of signal noise.**
Electrical interference from nearby equipment or electromagnetic sources is a real-world source of noise.

## Task 5: Saved Figures

Running `Lecture01_signal_visualization.m` creates:

- `frequency_comparison.png`
- `amplitude_comparison.png`
- `clean_vs_noisy_signal.png`

The script determines its own folder and saves each image beside the MATLAB file, so it does not depend on a hard-coded folder location.

## Task 6: Responsible Use of AI

**AI Tool Used:**
GitHub Copilot using VS Code

**Prompt:**
"Create MATLAB code for the Lecture 01 signal assignment: generate a 1-second 5 Hz sine wave, compare 2/5/10 Hz frequencies, compare amplitudes 0.5/1/2, add 0.3 random noise, save the required PNG figures, and include README answers."

**What AI Suggested:**
MATLAB code using a 1000 Hz sampling frequency, `subplot`, `grid on`, labels and titles, `rng(1)` for reproducible noise, and `print(..., '-dpng')` for figure export.

**Did the code work immediately?**
The MATLAB structure and formulas were prepared as one complete script. The remaining verification is to run the script in MATLAB/MATLAB Online and confirm that all three PNG files are generated.

**What did you modify?**
The script was organized into clearly marked task sections and its output path was made relative to the script location rather than using a fixed local path.

**How did you verify the result?**
Verify by running:

```matlab
Lecture01_signal_visualization
```

Then confirm:

- The 5 Hz plot shows five cycles.
- The 10 Hz subplot has the most cycles and the 2 Hz subplot has the fewest.
- The amplitude 2 subplot reaches the largest positive and negative peaks.
- The clean and noisy subplots display the expected patterns.
- All three required PNG files exist in the `Lecture01` folder.

## How to Run

1. Open MATLAB or MATLAB Online.
2. Open the repository folder.
3. Change the MATLAB Current Folder to `Lecture01`.
4. Run `Lecture01_signal_visualization`.
