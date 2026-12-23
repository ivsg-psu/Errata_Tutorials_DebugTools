function dependencyList = fcn_DebugTools_readDependencyList(repoFolder, options)
%% fcn_DebugTools_readDependencyList
% Reads the list of repos that a repo needs directly, from the file
% dependencies.json in the repo's root folder.
%
% Why: a repo's libraries may need other libraries in turn. Each repo
% lists only the repos IT calls; the installer reads the list from every
% repo it installs and adds whatever is not installed yet, so a repo never
% has to know the whole tree below it (W012, D027). Because the file sits
% in the repo, every release carries it, so an installed library brings
% its own list, and the installer can read it with no internet.
%
% The file is a JSON list, one entry per repo needed (D031):
%
%      [
%        {"Name": "PathClass",
%         "URL": "https://github.com/ivsg-psu/PathPlanning_PathTools_PathClassLibrary",
%         "Subfolders": ["Functions", "Data"]}
%      ]
%
%   Name: the start of the repo's release names (PathClass_v2026_06_01).
%   URL: the repo's GitHub address.
%   Subfolders: the folders of that repo to put on the path.
%   Prefix (optional): the repo's function prefix, when it is not the Name
%   (for example "VD" for VDClass, whose functions are fcn_VD_...).
%   A repo that needs nothing ships the file with just: []
%   A repo that calls DebugTools lists it like any other (since 2026-12-23).
%
%   Rules (W017): an empty file lists nothing; Subfolders are plain folder
%   names (no slashes, drive letters, "." or ".."); one Name means one
%   repo; fields the reader does not know are ignored, and no field ever
%   changes its meaning (D044), so the file has no version number.
%
% FORMAT:
%
%      dependencyList = fcn_DebugTools_readDependencyList(repoFolder, (FigNum=...))
%
% INPUTS:
%
%      repoFolder: the repo's root folder, or an installed release folder
%      such as ...\Utilities\PathClass_v2026_06_01.
%
%      (OPTIONAL INPUTS, as Name=Value)
%
%      FigNum: -1 skips the input checks (fast mode). No plots are made.
%      Default: [].
%
% OUTPUTS:
%
%      dependencyList: a struct array (one row per repo needed) with the
%      fields Name, URL, Subfolders (a cell array of folder names) and
%      Prefix (the Name, when the file gives none). Empty (0 rows) when
%      the file lists nothing, and when there is no file: releases made
%      before W012 have none.
%
% DEPENDENCIES:
%
%      (none; MATLAB built-in functions only. The installer,
%      fcn_DebugTools_autoInstallRepos, carries a copy of the main code,
%      fcn_INTERNAL_readDependencyList below, since it runs before
%      DebugTools is on the path. A test checks that the copy matches.)
%
% EXAMPLES:
%
%      dependencyList = fcn_DebugTools_readDependencyList(pwd);
%
%      See the script: script_test_fcn_DebugTools_readDependencyList
%      for a full test suite.
%
% This function was written on 2026_12_04 by S. Brennan, drafted with
% Claude (W012, D027, D031).
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: function v1.0 (2026-11-29)

% REVISION HISTORY:
%
% 2026_12_04 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - First write (W012): reads dependencies.json; no file gives an empty
%   list; a file that cannot be read stops with the file's name
%
% 2026_12_06 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - W017: an empty file, or one of only spaces, lists nothing; a
%   byte-order mark is skipped; Subfolders must be plain folder names;
%   one Name given to two different repos stops, naming both. Fields the
%   reader does not know are ignored, and no field ever changes its
%   meaning, so older installers read newer files safely (D044)
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_readDependencyList (W042)
%   % * Layout: a plot section gated by flag_do_plots (empty: this
%   %   % function makes no plots), and the "IVSG template" line. No
%   %   % change to what the function does
%
% 2026_12_23 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Header: a repo that calls DebugTools lists it (W069). No change to the
%   code

% TO-DO:
%
% 2026_12_04 by Sean Brennan, sbrennan@psu.edu
% - (none yet)

arguments
	repoFolder (1,:) char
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
	if ~isfolder(repoFolder)
		error('fcn_DebugTools_readDependencyList:badFolder','No such folder: %s', repoFolder);
	end
end

% Check to see if user specifies FigNum? (This function makes no plots, so
% the plot section below is empty.)
flag_do_plots = ~flag_max_speed && ~isempty(options.FigNum);

%% Main code starts here
% The work is done in fcn_INTERNAL_readDependencyList, so that the
% installer's copy of it can be checked line by line against this file
dependencyList = fcn_INTERNAL_readDependencyList(repoFolder);

%% Plot the results (for debugging)?
if flag_do_plots
	% Nothing to plot: the list is returned as dependencyList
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

