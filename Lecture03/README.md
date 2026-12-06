# Lecture 03 – Convolution and Moving-Average Filtering

## Objective

This assignment creates a discrete sine signal, adds random noise, scales and delays the noisy signal, and applies 5-point and 15-point moving-average filters using convolution.

## MATLAB Results

### 1. Which operation changed the signal amplitude?

Amplitude scaling changed the amplitude. Multiplying `measured` by 2 produced `scaled = 2*measured`, so peaks and troughs became approximately twice as large in the `signal_operations.png` figure. Convolution can also change endpoint behavior because it averages samples, but this operation does not intentionally scale the noisy sine wave by 2.

### 2. How did the five-sample delay change the signal?

The signal moved five samples to the right. The original and delayed values have the same shape, but the delayed signal begins with five zeros and is five samples longer. In `n_delayed`, the peak or zero-crossing positions occur later by 5 sample indices.

### 3. What does the impulse response h[n] represent?

The impulse response is the filter's output pattern for one unit impulse. For `h5 = ones(1,5)/5`, each coefficient is 0.2, so the filter gives equal weight to the current sample and four neighboring samples. The 15-point filter has coefficients of 1/15. It describes how convolution combines past and present samples.

### 4. How did convolution change the noisy signal?

Convolution replaced each sample with a weighted sum of nearby noisy samples. In `noise_filtering.png`, the 5-point result is much smoother than the gray noisy signal because rapid random variations tend to cancel. The filtered result remains close to the clean sine wave, although edge regions may be affected by convolution handling.

### 5. What differences did you observe between the 5-point and 15-point filters?

The 5-point filter follows the clean sine wave while retaining some small variations. The 15-point filter is smoother, with smaller rapid changes, because it averages across more samples. In `filter_comparison.png`, the 15-point curve responds more slowly around the peaks and troughs.

### 6. Which filter removed more noise?

The 15-point filter removed more rapid noise. It averages over three times as many samples as the 5-point filter, so random positive and negative noise excursions have a stronger tendency to cancel.

### 7. Did the longer filter remove or distort useful signal information?

It can reduce useful detail. Because this sine wave changes relatively slowly, the 15-point filter does not strongly destroy its main shape, but it shows increased smoothing and reduced peak sharpness. In a faster-changing signal, a 15-point average could remove useful information.

### 8. Which filter would you recommend for this signal? Explain your decision.

The 5-point filter is the better choice for this signal. `noise_filtering.png` shows that it removes enough rapid noise while staying close to the clean sine-wave shape. The 15-point filter provides additional smoothness but can over-smooth gradual peaks and introduces a stronger delay-like effect. The 5-point filter provides a useful balance of noise reduction and waveform preservation.

### 9. Give one real engineering application for moving-average filtering.

Moving-average filtering can reduce sensor noise in temperature, pressure, vibration, or industrial load measurements. For example, it can smooth noisy machine-vibration samples before trend monitoring, while a short filter preserves changes quickly enough for practical condition monitoring.

## Required Figures

- `signal_operations.png` — noisy and amplitude-scaled signals
- `noise_filtering.png` — clean, noisy, and 5-point filtered signals
- `filter_comparison.png` — clean, noisy, 5-point, and 15-point signals

## How to Run

Open the repository in MATLAB or MATLAB Online, change the Current Folder to `Lecture03`, and run:

```matlab
Lecture03_convolution
```

## AI Usage

**Tool used:** ChatGPT

**How I used it:** I used ChatGPT to explain convolution and moving-average filtering and to help structure the MATLAB script and README.

**What I verified or changed:** I verified the scaling, 5-sample delay, coefficient normalization, `'same'` convolution length, and all required output filenames. The results should be checked by running the script and visually comparing the saved PNG figures.
