function resample_mask_dir=resamp_mask(bold_file, mask_file)
bold_file = [char(bold_file) ',1'];
mask_file = [char(mask_file) ',1'];

matlabbatch{1}.spm.spatial.coreg.write.ref = {bold_file};
matlabbatch{1}.spm.spatial.coreg.write.source = {mask_file};
matlabbatch{1}.spm.spatial.coreg.write.roptions.interp = 0; %nearest neighbor
matlabbatch{1}.spm.spatial.coreg.write.roptions.wrap = [0 0 0];
matlabbatch{1}.spm.spatial.coreg.write.roptions.mask = 0;
matlabbatch{1}.spm.spatial.coreg.write.roptions.prefix = 'resampled_1.5mm_';

spm('defaults', 'FMRI');
spm_jobman('initcfg');
spm_jobman('run', matlabbatch);

end

