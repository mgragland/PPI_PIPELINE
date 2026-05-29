function [bold_scans, task_reg, motion_reg]=sort_files_sessions(bold_dir, task_dir, motion_dir)

bold_files = dir(fullfile(bold_dir, '*ssub*'));        
motion_files=dir(fullfile(motion_dir, '*motion*' ));
task_files=dir(fullfile(task_dir, '*SPM*'));

for i=1:6 
   bold_run=['run-0', num2str(i)];
   task_motion=['run', num2str(i)];

   bold_match=bold_files(contains({bold_files.name}, bold_run));
   task_match=task_files(contains({task_files.name}, task_motion));
   motion_match=motion_files(contains({motion_files.name}, task_motion));

   bold_scans{i}=fullfile(bold_dir, bold_match.name);
   task_reg{i}=fullfile(task_dir, task_match.name);
   motion_reg{i}=fullfile(motion_dir, motion_match.name);
end