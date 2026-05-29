Analysis_prompt = {'Training Type (TT1, TT2, TT3, TT4)', 'Contrast (Trained_minus_Untrained, Trained_minus_Baseline, Untrained_minus_Baseline)', 'TRL (Left_Trained OR Right_Trained)'};
Analysis_dialog_title = 'Give Analysis Information';
num_lines = 1;
Analysis_default_answer = {'', '', ''};
Analysis_info = inputdlg(Analysis_prompt, Analysis_dialog_title, num_lines, Analysis_default_answer);

training_group=Analysis_info{1};
contrast=['PPI_PPI_' Analysis_info{2}]; 
TRL_side= Analysis_info{3};

spm_results_dir=fullfile('/home/raglandm/FLAP/SPM_OUTPUT_GPPI',training_group, 'Paired_T', TRL_side, contrast); 


name='results_MNI_space.mat';
load(fullfile(spm_results_dir, name));
% MNI Coords
MNI_coords=results_MNI_space(:,1:3);

%% Identify regions based on MNI coordinates 
atlas = spm_atlas('load','Neuromorphometrics');

%% Identify Region based on MNI 
% FORMAT Q = spm_atlas('query',xA,XYZmm)
for i=1:length(MNI_coords)
    MNI_xyz=(MNI_coords(i,1:3))';
    Q=spm_atlas('query', atlas, MNI_xyz);
    Q_names{i}=string(Q);
end


%% Create Table
Table_ROI = table( ...
    results_MNI_space(:,1), ...
    results_MNI_space(:,2), ...
    results_MNI_space(:,3), ...
    results_MNI_space(:,4), ...   % T-values (if included)
    string(Q_names'), ...
    'VariableNames', {'X','Y','Z','T','Region'});

save_ROI_table=fullfile(spm_results_dir, "Table_ROI.mat");
save(save_ROI_table, "Table_ROI");
