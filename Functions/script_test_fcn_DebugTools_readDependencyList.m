% script_test_fcn_DebugTools_readDependencyList.m
% Tests fcn_DebugTools_readDependencyList, which reads the repos a repo
% needs directly from its dependencies.json (W012). Each case writes its
% own small file into a temporary folder, which is removed at the end. No
% internet is used.
%
% Written on 2026_12_04 by S. Brennan, drafted with Claude (W012).
% Questions or comments? sbrennan@psu.edu

% REVISION HISTORY:
%
% 2026_12_04 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - First write (W012)

% TO-DO:
%
% 2026_12_04 by Sean Brennan, sbrennan@psu.edu
% - (none yet)

%% Set up the workspace
close all

testFolder = fullfile(tempdir,'claudeTest_readDependencyList');
if isfolder(testFolder), rmdir(testFolder,'s'); end
mkdir(testFolder);
listFile = fullfile(testFolder,'dependencies.json');
pathClassURL = 'https://github.com/ivsg-psu/PathPlanning_PathTools_PathClassLibrary';
vdClassURL   = 'https://github.com/ivsg-psu/VehicleDynamics_VDClass';

%% Code demos start here
%   _____                              _____  _             _
%  |  __ \                            / ____|| |           | |
%  | |  | |  ___  _ __ ___    ___   | (___  | |_  __ _  _ __| |_
%  | |  | | / _ \| '_ ` _ \  / _ \   \___ \ | __|/ _` || '__| __|
%  | |__| ||  __/| | | | | || (_) |  ____) || |_| (_| || |  | |_
%  |_____/  \___||_| |_| |_| \___/  |_____/  \__|\__,_||_|   \__|
%
% Figures in DEMO range 1XXXX (no figures are made by this function)

%% DEMO case: a list of two repos
figNum = 10001;
fprintf(1,'\n\nDEMO %d: a list of two repos\n', figNum);
fcn_INTERNAL_writeText(listFile, sprintf([ ...
	'[\n' ...
	'  {"Name": "PathClass", "URL": "%s", "Subfolders": ["Functions", "Data"]},\n' ...
	'  {"Name": "VDClass", "URL": "%s", "Subfolders": ["Functions"]}\n' ...
	']\n'], pathClassURL, vdClassURL));
dependencyList = fcn_DebugTools_readDependencyList(testFolder);
disp(struct2table(dependencyList, 'AsArray', true));
assert(isstruct(dependencyList) && isequal(size(dependencyList), [2 1]));
assert(isequal(fieldnames(dependencyList), {'Name';'URL';'Subfolders';'Prefix'}));
assert(strcmp(dependencyList(1).Name,'PathClass') && strcmp(dependencyList(1).URL, pathClassURL));
assert(isequal(dependencyList(1).Subfolders, {'Functions','Data'}));
assert(isequal(dependencyList(2).Subfolders, {'Functions'})); % one folder is still a list
assert(strcmp(dependencyList(2).Prefix,'VDClass')); % no Prefix given: the Name

%% Code tests start here
%   _______          _          _____  _             _
%  |__   __|        | |        / ____|| |           | |
%     | |  ___  ___ | |_  ___ | (___  | |_  __ _  _ __| |_
%     | | / _ \/ __|| __|/ __| \___ \ | __|/ _` || '__| __|
%     | ||  __/\__ \| |_ \__ \ ____) || |_| (_| || |  | |_
%     |_| \___||___/ \__||___/|_____/  \__|\__,_||_|   \__|
%
% Figures in TEST range 2XXXX

%% TEST case: an empty list, [], gives no repos
figNum = 20001;
fprintf(1,'\n\nTEST %d: an empty list\n', figNum);
fcn_INTERNAL_writeText(listFile, '[]');
dependencyList = fcn_DebugTools_readDependencyList(testFolder);
assert(isstruct(dependencyList) && isempty(dependencyList));
assert(isequal(fieldnames(dependencyList), {'Name';'URL';'Subfolders';'Prefix'}));

%% TEST case: no file (a release made before W012) gives no repos
figNum = 20002;
fprintf(1,'\n\nTEST %d: no file\n', figNum);
delete(listFile);
dependencyList = fcn_DebugTools_readDependencyList(testFolder);
assert(isstruct(dependencyList) && isempty(dependencyList));

%% TEST case: Prefix on one entry only; extra fields are ignored; Subfolders [] or text
figNum = 20003;
fprintf(1,'\n\nTEST %d: Prefix on one entry, an extra field, other Subfolders forms\n', figNum);
fcn_INTERNAL_writeText(listFile, sprintf([ ...
	'[\n' ...
	'  {"Name": "VDClass", "URL": "%s", "Subfolders": "Functions", "Prefix": "VD"},\n' ...
	'  {"Name": "PathClass", "URL": "%s", "Subfolders": [], "Note": "only the path folder"}\n' ...
	']\n'], vdClassURL, pathClassURL));
dependencyList = fcn_DebugTools_readDependencyList(testFolder);
assert(numel(dependencyList)==2);
assert(strcmp(dependencyList(1).Prefix,'VD'));
assert(isequal(dependencyList(1).Subfolders, {'Functions'}));
assert(strcmp(dependencyList(2).Prefix,'PathClass'));
assert(iscell(dependencyList(2).Subfolders) && isempty(dependencyList(2).Subfolders));
assert(~isfield(dependencyList,'Note'));

%% TEST case: a typo in the file stops with the file's name
figNum = 20004;
fprintf(1,'\n\nTEST %d: a file that is not valid JSON\n', figNum);
fcn_INTERNAL_writeText(listFile, '[ {"Name": "PathClass", "URL": ');
errorID = '';
try
	fcn_DebugTools_readDependencyList(testFolder);
catch ME
	errorID = ME.identifier;
	errorText = ME.message;
end
assert(strcmp(errorID,'fcn_DebugTools_readDependencyList:badFile'));
assert(contains(errorText, listFile));

%% TEST case: an entry without a URL stops, naming the entry and the file
figNum = 20005;
fprintf(1,'\n\nTEST %d: an entry with a field missing\n', figNum);
fcn_INTERNAL_writeText(listFile, sprintf('[ {"Name": "PathClass", "URL": "%s", "Subfolders": []}, {"Name": "VDClass", "Subfolders": []} ]', pathClassURL));
errorID = '';
try
	fcn_DebugTools_readDependencyList(testFolder);
catch ME
	errorID = ME.identifier;
	errorText = ME.message;
end
assert(strcmp(errorID,'fcn_DebugTools_readDependencyList:badEntry'));
assert(contains(errorText,'Entry 2') && contains(errorText, listFile));

%% TEST case: a single entry not inside [...] is read too
figNum = 20006;
fprintf(1,'\n\nTEST %d: one entry without the list brackets\n', figNum);
fcn_INTERNAL_writeText(listFile, sprintf('{"Name": "PathClass", "URL": "%s", "Subfolders": ["Functions"]}', pathClassURL));
dependencyList = fcn_DebugTools_readDependencyList(testFolder);
assert(isscalar(dependencyList) && strcmp(dependencyList.Name,'PathClass'));

%% Fast Mode Tests
%  ______        _     __  __           _        _______        _
% |  ____|      | |   |  \/  |         | |      |__   __|      | |
% | |__ __ _ ___| |_  | \  / | ___   __| | ___     | | ___  ___| |_ ___
% |  __/ _` / __| __| | |\/| |/ _ \ / _` |/ _ \    | |/ _ \/ __| __/ __|
% | | | (_| \__ \ |_  | |  | | (_) | (_| |  __/    | |  __/\__ \ |_\__ \
% |_|  \__,_|___/\__| |_|  |_|\___/ \__,_|\___|    |_|\___||___/\__|___/
%
% Figures in FAST range 8XXXX

%% Fast mode: same result with FigNum = -1
figNum = 80001;
fprintf(1,'\n\nFAST %d: fast mode\n', figNum);
fcn_INTERNAL_writeText(listFile, sprintf('[ {"Name": "PathClass", "URL": "%s", "Subfolders": ["Functions"]} ]', pathClassURL));
dependencyList = fcn_DebugTools_readDependencyList(testFolder, FigNum=-1);
assert(isscalar(dependencyList));

%% BUG cases
%  ____  _    _  _____
% |  _ \| |  | |/ ____|
% | |_) | |  | | |  __    ___ __ _ ___  ___  ___
% |  _ <| |  | | | |_ |  / __/ _` / __|/ _ \/ __|
% | |_) | |__| | |__| | | (_| (_| \__ \  __/\__ \
% |____/ \____/ \_____|  \___\__,_|___/\___||___/
%
% Figures in BUG range 9XXXX
% (none yet)

%% Fail conditions
if 1==0
	% The folder must exist
	fcn_DebugTools_readDependencyList(fullfile(tempdir,'noSuchFolder_claude'));
end

% Clean up
rmdir(testFolder,'s');

fprintf(1,'\nscript_test_fcn_DebugTools_readDependencyList: ALL TESTS PASSED\n');

%% Functions follow
%   ______                _   _
%  |  ____|              | | (_)
%  | |__ _   _ _ __   ___| |_ _  ___  _ __  ___
%  |  __| | | | '_ \ / __| __| |/ _ \| '_ \/ __|
%  | |  | |_| | | | | (__| |_| | (_) | | | \__ \
%  |_|   \__,_|_| |_|\___|\__|_|\___/|_| |_|___/
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Functions

%% fcn_INTERNAL_writeText
function fcn_INTERNAL_writeText(fileName, textToWrite)
% Writes textToWrite into fileName (replacing it)
fid = fopen(fileName,'w');
fprintf(fid,'%s',textToWrite);
fclose(fid);
end % Ends fcn_INTERNAL_writeText
