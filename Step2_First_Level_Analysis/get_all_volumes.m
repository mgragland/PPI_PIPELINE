function  [bold_volumes]= get_all_volumes(bold_scans)

% bold_scans{r} is the full path to the 4D NIfTI file
V = spm_vol(char(bold_scans));  % struct array, one per volume
bold_volumes = arrayfun(@(v) v.fname, V, 'UniformOutput', false);  % cell array of all volumes

end