%% Read CSV FILES FROM SPM
% script to identify and store confounds related to specific motion parameters (acompcor, head motion, etc)
% will create matrix file with motion parameters stored in a variable name that is compatible with SPM

% Inputs: 
   % 1. User identifies which confounds to include from fmriprep confound csv (head motion (6 or 24), acompcor, cosine, ICA, etc) 
   % 2. Columns from fmriprep confound csv extracted 

% Outputs 
   % SPM Compliant regressor file with columns representing the motion
   % parameter per BOLD volume collected per run

for n=1:2
    if n==1
        session='pre';
    elseif n==2
        session='post';
    end
    motion_parameters_num=24; % how many motion parameters to include as regressors
    include_acompcor=1; % should acompcor and cosine regressors be included

    %% Find Motion Paramaters for Each Relevant Confound (pulled from fMRIprep)
    % ACompCor
    if include_acompcor==1
        acompcor_vars={'a_comp_cor_00', 'a_comp_cor_01','a_comp_cor_02','a_comp_cor_03','a_comp_cor_04','a_comp_cor_05'};
        cosine={'cosine00', 'cosine01', 'cosine02'};
    else
        acompcor_vars={};
        cosine={};
    end

    % Head Motion
    if motion_parameters_num==24
        head_motion={'rot_x', 'rot_x_derivative1', 'rot_x_derivative1_power2', 'rot_x_power2', 'rot_y', 'rot_y_derivative1', 'rot_y_derivative1_power2', 'rot_y_power2', 'rot_z', 'rot_z_derivative1', 'rot_z_derivative1_power2', 'rot_z_power2', 'trans_x', 'trans_x_derivative1', 'trans_x_derivative1_power2', 'trans_x_power2', 'trans_y', 'trans_y_derivative1', 'trans_y_derivative1_power2', 'trans_y_power2', 'trans_z', 'trans_z_derivative1', 'trans_z_derivative1_power2', 'trans_z_power2'};
    elseif motion_parameters_num==6
        head_motion={'rot_x', 'rot_y','rot_z', 'trans_x', 'trans_y',  'trans_z'};
    end

    % Compiled Motion Parameters
    motion_parameters=horzcat(acompcor_vars, cosine, head_motion);
    motion_parameters_char = num2str(motion_parameters_num); %needed for filename when saving

    %% DIR which stores fmriprep motion confounds csv file 
    main_dir=fullfile('/home/raglandm/FLAP/fmriprep_motion_confounds', session);

    % Find Subject Directories
    files = dir(fullfile(main_dir)); % Change '*.txt' to match the file extension of your data
    files = files(startsWith({files.name}, 'sub-'));  % remove files starting with '.'

    % Initialize Variables
    total_sub_missing_tr={};

    % Iterate Through Subject Directories
    for i=1:length(files)
        subject=files(i).name
        skipSubs = {'fb1001', 'fb1003', 'fb1006', 'fb1010', 'fb1011', 'fb1016', 'fb1019', 'fb1020', 'fb1022', 'fb1032', 'fb1033', 'fb1034', 'fb1036', 'fb1039', 'fb1045', 'fb1046', 'fb1049', 'fb1053', 'fb1057', 'fb1058', 'fb1059', 'fb1061', 'fb1065', 'fb1068', 'fr1001', 'fr1002', 'fr1003', 'fr1007', 'fr1011', 'fr1015', 'fr1019', 'fn1009', 'fn1010', 'fn1011', 'fn1012', 'fn1014', 'fn1015', 'fn1017'};

        if ismember(subject, skipSubs)
            continue
        end

        subj_dir = fullfile(main_dir, subject);

        % List files within subject directory
        confound_files = dir(subj_dir);

        % Keep only SPM confound files
        confound_files = confound_files(contains({confound_files.name}, 'SPM_confounds'));

        %% Find Motion Parameter Names in FMRIPREP Confound File
        motion_all_runs=[];
        droppedTRs={};
        for ii=1:length(confound_files)
            [motion_confounds_run, droppedTR]=find_relevant_confounds_ind_run(confound_files(ii), subj_dir, motion_parameters);
            R=motion_confounds_run;

            %% Save Mat Files for SPM per RUN
            save_dir=fullfile('/home/raglandm/FLAP/motion_confounds', subject, session)
            if ~exist(save_dir, 'dir')
                mkdir(save_dir)
            end

            filename=['motion_concat_run', num2str(ii)];
            save_path = fullfile(save_dir, filename);
            save(save_path, 'R')
        end
    end
end