%% fcn_INTERNAL_readDependencyList
function dependencyList = fcn_INTERNAL_readDependencyList(repoFolder)
% Reads <repoFolder>/dependencies.json (W012, D031). Returns a struct array
% (one row per repo needed) with fields Name, URL, Subfolders and Prefix.
% No file: an empty list (releases made before W012 have none).
% fcn_DebugTools_autoInstallRepos has a copy of this function: change both.
dependencyList = reshape(struct('Name',{},'URL',{},'Subfolders',{},'Prefix',{}), 0, 1);
listFile = fullfile(repoFolder, 'dependencies.json');
if ~isfile(listFile)
	return
end
listText = fileread(listFile);
% A byte-order mark (Windows Notepad may add one) is not part of the list
if startsWith(listText, char(65279))
	listText = listText(2:end);
elseif startsWith(listText, char([239 187 191]))
	listText = listText(4:end);
end
% An empty file, or one of only spaces, lists nothing (W017, case C2)
if all(isspace(listText))
	return
end
try
	rawList = jsondecode(listText);
catch ME
	error('fcn_DebugTools_readDependencyList:badFile', 'Could not read the dependency list %s: %s', listFile, ME.message);
end
if isempty(rawList)
	return
end
% Entries with the same fields come back as a struct array, entries with
% different fields (for example, only some with "Prefix") as a cell array
if isstruct(rawList)
	rawList = num2cell(rawList);
elseif ~iscell(rawList)
	error('fcn_DebugTools_readDependencyList:badFile', ...
		'The dependency list %s must be a list, [...], of entries like {"Name": ..., "URL": ..., "Subfolders": [...]}.', listFile);
end
for ith_entry = 1:numel(rawList)
	thisEntry = rawList{ith_entry};
	if ~isstruct(thisEntry) || ~all(isfield(thisEntry, {'Name','URL','Subfolders'}))
		error('fcn_DebugTools_readDependencyList:badEntry', ...
			'Entry %d of the dependency list %s needs the fields "Name", "URL" and "Subfolders".', ith_entry, listFile);
	end
	subfolders = thisEntry.Subfolders;
	if ischar(subfolders)
		subfolders = {subfolders};
	elseif isempty(subfolders)
		subfolders = {};
	end
	if ~ischar(thisEntry.Name) || ~ischar(thisEntry.URL) || ~iscellstr(subfolders)
		error('fcn_DebugTools_readDependencyList:badEntry', ...
			'Entry %d of the dependency list %s: "Name" and "URL" must be text, and "Subfolders" a list of folder names.', ith_entry, listFile);
	end
	% Each subfolder must be a plain folder name inside the library, so a
	% list can never put a folder outside it on the path (W017, case C5)
	isNotPlain = cellfun(@(name) isempty(name) || any(ismember(name, '/\:')) || ...
		strcmp(name, '.') || strcmp(name, '..'), subfolders);
	if any(isNotPlain)
		error('fcn_DebugTools_readDependencyList:badEntry', ...
			'Entry %d of the dependency list %s: "Subfolders" must be plain folder names, with no slashes, drive letters, "." or "..": %s', ...
			ith_entry, listFile, strjoin(subfolders(isNotPlain), ', '));
	end
	prefix = thisEntry.Name;
	if isfield(thisEntry, 'Prefix') && ischar(thisEntry.Prefix) && ~isempty(thisEntry.Prefix)
		prefix = thisEntry.Prefix;
	end
	dependencyList(ith_entry,1) = struct('Name', thisEntry.Name, 'URL', thisEntry.URL, ...
		'Subfolders', {reshape(subfolders, 1, [])}, 'Prefix', prefix);
end
% One Name must mean one repo: the same Name with two different URLs stops,
% naming both (W017, case C8). The same repo listed twice is left for the
% installer, which uses it once. URLs are compared as the installer does:
% http or https, "www.", a trailing "/" or ".git" and case do not matter.
simpleURLs = regexprep(lower(strtrim({dependencyList.URL})), '^https?://(www\.)?', '');
simpleURLs = regexprep(simpleURLs, '(\.git)?/*$', '');
for ith_entry = 1:numel(dependencyList)
	sameName = strcmp({dependencyList.Name}, dependencyList(ith_entry).Name);
	otherURL = find(sameName & ~strcmp(simpleURLs, simpleURLs{ith_entry}), 1);
	if ~isempty(otherURL)
		error('fcn_DebugTools_readDependencyList:nameConflict', ...
			'The dependency list %s gives the Name "%s" to two different repos: %s and %s', ...
			listFile, dependencyList(ith_entry).Name, dependencyList(ith_entry).URL, dependencyList(otherURL).URL);
	end
end
end % Ends fcn_INTERNAL_readDependencyList
