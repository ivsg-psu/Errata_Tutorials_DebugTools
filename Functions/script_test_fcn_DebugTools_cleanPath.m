% script_test_fcn_DebugTools_cleanPath.m
% Tests fcn_DebugTools_cleanPath, the path clean-up a repo's demo runs
% after its install. The tests use a made-up path and a made-up folder
% listing, so they never change this computer's path, except DEMO 1, which
% only reports (FlagApply=false) what the real path would lose, and TEST 4,
% which adds its own temporary folders and puts the path back.
%
% Written on 2026_12_03 by S. Brennan, drafted with Claude, as
% script_test_fcn_VDCore_cleanPath (VDCore W088); moved into DebugTools on
% 2026_12_04 (W011).
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: test script v1.0 (2026-11-29)

% REVISION HISTORY:
%
% 2026_12_03 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_VDCore_cleanPath (VDCore)
%   % * First write (VDCore W088)
%
% 2026_12_04 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Moved into DebugTools as script_test_fcn_DebugTools_cleanPath (W011);
%   "course" became "repo". The cases are unchanged.
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_cleanPath
%   % * New TEST 20005: the options as Name=Value, 'Name',value and any
%   %   % case give the same result (W033, L016)
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_cleanPath (W027 e)
%   % * Added the "IVSG template: test script v1.0" line, as in the
%   %   % template's example files. No change to the code

% TO-DO:
%
% 2026_12_04 by Sean Brennan, sbrennan@psu.edu
% - (none yet)

%% Set up the workspace
close all

% Made-up folders (never created: the listing is made up too)
repoRoot = fullfile('C:','Fake','VDCore');
fall   = fullfile('C:','Fake','2026Fall');
other  = fullfile('C:','Fake','CarMesh3D');
mine   = fullfile('C:','Fake','SeanTools');
lib = @(root, name) fullfile(root,'Utilities',name,'Functions');

% What each made-up folder holds
contentsOf = containers.Map();
contentsOf(lower(lib(repoRoot,'DebugTools_2026_12_03')))  = {'fcn_DebugTools_gradeAnswers','fcn_DebugTools_menuManageSelections','Contents'};
contentsOf(lower(lib(repoRoot,'DebugTools_2026_11_17')))  = {'fcn_DebugTools_gradeAnswers'};
contentsOf(lower(lib(repoRoot,'VDClass_2026_11_13d')))    = {'fcn_VD_getStudentVehicle'};
contentsOf(lower(fullfile(repoRoot,'Functions')))         = {'fcn_VDCore_getStudentID','fcn_VDCore_cleanPath'};
contentsOf(lower(lib(fall,'DebugTools_2026_12_03')))      = {'fcn_DebugTools_gradeAnswers'};
contentsOf(lower(fullfile(fall,'Functions')))             = {'fcn_VDCore_getStudentID'};
contentsOf(lower(lib(other,'DebugTools_2026_11_17')))     = {'fcn_DebugTools_gradeAnswers'};
contentsOf(lower(fullfile(other,'Functions')))            = {'fcn_CarMesh3D_draw','Contents'};
contentsOf(lower(fullfile(mine)))                         = {'fcn_VD_getStudentVehicle','myHelper'};
contentsOf(lower(fullfile(matlabroot,'toolbox','matlab','general'))) = {'Contents','fcn_VDCore_getStudentID'};
fakeList = @(folder) fcn_INTERNAL_lookup(contentsOf, folder);

cleanPathList = {lib(repoRoot,'DebugTools_2026_12_03'), lib(repoRoot,'VDClass_2026_11_13d'), fullfile(repoRoot,'Functions'), ...
	fullfile(matlabroot,'toolbox','matlab','general')};

