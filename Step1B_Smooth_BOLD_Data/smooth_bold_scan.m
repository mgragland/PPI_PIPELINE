function smooth_bold_run(bold_scan, smoothing_kernel)

clear matlabbatch
matlabbatch{1}.spm.spatial.smooth.data = {bold_scan};
matlabbatch{1}.spm.spatial.smooth.fwhm = [smoothing_kernel, smoothing_kernel, smoothing_kernel];   % <-- smoothing kernel (mm)
matlabbatch{1}.spm.spatial.smooth.dtype = 0;
matlabbatch{1}.spm.spatial.smooth.im = 0;
matlabbatch{1}.spm.spatial.smooth.prefix = 's';

spm('defaults','fmri');
spm_jobman('initcfg');
spm_jobman('run', matlabbatch);
spm('Quit');