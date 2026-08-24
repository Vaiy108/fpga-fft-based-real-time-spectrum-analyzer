# FPGA FFT-Based Real-Time Spectrum Analyzer

A model-based FPGA DSP project demonstrating the complete development workflow used in modern signal-processing systems:

Floating-Point Model → Fixed-Point Model → RTL (VHDL) → Verification → FPGA Implementation

The project implements a real-time FFT-based spectrum analyzer and follows the same engineering methodology commonly used in radar, software-defined radio (SDR), communication systems, and FPGA signal-processing applications.

## DSP Processing Pipeline

```text
Input Samples
      │
      ▼
Hann Window
      │
      ▼
1024-Point FFT
      │
      ▼
Power Spectrum (|X[k]|²)
      │
      ▼
Peak Detection
```

---

## Objectives

- Understand FFT-based spectral analysis and spectral leakage
- Design a streaming fixed-point DSP pipeline
- Integrate a vendor FFT IP core
- Verify RTL against an independent golden model
- Evaluate timing, latency and FPGA resource utilization
- Validate the implemented design on physical FPGA hardware

---

## Project Status

| Stage | Status |
|-------|:------:|
| Stage 1 – DSP Workflow & System Understanding | ✅ Complete |
| Stage 2 – Floating-Point Reference Model | ✅ Complete |
| Stage 3 – Fixed-Point Golden Model | ⏳ Next |
| Stage 4 – VHDL Implementation | ⏳ |
| Stage 5 – RTL Verification | ⏳ |
| Stage 6 – FPGA Implementation (Arty S7) | ⏳ |

---

## Signal Processing Pipeline

Input Samples
    ↓
Frame Buffer
    ↓
Hann Window
    ↓
1024-point FFT
    ↓
Power Spectrum (|X[k]|²)
    ↓
One-Sided Spectrum
    ↓
Peak Detection

---

## Stage 2 Highlights

The floating-point reference model has been successfully completed in MATLAB/Simulink.

Implemented blocks:

- Sample-based signal generation
- Frame buffering (1024 samples)
- Hann window
- Floating-point FFT
- Power spectrum computation
- One-sided spectrum extraction
- Peak detector

The floating-point model serves as the golden reference for all later RTL verification.

---

## Results

The floating-point model correctly detects the dominant frequency.

**Simulation Result**

![Stage 2 Spectrum](results/stage2_floating_point_spectrum.png)

Expected dominant tone:

- Frequency: **937.5 Hz**
- FFT Bin: **20**

Simulation Output:

- Detected Bin: **20**
- Detected Frequency: **937.5 Hz**

---

## Repository Structure

```
fpga-fft-based-real-time-spectrum-analyzer/
│
├── docs/
│   └── stage2_floating_point_model.md
│
├── matlab/
│   ├── stage2_init.m
│   └── plot_stage2_results.m
│
├── simulink/
│   └── spectrum_analyzer_floating_point.slx
│
├── rtl/
│
├── tb/
│
├── constraints/
│
├── scripts/
│
├── results/
│   └── stage2_floating_point_spectrum.png
│
└── README.md
```

## Next Steps

- Develop the fixed-point golden model
- Perform floating-point vs fixed-point error analysis
- Implement the complete signal-processing chain in VHDL
- Verify RTL using MATLAB-generated test vectors
- Hardware Validation: Deploy and validate the design on an Arty S7 FPGA
