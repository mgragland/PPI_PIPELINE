%% Script to create event regressors to load into SPM
% Written by Madeline Ragland Feb 2026 to model individual runs
% formated: name, onset, duration in cell format

%% Important Parameters 
% Input: 
% 1. Txt files: contains one column with stim pres time of trial type

% Output
% 1. SPM compliant regression vars which include name, onset, duration

%% Main Script
mainFolder='/home/raglandm/FLAP/task_reg';

% Find Subject Directories
files = dir(fullfile(mainFolder)); % Change '*.txt' to match the file extension of your data
files = files(~startsWith({files.name}, '.'));  % remove files starting with '.'

for N=1:2
    if N==1
        session='pre';
    elseif N==2
        session='post';
    end
    % Iterate through each subject's data
    for i=1:length(files)
        subject=files(i).name
        if startsWith(subject, 'fb')
            sites='UAB';
        elseif startsWith(subject, 'fr')
            sites='UCR';
        elseif startsWith(subject, 'fn')
            sites='NE';
        elseif startsWith(subject, 'fm')
            continue
        end
        dataFolder = fullfile(mainFolder, subject);   % full path to each file
        trial_events_by_run(subject, dataFolder, session); % main script for creating design matrix- task reg

    end

end