%% Code demos start here
%   _____                              _____  _             _
%  |  __ \                            / ____|| |           | |
%  | |  | |  ___  _ __ ___    ___   | (___  | |_  __ _  _ __| |_
%  | |  | | / _ \| '_ ` _ \  / _ \   \___ \ | __|/ _` || '__| __|
%  | |__| ||  __/| | | | | || (_) |  ____) || |_| (_| || |  | |_
%  |_____/  \___||_| |_| |_| \___/  |_____/  \__|\__,_||_|   \__|
%
% Figures in DEMO range 1XXXX (no figures are made by this function)

%% DEMO case: the real path, reported only (nothing removed)
figNum = 10001;
fprintf(1,'\n\nDEMO %d: what the real path would lose, from %s\n', figNum, pwd);
pathBefore = path;
[removedFolders, reasonList] = fcn_DebugTools_cleanPath(FlagApply=false);
assert(strcmp(path, pathBefore), 'FlagApply=false must not change the path');
assert(iscell(removedFolders) && iscell(reasonList) && numel(removedFolders)==numel(reasonList));

%% Code tests start here
%   _______          _          _____  _             _
%  |__   __|        | |        / ____|| |           | |
%     | |  ___  ___ | |_  ___ | (___  | |_  __ _  _ __| |_
%     | | / _ \/ __|| __|/ __| \___ \ | __|/ _` || '__| __|
%     | ||  __/\__ \| |_ \__ \ ____) || |_| (_| || |  | |_
%     |_| \___||___/ \__||___/|_____/  \__|\__,_||_|   \__|
%
% Figures in TEST range 2XXXX

%% TEST case: a clean path loses nothing (MATLAB's own folders are never touched)
figNum = 20001;
fprintf(1,'\n\nTEST %d: a clean path loses nothing\n', figNum);
removedFolders = fcn_DebugTools_cleanPath(RepoRoot=repoRoot, PathList=cleanPathList, ListFunctions=fakeList, FlagApply=false);
assert(isempty(removedFolders));

%% TEST case: Sean's 2026-12-03 MATLAB (other projects ran first)
figNum = 20002;
fprintf(1,'\n\nTEST %d: another repo''s copy, another project, an old release, a personal folder\n', figNum);
crowdedPath = [cleanPathList, lib(repoRoot,'DebugTools_2026_11_17'), lib(fall,'DebugTools_2026_12_03'), fullfile(fall,'Functions'), ...
	lib(other,'DebugTools_2026_11_17'), fullfile(other,'Functions'), mine];
[removedFolders, reasonList] = fcn_DebugTools_cleanPath(RepoRoot=repoRoot, PathList=crowdedPath, ListFunctions=fakeList, FlagApply=false);
expected = {lib(repoRoot,'DebugTools_2026_11_17'), lib(fall,'DebugTools_2026_12_03'), fullfile(fall,'Functions'), lib(other,'DebugTools_2026_11_17'), mine}';
assert(isequal(sort(removedFolders), sort(expected)), 'Wrong folders removed');
assert(contains(reasonList{strcmp(removedFolders, lib(repoRoot,'DebugTools_2026_11_17'))}, 'older release 2026_11_17 of library DebugTools (keeping 2026_12_03)'));
assert(contains(reasonList{strcmp(removedFolders, mine)}, 'fcn_VD_getStudentVehicle'));
% Kept: the repo's own folders, MATLAB's, and CarMesh3D's Functions (no
% shared name; its Contents.m does not count)
assert(~any(strcmp(removedFolders, fullfile(other,'Functions'))));
assert(~any(strcmp(removedFolders, fullfile(matlabroot,'toolbox','matlab','general'))));

%% TEST case: the repo folder written another way (slashes, capitals)
figNum = 20003;
fprintf(1,'\n\nTEST %d: Mac-style slashes and other capitals\n', figNum);
macPath = strrep(crowdedPath, '\', '/');
removedFolders = fcn_DebugTools_cleanPath(RepoRoot=upper(repoRoot), PathList=macPath, ListFunctions=@(f) fakeList(strrep(f,'/','\')), FlagApply=false);
assert(numel(removedFolders)==5);

%% TEST case: FlagApply really removes, and only from this session's path
figNum = 20004;
fprintf(1,'\n\nTEST %d: real folders added to the path are removed\n', figNum);
tempRoot = fullfile(tempdir,'claudeTest_cleanPath');
if isfolder(tempRoot), rmdir(tempRoot,'s'); end
repoFolder = fullfile(tempRoot,'Repo','Functions');
strayFolder = fullfile(tempRoot,'OldCopy','Functions');
plainFolder = fullfile(tempRoot,'Plain');
mkdir(repoFolder); mkdir(strayFolder); mkdir(plainFolder);
fcn_INTERNAL_writeFunction(fullfile(repoFolder,'fcn_testCleanPath_shared.m'));
fcn_INTERNAL_writeFunction(fullfile(strayFolder,'fcn_testCleanPath_shared.m'));
fcn_INTERNAL_writeFunction(fullfile(plainFolder,'fcn_testCleanPath_other.m'));
pathBefore = path;
addpath(strayFolder, plainFolder);
addpath(repoFolder);
removedFolders = fcn_DebugTools_cleanPath(RepoRoot=fullfile(tempRoot,'Repo'), FlagVerbose=false);
pathAfter = path;
path(pathBefore); % put the test computer's path back
rmdir(tempRoot,'s');
% (Other folders of the real path, such as any installed libraries, are
% also "not this repo" here and may be removed too; only the three test
% folders are checked)
assert(any(strcmp(removedFolders, strayFolder)) && ~any(strcmp(removedFolders, plainFolder)) && ~any(strcmp(removedFolders, repoFolder)));
assert(~contains(pathAfter, strayFolder) && contains(pathAfter, plainFolder) && contains(pathAfter, repoFolder));

%% TEST case: options as Name=Value, as 'Name',value, and in any case, give the same result
figNum = 20005;
fprintf(1,'\n\nTEST %d: options as Name=Value, as ''Name'',value, and in any case\n', figNum);
% One labeled call per way of writing the options (L016), on TEST 20002's path
[removedNameValue, reasonsNameValue] = fcn_DebugTools_cleanPath(RepoRoot=repoRoot, PathList=crowdedPath, ListFunctions=fakeList, FlagApply=false, FlagVerbose=false);
[removedPair, reasonsPair] = fcn_DebugTools_cleanPath('RepoRoot', repoRoot, 'PathList', crowdedPath, 'ListFunctions', fakeList, 'FlagApply', false, 'FlagVerbose', false);
[removedLower, reasonsLower] = fcn_DebugTools_cleanPath(reporoot=repoRoot, pathlist=crowdedPath, listfunctions=fakeList, flagapply=false, FLAGVERBOSE=false);
assert(numel(removedNameValue)==5);
assert(isequal(removedNameValue, removedPair, removedLower));
assert(isequal(reasonsNameValue, reasonsPair, reasonsLower));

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
removedFast = fcn_DebugTools_cleanPath(RepoRoot=repoRoot, PathList=crowdedPath, ListFunctions=fakeList, FlagApply=false, FlagVerbose=false, FigNum=-1);
assert(numel(removedFast)==5);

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
	% PathList must be a cell array of text
	fcn_DebugTools_cleanPath(PathList=3);
	% ListFunctions must be a function handle
	fcn_DebugTools_cleanPath(ListFunctions='dir');
end

fprintf(1,'\nscript_test_fcn_DebugTools_cleanPath: ALL TESTS PASSED\n');

%% Functions follow
%   ______                _   _
%  |  ____|              | | (_)
%  | |__ _   _ _ __   ___| |_ _  ___  _ __  ___
%  |  __| | | | '_ \ / __| __| |/ _ \| '_ \/ __|
%  | |  | |_| | | | | (__| |_| | (_) | | | \__ \
%  |_|   \__,_|_| |_|\___|\__|_|\___/|_| |_|___/
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Functions

%% fcn_INTERNAL_lookup
function names = fcn_INTERNAL_lookup(contentsOf, folder)
% The made-up contents of a folder (none if not listed)
key = lower(folder);
if isKey(contentsOf, key)
	names = contentsOf(key);
else
	names = {};
end
end % Ends fcn_INTERNAL_lookup

%% fcn_INTERNAL_writeFunction
function fcn_INTERNAL_writeFunction(fileName)
% A one-line function file, for the FlagApply test
[~, name] = fileparts(fileName);
fid = fopen(fileName,'w');
fprintf(fid,'function %s()\nend\n', name);
fclose(fid);
end % Ends fcn_INTERNAL_writeFunction
