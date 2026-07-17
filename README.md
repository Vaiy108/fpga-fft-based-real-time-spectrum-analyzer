# FPGA FFT-Based Real-Time Spectrum Analyzer

This project implements a real-time spectrum-analysis pipeline on an FPGA:

Input Samples → Hann Window → FFT → Power Spectrum → Peak Detection

The design is developed using a model-based verification workflow. A
floating-point reference model is first created, followed by a quantized
fixed-point golden model. The VHDL implementation is then verified against
the same test vectors before synthesis and on-board validation using the
Integrated Logic Analyzer.

## Objectives

- Understand FFT-based spectral analysis and spectral leakage
- Design a streaming fixed-point DSP pipeline
- Integrate a vendor FFT IP core
- Verify RTL against an independent golden model
- Evaluate timing, latency and FPGA resource utilization
- Validate the implemented design on physical FPGA hardware