%% Stage 2: Floating-Point Spectrum Analyzer Initialization
clear;
clc;
close all;

%% Design parameters
fs = 48000;                 % Sampling frequency [Hz]
N = 1024;                   % FFT length
num_frames = 4;             % Number of frames to simulate
Ts = 1/fs;                  % Sample period
frame_period = N/fs;        % Time represented by one FFT frame
delta_f = fs/N;             % FFT-bin spacing

%% Input-signal parameters
f1 = 20 * delta_f;          % 937.5 Hz, exactly FFT bin 20
f2 = 100 * delta_f;         % 4687.5 Hz, exactly FFT bin 100

A1 = 1.0;
A2 = 0.4;

num_samples = num_frames * N;
sample_index = (0:num_samples-1).';
time = sample_index / fs;

%% Generate deterministic two-tone signal
input_signal = ...
    A1 * sin(2*pi*f1*time) + ...
    A2 * sin(2*pi*f2*time);

%% Create Simulink-compatible input
input_ts = [time input_signal];

%% Hann-window coefficients
hann_window = hann(N, "periodic");

%% Frequency axis for unique real-input FFT bins
frequency_axis = (0:N/2).' * delta_f;

%% Expected results
expected_bin_1 = round(f1/delta_f);
expected_bin_2 = round(f2/delta_f);

fprintf("Sampling frequency: %.0f Hz\n", fs);
fprintf("FFT length: %d\n", N);
fprintf("Bin spacing: %.3f Hz\n", delta_f);
fprintf("Frame period: %.6f s\n", frame_period);
fprintf("Tone 1: %.3f Hz -> bin %d\n", f1, expected_bin_1);
fprintf("Tone 2: %.3f Hz -> bin %d\n", f2, expected_bin_2);