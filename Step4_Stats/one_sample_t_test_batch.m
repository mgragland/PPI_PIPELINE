function one_sample_t_test_batch(output_dir, contrast_path)

contrast_path = contrast_path(:);  % force column cellstr for SPM compliance

matlabbatch{1}.spm.stats.factorial_design.dir = {char(output_dir)};
matlabbatch{1}.spm.stats.factorial_design.des.t1.scans = contrast_path;
matlabbatch{1}.spm.stats.factorial_design.cov = struct('c', {}, 'cname', {}, 'iCFI', {}, 'iCC', {});
matlabbatch{1}.spm.stats.factorial_design.multi_cov = struct('files', {}, 'iCFI', {}, 'iCC', {});
matlabbatch{1}.spm.stats.factorial_design.masking.tm.tm_none = 1;
matlabbatch{1}.spm.stats.factorial_design.masking.im = 1;
matlabbatch{1}.spm.stats.factorial_design.masking.em = {''};
matlabbatch{1}.spm.stats.factorial_design.globalc.g_omit = 1;
matlabbatch{1}.spm.stats.factorial_design.globalm.gmsca.gmsca_no = 1;
matlabbatch{1}.spm.stats.factorial_design.globalm.glonorm = 1;

spm('defaults','fmri');
spm_jobman('initcfg');
spm_jobman('run', matlabbatch);


%% Estimate Model 
clear matlabbatch
spm_mat_file = fullfile(output_dir,'SPM.mat');       % might be string
spm_mat_file = char(spm_mat_file);                  % convert to char
matlabbatch{1}.spm.stats.fmri_est.spmmat = {spm_mat_file};
matlabbatch{1}.spm.stats.fmri_est.write_residuals = 0;
matlabbatch{1}.spm.stats.fmri_est.method.Classical = 1;
spm_jobman('run', matlabbatch);