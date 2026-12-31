%% Compare floating-point and input-quantized spectra

% Extract floating-point spectrum.
floating_data = squeeze(floating_out.stage2_power.Data);

% Extract spectrum with fixed-point input quantization.
fixed_data = squeeze(fixed_out.stage3_power.Data);

% Select the final frame.
if size(floating_data, 1) == (N/2 + 1)
    floating_spectrum = floating_data(:, end);
else
    floating_spectrum = floating_data(end, :).';
end

if size(fixed_data, 1) == (N/2 + 1)
    fixed_spectrum = fixed_data(:, end);
else
    fixed_spectrum = fixed_data(end, :).';
end

floating_spectrum_d = double(floating_spectrum);
fixed_spectrum_d = double(fixed_spectrum);

% Normalize each spectrum.


floating_normalized = floating_spectrum_d / max(floating_spectrum_d);
fixed_normalized = fixed_spectrum_d / max(fixed_spectrum_d);

% Convert to dB.

floating_db = 10*log10(double(floating_normalized) + eps);
fixed_db = 10*log10(double(fixed_normalized) + eps);

% Quantitative error measures.


absolute_error = abs(floating_spectrum_d - fixed_spectrum_d);

max_absolute_error = max(absolute_error);
rmse = sqrt(mean((floating_spectrum_d - fixed_spectrum_d).^2));

peak_reference = max(floating_spectrum_d);

relative_max_error = max_absolute_error / peak_reference;
relative_rmse = rmse / peak_reference;



fprintf('\nEnd-to-end fixed-point comparison\n\n');
fprintf("\n");
fprintf("Input format: sfix%d_En%d\n", ...
    input_word_length, input_fraction_length);
fprintf("Maximum absolute error: %.9f\n", max_absolute_error);
fprintf("RMSE: %.9f\n", rmse);
fprintf("Relative maximum error: %.9e\n", relative_max_error);
fprintf("Relative RMSE: %.9e\n", relative_rmse);

%% Plot overlay

fig = figure("Color", "white");
ax = axes(fig);

plot(ax, frequency_axis, floating_db, ...
    "LineWidth", 1.3, ...
    "DisplayName", "Floating point");

hold(ax, "on");

plot(ax, frequency_axis, fixed_db, ...
    "--", ...
    "LineWidth", 1.1, ...
    "DisplayName", sprintf( ...
        "Input quantized: sfix%d En%d", ...
        input_word_length, input_fraction_length));

grid(ax, "on");
xlabel(ax, "Frequency (Hz)");
ylabel(ax, "Normalized Power (dB)");
title('Floating-Point vs Fixed-Point Spectrum');

legend('Floating point', ...
       sprintf('Fixed point: sfix%d En%d', ...
       input_word_length, input_fraction_length), ...
       'Location', 'best');

xlim(ax, [0 fs/2]);
ylim(ax, [-90 5]);