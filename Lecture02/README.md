# Lecture 02 – Sampling and Aliasing

## Objective

The purpose of this investigation is to study how the sampling frequency affects the digital representation of a 10 Hz sine wave. The work examines the Nyquist criterion, aliasing, sampled plots, and a practical engineering sampling choice.

## Original Signal

The original signal is:

```text
x(t) = sin(2π × 10 × t)
```

It has a duration of one second and is plotted using a dense 1000 Hz continuous-time representation. The result is saved as `original_signal.png`.

## Nyquist Analysis

The maximum signal frequency is:

```text
fmax = 10 Hz
```

The Nyquist sampling theorem requires:

```text
fs,min = 2 × fmax
fs,min = 2 × 10 Hz = 20 Hz
```

Therefore, the theoretical minimum sampling frequency is **20 Hz**.

### Nyquist Results

1. **Which sampling frequencies satisfy the Nyquist criterion?**
   - 20 Hz satisfies the criterion exactly.
   - 25 Hz, 50 Hz, and 100 Hz satisfy it.
   - 15 Hz does not satisfy it.

2. **Is sampling exactly at the Nyquist rate recommended in practice?**
   No. Exact Nyquist sampling provides only the minimum theoretical value. In practice, phase, timing jitter, noise, and antialiasing filter limitations can cause reconstruction errors. A higher sampling frequency is normally used.

## Results

- **15 Hz:** This is below the Nyquist minimum. It provides only 1.5 samples per cycle, so the 10 Hz sine wave is not represented accurately and aliasing can occur.
- **20 Hz:** This is exactly twice the signal frequency, so it satisfies the Nyquist criterion but provides only two samples per cycle. The result is highly sensitive to sample phase and is not suitable for reliable reconstruction.
- **25 Hz:** This provides 2.5 samples per cycle. It satisfies Nyquist but still provides relatively few samples, which is less desirable than higher sampling rates.
- **50 Hz:** This provides five samples per cycle and gives a visibly improved representation.
- **100 Hz:** This provides ten samples per cycle and gives the most accurate representation in this comparison.

The five sampling figures are stored as:

- `sampling_15Hz.png`
- `sampling_20Hz.png`
- `sampling_25Hz.png`
- `sampling_50Hz.png`
- `sampling_100Hz.png`

## Aliasing Discussion

Aliasing occurs at **15 Hz**, because this sampling rate is below the 20 Hz Nyquist minimum. At 20 Hz, the Nyquist condition is met mathematically, but exact two-samples-per-cycle sampling is too marginal for reliable engineering use and may appear distorted depending on phase. Aliasing occurs because sampled data can represent multiple continuous frequencies when the sampling rate is too low. The 15 Hz samples are insufficient to preserve the original 10 Hz oscillation. For a real engineering system, I recommend **at least 100 Hz** for this signal. It gives ten samples per cycle, improving waveform accuracy and reconstruction confidence. It also provides oversampling margin for noise and timing uncertainty while remaining computationally inexpensive. Although 50 Hz is also robust here, 100 Hz offers better robustness, higher processing clarity, and a practical margin beyond the theoretical minimum.

## Engineering Recommendation

The recommended engineering sampling frequency is **100 Hz**. It is well above Nyquist, provides ten samples per cycle, is more tolerant of noise and sample timing errors, and requires little additional processing compared with the 1000 Hz representation. A system with 100 Hz sampling can accurately monitor the 10 Hz vibration signal while keeping storage and processing requirements modest.

## AI Usage

- **AI Tool Used:** ChatGPT
- **Prompt(s):** Asked ChatGPT to explain aliasing and help generate MATLAB code for a 10 Hz sine wave sampled at 15, 20, 25, 50, and 100 Hz.
- **Summary of AI Response:** ChatGPT explained the Nyquist theorem, aliasing, and overlaying the continuous signal with stem plots. It recommended using a dense time vector for the continuous appearance and evenly spaced vectors for each sampling frequency.
- **What I Modified:** The figures were organized with clear titles and labels, output filenames were matched to the assignment, and the Nyquist and aliasing explanations were checked against the specified signal frequency.
- **How I Verified the Results:** The Nyquist minimum was calculated as 20 Hz; the 15 Hz case was identified as below Nyquist, 20 Hz as exact Nyquist, and 25–100 Hz as above Nyquist. The generated plots and sample counts were then inspected to confirm the expected number of cycles and sampling points.
