%% Run complete Stage 2 floating-point workflow

clear;
clc;
close all;

%% Locate this script and repository
script_folder = fileparts(mfilename("fullpath"));

%% Run initialization
run(fullfile(script_folder, "stage2_init.m"));

% stage2_init.m contains "clear", so recreate path variables afterward.
script_folder = fileparts(mfilename("fullpath"));
repo_root = fileparts(script_folder);

model_file = fullfile( ...
    repo_root, ...
    "simulink", ...
    "spectrum_analyzer_floating_point.slx" ...
);

plot_script = fullfile( ...
    script_folder, ...
    "plot_stage2_results.m" ...
);

%% Verify model exists
if ~isfile(model_file)
    error("Simulink model not found: %s", model_file);
end

%% Run Simulink model
out = sim(model_file);

%% Extract logged outputs
stage2_power = out.stage2_power;
stage2_peak_power = out.stage2_peak_power;
stage2_peak_bin = out.stage2_peak_bin;
stage2_peak_frequency = out.stage2_peak_frequency;

%% Plot and save results
run(plot_script);