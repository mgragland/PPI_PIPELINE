function trial_events_by_run(subject, dataFolder, session) % main script for creating design matrix
    for k=1:6
        run_folder=fullfile(dataFolder, session, ['session_', num2str(k)]);
        files = dir(fullfile(run_folder)); % Change '*.txt' to match the file extension of your data
        files = files(~startsWith({files.name}, '.'));  % remove files starting with '.'
        name={};
        onsets={};
        duration={};
        sort_task_regressors(files, k, subject, run_folder, session)
    end
end
