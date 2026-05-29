%% Summarize Values from ROI 
% written by Madeline Ragland with help from ChatGPT 
% Create Table of Mean Voxel Values within ROI for all Contrasts

% Initalize SPM 
addpath(genpath('/home/raglandm/spm'))

% Input Contrast_Name, TT, ROI of interest
contrast_names={'PPI_PPI_Trained_minus_Baseline', 'PPI_PPI_Untrained_minus_Baseline'};
TT='TT'; % TT1 OR TT4
roi_name='Cont'; %'Cont' OR 'DorsAttn'
sessions={'pre_left', 'post_left'};

% initialize 
contrast_vals=[];

for i=1:length(sessions)
    session_num=sessions{i};
    for ii=1:length(contrast_names)
        contrast=contrast_names{ii};

        %
        main_dir=fullfile('/home/raglandm/FLAP/SPM_OUTPUT_GPPI/', TT, 'OneSample', session_num, contrast);
        load(fullfile(main_dir, 'SPM.mat'))

        if i==1 && ii==1
            sub_names = SPM.xY.P;

            if ischar(sub_names)
                sub_names = cellstr(sub_names);
            end

            subjects = regexp(sub_names, 'sub-[^/]+', 'match', 'once');
        end

        % ROI
        roi_dir=fullfile('/data/project/vislab/a/FLAP/MASKS_YEO_ATLAS/', [roi_name, '_mask.nii']);

        vals = spm_summarise(SPM.xY.P, roi_dir, @mean);

        contrast_vals=[contrast_vals, vals];

        clear SPM
    end
end

%% Table Name 
names={'Pre_Trained_minus_Baseline', 'Post_Trained_minus_Baseline', 'Pre_Untrained_minus_Baseline', 'Post_Untrained_minus_Baseline'};
T = array2table(contrast_vals, 'VariableNames', names);
T.Subject = subjects(:);   % add subject column
T = movevars(T, 'Subject', 'Before', 1);  % make it first column

% Save Table 
save_dir=fullfile('/home/raglandm/FLAP/SPM_OUTPUT_GPPI/', TT, 'OneSample', 'ROI_Contrast_Tables');
out_file = fullfile(save_dir, ['Left_Trained_', roi_name, '.csv']);
writetable(T, out_file, 'Delimiter', ',');

