% Save Z Score and Coordinates of Significant Voxels 
%% Define Statistical Test
Analysis_prompt = {'Training Type (TT1, TT2, TT3, TT4)', 'Contrast (Trained_minus_Untrained, Trained_minus_Baseline, Untrained_minus_Baseline)', 'TRL (Left_Trained OR Right_Trained)'};
Analysis_dialog_title = 'Give Analysis Information';
num_lines = 1;
Analysis_default_answer = {'', '', ''};
Analysis_info = inputdlg(Analysis_prompt, Analysis_dialog_title, num_lines, Analysis_default_answer);

training_group=Analysis_info{1};
contrast=['PPI_PPI_' Analysis_info{2}]; 
TRL_side= Analysis_info{3};

spm_output_dir=fullfile('/home/raglandm/FLAP/SPM_OUTPUT_GPPI',training_group, 'Paired_T', TRL_side, contrast); 

XYZ = xSPM.XYZ'; % matrix space 
MNI_coords=xSPM.XYZmm';
Tvals = xSPM.Z';

results_matrix_space = [XYZ Tvals];
results_MNI_space=[MNI_coords Tvals]

% Save Two Matrices 
save_name_1=fullfile(spm_output_dir, 'results_matrix_space.mat');
save_name_2=fullfile(spm_output_dir, 'results_MNI_space.mat');

save(save_name_1, 'results_matrix_space')
save(save_name_2, 'results_MNI_space')

