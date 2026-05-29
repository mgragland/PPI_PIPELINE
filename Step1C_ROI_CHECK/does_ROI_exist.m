% Function to find whether the ROI has been resampled to match fMRI prep
% MNI space for BOLD scans 
function   [ROI_exist, bold_run01]=does_ROI_exist(ROI_folder, new_name, BOLD_dir)
% find all ROI_files
ROI_dir=fullfile(ROI_folder, new_name, 'label', 'ROI', 'unzip_ROI', 'MNI');
desired_ROI_file = dir(fullfile(ROI_dir, 'resampled*.nii'));

if ~isempty(desired_ROI_file)
    ROI_exist=1;
    bold_run01=0;
else
    ROI_exist=0;
    bold_dir_sub=fullfile(BOLD_dir, new_name,'func', 'MNI_mask_preproc_files', 'MNI_mask_applied', 'smoothed_MNI_files');
    % Get all .nii files in the folder
    all_files = dir(fullfile(bold_dir_sub, '*.nii')); % note this is not smoothed but the file used when running the smoothing function

    % Filter: contains 'run-01' but does NOT contain 'ssub'
    files = all_files(contains({all_files.name}, 'run-01') & ~contains({all_files.name}, 'ssub') & ~contains({all_files.name}, 'rsub'));

    % Get full paths (optional)
    bold_run01 = fullfile(bold_dir_sub, {files.name});

end
end

