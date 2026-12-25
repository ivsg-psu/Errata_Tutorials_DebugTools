% script_test_fcn_DebugTools_readDependencyList.m
% Tests fcn_DebugTools_readDependencyList, which reads the repos a repo
% needs directly from its dependencies.json (W012). Each case writes its
% own small file into a temporary folder, which is removed at the end. No
% internet is used.
%
% Written on 2026_12_04 by S. Brennan, drafted with Claude (W012).
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: test script v1.0 (2026-11-29)

% REVISION HISTORY:
%
% 2026_12_04 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - First write (W012)
%
% 2026_12_06 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - W017: TESTs 20007-20014 settle the file's rules: empty file, byte-order
%   mark, wrong kinds of value, Subfolders as plain folder names only, one
%   Name with two URLs, and unknown fields ignored (D044); DEMO 10002 reads
%   the example file Data/dependencies_example.json
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - L018: DEMO 10001 writes its JSON as plain lines (writelines) in the
%   open instead of through a helper and sprintf; DEMO 10002 copies the
%   example file in one line; each call has a comment saying what it does
% - W033: TEST 20015, FigNum as Name=Value, 'Name',value and any case
%   give the same result (L016)
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_readDependencyList (W027 e)
%   % * Added the "IVSG template: test script v1.0" line, as in the
%   %   % template's example files. No change to the code

% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Every section now sets the variables it uses, so it also passes when the
%   % release check runs it on its own (W077). No check changed

% TO-DO:
%
% 2026_12_04 by Sean Brennan, sbrennan@psu.edu
% - (none yet)

% Used by most sections. This is above the first section title on purpose:
% when the release check runs each section on its own, MATLAB runs this
% part before every one of them (W077).
testFolder = fullfile(tempdir,'claudeTest_readDependencyList');
listFile = fullfile(testFolder,'dependencies.json');
pathClassURL = 'https://github.com/ivsg-psu/PathPlanning_PathTools_PathClassLibrary';
vdClassURL   = 'https://github.com/ivsg-psu/VehicleDynamics_VDClass';

%% Set up the workspace
close all

if isfolder(testFolder), rmdir(testFolder,'s'); end
mkdir(testFolder);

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

% For automatic testing only: write a dependencies.json into a made-up
% repo folder, testFolder. In your own repo, this file sits at the root.
writelines({ ...
	'['
	'  {"Name": "PathClass", "URL": "https://github.com/ivsg-psu/PathPlanning_PathTools_PathClassLibrary", "Subfolders": ["Functions", "Data"]},'
	'  {"Name": "VDClass", "URL": "https://github.com/ivsg-psu/VehicleDynamics_VDClass", "Subfolders": ["Functions"]}'
	']'}, listFile);

% Read the list of repos that the repo in testFolder needs
dependencyList = fcn_DebugTools_readDependencyList(testFolder);

disp(struct2table(dependencyList, 'AsArray', true));
assert(isstruct(dependencyList) && isequal(size(dependencyList), [2 1]));
assert(isequal(fieldnames(dependencyList), {'Name';'URL';'Subfolders';'Prefix'}));
assert(strcmp(dependencyList(1).Name,'PathClass') && strcmp(dependencyList(1).URL, pathClassURL));
assert(isequal(dependencyList(1).Subfolders, {'Functions','Data'}));
assert(isequal(dependencyList(2).Subfolders, {'Functions'})); % one folder is still a list
assert(strcmp(dependencyList(2).Prefix,'VDClass')); % no Prefix given: the Name

%% DEMO case: the example file a student copies, Data/dependencies_example.json
figNum = 10002;
fprintf(1,'\n\nDEMO %d: the example file in Data (W017)\n', figNum);
% The README points students to this file; reading it here means it can
% never drift away from the rules the reader checks.
% For automatic testing only: copy the example into the made-up repo
% folder (run from the DebugTools root folder)
copyfile(fullfile(pwd,'Data','dependencies_example.json'), listFile);

