# FPGA FFT-Based Real-Time Spectrum Analyzer

A model-based FPGA DSP project demonstrating the complete development workflow used in modern signal-processing systems:

Floating-Point Model → Fixed-Point Model → RTL (VHDL) → Verification → FPGA Implementation

The project aims to implement a real-time FFT-based spectrum analyzer and follows the same engineering methodology commonly used in radar, software-defined radio (SDR), communication systems, and FPGA signal-processing applications.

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
| Stage 1 – DSP Workflow & System Understanding | ✅ Completed |
| Stage 2 – Floating-Point MATLAB/Simulink Reference Model | ✅ Completed |
| Stage 3 – Fixed-Point Golden Model and validation | ✅ Completed |
| Stage 4 – VHDL Implementation | Next |
| Stage 5 – RTL simulation and golden-vector verification | Planned |
| Stage 6 – FPGA Implementation (Arty S7) and performance analysis | Planned  |
| Stage 7 – On-board runtime validation | Planned  |

---

## DSP Processing Pipeline

```text
Input Samples
    ↓
Frame Buffer (Simulink model)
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
```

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

The floating-point model serves as the algorithmic reference for fixed-point validation. The Stage 3 fixed-point model serves as the golden reference for RTL verification.

---

## Stage 2 — Simulation Results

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

## Stage 3 — Fixed-Point DSP Modeling and Validation

**Status: Completed — Reviewed and approved by an FPGA professional.**

The floating-point spectrum analyzer developed in Stage 2 was converted into a fixed-point golden reference model using MATLAB/Simulink, in preparation for synthesizable VHDL implementation.

### Technical implementation

- 14-bit signed ADC input quantization.
- Fixed-point Hann window coefficient optimization.
- Bit-width propagation using signed fixed-point arithmetic.
- 1024-point Radix-2 FFT with configurable internal arithmetic precision.
- Fixed-point magnitude-squared computation and dominant-frequency detection.
- Floating-point versus fixed-point numerical validation.
- Overflow analysis using the Simulink Fixed-Point Tool.

### System parameters

| Parameter | Value |
|---|---|
| Sampling frequency | 48 kHz |
| FFT length | 1024 |
| Frequency resolution | 46.875 Hz |
| Test frequencies | 937.5 Hz and 4687.5 Hz |
| Target FPGA | Xilinx Spartan-7 (Arty S7-50) |
| Development tools | MATLAB/Simulink R2025b, Vivado 2024.2 |

### Fixed-point architecture

| Processing stage | Word length | Fractional bits |
|---|---:|---:|
| ADC input | 14 | 13 |
| Hann coefficients | 10 | 9 |
| Hann multiplication | 24 | 22 |
| Window output | 15 | 13 |
| FFT internal product | 21 | 9 |
| FFT accumulator | 21 | 9 |
| FFT output | 22 | 9 |
| Magnitude-squared products | 44 | 18 |
| Quantized magnitude-squared products | 44 | 9 |
| Power spectrum output | 45 | 9 |

#### Fixed-Point Simulink Architecture

![Fixed-Point Simulink Architecture](results/stage3/fixed_point_simulink_architecture.png)

*Figure 1 — Fixed-point DSP processing chain, including ADC quantization, Hann windowing, FFT, magnitude-squared computation and peak detection.*

### Validation results

| Metric | Result |
|---|---:|
| Detected dominant FFT bin | 20 |
| Detected dominant frequency | 937.5 Hz |
| Maximum absolute error | 4.524099 |
| RMSE | 0.295131 |
| Relative maximum error | 0.01672% |
| Relative RMSE | 0.00109% |
| Potential overflows in inspected operations | 0 |

The fixed-point spectrum demonstrated close numerical agreement with the floating-point reference for the evaluated test signal. No potential overflows were reported in the inspected operations.

#### Floating-Point vs. Fixed-Point Comparison

![Spectrum Comparison](results/stage3/spectrum_comparison.png)

*Figure 2 — Normalized power spectrum comparison between the floating-point reference and the fixed-point model with a 14-bit ADC input.*

The dominant spectral peaks agree closely; deviations remain visible in low-power spectral regions.

#### Fixed-Point Overflow Verification

<p align="center">
  <img src="results/stage3/overflow_verification.png" width="350" alt="FFT accumulator overflow verification">
</p>

*Figure 3 — FFT accumulator range analysis showing zero potential overflows and underflows for the evaluated simulation.*

The validated model establishes the numerical reference for the subsequent RTL implementation. Bit-exact equivalence with the vendor FFT IP and FPGA hardware validation remain to be established.

### Next stage

Stage 4 will translate the fixed-point golden model into a modular VHDL architecture, integrating custom DSP processing modules with a pipelined-streaming Xilinx FFT IP core.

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
│   ├── stage2_floating_point_spectrum.png
│   └── stage3/
│       ├── fixed_point_simulink_architecture.png
│       ├── spectrum_comparison.png
│       └── overflow_verification.png
│
└── README.md
```

## Next Steps

- Export fixed-point golden reference vectors
- Define VHDL module interfaces and configure the streaming FFT IP
- Implement the complete signal-processing chain in VHDL
- Verify RTL using MATLAB-generated test vectors
- Hardware Validation: Deploy and validate the design on an Arty S7 FPGA
