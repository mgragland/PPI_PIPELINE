%% Read LUT Table for ROI Selection
% written by Madeline Ragland, May 2026

% Inputs
% 1. ROI- parcellation name from the 7 network in the Schaefer Atlas (2018)
% 2. Resampled Schaefer Atlas at 1.5mm resolution to match 1.5mm resolution
% of FLAP BOLD Data 
% 3. LUT (Look Up Table) that corresponds to Schaefer Atlas 
% 4. 

%% Inputs
specific=0; %specific=0 for network- VisCent vs specific=1 for network-VisCent-ExStr
% which network
parcel_number=400;
network_number=17;


%% Directories for Lut Table and Atlas File 
lut_table_dir = '/data/project/vislab/MISC/atlases/Schaefer2018_LocalGlobal/Parcellations/MNI/fsleyes_lut/';
atlas_file='/data/project/vislab/MISC/atlases/Schaefer2018_LocalGlobal/Parcellations/MNI/rSchaefer2018_400Parcels_17Networks_order_FSLMNI152_1.5mm.nii';

% Find ROI_Name
[parcellation_type, ROI_name, lut]=get_ROI_name(parcel_number, network_number, lut_table_dir, specific)


%% LOAD ATLAS NII and INFO
atlas = niftiread(atlas_file);
info  = niftiinfo(atlas_file);


%% Find ROI of Interest 
labels = string(lut{:, end});
% Extract numeric ROI indices (first column)
roi_ids = lut{:, 1};
roi_mask_rows = contains(labels, ROI_name);   % FPN = "Cont"
mask_ids = roi_ids(roi_mask_rows);

%% ---- BUILD MASK FROM ATLAS DATA ----
output_mask_dir=fullfile('/data/project/vislab/a/FLAP/MASKS_YEO_ATLAS', parcellation_type);
if ~exist(output_mask_dir, "dir")
    mkdir(output_mask_dir)
end
output_mask_file = fullfile(output_mask_dir, [ROI_name, '_mask']);
fpn_mask = ismember(atlas, mask_ids);
%% Outputs
niftiwrite(single(fpn_mask), output_mask_file, info, 'Compressed', true);

fprintf('Saved FPN mask to: %s\n', output_mask_file);