% Read the list of repos that the repo in testFolder needs
dependencyList = fcn_DebugTools_readDependencyList(testFolder);
disp(struct2table(dependencyList, 'AsArray', true));
assert(numel(dependencyList)==2);
assert(strcmp(dependencyList(1).Name,'PathClass') && strcmp(dependencyList(1).Prefix,'PathClass'));
assert(strcmp(dependencyList(2).Name,'PlotRoad') && strcmp(dependencyList(2).Prefix,'plotRoad'));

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

%% TEST case: an empty file (0 bytes) reads as [], quietly
figNum = 20007;
fprintf(1,'\n\nTEST %d: an empty file (W017, case C2)\n', figNum);
fcn_INTERNAL_writeText(listFile, '');
dependencyList = fcn_DebugTools_readDependencyList(testFolder);
assert(isstruct(dependencyList) && isempty(dependencyList));

%% TEST case: a file holding only spaces and line breaks reads as [], quietly
figNum = 20008;
fprintf(1,'\n\nTEST %d: a file of spaces and line breaks (W017, case C2)\n', figNum);
fcn_INTERNAL_writeText(listFile, sprintf('  \r\n\t\n  '));
dependencyList = fcn_DebugTools_readDependencyList(testFolder);
assert(isstruct(dependencyList) && isempty(dependencyList));

%% TEST case: a file saved with a byte-order mark (as Windows Notepad may) is read normally
figNum = 20009;
fprintf(1,'\n\nTEST %d: a file starting with a UTF-8 byte-order mark (W017, case C3)\n', figNum);
fcn_INTERNAL_writeBytes(listFile, [uint8([239 187 191]), ...
	uint8(sprintf('[ {"Name": "PathClass", "URL": "%s", "Subfolders": ["Functions"]} ]', pathClassURL))]);
dependencyList = fcn_DebugTools_readDependencyList(testFolder);
assert(isscalar(dependencyList) && strcmp(dependencyList.Name,'PathClass'));

%% TEST case: Subfolders given as a number stops, naming the entry
figNum = 20010;
fprintf(1,'\n\nTEST %d: Subfolders is a number (W017, case C4)\n', figNum);
fcn_INTERNAL_writeText(listFile, sprintf('[ {"Name": "PathClass", "URL": "%s", "Subfolders": 3} ]', pathClassURL));
[errorID, errorText] = fcn_INTERNAL_errorOf(testFolder);
assert(strcmp(errorID,'fcn_DebugTools_readDependencyList:badEntry'));
assert(contains(errorText,'Entry 1') && contains(errorText, listFile));

%% TEST case: a Name of null stops, naming the entry
figNum = 20011;
fprintf(1,'\n\nTEST %d: Name is null (W017, case C4)\n', figNum);
fcn_INTERNAL_writeText(listFile, sprintf('[ {"Name": null, "URL": "%s", "Subfolders": []} ]', pathClassURL));
[errorID, errorText] = fcn_INTERNAL_errorOf(testFolder);
assert(strcmp(errorID,'fcn_DebugTools_readDependencyList:badEntry'));
assert(contains(errorText,'Entry 1'));

%% TEST case: Subfolders must be plain folder names: '..', slashes and drive letters stop
figNum = 20012;
fprintf(1,'\n\nTEST %d: Subfolders that point outside the library (W017, case C5)\n', figNum);
badNames = {'..', '../Other', 'Functions/Sub', 'Functions\\Sub', 'C:', '.'};
for ith_name = 1:numel(badNames)
	fcn_INTERNAL_writeText(listFile, sprintf('[ {"Name": "PathClass", "URL": "%s", "Subfolders": ["Functions", "%s"]} ]', pathClassURL, badNames{ith_name}));
	[errorID, errorText] = fcn_INTERNAL_errorOf(testFolder);
	assert(strcmp(errorID,'fcn_DebugTools_readDependencyList:badEntry'), 'Not stopped: %s', badNames{ith_name});
	assert(contains(errorText,'plain folder names') && contains(errorText,'Entry 1'));
end

