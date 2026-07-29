%% Plot Stage 2 floating-point results

% Extract numeric data from the Simulink timeseries.
if isa(stage2_power, "timeseries")
    power_data = squeeze(stage2_power.Data);
else
    power_data = squeeze(stage2_power);
end

disp("Extracted power-data size:")
disp(size(power_data))

% Select the final complete spectrum frame.
if size(power_data, 1) == (N/2 + 1)
    final_power = power_data(:, end);
elseif size(power_data, 2) == (N/2 + 1)
    final_power = power_data(end, :).';
else
    error( ...
        "Could not identify the %d-bin spectrum dimension. Actual size: %s", ...
        N/2 + 1, ...
        mat2str(size(power_data)) ...
    );
end

% Normalize for easier visual interpretation.
normalized_power = final_power / max(final_power);

% Avoid log10(0).
power_db = 10*log10(normalized_power + eps);

[dominant_power, dominant_position] = max(final_power(2:end));
dominant_bin = dominant_position;
dominant_frequency = dominant_bin * fs/N;

fprintf("\nFloating-point spectrum result\n");
fprintf("--------------------------------\n");
fprintf("Dominant FFT bin: %d\n", dominant_bin);
fprintf("Dominant frequency: %.3f Hz\n", dominant_frequency);
fprintf("Peak power: %.6f\n", dominant_power);

figure;
plot(frequency_axis, power_db, "LineWidth", 1.2);
grid on;
xlabel("Frequency (Hz)");
ylabel("Normalized Power (dB)");
title("Stage 2 Floating-Point Power Spectrum");
xlim([0 fs/2]);
ylim([-120 5]);

hold on;
plot(...
    dominant_frequency, ...
    power_db(dominant_bin + 1), ...
    "o", ...
    "MarkerSize", 7, ...
    "LineWidth", 1.5);

text(...
    dominant_frequency, ...
    power_db(dominant_bin + 1), ...
    sprintf("  Bin %d, %.1f Hz", ...
    dominant_bin, dominant_frequency));

%% Save figure reliably relative to this script

script_folder = fileparts(mfilename("fullpath"));
repo_root = fileparts(script_folder);
results_directory = fullfile(repo_root, "results");

if ~exist(results_directory, "dir")
    mkdir(results_directory);
end

output_file = fullfile( ...
    results_directory, ...
    "stage2_floating_point_spectrum.png" ...
);

exportgraphics(gcf, output_file, "Resolution", 200);

fprintf("Spectrum figure saved to:\n%s\n", output_file);