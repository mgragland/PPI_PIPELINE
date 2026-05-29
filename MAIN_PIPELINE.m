%% MAIN SCRIPT TO RUN PPI ANALYSIS FOR FLAP STUDY DATA 
% Created 4-29-2026 using preconstructed scripts and functions
% Broken Down into 4 Larger Steps
% Each script iterates through the code twice: pre and post 

%% Step 1: Create Task Regressors to Import into SPM 
% Task Regressors--> Event Type, Duration and Onset Time 
% Motion Regressors--> fmriprep confounds file, each col represents a
% parameter

addpath(genpath('Step1_Task_Regressors'))

create_event_matrix % Create Event Matrix for SPM

motion_confounds % Create Motion Confounds for SPM 

%% Step 1B: Smooth BOLD Data
addpath("Step1B_Smooth_BOLD_Data")
check_if_smoothed % Smooth BOLD Data


%% Step 1C: Check for ROI Compatibility/Resample
addpath(genpath('Step1C_ROI_CHECK'))
ROI_CHECK

%% Step 2: First Level-Analysis 
addpath(genpath('Step2_First_Level_Analysis'))
main_script_6_sessions

%% Step 3: GPPI 
addpath(genpath('Step3_GPPI'))
gppi_batch_script

%% Step 4: Statistics 
% Paired T-Test to Compare Post-Pre 
statistics_main_script

%% Step 5: ROI Identification
save_cluster_stats % save the coordinates and T stats
atlas_region_id % using spm_atlas identify region that voxel is a part of 
