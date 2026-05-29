%%
addpath(genpath('/home/raglandm/spm'))
addpath(genpath('/home/raglandm/FLAP/scripts'))
spm('defaults','fmri');
spm_jobman('initcfg');

%% Define TT1-TT4
load('/data/project/vislab/a/FLAP/preMRIscans/behavioral/SUBS_TT1_TT4.mat')

%% MAIN FOR LOOP
for T=1:2 % pre and post
    main_dir='/home/raglandm/FLAP/SPM_OUTPUT_GPPI/'

    if T==1
        session_num='pre';
        ROI_dir='/data/project/vislab/a/FLAP/preMRIscans/BIDS/FLAP/derivatives/ReorganizedFreesurferDerivatives2/freesurfer/'
    else
        session_num='post';
        ROI_dir='/data/project/vislab/a/FLAP/postMRIscans/BIDS/FLAP/derivatives/ReorganizedFreesurferDerivatives2/freesurfer/'
    end

    for N=1:2 % Define Two Groups
        if N==1
            subs=TT1(:,1);
            TRL=TT1(:,2);
        else
            subs=TT4(:,1);
            TRL=TT4(:,2);
        end

        for ii=1:length(subs)
            try
                name=subs{ii};
                new_name = "sub-" + string(name)
                PPI_file=fullfile(main_dir, new_name, session_num, 'PPI_PPI_Trained_minus_Untrained');
                if exist(PPI_file, 'dir')
                    fprintf('gPPI ALREADY RUN; SKIPPING SUB\n')
                    continue
                else
                    % Find Directories
                    VOI_dir=fullfile(ROI_dir, new_name, 'label', 'ROI', 'unzip_ROI', 'MNI');
                    VOI_files=dir(fullfile(VOI_dir, 'resampled*'));
                    if length(VOI_files)<1
                        fprintf('VOI file does not exist\n')
                        continue
                    else
                        VOI_file=fullfile(VOI_dir, VOI_files(1).name);

                        spm_dir=fullfile(main_dir, new_name, session_num);
                        disp(spm_dir)

                        % function to create gPPI input
                        P=create_P_input(new_name,spm_dir, VOI_file);
                        % run gPPI
                        PPPI(P)
                    end
                end
            catch ME
                fprintf('ERROR for %s\n', name);
                fprintf('%s\n', ME.message);

                clear P VOI_dir spm_dir name new_name
            end
        end
    end
end



