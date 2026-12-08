function [isSafe, problems] = fcn_DebugTools_checkPrivateFolder(folderPath, options)
% fcn_DebugTools_checkPrivateFolder
% Checks, by asking git itself, that a folder is safe for private output
% (grades, rosters, access codes, student work) BEFORE a script writes
% there: git ignores the folder, nothing in it is already tracked, and the
% repo's CLAUDE.md lists it under "## Never open". Nothing is assumed from
% memory: a lost .gitignore line is caught here, not after a commit.
%
% Called with no outputs, it stops with an error when the folder is not
% safe, so a script can guard itself with one line:
%
%       fcn_DebugTools_checkPrivateFolder(outputFolder);
%
% Why (Sean, 2026-12-07, kit W037): "verify when possible, don't simply
% trust". Scripts have written private data into a folder wrongly
% assumed to be git-ignored.
%
% FORMAT:
%
%       [isSafe, problems] = fcn_DebugTools_checkPrivateFolder(folderPath, (FigNum=figNum))
%
%      Optional inputs are given as Name=Value pairs. Any option not given
%      takes its default.
%
% INPUTS:
%
%      folderPath: the full path of the folder the script will write to
%      (char or string). It need not exist yet.
%
%     (OPTIONAL INPUTS, given as Name=Value pairs)
%
%      FigNum: kept for the template's fast mode. If set to -1, skips the
%      input checks. Any other non-empty value prints the result to the
%      Command Window. This function never opens a figure. Default is [].
%
% OUTPUTS:
%
%      isSafe: true if every check passed (or the folder is outside any git
%      repository, where git cannot commit it).
%
%      problems: a cell array of plain-language lines, one per failed
%      check (empty when safe).
%
%      With no outputs asked for, a folder that is not safe stops the
%      calling script with the error DebugTools:checkPrivateFolder:notSafe.
%
% DEPENDENCIES:
%
%      git on the system path (Git for Windows). Without it the folder is
%      reported as not safe: "cannot verify" is never treated as safe.
%
% EXAMPLES:
%
%       fcn_DebugTools_checkPrivateFolder(fullfile(repoRoot, 'PrivateOutput'));
%
%       [isSafe, problems] = fcn_DebugTools_checkPrivateFolder(outputFolder);
%
%       See the script:
%       script_test_fcn_DebugTools_checkPrivateFolder for a full test suite.
%
% This function was written on 2026_12_08 by Sean Brennan, drafted with Claude
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: function v1.0 (2026-11-29)

% REVISION HISTORY:
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_Kit_checkPrivateFolder (the Kit's copy)
%   % * First write (kit W037, Q211 A).
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_checkPrivateFolder
%   % * Carried into DebugTools from the Kit's fcn_Kit_checkPrivateFolder
%   %   % (W028, change request REQ__Kit_W037): DebugTools names, flags
%   %   % (MATLABFLAG_DEBUGTOOLS_...) and error identifiers
%   %   % (DebugTools:checkPrivateFolder:...). Same inputs, outputs and
%   %   % checks as the Kit's copy.
%   % * A Never-open line that is a note in brackets, such as DebugTools'
%   %   % own "- (none so far: ...)", is skipped, not read as a path
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_checkPrivateFolder (W027 e)
%   % * Added the "IVSG template: function v1.0" line, as in the
%   %   % template's example files. No change to the code

% TO-DO:
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu
% - (none yet)



% Declare the inputs. This block only names the inputs and sets the
% option defaults: it has no class, size, or validator checks, so it
% adds little time to each call. The real input checks are in the
% gated section below, which can be skipped with FigNum=-1 or with
% the MATLABFLAG_DEBUGTOOLS_FLAG_CHECK_INPUTS environment variable.
arguments
    folderPath            % the folder the script will write private output to
    options.FigNum = []   % [] for quiet; -1 for fast mode; any other value prints the result
end

%% Debugging and Input checks

% Check if flag_max_speed set. This occurs if the FigNum option is given
% a value of -1, which is not a valid figure number.
flag_max_speed = 0; % The default. This runs code with all error checking
if isequal(options.FigNum,-1)
    flag_do_debug = 0; % Flag to plot the results for debugging
    flag_check_inputs = 0; % Flag to perform input checking
    flag_max_speed = 1;
else
    % Check to see if we are externally setting debug mode to be "on"
    flag_do_debug = 0; % Flag to plot the results for debugging
    flag_check_inputs = 1; % Flag to perform input checking
    MATLABFLAG_DEBUGTOOLS_FLAG_CHECK_INPUTS = getenv("MATLABFLAG_DEBUGTOOLS_FLAG_CHECK_INPUTS");
    MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG = getenv("MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG");
    if ~isempty(MATLABFLAG_DEBUGTOOLS_FLAG_CHECK_INPUTS) && ~isempty(MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG)
        flag_do_debug = str2double(MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG);
        flag_check_inputs  = str2double(MATLABFLAG_DEBUGTOOLS_FLAG_CHECK_INPUTS);
    end
end

% flag_do_debug = 1;

if flag_do_debug % If debugging is on, print on entry/exit to the function
    st = dbstack; %#ok<*UNRCH>
    fprintf(1,'STARTING function: %s, in file: %s\n',st(1).name,st(1).file);
end

%% check input arguments?
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   _____                   _
%  |_   _|                 | |
%    | |  _ __  _ __  _   _| |_ ___
%    | | | '_ \| '_ \| | | | __/ __|
%   _| |_| | | | |_) | |_| | |_\__ \
%  |_____|_| |_| .__/ \__,_|\__|___/
%              | |
%              |_|
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=Inputs
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
if 0==flag_max_speed
    if flag_check_inputs
        if ~((ischar(folderPath) && isrow(folderPath)) || (isstring(folderPath) && isscalar(folderPath))) || strlength(folderPath)==0
            error('DebugTools:checkPrivateFolder:badFolderPath', ...
                'folderPath must be a non-empty char or string: the full path of the folder.');
        end
    end
