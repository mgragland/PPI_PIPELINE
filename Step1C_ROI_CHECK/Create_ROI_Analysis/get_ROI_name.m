function [parcellation_type, ROI_name, lut]=get_ROI_name(parcel_number, network_number, lut_table_dir, specific)

parcellation_type = string(parcel_number) + "Parcels_" + string(network_number) + "Networks";

% Read LUT FIle 
lut_files = dir(lut_table_dir);
file_names = {lut_files.name};
match_idx = contains(file_names, parcellation_type);
matched_files = lut_files(match_idx);
lut_file=fullfile(lut_table_dir, matched_files.name);
lut = readtable(lut_file, 'FileType', 'text');

Analysis_prompt = {'Location'};

if network_number==7
    location_options = {
        'Vis'
        'SomMot'
        'DorsAttn'
        'SalVentAttn'
        'Limbic'
        'Cont'
        'Default'};
elseif network_number==17
    location_options = {
        'VisCent'
        'VisPeri'
        'SomMotA'
        'SomMotA'
        'DorsAttnA'
        'DorsAttnB'
        'SalVentAttnA'
        'SalVentAttnB'
        'LimbicA'
        'LimbicB'
        'ContA'
        'ContB'
        'ContC'
        'DefaultA'
        'DefaultB'
        'DefaultC'
        'TempPar'};
end

[idx, tf] = listdlg('PromptString', Analysis_prompt{1}, ...
    'SelectionMode','single', ...
    'ListString', location_options);

if specific==1
    ROI_name=find_specific_ROI(location_options{1}, lut)
else
    ROI_name = location_options{idx};
end