%% TEST case: two entries with the same Name but different URLs stop, naming both
figNum = 20013;
fprintf(1,'\n\nTEST %d: one Name, two URLs (W017, case C8)\n', figNum);
otherURL = 'https://github.com/someone/PathClassCopy';
fcn_INTERNAL_writeText(listFile, sprintf([ ...
	'[ {"Name": "PathClass", "URL": "%s", "Subfolders": ["Functions"]},' ...
	'  {"Name": "PathClass", "URL": "%s", "Subfolders": ["Functions"]} ]'], pathClassURL, otherURL));
[errorID, errorText] = fcn_INTERNAL_errorOf(testFolder);
assert(strcmp(errorID,'fcn_DebugTools_readDependencyList:nameConflict'));
assert(contains(errorText, pathClassURL) && contains(errorText, otherURL) && contains(errorText, listFile));

% The same repo written two ways is not a conflict: both entries are
% returned, and the installer uses the repo once (W017, case C7)
fcn_INTERNAL_writeText(listFile, sprintf([ ...
	'[ {"Name": "PathClass", "URL": "%s", "Subfolders": ["Functions"]},' ...
	'  {"Name": "PathClass", "URL": "http://www.GitHub.com/ivsg-psu/PathPlanning_PathTools_PathClassLibrary.git/", "Subfolders": ["Functions"]} ]'], pathClassURL));
dependencyList = fcn_DebugTools_readDependencyList(testFolder);
assert(numel(dependencyList)==2);

%% TEST case: fields from a later format, even lists and objects, are ignored (D044)
figNum = 20014;
fprintf(1,'\n\nTEST %d: unknown fields holding lists and objects (W017, case C14, D044)\n', figNum);
fcn_INTERNAL_writeText(listFile, sprintf([ ...
	'[ {"Name": "PathClass", "URL": "%s", "Subfolders": ["Functions"], ' ...
	'   "MinRelease": {"Year": 2026, "Tag": "PathClass_v2026_06_01"}, "Tags": ["a", "b"]},' ...
	'  {"Name": "VDClass", "URL": "%s", "Subfolders": ["Functions"]} ]'], pathClassURL, vdClassURL));
dependencyList = fcn_DebugTools_readDependencyList(testFolder);
assert(numel(dependencyList)==2);
assert(isequal(fieldnames(dependencyList), {'Name';'URL';'Subfolders';'Prefix'}));

%% TEST case: FigNum as Name=Value, as 'Name',value, and in any case, gives the same result
figNum = 20015;
fprintf(1,'\n\nTEST %d: FigNum as Name=Value, as ''Name'',value, and in any case (W033, L016)\n', figNum);
% One labeled call per way of writing the option, on TEST 20014's file
listNameValue = fcn_DebugTools_readDependencyList(testFolder, FigNum=[]);       % Name=Value
listPair      = fcn_DebugTools_readDependencyList(testFolder, 'FigNum', []);    % 'Name',value
listLower     = fcn_DebugTools_readDependencyList(testFolder, fignum=[]);       % any case
listFastPair  = fcn_DebugTools_readDependencyList(testFolder, 'FigNum', -1);    % fast mode, 'Name',value
assert(numel(listNameValue)==2);
assert(isequal(listNameValue, listPair, listLower, listFastPair));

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

%% fcn_INTERNAL_writeBytes
function fcn_INTERNAL_writeBytes(fileName, bytesToWrite)
% Writes the bytes exactly as given into fileName (replacing it)
fid = fopen(fileName,'w');
fwrite(fid, bytesToWrite, 'uint8');
fclose(fid);
end % Ends fcn_INTERNAL_writeBytes

%% fcn_INTERNAL_errorOf
function [errorID, errorText] = fcn_INTERNAL_errorOf(testFolder)
% Reads the list in testFolder and returns the error it stops with
% ('' and '' when it does not stop)
errorID = '';
errorText = '';
try
	fcn_DebugTools_readDependencyList(testFolder);
catch ME
	errorID = ME.identifier;
	errorText = ME.message;
end
end % Ends fcn_INTERNAL_errorOf
