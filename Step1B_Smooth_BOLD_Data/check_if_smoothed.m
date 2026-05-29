%% Script to Smooth BOLD Data
% 1.) Checks if smoothed data already exists 
% 2.) If smoothed data does not exist, advances to smoothing function (SPM
% function)


%% Set Smoothing Kernel
smoothing_kernel=5;

%% Load PT Data
load('/data/project/vislab/a/FLAP/preMRIscans/behavioral/SUBS_TT1_TT4.mat')

for T=1:2
    if T==1
        session_num='pre';
    elseif T==2
        session_num='post';
    end
    main_dir = fullfile('/data/project/vislab/a/FLAP', [session_num 'MRIscans'], 'BIDS', 'FLAP', 'derivatives');

    for TT=1:2 % Define Two Groups
        if TT==1
            subs=TT1(:,1);
            TRL=TT1(:,2);
        else
            subs=TT4(:,1);
            TRL=TT4(:,2);
        end
        for i=1:length(subs)
            try
                name=subs{i};
                new_name = "sub-" + string(name);  % convert char to string before concatenation
              
                % Checks to see if smoothed data already exists
                smoothed_bold_dir=fullfile(main_dir, new_name, 'func', 'MNI_mask_preproc_files', 'MNI_mask_applied', 'smoothed_MNI_files', 'smoothed_5');
                smoothed_bolds_scans = dir(fullfile(smoothed_bold_dir, 'ssub*'));
                if length(smoothed_bolds_scans)<6
                    bold_files=fullfile(mainFolder, name, 'func', 'MNI_mask_preproc_files', 'MNI_mask_applied', 'smoothed_MNI_files');
                    smooth_individual_runs(bold_files, smoothing_kernel);
                else
                    fprintf('%s Already Smoothed!!\n', new_name)
                end
            end
        end
    end
end