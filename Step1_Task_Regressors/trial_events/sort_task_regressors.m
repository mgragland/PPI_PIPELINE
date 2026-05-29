function   sort_task_regressors(files, k, subject, new_folder, session)
% create dir to save 

savefigures = fullfile('/data/user/home/raglandm/FLAP/task_reg/SPM_MAT', subject, session);
if ~exist(savefigures, "dir")
    mkdir(savefigures)
end

for ii=1:length(files)
    filename = files(ii).name;    % Get the file name
    filepath = fullfile(new_folder, filename);  % Construct the full file path
    data=readmatrix(filepath);
    if contains(filename, 'CI_TRL')
        names{ii}={'CI Trained'};
    elseif contains(filename, 'CI_URL')
        names{ii}={'CI Untrained'};
    elseif contains(filename, 'Gabor_TRL')
        names{ii}={'Gabor Trained'};
    elseif contains(filename, 'Gabor_URL')
        names{ii}={'Gabor Untrained'};
    end

    onsets{ii}=data;

    %% Duration
    durations{ii} = repmat(0.2, length(onsets{ii}), 1);
    if ii==length(files)
        names = cellfun(@(x) x{1}, names, 'UniformOutput', false);
        % Save

        save_name = sprintf('SPM_VARS_run%d.mat', k);

        save(fullfile(savefigures, save_name), 'names', 'onsets', 'durations');
    end
end