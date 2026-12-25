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
%
% 2026_12_12 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_cleanPath (W051)
%   % * DEMO 10002: the four reports, on real folders made for the demo
%   % * TEST 20006 (Report: the text of each level), 20007 (Report in every
%   %   % form, the older FlagVerbose, wrong values), 20008 (two runs)
%   % * BUG 90001 (other repos' folders, cloned or from a zip), 90002
%   %   % (library names with digits, releases with an ending): B021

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
% The same path after other projects ran first: another repo's copy, another
% project, an old release, a personal folder
crowdedPath = [cleanPathList, lib(repoRoot,'DebugTools_2026_11_17'), lib(fall,'DebugTools_2026_12_03'), fullfile(fall,'Functions'), ...
	lib(other,'DebugTools_2026_11_17'), fullfile(other,'Functions'), mine];

%% Set up the workspace
close all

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
[removedFolders, reasonList] = fcn_DebugTools_cleanPath(FlagApply=false, Report="everyFolder");
assert(strcmp(path, pathBefore), 'FlagApply=false must not change the path');
assert(iscell(removedFolders) && iscell(reasonList) && numel(removedFolders)==numel(reasonList));

%% DEMO case: the four reports
figNum = 10002;
fprintf(1,'\n\nDEMO %d: the four reports\n', figNum);

% Made-up repos in a temporary folder, so the demo has something to take off
demoRoot = tempname;
repoFolders = fcn_INTERNAL_makeRepos(demoRoot);
myRepo = fullfile(demoRoot,'MyRepo');   % the repo being worked in

% FlagApply=false only reports, so the real path is not changed. A repo's
% own demo leaves out PathList and FlagApply
fprintf(1,'\nReport="none" (the default) prints nothing:\n');
fcn_DebugTools_cleanPath(RepoRoot=myRepo, PathList=repoFolders, FlagApply=false, Report="none");

fprintf(1,'\nReport="oneLine":\n');
fcn_DebugTools_cleanPath(RepoRoot=myRepo, PathList=repoFolders, FlagApply=false, Report="oneLine");

fprintf(1,'\nReport="summary":\n');
fcn_DebugTools_cleanPath(RepoRoot=myRepo, PathList=repoFolders, FlagApply=false, Report="summary");

fprintf(1,'\nReport="everyFolder":\n');
fcn_DebugTools_cleanPath(RepoRoot=myRepo, PathList=repoFolders, FlagApply=false, Report="everyFolder");

rmdir(demoRoot,'s');   % remove the made-up repos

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
% (crowdedPath is made at the top of this script)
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

%% TEST case: what each Report prints (W051)
figNum = 20006;
fprintf(1,'\n\nTEST %d: what each Report prints\n', figNum);
tempRoot = tempname;
repoFolders = fcn_INTERNAL_makeRepos(tempRoot);
myRepo = fullfile(tempRoot,'MyRepo');
cleanFolders = repoFolders(startsWith(repoFolders, fullfile(myRepo,'Functions'))); % nothing to take off

% The real path is set to the made-up one for a moment, so the report of a
% real clean-up (FlagApply=true) is checked too
pathBefore = path;
addpath(repoFolders{:});
printed = evalc('removedFolders = fcn_DebugTools_cleanPath(RepoRoot=myRepo, PathList=repoFolders, Report="oneLine");');
path(pathBefore);
assert(numel(removedFolders)==7);
assert(strcmp(strtrim(printed), ['Path clean-up: 7 folders taken off (ClonedRepo 3, ZipRepo 2, older library releases 1, same function names 1); ' ...
	'2 outside folders kept. Restarting MATLAB restores the usual path.']), 'oneLine printed: %s', printed);

% Nothing printed: "none", and no Report at all
assert(isempty(evalc('fcn_DebugTools_cleanPath(RepoRoot=myRepo, PathList=repoFolders, FlagApply=false, Report="none");')));
assert(isempty(evalc('fcn_DebugTools_cleanPath(RepoRoot=myRepo, PathList=repoFolders, FlagApply=false);')));

% Report only: "would be", and no word on restarting, since nothing changed
printed = evalc('fcn_DebugTools_cleanPath(RepoRoot=myRepo, PathList=repoFolders, FlagApply=false, Report="oneLine");');
assert(contains(printed, '7 folders would be taken off') && ~contains(printed, 'Restarting'));

% Three lines: how many and from which repos; why; what was kept
printed = evalc('fcn_DebugTools_cleanPath(RepoRoot=myRepo, PathList=repoFolders, FlagApply=false, Report="summary");');
printedLines = splitlines(strtrim(printed));
assert(numel(printedLines)==3);
assert(contains(printedLines{1}, 'ClonedRepo 3, ZipRepo 2'));
assert(contains(printedLines{2}, 'Why: other repos'' functions could run in place of MyRepo''s; '));
assert(contains(printedLines{3}, '2 outside folders kept'));

% Every folder: each one taken off or kept is listed; add-ons are counted
printed = evalc('removedFolders = fcn_DebugTools_cleanPath(RepoRoot=myRepo, PathList=repoFolders, FlagApply=false, Report="everyFolder");');
for ith_folder = 1:numel(removedFolders)
	assert(contains(printed, removedFolders{ith_folder}), 'Not listed: %s', removedFolders{ith_folder});
end
assert(contains(printed, sprintf('ClonedRepo (%s): 3 folders, from another repo', fullfile(tempRoot,'ClonedRepo'))));
assert(contains(printed, 'also has fcn_MyRepo_a'), 'The names a folder shares with this repo should be given');
assert(contains(printed, '1 folder of MATLAB add-ons'));
assert(contains(printed, sprintf('%s: in no repo, and no function name in common with MyRepo', fullfile(tempRoot,'Personal'))));

% Nothing to take off: still said, by every report but "none"
for thisReport = {'oneLine','summary','everyFolder'}
	printed = evalc('fcn_DebugTools_cleanPath(RepoRoot=myRepo, PathList=cleanFolders, FlagApply=false, Report=thisReport{1});');
	assert(contains(lower(printed), 'nothing to take off') && contains(lower(printed), 'outside folders kept'), '%s printed: %s', thisReport{1}, printed);
end
rmdir(tempRoot,'s');

%% TEST case: Report in every form, the older FlagVerbose, and wrong values (W051)
figNum = 20007;
fprintf(1,'\n\nTEST %d: every form of Report, and FlagVerbose\n', figNum);
cleanWith = @(varargin) fcn_DebugTools_cleanPath('RepoRoot', repoRoot, 'PathList', crowdedPath, 'ListFunctions', fakeList, 'FlagApply', false, varargin{:});
summaryText = evalc('fcn_DebugTools_cleanPath(RepoRoot=repoRoot, PathList=crowdedPath, ListFunctions=fakeList, FlagApply=false, Report="summary");');
assert(~isempty(summaryText));
assert(strcmp(summaryText, evalc('cleanWith(''Report'', ''summary'');')));   % 'Name',value pair
assert(strcmp(summaryText, evalc('cleanWith(''report'', "SUMMARY");')));     % any case
assert(strcmp(summaryText, evalc('cleanWith(''FlagVerbose'', true);')));     % the older form, on
assert(isempty(evalc('cleanWith(''FlagVerbose'', false);')));                % the older form, off
assert(strcmp(fcn_INTERNAL_errorID(@() cleanWith('Report','summary','FlagVerbose',true)), 'fcn_DebugTools_cleanPath:bothReportOptions'));
assert(strcmp(fcn_INTERNAL_errorID(@() cleanWith('Report','everything')), 'fcn_DebugTools_cleanPath:badReport'));
assert(strcmp(fcn_INTERNAL_errorID(@() cleanWith('Report',{'none','summary'})), 'fcn_DebugTools_cleanPath:badReport'));

%% TEST case: a second clean-up finds nothing (W051)
figNum = 20008;
fprintf(1,'\n\nTEST %d: a second clean-up finds nothing\n', figNum);
tempRoot = tempname;
repoFolders = fcn_INTERNAL_makeRepos(tempRoot);
pathBefore = path;
addpath(repoFolders{:});
fcn_DebugTools_cleanPath(RepoRoot=fullfile(tempRoot,'MyRepo'));
pathAfterFirst = strsplit(path, pathsep);
path(pathBefore); % put the test computer's path back
% (For MyRepo, DebugTools is another repo and has just come off too. So the
% path is put back first, and the second clean-up is given the cleaned one)
removedSecond = fcn_DebugTools_cleanPath(RepoRoot=fullfile(tempRoot,'MyRepo'), PathList=pathAfterFirst, FlagApply=false);
rmdir(tempRoot,'s');
assert(isempty(removedSecond));
assert(~any(contains(pathAfterFirst, fullfile(tempRoot,'ClonedRepo'))) && ~any(contains(pathAfterFirst, fullfile(tempRoot,'ZipRepo'))));
assert(any(strcmp(pathAfterFirst, fullfile(tempRoot,'MyRepo','Functions'))) && any(strcmp(pathAfterFirst, fullfile(tempRoot,'Personal'))));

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

%% BUG case: another repo's folders stayed if they shared no function name (B021)
figNum = 90001;
fprintf(1,'\n\nBUG %d: another repo''s folders come off, cloned or from a zip\n', figNum);
tempRoot = tempname;
repoFolders = fcn_INTERNAL_makeRepos(tempRoot);
[removedFolders, reasonList] = fcn_DebugTools_cleanPath(RepoRoot=fullfile(tempRoot,'MyRepo'), PathList=repoFolders, FlagApply=false);
% A cloned repo (it holds .git), with no name in common
thisFolder = strcmp(removedFolders, fullfile(tempRoot,'ClonedRepo','Functions'));
assert(sum(thisFolder)==1 && strcmp(reasonList{thisFolder}, 'belongs to another repo (ClonedRepo)'));
% A repo downloaded as a zip (no .git), and a subfolder of it
assert(any(strcmp(removedFolders, fullfile(tempRoot,'ZipRepo','Functions'))));
assert(any(strcmp(removedFolders, fullfile(tempRoot,'ZipRepo','Functions','Plots'))));
% This repo's own folders, a folder in no repo, and a MATLAB add-on stay
assert(~any(startsWith(removedFolders, fullfile(tempRoot,'MyRepo','Functions'))));
assert(~any(strcmp(removedFolders, fullfile(tempRoot,'Personal'))));
assert(~any(contains(removedFolders, 'Add-Ons')));
% In a git worktree, .git is a file, not a folder
rmdir(fullfile(tempRoot,'ClonedRepo','.git'));
fid = fopen(fullfile(tempRoot,'ClonedRepo','.git'),'w'); fprintf(fid,'gitdir: elsewhere\n'); fclose(fid);
removedFolders = fcn_DebugTools_cleanPath(RepoRoot=fullfile(tempRoot,'MyRepo'), PathList=repoFolders, FlagApply=false);
assert(any(strcmp(removedFolders, fullfile(tempRoot,'ClonedRepo','Functions'))));
% RepoRoot given as a subfolder of the repo: the repo's other folders stay
removedFolders = fcn_DebugTools_cleanPath(RepoRoot=fullfile(tempRoot,'MyRepo','Functions'), ...
	PathList={fullfile(tempRoot,'MyRepo','Functions'), fullfile(tempRoot,'MyRepo','Data')}, FlagApply=false);
assert(isempty(removedFolders));
rmdir(tempRoot,'s');

%% BUG case: a library with a digit in its name, or a release with an ending, was not seen (B021)
figNum = 90002;
fprintf(1,'\n\nBUG %d: library names with digits, releases with an ending\n', figNum);
noNames = @(folder) {};   % no function names at all, so only the library rule can act
libraryFolders = {lib(repoRoot,'CarMesh3D_2026_12_11_alpha'), lib(repoRoot,'CarMesh3D_2026_11_01'), ...
	lib(fall,'CarMesh3D_2026_12_01'), lib(fall,'LapsClass_2026_12_01_alpha'), lib(repoRoot,'PathClass_v2026_12_01')};
[removedFolders, reasonList] = fcn_DebugTools_cleanPath(RepoRoot=repoRoot, PathList=libraryFolders, ListFunctions=noNames, FlagApply=false);
assert(isequal(removedFolders, libraryFolders(2:4)'));
assert(strcmp(reasonList{1}, 'older release 2026_11_01 of library CarMesh3D (keeping 2026_12_11_alpha)'));
assert(strcmp(reasonList{2}, 'library CarMesh3D from another repo (2026Fall)'));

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

%% fcn_INTERNAL_errorID
function errorID = fcn_INTERNAL_errorID(callToTry)
% The identifier of the error a call stops with, '' if it does not stop
errorID = '';
try
	callToTry();
catch thisError
	errorID = thisError.identifier;
end
end % Ends fcn_INTERNAL_errorID

%% fcn_INTERNAL_makeRepos
function pathFolders = fcn_INTERNAL_makeRepos(topFolder)
% Makes this repo (MyRepo) and its neighbors as real folders, each with one
% small function, and returns them as a list, like MATLAB's path. Taken off
% for MyRepo: 7 (ClonedRepo 3, ZipRepo 2, MyRepo's older library, and
% SameName); kept from outside: 2 (Personal and the add-on).
folderAndFunction = {
	fullfile('MyRepo','Functions'),                                           'fcn_MyRepo_a'
	fullfile('MyRepo','Utilities','CarMesh3D_2026_12_11_alpha','Functions'),  'fcn_CarMesh3D_a'
	fullfile('MyRepo','Utilities','CarMesh3D_2026_11_01','Functions'),        'fcn_CarMesh3D_old'  % an older release
	fullfile('ClonedRepo','Functions'),                                       'fcn_Cloned_a'       % no name in common
	fullfile('ClonedRepo','Shared'),                                          'fcn_MyRepo_a'       % a name in common
	fullfile('ClonedRepo','Utilities','CarMesh3D_2026_12_01','Functions'),    'fcn_CarMesh3D_x'    % its library
	fullfile('ZipRepo','Functions'),                                          'fcn_Zip_a'
	fullfile('ZipRepo','Functions','Plots'),                                  'fcn_Zip_plot'
	'SameName',                                                               'fcn_MyRepo_a'       % in no repo, a name in common
	'Personal',                                                               'myHelper'           % in no repo
	fullfile('MATLAB Add-Ons','Toolboxes','Tool'),                            'toolHelper'
	};
pathFolders = cell(1, size(folderAndFunction,1));
for ith_folder = 1:size(folderAndFunction,1)
	pathFolders{ith_folder} = fullfile(topFolder, folderAndFunction{ith_folder,1});
	if ~isfolder(pathFolders{ith_folder}), mkdir(pathFolders{ith_folder}); end
	fcn_INTERNAL_writeFunction(fullfile(pathFolders{ith_folder}, [folderAndFunction{ith_folder,2} '.m']));
end
mkdir(fullfile(topFolder,'MyRepo','.git'));
mkdir(fullfile(topFolder,'MyRepo','Data'));
mkdir(fullfile(topFolder,'ClonedRepo','.git'));
% ZipRepo has no .git: only its demo script beside its Functions folder
fcn_INTERNAL_writeFunction(fullfile(topFolder,'ZipRepo','script_demo_ZipRepo.m'));
end % Ends fcn_INTERNAL_makeRepos

%% fcn_INTERNAL_writeFunction
function fcn_INTERNAL_writeFunction(fileName)
% A one-line function file, for the FlagApply test
[~, name] = fileparts(fileName);
fid = fopen(fileName,'w');
fprintf(fid,'function %s()\nend\n', name);
fclose(fid);
end % Ends fcn_INTERNAL_writeFunction
