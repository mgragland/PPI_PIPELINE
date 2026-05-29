function smooth_individual_runs(bold_files, smoothing_kernel, new_output_dir)
all_files = dir(bold_files);

% Ignore hidden files (starting with .)
num_bold_runs = all_files(~startsWith({all_files.name}, '.') & ~startsWith({all_files.name}, 'concat'));
for i=1:length(num_bold_runs)
    bold_scan=fullfile(bold_files, num_bold_runs(i).name);
    smooth_bold_scan(bold_scan, smoothing_kernel);
end

%% move smoothed scan to new directory for future compatibility with rest of pipeline
all_files = dir(bold_files);
new_smoothed= all_files(startsWith({all_files.name}, 'ssub');

for ii=1:length(new_smoothed)
    old_dir=fullfile(bold_files, new_smoothed(ii).name);
    new_output_dir=fullfile(new_output_dir, new_smoothed(ii).name);
    movefile(old_dir, new_output_dir);
end
end

