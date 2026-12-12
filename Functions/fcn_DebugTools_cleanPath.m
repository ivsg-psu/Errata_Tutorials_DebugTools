function [removedFolders, reasonList] = fcn_DebugTools_cleanPath(options)
%% fcn_DebugTools_cleanPath
% Takes off the MATLAB path the folders that could hide a repo's own
% functions, so the repo always runs its own code. Meant to be called by a
% repo's demo script right after its libraries are installed and its own
% folders are put on the path.
%
% Why: MATLAB keeps, for the whole session, every folder that any project
% put on the path. When two folders hold a function of the same name,
% MATLAB uses the first one it finds, and nothing tells the user which one
% ran (Sean, 2026-12-03 23:00: "not knowing which function is being called,
% among many of the same name, is an error that trips up even expert
% programmers"). Restarting MATLAB clears the path but can hang offline on
% the license check; restoredefaultpath is slow and also drops add-ons.
%
% What is removed:
%   1. Every installed-library folder (...\Utilities\<Name>_<release>\...)
%      that is not this repo's own copy: other repos' copies, other
%      projects' libraries, and older releases of this repo's libraries
%      (only the newest release of each stays).
%   2. Every folder that belongs to another repo. A folder's repo is the
%      nearest folder, at or above it, that holds .git (a cloned repo), or
%      that holds both a script_demo_*.m file and a Functions folder (a
%      repo downloaded as a zip, which has no .git).
%   3. Any other folder that holds a function (.m, .p, .mlx, .mex*) with
%      the same name as one of this repo's functions.
% What is kept: MATLAB's own folders (matlabroot), this repo's own folders
% and, unless rule 3 applies, MATLAB add-ons and personal folders that
% belong to no repo. The path is changed for this session only (savepath
% is never called), so restarting MATLAB gives back the user's usual path.
%
% FORMAT:
%
%      [removedFolders, reasonList] = fcn_DebugTools_cleanPath( ...
%          RepoRoot=..., Report=..., PathList=..., ListFunctions=..., FlagApply=..., FigNum=...)
%
% INPUTS:
%
%      (none required)
%
%      (OPTIONAL INPUTS, as Name=Value)
%
%      RepoRoot: the repo's root folder. Default: pwd.
%
%      Report: how much is printed (in any case, "oneline" also works):
%        "none"         nothing (the default)
%        "oneLine"      one line: how many folders came off, from which
%                       repos, and how many outside folders were kept
%        "summary"      the same, with why, in three lines
%        "everyFolder"  every folder that came off, grouped by its repo,
%                       with why and any function names it shares with this
%                       repo, then the folders kept, and why
%      Except for "none", a line is printed even when nothing comes off, so
%      a clean path does not look as if the clean-up did not run.
%
%      PathList: FOR TESTS. The MATLAB path as a cell array of folders.
%      Default: the real path, strsplit(path, pathsep).
%
%      ListFunctions: FOR TESTS. A function handle that, given a folder,
%      returns the function names in it (cell array, no extensions).
%      Default: reads the folder.
%
%      FlagApply: true (default) removes the folders from the path; false
%      only returns them (and a report says "would be taken off").
%
%      FlagVerbose: the OLD form of Report, kept so existing calls still
%      work: true is Report="summary", false is Report="none". Giving both
%      is an error.
%
%      FigNum: -1 skips the input checks (fast mode). No plots are made.
%      Default: [].
%
% OUTPUTS:
%
%      removedFolders: cell array (column) of the folders taken off the path.
%
%      reasonList: cell array (column), the reason for each folder.
%
% DEPENDENCIES:
%
%      (none; MATLAB built-in functions only, so it works before any
%      library is trusted)
%
% EXAMPLES:
%
%      % In a repo's demo, after the install:
%      fcn_DebugTools_cleanPath(Report="oneLine");
%
%      See the script: script_test_fcn_DebugTools_cleanPath
%      for a full test suite.
%
% This function was written on 2026_12_03 by S. Brennan, drafted with
% Claude, as fcn_VDCore_cleanPath in VDCore (VDCore W088, Q119 A), and moved
% into DebugTools on 2026_12_04 (DebugTools W011, VDCore's change request).
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: function v1.0 (2026-11-29)

% REVISION HISTORY:
%
% 2026_12_03 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_VDCore_cleanPath (VDCore)
%   % * First write (VDCore W088, Q119 A): removes other copies of
%   %   libraries and folders whose functions share names with the repo's
%
% 2026_12_04 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Moved into DebugTools as fcn_DebugTools_cleanPath (W011), so every
%   IVSG demo can call it: "course" became "repo" in names and messages,
%   and the debug flags are DebugTools' own. The logic is unchanged.
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_cleanPath (W042)
%   % * Layout: a plot section gated by flag_do_plots (empty: this
%   %   % function makes no plots; FlagVerbose prints the folders), and
%   %   % the "IVSG template" line. No change to what the function does
%
% 2026_12_12 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_cleanPath (W051, VDClass's requests W099 and W100)
%   % * Fixed bug where another repo's folders stayed on the path if they
%   %   % shared no function name with this repo (B021). Repos downloaded
%   %   % as a zip, with no .git, are recognized by their layout
%   % * Fixed bug where a library with a digit in its name (CarMesh3D), or
%   %   % a release ending such as _alpha, was not seen as a library (B021)
%   % * New option Report="none", "oneLine", "summary" or "everyFolder".
%   %   % Nothing is printed by default (it printed the folders before).
%   %   % FlagVerbose still works

% TO-DO:
%
% 2026_12_04 by Sean Brennan, sbrennan@psu.edu
% - Call it from the IVSG BOOTSTRAP (a new template version, Templates
%   change request; DebugTools W009/W011)

arguments
	options.RepoRoot (1,:) char = pwd
	options.PathList = []
	options.ListFunctions = []
	options.FlagApply (1,1) logical = true
	options.Report {mustBeText} = ''   % '' means not given: the same as "none"
	options.FlagVerbose = []           % OLD form of Report
	options.FigNum = []
end

%% Debugging and Input checks
flag_max_speed = isequal(options.FigNum,-1);
flag_check_inputs = 1;
flag_do_debug = 0;
if ~flag_max_speed
	MATLABFLAG_DEBUGTOOLS_FLAG_CHECK_INPUTS = getenv("MATLABFLAG_DEBUGTOOLS_FLAG_CHECK_INPUTS");
	MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG = getenv("MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG");
	if ~isempty(MATLABFLAG_DEBUGTOOLS_FLAG_CHECK_INPUTS) && ~isempty(MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG)
		flag_do_debug = str2double(MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG);
		flag_check_inputs = str2double(MATLABFLAG_DEBUGTOOLS_FLAG_CHECK_INPUTS);
	end
else
	flag_check_inputs = 0;
end

if flag_do_debug
	st = dbstack; %#ok<*UNRCH>
	fprintf(1,'STARTING function: %s, in file: %s\n',st(1).name,st(1).file);
end

if flag_check_inputs
	if ~isempty(options.PathList) && ~iscellstr(options.PathList)
		error('fcn_DebugTools_cleanPath:badPathList','PathList must be a cell array of folder names.');
	end
	if ~isempty(options.ListFunctions) && ~isa(options.ListFunctions,'function_handle')
		error('fcn_DebugTools_cleanPath:badListFunctions','ListFunctions must be a function handle.');
	end
end

% Check to see if user specifies FigNum? (This function makes no plots, so
% the plot section below is empty.)
flag_do_plots = ~flag_max_speed && ~isempty(options.FigNum);

pathList = options.PathList;
if isempty(pathList)
	pathList = strsplit(path, pathsep);
end
pathList = reshape(pathList(~cellfun(@isempty, pathList)), 1, []); % a row, so "for ith = find(...)" visits each folder
listFunctions = options.ListFunctions;
if isempty(listFunctions)
	listFunctions = @fcn_INTERNAL_listFunctions;
end
reportLevel = fcn_INTERNAL_resolveReport(options.Report, options.FlagVerbose);
repoKey = fcn_INTERNAL_key(options.RepoRoot);
matlabKey = fcn_INTERNAL_key(matlabroot);

%% Main code starts here
pathKeys = cellfun(@fcn_INTERNAL_key, pathList, 'UniformOutput', false);
isInRepo = startsWith(pathKeys, [repoKey '\']) | strcmp(pathKeys, repoKey);
isMatlab = startsWith(pathKeys, [matlabKey '\']);
isAddOn = ~isInRepo & ~cellfun(@isempty, regexpi(pathKeys, '\\(matlab )?add-ons(\\|$)|\\matlab\\supportpackages(\\|$)', 'once'));
toRemove = false(size(pathList));
reasons = cell(size(pathList));

% Why each folder comes off, as a number, for the report:
% 1 = another repo's, 2 = older release of this repo's library, 3 = same
% function name as this repo
removalKind = zeros(size(pathList));

% 1. Library folders: keep only this repo's newest release of each
% (matched on the folder as written, so library names keep their capitals).
% A name may hold digits (CarMesh3D), and a release may have an ending
% after its date (2026_12_11d, 2026_12_11_alpha)
libraryTokens = regexpi(strrep(pathList, '/', '\'), '^(.*)\\Utilities\\([A-Za-z]\w*?)_v?(\d{4}_\d{2}_\d{2}\w*)(\\|$)', 'tokens', 'once');
isLibrary = ~cellfun(@isempty, libraryTokens);

% Which repo does each outside folder belong to? ('' if none.) Folders
% already looked at are remembered, since many share the same parents
rootsFound = containers.Map('KeyType','char','ValueType','char');
ownerRoot = repmat({''}, size(pathList));
for ith = find(~isInRepo & ~isMatlab & (~isAddOn | isLibrary))
	ownerRoot{ith} = fcn_INTERNAL_findRepoRoot(pathList{ith}, rootsFound);
end
% (This repo's own root is looked up the same way, in case RepoRoot is a
% subfolder of it)
thisRoot = fcn_INTERNAL_findRepoRoot(options.RepoRoot, rootsFound);
ownerKeys = cellfun(@fcn_INTERNAL_key, ownerRoot, 'UniformOutput', false);
isOtherRepo = ~cellfun(@isempty, ownerRoot) & ~strcmp(ownerKeys, fcn_INTERNAL_key(thisRoot));

libraryName = repmat({''}, size(pathList));
libraryRelease = repmat({''}, size(pathList));
libraryName(isLibrary) = cellfun(@(x) x{2}, libraryTokens(isLibrary), 'UniformOutput', false);
libraryRelease(isLibrary) = cellfun(@(x) x{3}, libraryTokens(isLibrary), 'UniformOutput', false);
isRepoLibrary = isLibrary & isInRepo;
for ith = find(isLibrary)
	if ~isInRepo(ith)
		toRemove(ith) = true;
		removalKind(ith) = 1;
		reasons{ith} = sprintf('library %s from another repo (%s)', libraryName{ith}, fcn_INTERNAL_lastName(ownerRoot{ith}));
	else
		% Releases sort as text: 2026_11_13 < 2026_11_13d < 2026_12_03
		repoReleases = sort(libraryRelease(isRepoLibrary & strcmp(libraryName, libraryName{ith})));
		if ~strcmp(libraryRelease{ith}, repoReleases{end})
			toRemove(ith) = true;
			removalKind(ith) = 2;
			reasons{ith} = sprintf('older release %s of library %s (keeping %s)', libraryRelease{ith}, libraryName{ith}, repoReleases{end});
		end
	end
end

% 2. Every other folder that belongs to another repo
for ith = find(isOtherRepo & ~toRemove)
	toRemove(ith) = true;
	removalKind(ith) = 1;
	reasons{ith} = sprintf('belongs to another repo (%s)', fcn_INTERNAL_lastName(ownerRoot{ith}));
end

% 3. Other folders holding a function with the same name as the repo's
isRepoFolder = isInRepo & ~toRemove;
repoNames = {};
for ith = find(isRepoFolder)
	repoNames = [repoNames, listFunctions(pathList{ith})]; %#ok<AGROW>
end
repoNames = setdiff(unique(repoNames), {'Contents'}); % Contents.m is a folder's table of contents, not a function
for ith = find(~isInRepo & ~isMatlab & ~toRemove)
	sharedNames = intersect(listFunctions(pathList{ith}), repoNames);
	if ~isempty(sharedNames)
		toRemove(ith) = true;
		removalKind(ith) = 3;
		reasons{ith} = sprintf('holds %d function(s) named like the repo''s (e.g. %s)', numel(sharedNames), sharedNames{1});
	end
end

removedFolders = reshape(pathList(toRemove), [], 1);
reasonList = reshape(reasons(toRemove), [], 1);

%% Apply and report
if options.FlagApply && ~isempty(removedFolders)
	warningState = warning('off','MATLAB:rmpath:DirNotFound');
	rmpath(removedFolders{:});
	warning(warningState);
end
if ~strcmp(reportLevel, 'none')
	% A note beside each folder, printed by "everyFolder" only: the names it
	% shares with this repo, or why it came off
	notes = reasons;
	if strcmp(reportLevel, 'everyFolder')
		for ith = find(removalKind == 1)
			notes{ith} = fcn_INTERNAL_sharedNamesNote(intersect(listFunctions(pathList{ith}), repoNames));
		end
	end
	isKeptOutside = ~isInRepo & ~isMatlab & ~toRemove;
	reportLines = fcn_INTERNAL_buildReport(reportLevel, options.RepoRoot, options.FlagApply, ...
		pathList(toRemove), removalKind(toRemove), ownerRoot(toRemove), notes(toRemove), ...
		pathList(isKeptOutside), isAddOn(isKeptOutside), ownerRoot(isKeptOutside));
	fprintf(1,'%s\n', reportLines{:});
end

%% Plot the results (for debugging)?
if flag_do_plots
	% Nothing to plot: the folders taken off the path are printed above,
	% as Report asks
end % Ends the flag_do_plots if statement

if flag_do_debug
	fprintf(1,'ENDING function: %s, in file: %s\n\n',st(1).name,st(1).file);
end

end % Ends main function

%% Functions follow
%   ______                _   _
%  |  ____|              | | (_)
%  | |__ _   _ _ __   ___| |_ _  ___  _ __  ___
%  |  __| | | | '_ \ / __| __| |/ _ \| '_ \/ __|
%  | |  | |_| | | | | (__| |_| | (_) | | | \__ \
%  |_|   \__,_|_| |_|\___|\__|_|\___/|_| |_|___/
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Functions

%% fcn_INTERNAL_key
function folderKey = fcn_INTERNAL_key(folderName)
% One way to write a folder, for comparing: backslashes, no trailing
% slash, lower case (Windows and macOS folders ignore case by default)
folderKey = lower(strrep(char(folderName), '/', '\'));
while endsWith(folderKey, '\')
	folderKey = folderKey(1:end-1);
end
end % Ends fcn_INTERNAL_key

%% fcn_INTERNAL_resolveReport
function reportLevel = fcn_INTERNAL_resolveReport(report, flagVerbose)
% Which of the four reports to print, from Report or the older FlagVerbose
allLevels = {'none','oneLine','summary','everyFolder'};
flagReportGiven = ~(ischar(report) && isempty(report));
if flagReportGiven && ~isempty(flagVerbose)
	error('fcn_DebugTools_cleanPath:bothReportOptions', ...
		'Report and FlagVerbose were both given. Give only Report (FlagVerbose is its older form).');
end
if flagReportGiven
	isMatch = false;
	if ischar(report) || isStringScalar(report)
		isMatch = strcmpi(char(report), allLevels);
	end
	if ~any(isMatch)
		error('fcn_DebugTools_cleanPath:badReport', 'Report must be one of: "%s".', strjoin(allLevels, '", "'));
	end
	reportLevel = allLevels{isMatch};
elseif ~isempty(flagVerbose) && all(logical(flagVerbose))
	reportLevel = 'summary';
else
	reportLevel = 'none';
end
end % Ends fcn_INTERNAL_resolveReport

%% fcn_INTERNAL_findRepoRoot
function repoRoot = fcn_INTERNAL_findRepoRoot(folderName, rootsFound)
% The root folder of the repo that a folder belongs to, '' if none: the
% nearest folder, at or above it, that looks like a repo. rootsFound
% remembers the folders already looked at (a Map is shared, not copied, so
% what is added here is there for the next call).

% An installed library belongs to the repo whose Utilities folder holds it,
% even if the library's own folder looks like a repo
thisFolder = char(folderName);
utilitiesStart = regexpi(strrep(thisFolder,'/','\'), '\\Utilities\\[A-Za-z]\w*?_v?\d{4}_\d{2}_\d{2}', 'start', 'once');
repoRoot = '';
if ~isempty(utilitiesStart)
	thisFolder = thisFolder(1:utilitiesStart-1);
end
startFolder = thisFolder;

foldersVisited = {};
while ~isempty(thisFolder)
	if isKey(rootsFound, thisFolder)
		repoRoot = rootsFound(thisFolder);
		break
	end
	foldersVisited{end+1} = thisFolder; %#ok<AGROW>
	if fcn_INTERNAL_isRepoRoot(thisFolder)
		repoRoot = thisFolder;
		break
	end
	parentFolder = fileparts(thisFolder);
	if strcmp(parentFolder, thisFolder)
		break % the top of the drive
	end
	thisFolder = parentFolder;
end
for ith_folder = 1:numel(foldersVisited)
	rootsFound(foldersVisited{ith_folder}) = repoRoot;
end

if isempty(repoRoot) && ~isempty(utilitiesStart)
	repoRoot = startFolder; % no sign of a repo, but it does hold installed libraries
end
end % Ends fcn_INTERNAL_findRepoRoot

%% fcn_INTERNAL_isRepoRoot
function isRoot = fcn_INTERNAL_isRepoRoot(folderName)
% Does this folder look like the root of a repo? A cloned repo holds .git
% (a folder; a file in a git worktree). One downloaded as a zip does not,
% so a demo script next to a Functions folder, the IVSG layout, counts too.
gitName = fullfile(folderName,'.git');
isRoot = isfolder(gitName) || isfile(gitName) || ...
	(isfolder(fullfile(folderName,'Functions')) && ~isempty(dir(fullfile(folderName,'script_demo_*.m'))));
end % Ends fcn_INTERNAL_isRepoRoot

%% fcn_INTERNAL_lastName
function lastName = fcn_INTERNAL_lastName(folderName)
% The last part of a folder's name: C:\Repos\VDCore gives VDCore
nameParts = strsplit(strrep(char(folderName),'/','\'), '\');
nameParts = nameParts(~cellfun(@isempty, nameParts));
if isempty(nameParts)
	lastName = '';
else
	lastName = nameParts{end};
end
end % Ends fcn_INTERNAL_lastName

%% fcn_INTERNAL_countText
function countText = fcn_INTERNAL_countText(numItems, itemName)
% "1 folder", "43 folders"
countText = sprintf('%d %ss', numItems, itemName);
if numItems == 1
	countText = sprintf('1 %s', itemName);
end
end % Ends fcn_INTERNAL_countText

%% fcn_INTERNAL_sharedNamesNote
function note = fcn_INTERNAL_sharedNamesNote(sharedNames)
% The function names a folder shares with this repo, the first one by name
note = '';
if isscalar(sharedNames)
	note = sprintf('also has %s', sharedNames{1});
elseif ~isempty(sharedNames)
	note = sprintf('also has %s and %d more of this repo''s names', sharedNames{1}, numel(sharedNames)-1);
end
end % Ends fcn_INTERNAL_sharedNamesNote

%% fcn_INTERNAL_buildReport
function reportLines = fcn_INTERNAL_buildReport(reportLevel, repoRoot, flagApply, ...
	removedFolders, removedKind, removedRoot, removedNote, keptFolders, keptIsAddOn, keptRoot)
% The report, as a cell array of lines. This is the only place its wording
% is written, so it reads the same in every repo.
repoName = fcn_INTERNAL_lastName(repoRoot);
numRemoved = numel(removedFolders);
numKept = numel(keptFolders);
restartText = 'Restarting MATLAB restores the usual path.';
if flagApply
	takenOffText = 'taken off';
	titleText = 'Path clean-up';
else
	takenOffText = 'would be taken off';
	titleText = 'Path clean-up (report only, nothing is changed)';
	restartText = '';
end

% Group what came off: one group per other repo, then one for older releases
% of this repo's libraries, then one for folders with the same function names
[removedKind, kindOrder] = sort(removedKind); % (within a kind, the path's order is kept)
removedFolders = removedFolders(kindOrder);
removedRoot = removedRoot(kindOrder);
removedNote = removedNote(kindOrder);
groupKeys = cell(1, numRemoved);
for ith = 1:numRemoved
	if removedKind(ith) == 1
		groupKeys{ith} = fcn_INTERNAL_key(removedRoot{ith});
	else
		groupKeys{ith} = sprintf('kind %d', removedKind(ith));
	end
end
[~, firstOfGroup, groupIndex] = unique(groupKeys, 'stable');
groupCounts = cell(1, numel(firstOfGroup));
for ith = 1:numel(firstOfGroup)
	switch removedKind(firstOfGroup(ith))
		case 1
			groupName = fcn_INTERNAL_lastName(removedRoot{firstOfGroup(ith)});
		case 2
			groupName = 'older library releases';
		otherwise
			groupName = 'same function names';
	end
	groupCounts{ith} = sprintf('%s %d', groupName, sum(groupIndex == ith));
end
groupCountText = strjoin(groupCounts, ', ');

keptText = sprintf('%s kept', fcn_INTERNAL_countText(numKept, 'outside folder'));
if numRemoved == 0
	oneLineText = sprintf('%s: nothing to take off; %s.', titleText, keptText);
else
	oneLineText = strtrim(sprintf('%s: %s %s (%s); %s. %s', titleText, ...
		fcn_INTERNAL_countText(numRemoved, 'folder'), takenOffText, groupCountText, keptText, restartText));
end

switch reportLevel
	case 'oneLine'
		reportLines = {oneLineText};

	case 'summary'
		if numRemoved == 0
			reportLines = {oneLineText};
			return
		end
		kindReasons = { ...
			sprintf('other repos'' functions could run in place of %s''s', repoName), ...
			'only the newest release of each library is kept', ...
			sprintf('folders in no repo held functions with the same names as %s''s', repoName)};
		reportLines = { ...
			sprintf('%s: %s %s for this session: %s.', titleText, fcn_INTERNAL_countText(numRemoved, 'folder'), takenOffText, groupCountText), ...
			sprintf('  Why: %s.', strjoin(kindReasons(unique(removedKind)), '; ')), ...
			strtrim(sprintf('%s. %s', keptText, restartText))};
		reportLines{3} = ['  ' reportLines{3}];

	otherwise % everyFolder
		reportLines = {sprintf('%s for %s (%s)', titleText, repoName, char(repoRoot))};
		if numRemoved == 0
			reportLines{end+1} = 'Nothing to take off.';
		else
			reportLines{end+1} = sprintf('%s %s, for this session only:', fcn_INTERNAL_countText(numRemoved, 'folder'), takenOffText);
		end
		for ith = 1:numel(firstOfGroup)
			inGroup = find(groupIndex(:)' == ith);
			numText = fcn_INTERNAL_countText(numel(inGroup), 'folder');
			switch removedKind(inGroup(1))
				case 1
					groupRoot = removedRoot{inGroup(1)};
					reportLines{end+1} = sprintf('  %s (%s): %s, from another repo', fcn_INTERNAL_lastName(groupRoot), groupRoot, numText); %#ok<AGROW>
				case 2
					reportLines{end+1} = sprintf('  Older library releases: %s, since only the newest release of each library is kept', numText); %#ok<AGROW>
				otherwise
					reportLines{end+1} = sprintf('  Same function names: %s in no repo, whose functions could run in place of %s''s', numText, repoName); %#ok<AGROW>
			end
			for ith_folder = inGroup
				if isempty(removedNote{ith_folder})
					reportLines{end+1} = sprintf('    %s', removedFolders{ith_folder}); %#ok<AGROW>
				else
					reportLines{end+1} = sprintf('    %s: %s', removedFolders{ith_folder}, removedNote{ith_folder}); %#ok<AGROW>
				end
			end
		end

		% What was kept. Add-ons are only counted: one toolbox can have
		% dozens of folders
		if numKept == 0
			reportLines{end+1} = 'No outside folders kept.';
		else
			reportLines{end+1} = sprintf('%s kept:', fcn_INTERNAL_countText(numKept, 'outside folder'));
		end
		if any(keptIsAddOn)
			reportLines{end+1} = sprintf('  %s of MATLAB add-ons', fcn_INTERNAL_countText(sum(keptIsAddOn), 'folder'));
		end
		for ith = find(~keptIsAddOn)
			if isempty(keptRoot{ith})
				whyKept = sprintf('in no repo, and no function name in common with %s', repoName);
			else
				whyKept = sprintf('in the same repo as %s', repoName);
			end
			reportLines{end+1} = sprintf('  %s: %s', keptFolders{ith}, whyKept); %#ok<AGROW>
		end
		if numRemoved > 0 && ~isempty(restartText)
			reportLines{end+1} = restartText;
		end
end
end % Ends fcn_INTERNAL_buildReport

%% fcn_INTERNAL_listFunctions
function functionNames = fcn_INTERNAL_listFunctions(folderName)
% Names (no extension) of the functions and scripts MATLAB would find in
% this folder
fileList = dir(folderName);
fileList = fileList(~[fileList.isdir]);
[~, baseNames, extensions] = cellfun(@fileparts, {fileList.name}, 'UniformOutput', false);
isCode = ismember(lower(extensions), {'.m','.p','.mlx'}) | startsWith(lower(extensions), '.mex');
functionNames = unique(baseNames(isCode));
end % Ends fcn_INTERNAL_listFunctions
