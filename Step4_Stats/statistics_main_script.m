addpath(genpath('/home/raglandm/spm'))
addpath(genpath('/home/raglandm/FLAP'))
spm('defaults','fmri');
spm_jobman('initcfg');
%% Define Statistical Test
Analysis_prompt = {'Test (Sample_T, Paired_T)', 'Contrast (Trained_minus_Untrained, Trained_minus_Baseline, Untrained_minus_Baseline)'};
Analysis_dialog_title = 'Give Analysis Information';
num_lines = 1;
Analysis_default_answer = {'', '', '', ''};
Analysis_info = inputdlg(Analysis_prompt, Analysis_dialog_title, num_lines, Analysis_default_answer);

stat_test=Analysis_info{1};
name_contrast=['PPI_PPI_' Analysis_info{2}]
%% Define TT1-TT4
load('/data/project/vislab/a/FLAP/preMRIscans/behavioral/SUBS_TT1_TT4.mat')
% name_contrast='PPI_PPI_Trained_minus_Untrained'
%% MAIN FOR LOOP
main_dir = '/home/raglandm/FLAP/SPM_OUTPUT_GPPI/';
for N=2 % Define Two Groups
    if N==1
        subs=TT1(:,1);
        TRL=TT1(:,2);
        trainingtype='TT1';
       
    else
        subs=TT4(:,1);
        TRL=TT4(:,2);
        trainingtype='TT4';
        
    end

    pre_contrast_left={};
    pre_contrast_right={};
    post_contrast_left={};
    post_contrast_right={};

    for ii=1:length(subs)
        name=subs{ii};
        new_name = "sub-" + string(name);

        % Find Pre
        files_pre = dir(fullfile(main_dir, new_name, 'pre', name_contrast, 'con*.nii'));
        files_post = dir(fullfile(main_dir, new_name, 'post', name_contrast, 'con*.nii'));
        if TRL{ii}==1
            if ~isempty(files_pre) && ~isempty(files_post)
                pre_contrast_left{ii}  = char([fullfile(files_pre(1).folder, files_pre(1).name) ',1']);
                post_contrast_left{ii} = char([fullfile(files_post(1).folder, files_post(1).name) ',1']);
            end
        else
            if ~isempty(files_pre) && ~isempty(files_post)
                pre_contrast_right{ii}  = char([fullfile(files_pre(1).folder, files_pre(1).name) ',1']);
                post_contrast_right{ii} = char([fullfile(files_post(1).folder, files_post(1).name) ',1']);
            end
        end
    end

    %% remove empty cells
    pre_contrast_left = pre_contrast_left(~cellfun('isempty', pre_contrast_left));
    post_contrast_left = post_contrast_left(~cellfun('isempty', post_contrast_left));

    pre_contrast_right = pre_contrast_right(~cellfun('isempty', pre_contrast_right));
    post_contrast_right = post_contrast_right(~cellfun('isempty', post_contrast_right));

    %% Run Paired T Tes: Pre and Post
    if strcmp(stat_test, 'Paired_T')
        for a=1:2
            if a==1
                trained_side='Left_Trained';
                pre_contrast=pre_contrast_left;
                post_contrast=post_contrast_left;
            else
                trained_side='Right_Trained';
                pre_contrast=pre_contrast_right;
                post_contrast=post_contrast_right;
            end

            output_dir=fullfile('/home/raglandm/FLAP/SPM_OUTPUT_GPPI/', trainingtype,'Paired_T', trained_side, '/', name_contrast)
            if ~exist(output_dir, "dir")
                mkdir(output_dir)
            end

            paired_t_test_batch(output_dir, pre_contrast, post_contrast) % Left Trained
        end

    elseif strcmp(stat_test, 'Sample_T')
        trained_side={'pre_left', 'pre_right', 'post_left', 'post_right'};
        contrast_types={pre_contrast_left, pre_contrast_right, post_contrast_left, post_contrast_right};

        for j=1:length(contrast_types)
            % Define Output Dir
            output_dir=fullfile('/home/raglandm/FLAP/SPM_OUTPUT_GPPI/', trainingtype,'OneSample', trained_side{j}, '/', name_contrast)
            if ~exist(output_dir, "dir")
                mkdir(output_dir)
            end
            % Run One Sample on Pre/Post Contrasts
            one_sample_t_test_batch(output_dir, contrast_types{j})
        end

    end
end

       


