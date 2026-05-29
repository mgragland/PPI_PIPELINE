function run_SPM_6_session_model(bold_scans, event_path, motion_path, output_dir, highPass_f)
addpath('/home/raglandm/spm');
 
matlabbatch{1}.spm.stats.fmri_spec.dir = {char(output_dir)};
matlabbatch{1}.spm.stats.fmri_spec.timing.units = 'secs';
matlabbatch{1}.spm.stats.fmri_spec.timing.RT = 1.5;
matlabbatch{1}.spm.stats.fmri_spec.timing.fmri_t = 16;
matlabbatch{1}.spm.stats.fmri_spec.timing.fmri_t0 = 8;                                               
%% Create model for 6 runs
for r = 1:6
    % bold scans
    bold_volumes = cellstr(spm_select('expand', bold_scans{r})); % grab all 188 volumes for each scan
    matlabbatch{1}.spm.stats.fmri_spec.sess(r).scans = bold_volumes;
    matlabbatch{1}.spm.stats.fmri_spec.sess(r).cond = struct('name', {}, 'onset', {}, 'duration', {}, 'tmod', {}, 'pmod', {}, 'orth', {});
    matlabbatch{1}.spm.stats.fmri_spec.sess(r).multi = {char(event_path{r})};
    matlabbatch{1}.spm.stats.fmri_spec.sess(r).regress = struct('name', {}, 'val', {});
    matlabbatch{1}.spm.stats.fmri_spec.sess(r).multi_reg = {char(motion_path{r})};
    matlabbatch{1}.spm.stats.fmri_spec.sess(r).hpf = highPass_f;
end

matlabbatch{1}.spm.stats.fmri_spec.fact = struct('name', {}, 'levels', {});
matlabbatch{1}.spm.stats.fmri_spec.bases.hrf.derivs = [0 0];
matlabbatch{1}.spm.stats.fmri_spec.volt = 1;
matlabbatch{1}.spm.stats.fmri_spec.global = 'None';
matlabbatch{1}.spm.stats.fmri_spec.mthresh = 0.8;
matlabbatch{1}.spm.stats.fmri_spec.mask = {''};
matlabbatch{1}.spm.stats.fmri_spec.cvi = 'AR(1)';

% RUN 
spm('defaults','fmri');
spm_jobman('initcfg');
spm_jobman('run', matlabbatch);
% spm_jobman('interactive', matlabbatch); % open GUI 

%% Estimate Model 
clear matlabbatch
spm_mat_file = fullfile(output_dir,'SPM.mat');       % might be string
spm_mat_file = char(spm_mat_file);                  % convert to char
matlabbatch{1}.spm.stats.fmri_est.spmmat = {spm_mat_file};
matlabbatch{1}.spm.stats.fmri_est.write_residuals = 0;
matlabbatch{1}.spm.stats.fmri_est.method.Classical = 1;
spm_jobman('run', matlabbatch);

end