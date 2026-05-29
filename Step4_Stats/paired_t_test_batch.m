function paired_t_test_batch(output_dir, pre_contrast, post_contrast)

nSub = numel(pre_contrast);


matlabbatch{1}.spm.stats.factorial_design.dir = {char(output_dir)};
for i = 1:nSub
    matlabbatch{1}.spm.stats.factorial_design.des.pt.pair(i).scans = {
        pre_contrast{i}
        post_contrast{i}
    };
end
matlabbatch{1}.spm.stats.factorial_design.des.pt.gmsca = 0;
matlabbatch{1}.spm.stats.factorial_design.des.pt.ancova = 0;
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

