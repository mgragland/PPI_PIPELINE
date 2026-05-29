function [motion_confounds, droppedTR]=find_relevant_confounds_ind_run(file_data, subj_dir, motion_parameters)
csv_path = fullfile(subj_dir, file_data.name);
data = readtable(csv_path);
if size(data,1)~=188
    addpath('/home/raglandm/FLAP/scripts/SPM_MAT^/concat/Motion_Regressors')
    droppedTR=report_badrow_csv(csv_path);
else
    droppedTR=0;
end

col_idx=[];
for i=1:length(motion_parameters)
    idx = find(strcmp(data.Properties.VariableNames, motion_parameters{i}));

    if ~isempty(idx)
        col_idx(end+1) = idx(1);  % take first match
    else
        warning('Column not found: %s', motion_parameters{i});
    end
end

motion_confounds=data{:,col_idx};
end

