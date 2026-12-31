%% Run Stage 3 fixed-point model

clear;
clc;
close all;

script_folder = fileparts(mfilename("fullpath"));

%% Initialize Stage 3 variables
run(fullfile(script_folder, "stage3_init.m"));

% Rebuild paths after initialization in case the script clears variables.
script_folder = fileparts(mfilename("fullpath"));
repo_root = fileparts(script_folder);

floating_model = fullfile( ...
    repo_root, ...
    "simulink", ...
    "spectrum_analyzer_floating_point.slx" ...
);

fixed_model = fullfile( ...
    repo_root, ...
    "simulink", ...
    "spectrum_analyzer_fixed_point_stage3_validated.slx" ...
);

%% Run both references

floating_out = sim(floating_model);
fixed_out = sim(fixed_model);

%% Extract logged results

stage2_power = floating_out.stage2_power;
stage3_power = fixed_out.stage3_power;

stage3_peak_power = fixed_out.stage3_peak_power;
stage3_peak_bin = fixed_out.stage3_peak_bin;
stage3_peak_frequency = fixed_out.stage3_peak_frequency;

fprintf("\nStage 3 validated fixed-point model\n");
fprintf("---\n");
fprintf("Detected bin: %.0f\n", ...
    stage3_peak_bin.Data(end));
fprintf("Detected frequency: %.3f Hz\n", ...
    stage3_peak_frequency.Data(end));


run(fullfile( ...
    script_folder, ...
    "compare_stage3_input_quantization.m" ...
));