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
% What is removed (each folder is printed with its reason):
%   1. Every installed-library folder (...\Utilities\<Name>_<release>\...)
%      that is not this repo's own copy: other repos' copies, other
%      projects' libraries, and older releases of this repo's libraries
%      (only the newest release of each stays).
%   2. Any other folder that holds a function (.m, .p, .mlx, .mex*) with
%      the same name as one of this repo's functions.
% What is never removed: MATLAB's own folders (matlabroot), this repo's
% own folders, and folders with no name in common with the repo. The path
% is changed for this session only (savepath is never called), so
% restarting MATLAB gives back the user's usual path.
%
% FORMAT:
%
%      [removedFolders, reasonList] = fcn_DebugTools_cleanPath( ...
%          RepoRoot=..., PathList=..., ListFunctions=..., FlagApply=..., FlagVerbose=..., FigNum=...)
%
% INPUTS:
%
%      (none required)
%
%      (OPTIONAL INPUTS, as Name=Value)
%
%      RepoRoot: the repo's root folder. Default: pwd.
%
%      PathList: FOR TESTS. The MATLAB path as a cell array of folders.
%      Default: the real path, strsplit(path, pathsep).
%
%      ListFunctions: FOR TESTS. A function handle that, given a folder,
%      returns the function names in it (cell array, no extensions).
%      Default: reads the folder.
%
%      FlagApply: true (default) removes the folders from the path; false
%      only returns them.
%
%      FlagVerbose: true (default) prints each folder removed.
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
%      fcn_DebugTools_cleanPath;   % in a repo's demo, after the install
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
	options.FlagVerbose (1,1) logical = true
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
repoKey = fcn_INTERNAL_key(options.RepoRoot);
matlabKey = fcn_INTERNAL_key(matlabroot);

%% Main code starts here
pathKeys = cellfun(@fcn_INTERNAL_key, pathList, 'UniformOutput', false);
isInRepo = startsWith(pathKeys, [repoKey '\']) | strcmp(pathKeys, repoKey);
isMatlab = startsWith(pathKeys, [matlabKey '\']);
toRemove = false(size(pathList));
reasons = cell(size(pathList));

% 1. Library folders: keep only this repo's newest release of each
% (matched on the folder as written, so library names keep their capitals)
libraryTokens = regexpi(strrep(pathList, '/', '\'), '^(.*)\\Utilities\\([A-Za-z]+)_v?(\d{4}_\d{2}_\d{2}[a-z]?)(\\|$)', 'tokens', 'once');
isLibrary = ~cellfun(@isempty, libraryTokens);
libraryName = repmat({''}, size(pathList));
libraryRelease = repmat({''}, size(pathList));
libraryName(isLibrary) = cellfun(@(x) x{2}, libraryTokens(isLibrary), 'UniformOutput', false);
libraryRelease(isLibrary) = cellfun(@(x) x{3}, libraryTokens(isLibrary), 'UniformOutput', false);
isRepoLibrary = isLibrary & isInRepo;
for ith = find(isLibrary)
	if ~isInRepo(ith)
		toRemove(ith) = true;
		reasons{ith} = sprintf('library %s from another folder', libraryName{ith});
	else
		% Releases sort as text: 2026_11_13 < 2026_11_13d < 2026_12_03
		repoReleases = sort(libraryRelease(isRepoLibrary & strcmp(libraryName, libraryName{ith})));
		if ~strcmp(libraryRelease{ith}, repoReleases{end})
			toRemove(ith) = true;
			reasons{ith} = sprintf('older release %s of library %s (keeping %s)', libraryRelease{ith}, libraryName{ith}, repoReleases{end});
		end
	end
end

% 2. Other folders holding a function with the same name as the repo's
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
if options.FlagVerbose && ~isempty(removedFolders)
	% One line per library copy (its subfolders together) or other folder
	groupName = removedFolders;
	libraryRoot = regexpi(strrep(removedFolders,'/','\'), '^(.*\\Utilities\\[A-Za-z]+_v?\d{4}_\d{2}_\d{2}[a-z]?)(\\|$)', 'tokens', 'once');
	isInLibrary = ~cellfun(@isempty, libraryRoot);
	groupName(isInLibrary) = cellfun(@(x) x{1}, libraryRoot(isInLibrary), 'UniformOutput', false);
	[uniqueGroups, firstOfGroup, groupIndex] = unique(groupName, 'stable');
	fprintf(1,'\nPath clean-up: %d folder(s) taken off the MATLAB path for this session, so this repo runs its own code:\n', numel(removedFolders));
	for ith = 1:numel(uniqueGroups)
		numInGroup = sum(groupIndex == ith);
		if numInGroup > 1
			fprintf(1,'  - %s (%d folders): %s\n', uniqueGroups{ith}, numInGroup, reasonList{firstOfGroup(ith)});
		else
			fprintf(1,'  - %s: %s\n', uniqueGroups{ith}, reasonList{firstOfGroup(ith)});
		end
	end
	fprintf(1,'(Restarting MATLAB gives back your usual path.)\n\n');
end

%% Plot the results (for debugging)?
if flag_do_plots
	% Nothing to plot: the folders taken off the path are printed above
	% when FlagVerbose is true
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
