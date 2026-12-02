% PV Fuzzy MPPT and PI Control
% Repository initialization
% MATLAB R2025a Update 1

projectRoot = fileparts(mfilename('fullpath'));

addpath(projectRoot);
addpath(genpath(fullfile(projectRoot,'models')));
addpath(fullfile(projectRoot,'fis'));
addpath(fullfile(projectRoot,'scripts'));
addpath(fullfile(projectRoot,'data'));

fisPath = fullfile(projectRoot,'fis', ...
    'fuzzy_mppt_figura7.fis');

assert(isfile(fisPath),'FIS file not found.');

fuzzy_mppt_figura7 = readfis(fisPath);

fprintf('Project initialized successfully.\n');
fprintf('Project root: %s\n',projectRoot);
fprintf('FIS loaded successfully.\n');
fprintf('FIS inputs: %d\n',numel(fuzzy_mppt_figura7.Inputs));
fprintf('FIS outputs: %d\n',numel(fuzzy_mppt_figura7.Outputs));
fprintf('FIS rules: %d\n',numel(fuzzy_mppt_figura7.Rules));