end

% Does user want the result printed?
flag_do_plots = 0; % Default is to NOT print
if (0==flag_max_speed)
    if ~isempty(options.FigNum)
        flag_do_plots = 1;
    end
end

%% Main code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   __  __       _
%  |  \/  |     (_)
%  | \  / | __ _ _ _ __
%  | |\/| |/ _` | | '_ \
%  | |  | | (_| | | | | |
%  |_|  |_|\__,_|_|_| |_|
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% A note on system(): this function asks git itself, on purpose (the
% whole point is not to trust a guess about .gitignore). MATLAB has no
% built-in way to ask git, so each check runs one read-only git command
% (--version, rev-parse, check-ignore, ls-files) through system(). None
% of them changes the repository.

folderPath = char(folderPath);
folderPath = regexprep(folderPath, '[\\/]+$', '');   % no trailing slash
problems = {};
notes = {};

% 1. Can git be asked at all?
[gitStatus, ~] = system('git --version');
if gitStatus ~= 0
    problems{end+1} = 'git could not be run, so the folder cannot be verified (install Git for Windows, or put git on the path).';
end

% 2. Which repository is the folder in? Ask git from the nearest folder
%    that exists (the output folder itself may not be made yet).
repoRoot = '';
if isempty(problems)
    existingFolder = fcn_INTERNAL_nearestExistingFolder(folderPath);
    [status, output] = system(sprintf('git -C "%s" rev-parse --show-toplevel', existingFolder));
    if status == 0
        repoRoot = strtrim(output);
        repoRoot = strrep(repoRoot, '/', filesep);
    else
        notes{end+1} = 'The folder is not inside a git repository, so git cannot commit it.';
    end
end

if ~isempty(repoRoot)
    relativePath = fcn_INTERNAL_relativePath(folderPath, repoRoot);
    if isempty(relativePath)
        problems{end+1} = 'The folder is the repository itself, which can never be git-ignored.';
    else
        % 3. Does git ignore it? A probe path inside the folder, or the
        %    folder with a trailing slash, being ignored means everything
        %    written into the folder is ignored.
        probeInside = [relativePath '/claude_checkPrivateFolder_probe'];
        isIgnored = fcn_INTERNAL_isIgnored(repoRoot, probeInside) || fcn_INTERNAL_isIgnored(repoRoot, [relativePath '/']);
        if ~isIgnored
            problems{end+1} = sprintf('git does NOT ignore %s: add a line for it to .gitignore before writing private output there.', relativePath);
        end

        % 4. Is anything in it already tracked? A tracked file is committed
        %    even when its folder is ignored.
        [status, output] = system(sprintf('git -C "%s" ls-files -- "%s"', repoRoot, relativePath));
        trackedList = strtrim(output);
        if status ~= 0
            problems{end+1} = sprintf('git ls-files failed, so tracked files in %s could not be checked.', relativePath);
        elseif ~isempty(trackedList)
            trackedLines = splitlines(trackedList);
            problems{end+1} = sprintf('%d file(s) in %s are already tracked by git and would still be committed (git rm --cached them first).', numel(trackedLines), relativePath);
        end

        % 5. Is it on the repo's Never-open list?
        neverOpenPaths = fcn_INTERNAL_readNeverOpenList(fullfile(repoRoot, 'CLAUDE.md'));
        if ~fcn_INTERNAL_isListed(relativePath, neverOpenPaths)
            problems{end+1} = sprintf('%s (or a folder above it) is not listed under "## Never open" in CLAUDE.md: add a line for it.', relativePath);
        end
    end
end

isSafe = isempty(problems);

%% Plot the results (for debugging)?
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   _____       _
%  |  __ \     | |
%  | |  | | ___| |__  _   _  __ _
%  | |  | |/ _ \ '_ \| | | |/ _` |
%  | |__| |  __/ |_) | |_| | (_| |
%  |_____/ \___|_.__/ \__,_|\__, |
%                            __/ |
%                           |___/
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
if flag_do_plots
    % Printed, not plotted
    fprintf(1,'Private folder check: %s -> safe=%d\n', folderPath, isSafe);
    for ith_line = 1:numel(notes)
        fprintf(1,'  note: %s\n', notes{ith_line});
    end
    for ith_line = 1:numel(problems)
        fprintf(1,'  problem: %s\n', problems{ith_line});
    end
end

% Called with no outputs: a guard line, so stop the script when not safe
if nargout == 0 && ~isSafe
    error('DebugTools:checkPrivateFolder:notSafe', 'Not safe to write private output to %s:\n  %s', folderPath, strjoin(problems, '\n  '));
end

if flag_do_debug
    fprintf(1,'ENDING function: %s, in file: %s\n\n',st(1).name,st(1).file);
end

end % Ends main function

%% Functions follow
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   ______                _   _
%  |  ____|              | | (_)
%  | |__ _   _ _ __   ___| |_ _  ___  _ __  ___
%  |  __| | | | '_ \ / __| __| |/ _ \| '_ \/ __|
%  | |  | |_| | | | | (__| |_| | (_) | | | \__ \
%  |_|  |_|\__,_|_|_| |_|\___|\__|_|\___/|_| |_|___/
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Functions
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% fcn_INTERNAL_nearestExistingFolder
function existingFolder = fcn_INTERNAL_nearestExistingFolder(folderPath)
% Walks up from folderPath to the first folder that exists on disk
existingFolder = folderPath;
while ~isfolder(existingFolder)
    parentFolder = fileparts(existingFolder);
    if isempty(parentFolder) || strcmp(parentFolder, existingFolder)
        break
    end
    existingFolder = parentFolder;
end
end % Ends fcn_INTERNAL_nearestExistingFolder

%% fcn_INTERNAL_relativePath
function relativePath = fcn_INTERNAL_relativePath(folderPath, repoRoot)
% The folder's path from the repo root, with forward slashes, as git and
% CLAUDE.md write it. Windows paths compare without case.
fullFolder = strrep(folderPath, '/', filesep);
if ispc
    isInside = strncmpi(fullFolder, repoRoot, numel(repoRoot));
else
    isInside = strncmp(fullFolder, repoRoot, numel(repoRoot));
end
if ~isInside
    error('DebugTools:checkPrivateFolder:notInRepo', 'git placed %s in %s, which does not contain it.', folderPath, repoRoot);
end
relativePath = fullFolder(numel(repoRoot)+1:end);
relativePath = regexprep(relativePath, '^[\\/]+', '');
relativePath = strrep(relativePath, '\', '/');
end % Ends fcn_INTERNAL_relativePath

%% fcn_INTERNAL_isIgnored
function isIgnored = fcn_INTERNAL_isIgnored(repoRoot, relativePath)
% git check-ignore -q: exit 0 = ignored, 1 = not ignored, 128 = error
status = system(sprintf('git -C "%s" check-ignore -q "%s"', repoRoot, relativePath));
isIgnored = (status == 0);
end % Ends fcn_INTERNAL_isIgnored

%% fcn_INTERNAL_readNeverOpenList
function neverOpenPaths = fcn_INTERNAL_readNeverOpenList(claudeMdFile)
% Reads the "- <path>: <why>" lines of the "## Never open" section of the
% repo's CLAUDE.md, as paths from the repo root with forward slashes.
neverOpenPaths = {};
if ~isfile(claudeMdFile)
    return
end
allLines = splitlines(fileread(claudeMdFile));
isInSection = false;
for ith_line = 1:numel(allLines)
    thisLine = strtrim(allLines{ith_line});
    if startsWith(thisLine, '## ')
        isInSection = startsWith(lower(thisLine), '## never open');
        continue
    end
    if ~isInSection || ~startsWith(thisLine, '- ')
        continue
    end
    entryText = strtrim(extractAfter(thisLine, 2));
    entryText = regexprep(entryText, ':\s.*$', '');      % drop ": why"
    entryText = strrep(entryText, '`', '');
    entryText = strrep(entryText, '\', '/');
    entryText = regexprep(entryText, '^/+', '');         % "/Documents/x" is from the repo root
    entryText = regexprep(entryText, '(/\*\*|/\*|/)+$', '');
    % Skip the template's placeholder line ("- <path from the repo
    % root>: <why>") and a note in brackets, such as "- (none so far: ...)"
    if isempty(entryText) || startsWith(entryText, '<') || startsWith(entryText, '(')
        continue
    end
    neverOpenPaths{end+1} = entryText; %#ok<AGROW>
end
end % Ends fcn_INTERNAL_readNeverOpenList

%% fcn_INTERNAL_isListed
function isListed = fcn_INTERNAL_isListed(relativePath, neverOpenPaths)
% True when the folder, or a folder above it, is on the list
isListed = false;
for ith_entry = 1:numel(neverOpenPaths)
    listedPath = neverOpenPaths{ith_entry};
    if ispc
        isSameOrBelow = strcmpi(relativePath, listedPath) || strncmpi(relativePath, [listedPath '/'], numel(listedPath)+1);
    else
        isSameOrBelow = strcmp(relativePath, listedPath) || strncmp(relativePath, [listedPath '/'], numel(listedPath)+1);
    end
    if isSameOrBelow
        isListed = true;
        return
    end
end
end % Ends fcn_INTERNAL_isListed
