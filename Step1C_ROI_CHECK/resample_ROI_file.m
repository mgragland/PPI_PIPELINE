%% Function to find the correct ROI name to resample into same MNI dimensions that fmriprep uses 
function resample_ROI_file(TRL_loc, ROI_folder, name, bold_file)
if TRL_loc == 1
    mask_folder = fullfile(ROI_folder, name, 'label', 'ROI', 'unzip_ROI', 'MNI');  % directory path
    mask_dir = dir(mask_folder);  % get all files
    mask_dir = mask_dir(~[mask_dir.isdir]);  % exclude folders
    fileNames = {mask_dir.name};  % cell array of names

    % Look for already resampled leftlocus mask (contains both 'leftlocus' and 'rsub')
    matchIdx = contains(fileNames, 'leftlocus');
    if length(matchIdx)<1
        fprintf('NO MASK\n');
    else
        mask_file = fullfile(mask_folder, fileNames{find(matchIdx,1)});
        resamp_mask(bold_file, mask_file);  % resample
    end

elseif TRL_loc == 2
    mask_folder=fullfile(ROI_folder, name, 'label', 'ROI', 'unzip_ROI', 'MNI');  % directory path;
    mask_dir = dir(mask_folder);  % get all files
    mask_dir = mask_dir(~[mask_dir.isdir]);  % exclude folders
    fileNames = {mask_dir.name};  % cell array of names

    % Look for already resampled leftlocus mask (contains both 'leftlocus' and 'rsub')
    matchIdx = contains(fileNames, 'rightlocus');
    if length(matchIdx)<1
        fprintf('NO MASK\n');
    else
        mask_file = fullfile(mask_folder, fileNames{find(matchIdx,1)});
        resamp_mask(bold_file, mask_file);  % resample
    end
end
