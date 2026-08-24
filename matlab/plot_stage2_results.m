%% Plot Stage 2 floating-point results

% Retrieve logged spectrum data.
if exist("out", "var") && isa(out, "Simulink.SimulationOutput")
    saved_power = out.stage2_power;
elseif exist("stage2_power", "var")
    saved_power = stage2_power;
else
    error("No spectrum data found. Run matlab/run_stage2.m first.");
end

% Extract numeric data.
if isa(saved_power, "timeseries")
    power_data = squeeze(saved_power.Data);
else
    power_data = squeeze(saved_power);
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

%% Create spectrum figure explicitly

fig = figure( ...
    "Color", "white", ...
    "Visible", "on" ...
);

ax = axes(fig);
ax.Color = "white";
ax.XColor = "black";
ax.YColor = "black";

plot(ax, frequency_axis, power_db, "LineWidth", 1.2);
grid(ax, "on");

xlabel(ax, "Frequency (Hz)");
ylabel(ax, "Normalized Power (dB)");
title(ax, "Stage 2 Floating-Point Power Spectrum");

xlim(ax, [0 fs/2]);
ylim(ax, [-120 5]);

hold(ax, "on");

plot( ...
    ax, ...
    dominant_frequency, ...
    power_db(dominant_bin + 1), ...
    "o", ...
    "MarkerSize", 7, ...
    "LineWidth", 1.5 ...
);

text( ...
    ax, ...
    dominant_frequency, ...
    power_db(dominant_bin + 1), ...
    sprintf("  Bin %d, %.1f Hz", ...
    dominant_bin, dominant_frequency), ...
    "Color", "black" ...
);

%% Save figure relative to repository root

script_folder = fileparts(mfilename("fullpath"));
repo_root = fileparts(script_folder);
results_directory = fullfile(repo_root, "results");

if ~isfolder(results_directory)
    mkdir(results_directory);
end

output_file = fullfile( ...
    results_directory, ...
    "stage2_floating_point_spectrum.png" ...
);

drawnow;
pause(0.5);

if isfile(output_file)
    delete(output_file);
end

exportgraphics( ...
    fig, ...
    output_file, ...
    "Resolution", 200, ...
    "BackgroundColor", "white" ...
);

fprintf("\nSpectrum figure saved to:\n%s\n", output_file);