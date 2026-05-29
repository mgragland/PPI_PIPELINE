%% Script to create a first level GLM including independent regressors for each run 
% SMOOTH FILES
addpath(genpath('/home/raglandm/FLAP/scripts'))
addpath(genpath('/home/raglandm/spm'))
spm('defaults','fmri');
spm_jobman('initcfg');

%% Define TT1-TT4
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
                new_name = "sub-" + string(name)  % convert char to string before concatenation
                
                %% Check to See if SPM.MAT Already Exists
                output_dir=fullfile('/home/raglandm/FLAP/SPM_OUTPUT_GPPI/', new_name, session_num);
                if ~exist("output_dir", "dir")
                    mkdir(output_dir)
                end

                SPM_mat=fullfile(output_dir, "SPM.mat");
                if exist(SPM_mat, "file")
                    fprintf('SPM_MAT ALREADY EXISTS\n')
                    continue
                else
                    %% Define Folders
                    % Bold Data 
                    smoothed_bold_dir=fullfile(main_dir, new_name, 'func', 'MNI_mask_preproc_files', 'MNI_mask_applied', 'smoothed_MNI_files', 'smoothed_5')
                    % Define Task Regressors
                    task_dir=fullfile('/home/raglandm/FLAP/task_reg/SPM_MAT/', name, session_num);
                    % Define Motion Regressors
                    motion_dir=fullfile('/home/raglandm/FLAP/motion_confounds/', new_name, session_num);

                    % Ensure Run Names are Stored Appropriately (in order)
                    [bold_scans, task_reg, motion_reg]=sort_files_sessions(smoothed_bold_dir, task_dir, motion_dir);

                    %% run SPM Model 
                    highpass_f=Inf;
                    run_SPM_6_session_model(bold_scans, task_reg, motion_reg, output_dir, highpass_f)
                end
            catch ME
                % ===== ERROR HANDLING =====
                warning('Subject %s failed: %s', new_name, ME.message);
                continue
            end
        end
    end
end



  
