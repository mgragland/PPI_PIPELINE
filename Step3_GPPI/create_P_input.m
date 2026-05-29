function  [P]=create_P_input(new_name, spm_dir, VOI_file)

load(fullfile(spm_dir, 'SPM.mat'));
task_name = {};
run01=SPM.Sess(1);
for s = 1:length(run01)
    for u = 1:length(SPM.Sess(s).U)
        task_name{end+1} = SPM.Sess(s).U(u).name{1};
    end
end

P.subject   = char(new_name);
P.directory = char(spm_dir);
P.VOI       = char(VOI_file);
P.Region    = 'PPI_Trained_minus_Untrained';

P.analysis  = 'psy';
P.method    = 'cond'; %traditional PPI= 'trad'; gppi= 'cond'

P.Tasks = [{'1'}, task_name];


P.Estimate      = 1; %estimate the model 
P.contrast      = []; %
P.CompContrasts = 1; % whether to calculate contrast 
P.Weighted      = 0; % weight task by number of trials, default is 0
P.ConcatR = 0; % Enables concatenation of sessions

% Throwing error: VOI larger than dataset
P.equalroi=0; 
P.FLmask=1;

%% Specify custom output directory

P.Contrasts(1).left      = {task_name{3}};
P.Contrasts(1).right     = {task_name{4}};
P.Contrasts(1).STAT      = 'T';
P.Contrasts(1).Weighted  = 0; % see def of weighted above
P.Contrasts(1).MinEvents = 5;
P.Contrasts(1).name = ['Trained_Minus_Untrained'];

end


