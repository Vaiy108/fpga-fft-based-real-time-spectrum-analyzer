%% Stage 2: Floating-Point Spectrum Analyzer Initialization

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

%% Stage 3: initial fixed-point configuration

% Initial conservative word lengths.

input_word_length = 14;
input_fraction_length = 13; %% fixed after experiments with different lengths

% Hann Window

window_word_length = 10;
window_fraction_length = 9;


fft_word_length = 16;
fft_fraction_length = 14;

% Signed fixed-point types
input_fi_type = numerictype(1, ...
    input_word_length, ...
    input_fraction_length);

window_fi_type = numerictype(1, ...
    window_word_length, ...
    window_fraction_length);

fft_fi_type = numerictype(1, ...
    fft_word_length, ...
    fft_fraction_length);

% Arithmetic behavior
fixed_fimath = fimath( ...
    "RoundingMethod", "Floor", ...
    "OverflowAction", "Saturate", ...
    "ProductMode", "FullPrecision", ...
    "SumMode", "FullPrecision" ...
);

%% Generate deterministic two-tone signal
input_signal = ...
    A1 * sin(2*pi*f1*time) + ...
    A2 * sin(2*pi*f2*time);

%% Create Simulink-compatible input
input_ts = [time input_signal];
% Stage 3: ADC input scaling
% Signed 14-bit ADC: s.0.13
% Scale input to +/-0.9 to prevent overflow

target_amplitude = 0.9;
current_amplitude = max(abs(input_ts(:,2)));

input_ts(:,2) = input_ts(:,2) * ...
    (target_amplitude / current_amplitude);
input_signal = input_ts(:,2);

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