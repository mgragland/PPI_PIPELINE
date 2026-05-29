function     selected_ROI=find_specific_ROI(ROI_name, lut)

labels = string(lut{:, end});
roi_mask_rows = contains(labels, ROI_name);   % FPN = "Cont"
matching_labels = labels(roi_mask_rows);

% Step 1: isolate everything after "LH_"
tmp = extractAfter(matching_labels, "H_");

% Step 2: remove final "_number"
tmp2 = regexprep(tmp, "_\d+$", "");

% Result
network_labels = unique(tmp2);

%% Identify the Network Label of Interest
[idx, tf] = listdlg( ...
    'PromptString','Select Network:', ...
    'SelectionMode','single', ...
    'ListString', cellstr(network_labels));

if tf == 1
    selected_ROI = network_labels(idx);
else
    selected_ROI = "";
end

end