%% Written by Madeline 2-20-2026
% Extract VOI coordinates to feed into gppi
addpath(genpath('/home/raglandm/spm'))
addpath(genpath('/home/raglandm/FLAP/scripts'))
spm('defaults','fmri');
spm_jobman('initcfg');

% Each ROI will be registered to MNI run and resampled
% time series for ROI will be extracted per run and stored in same dir as
load('/data/project/vislab/a/FLAP/preMRIscans/behavioral/SUBS_TT1_TT4.mat')

%% MAIN FOR LOOP
for T=2 % pre and post
    if T==1
        session_num='pre';
    else
        session_num='post';
    end
    %% Set Up Folders
    first_level_dir = '/home/raglandm/FLAP/SPM_OUTPUT_GPPI/';
    BOLD_dir=fullfile('/data/project/vislab/a/FLAP/', [num2str(session_num) 'MRIscans'], 'BIDS', 'FLAP', 'derivatives');
    ROI_folder=fullfile('/data/project/vislab/a/FLAP/', [num2str(session_num) 'MRIscans'],'BIDS', 'FLAP', 'derivatives', 'ReorganizedFreesurferDerivatives2', 'freesurfer');

    for TT=1:2
        if TT==1
            subs=TT1(:,1);
            TRL=TT1(:,2);
            individual_sub={'sub-fr1008', 'sub-fr1009'}
        else
            subs=TT4(:,1);
            TRL=TT4(:,2);
            individual_sub={};
        end


        for ii=1:length(subs)
            % try
                name=subs{ii};
                new_name = "sub-" + string(name)  % convert char to string before concatenation
                if ~ismember(new_name, individual_sub)
                    continue
                end
                TRL_loc=TRL{ii};

                % check to see if ROI file exists
                [ROI_exist, bold_run01]=does_ROI_exist(ROI_folder, new_name, BOLD_dir);

                if ROI_exist==0 % need to resample the ROI
                    resample_ROI_file(TRL_loc, ROI_folder, new_name, bold_run01);
                else
                    fprintf('RESAMPLED ROI ALREADY EXISTS\n')
                end

            % catch ME
            %     % Optional: catch any unexpected error and skip
            %     warning('Subject %s skipped due to error: %s', string(new_name), ME.message);
            %     continue
            % end
        end
    end
end