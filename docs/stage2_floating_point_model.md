# Stage 2 — Floating-Point Golden Model

## Objective

The objective of this stage is to create an end-to-end
floating-point reference model of the FFT-based spectrum analyzer.

The model implements:

1. Sample-based signal generation
2. Frame formation
3. Hann-window multiplication
4. Fast Fourier Transform
5. Power-spectrum calculation
6. One-sided spectrum extraction
7. Dominant-frequency detection

## Parameters

| Parameter | Value |
|---|---:|
| Sampling frequency | 48 kHz |
| FFT length | 1024 |
| FFT-bin spacing | 46.875 Hz |
| Frame duration | 21.333 ms |
| Primary tone | 937.5 Hz |
| Secondary tone | 4687.5 Hz |
| Primary amplitude | 1.0 |
| Secondary amplitude | 0.4 |

## Expected result

The 937.5 Hz signal corresponds exactly to FFT bin 20:

`20 × 48000 / 1024 = 937.5 Hz`

The 4687.5 Hz signal corresponds exactly to FFT bin 100:

`100 × 48000 / 1024 = 4687.5 Hz`

The peak detector should therefore report bin 20 as the dominant bin.

## Floating-point signal chain

Input → Buffer → Hann Window → FFT → Power Spectrum → Peak Detector

The power spectrum is calculated as:

`P[k] = Re{X[k]}² + Im{X[k]}²`

The square root is omitted because magnitude-squared preserves peak
ordering and is more suitable for a future FPGA implementation.

## Result

The floating-point model detected the dominant component at 937.5 Hz,
corresponding to FFT bin 20.

![Floating-point spectrum](../results/stage2_floating_point_spectrum.png)

## Improvements After Review

The floating-point model was refined following technical review:

- Added a reproducible `run_stage2.m` workflow.
- Configured finite sample times for constant blocks.
- Improved result logging and plotting.
- Verified automatic generation of the spectrum image.
- Confirmed reproducible detection of the dominant FFT bin (20) at 937.5 Hz.