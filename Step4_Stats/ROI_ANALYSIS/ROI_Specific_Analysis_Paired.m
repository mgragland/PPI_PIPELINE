%% Summarize Values from ROI: PAIRED
% written by Madeline Ragland with help from ChatGPT 
% Create Table of Mean Voxel Values within ROI for all Contrasts
clear all 
% Initalize SPM
addpath(genpath('/home/raglandm/spm'))

% Input Contrast_Name, TT, ROI of interest
contrast_name={'PPI_PPI_Trained_minus_Untrained'};
TT='TT4'; % TT1 OR TT4
roi_name='DorsAttn'; %'Cont' OR 'DorsAttn'
TRL={'Left_Trained'}; %Left_Trained OR Right_Trained

% initialize
contrast_vals=[];

%
main_dir=fullfile('/home/raglandm/FLAP/SPM_OUTPUT_GPPI/', TT, 'Paired_T', TRL, contrast_name);
load(fullfile(char(main_dir), 'SPM.mat'))

% Separate Out Pre and Post
pre_data=SPM.xY.P(1:2:end);
post_data=SPM.xY.P(2:2:end);

for i=1:2
    if i==1
        data=pre_data;
        % Find Sub Names
        sub_names = cellstr(data);
        subjects = regexp(sub_names, 'sub-[^/]+', 'match', 'once');
    else
        data=post_data;
    end
    
    % ROI
    roi_dir=fullfile('/data/project/vislab/a/FLAP/MASKS_YEO_ATLAS/', [roi_name, '_mask.nii']);

    % get pre data 
    vals = spm_summarise(data, roi_dir, @mean);
    contrast_vals=[contrast_vals, vals];
end

%% Find Difference Pre-Post
for i=1:length(contrast_vals)
    contrast_vals(i,3)=contrast_vals(i,2)-contrast_vals(i,1);
end

%% Statistics Pre and Post 
% Pre Data Different from 0  
[h,p1,ci,stats1] = ttest(contrast_vals(:,1), 0, 'Tail', 'both'); %
stats1.p=p1;
stats1.mean=mean(contrast_vals(:,1));

% Post Data Different from 0
[h,p2,ci,stats2] = ttest(contrast_vals(:,2), 0, 'Tail', 'both');  
stats2.p=p2;
stats2.mean=mean(contrast_vals(:,2));

% Difference 
[h,p3,ci,stats3] = ttest(contrast_vals(:,3), 0, 'Tail', 'right'); % is post-pre > 0 
stats3.p=p3;
stats3.mean=mean(contrast_vals(:,3));


%% Create Table for Stats 
stat_names={'mean','tstat', 'df', 'sd', 'p'}';
stat_params=[stats1.mean, stats2.mean, stats3.mean; stats1.tstat, stats2.tstat, stats3.tstat; stats1.df, stats2.df, stats3.df; stats1.sd, stats2.sd, stats3.sd; stats1.p, stats2.p, stats3.p];


%% Table Name 
names={'Pre_Trained_minus_Untrained', 'Post_Trained_minus_Untrained', 'Change_Post-Pre'};
T = array2table(contrast_vals, 'VariableNames', names);
T.Subject = subjects(:);   % add subject column
T = movevars(T, 'Subject', 'Before', 1);  % make it first column

% add stats 
stats_table = array2table(stat_params, 'VariableNames', names);
stats_table.Subject = stat_names;
stats_table = movevars(stats_table, 'Subject');

% Append stats rows to main table
T = [T; stats_table];

% Save Table 
save_dir=char(fullfile('/home/raglandm/FLAP/SPM_OUTPUT_GPPI/', TT, 'Paired_T', TRL, 'ROI_Contrast_Tables'));
if ~exist(save_dir, "dir")
    mkdir(save_dir)
end

out_file = fullfile(save_dir, [roi_name, '.csv']);
writetable(T, out_file, 'Delimiter', ',');
