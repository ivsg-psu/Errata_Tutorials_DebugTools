function [isNewEnough, releaseFound] = fcn_DebugTools_checkMATLABRelease(minimumRelease, varargin)
% fcn_DebugTools_checkMATLABRelease
% Checks whether the MATLAB that is running is new enough for the calling
% code: the given minimum release, or any newer one, passes. By default it
% only returns true or false and prints nothing; the caller decides what to
% say. Asked to, it warns or stops with a message that says which release
% is needed, which one is running, and which features of the calling code
% are missing from it.
%
% This function must run on the OLD releases it reports on, or it would
% fail before it could say "this MATLAB is too old". So it is written in
% old MATLAB only: no arguments block (R2019b), no Name=Value calls
% (R2021a), no string functions such as contains or startsWith (R2016b),
% no double-quoted text (R2017a). This is a recorded exception to the IVSG
% template (D106; Documents/Claude/style_exceptions.md).
% Tested on R2019a, R2024b and R2025b (2026_12_24); not on older ones.
%
% The same is true of the file that calls it: MATLAB reads a whole script
% or function file before running any of it, so a file that uses newer
% syntax ANYWHERE in it stops with a syntax error on an old MATLAB before
% it reaches this check. Call it early, from a file that uses only old
% syntax, with 'Name',value pairs.
%
% FORMAT:
%
%       [isNewEnough, releaseFound] = fcn_DebugTools_checkMATLABRelease(minimumRelease, ...
%           ('Report', reportLevel), ('BlockingFeatures', blockingFeatures))
%
%      Optional inputs are given as 'Name',value pairs, names in any case.
%      (On R2021a or newer, Name=Value works too.) Any option not given
%      takes its default.
%
% INPUTS:
%
%      minimumRelease: the oldest MATLAB release the calling code works
%      on, as text: 'R2025a' or '2025a' (either case).
%
%     (OPTIONAL INPUTS, given as 'Name',value pairs)
%
%      Report: how much to say when the MATLAB running is too old. A
%      release that is new enough prints nothing at any level.
%           'None'            (default) say nothing; just return false
%           'simpleWarning'   a one-line warning: release needed, release found
%           'simpleError'     the same line as an error, which stops the code
%           'detailedWarning' a warning of several lines, which also lists
%                             the blocking features missing from the
%                             release found (needs BlockingFeatures)
%           'detailedError'   the same as an error, which stops the code
%
%      BlockingFeatures: the features of the calling code that need a
%      newer MATLAB, as a cell array with one row per feature:
%           {'dictionary', 'R2022b'; 'names longer than 63 characters', 'R2025a'}
%      The first column is the feature, in words or as a function name.
%      The second column, if given, is the release the feature first
%      appeared in: a detailed report lists only the features missing from
%      the release found. A feature with no release (a one-column cell
%      array, or '' in the second column) is always listed. Needed by the
%      two detailed levels; default {}.
%
% OUTPUTS:
%
%      isNewEnough: true when the MATLAB running is minimumRelease or newer.
%
%      releaseFound: the release running, as text, e.g. 'R2025b'.
%
%      A detailed Report with no BlockingFeatures, a badly written release,
%      or an unknown Report level stops with an error on every release.
%
% DEPENDENCIES:
%
%      (none)
%
% EXAMPLES:
%
%       % Names longer than 63 characters need R2025a (MathWorks'
%       % namelengthmax page: "R2025a: Maximum MATLAB identifier length
%       % increased to 2048"; DebugTools D101)
%       isNewEnough = fcn_DebugTools_checkMATLABRelease('R2025a');
%
%       fcn_DebugTools_checkMATLABRelease('R2025a', 'Report', 'simpleError');
%
%       fcn_DebugTools_checkMATLABRelease('R2025a', 'Report', 'detailedWarning', ...
%           'BlockingFeatures', {'names longer than 63 characters', 'R2025a'; 'dictionary', 'R2022b'});
%
%       See the script:
%       script_test_fcn_DebugTools_checkMATLABRelease for a full test suite.
%
% This function was written on 2026_12_14 by Sean Brennan, drafted with Claude
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: function v1.0 (2026-11-29)

% REVISION HISTORY:
%
% 2026_12_14 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_checkMATLABRelease
%   % * First write (W058; plan approved by Sean, D108). Blocking features
%   %   % carry their first release (D105); old syntax only, no arguments
%   %   % block and no figNum/fid input (D106)
%
% 2026_12_22 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_checkMATLABRelease
%   % * Header says it is tested on R2025b only so far. No change to the code
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_checkMATLABRelease (W058, W064)
%   % * Header: tested on R2019a, R2024b and R2025b. No change to the code

% TO-DO:
%
% 2026_12_14 by Sean Brennan, sbrennan@psu.edu
% - (none open)



% No arguments block, on purpose (see the help text above and D106): the
% inputs are read by hand from varargin, so the function runs on old
% releases.

%% Debugging and Input checks

% This function has no figNum/fid input, so no fast mode: Report='None'
% is its quiet mode (D106). Input checks can still be switched off with
% the MATLABFLAG_DEBUGTOOLS_FLAG_CHECK_INPUTS environment variable.
flag_do_debug = 0; % Flag to print debugging messages
flag_check_inputs = 1; % Flag to perform input checking
MATLABFLAG_DEBUGTOOLS_FLAG_CHECK_INPUTS = getenv('MATLABFLAG_DEBUGTOOLS_FLAG_CHECK_INPUTS');
MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG = getenv('MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG');
if ~isempty(MATLABFLAG_DEBUGTOOLS_FLAG_CHECK_INPUTS) && ~isempty(MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG)
    flag_do_debug = str2double(MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG);
    flag_check_inputs  = str2double(MATLABFLAG_DEBUGTOOLS_FLAG_CHECK_INPUTS);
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

% Read the 'Name',value pairs (always: the options must be known)
[reportLevel, blockingFeatures] = fcn_INTERNAL_readOptions(varargin);

if flag_check_inputs
    if nargin < 1
        error('DebugTools:checkMATLABRelease:missingInput', ...
            'The minimum release is needed, for example fcn_DebugTools_checkMATLABRelease(''R2025a'').');
    end
end

% These checks always run, whatever the flags say: a wrong release text or
% a detailed report with nothing to list is a mistake in the calling code
% that would otherwise be found only on an old MATLAB.
minimumNumber = fcn_INTERNAL_releaseNumber(minimumRelease, 'minimumRelease');
blockingFeatures = fcn_INTERNAL_checkFeatures(blockingFeatures);
if any(strcmp(reportLevel, {'detailedwarning','detailederror'})) && isempty(blockingFeatures)
    error('DebugTools:checkMATLABRelease:missingBlockingFeatures', ...
        'Report ''%s'' lists the blocking features, so BlockingFeatures is needed, for example: ''BlockingFeatures'', {''dictionary'', ''R2022b''}.', reportLevel);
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

% The release running, e.g. '2025b', as MATLAB gives it
releaseFound = ['R' version('-release')];
foundNumber = fcn_INTERNAL_releaseNumber(releaseFound, 'the release running');
isNewEnough = (foundNumber >= minimumNumber);

%% Report (printed, never plotted)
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
if ~isNewEnough && ~strcmp(reportLevel, 'none')
    minimumText = fcn_INTERNAL_releaseText(minimumNumber);
    firstLine = sprintf('This code needs MATLAB %s or newer, but MATLAB %s is running.', minimumText, releaseFound);
    if any(strcmp(reportLevel, {'simplewarning','simpleerror'}))
        messageText = firstLine;
    else
        messageText = fcn_INTERNAL_detailedText(firstLine, releaseFound, foundNumber, blockingFeatures);
    end
    if any(strcmp(reportLevel, {'simplewarning','detailedwarning'}))
        warning('DebugTools:checkMATLABRelease:tooOld', '%s', messageText);
    else
        error('DebugTools:checkMATLABRelease:tooOld', '%s', messageText);
    end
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

%% fcn_INTERNAL_readOptions
function [reportLevel, blockingFeatures] = fcn_INTERNAL_readOptions(optionList)
% Reads 'Name',value pairs by hand (no arguments block, so old releases
% can run it). Names in any case. A name given as a string (as Name=Value
% passes it on R2021a or newer) is turned into char first.
reportLevel = 'none';
blockingFeatures = {};
if mod(numel(optionList), 2) ~= 0
    error('DebugTools:checkMATLABRelease:badOptions', ...
        'Options come in pairs: ''Report'', level, or ''BlockingFeatures'', features.');
end
for ith_option = 1:2:numel(optionList)
    optionName = fcn_INTERNAL_asChar(optionList{ith_option});
    optionValue = optionList{ith_option+1};
    switch lower(optionName)
        case 'report'
            reportLevel = lower(fcn_INTERNAL_asChar(optionValue));
            allowedLevels = {'none','simplewarning','simpleerror','detailedwarning','detailederror'};
            if ~any(strcmp(reportLevel, allowedLevels))
                error('DebugTools:checkMATLABRelease:badReport', ...
                    'Report must be one of: None, simpleWarning, simpleError, detailedWarning, detailedError (any case).');
            end
        case 'blockingfeatures'
            blockingFeatures = optionValue;
        otherwise
            error('DebugTools:checkMATLABRelease:badOptions', ...
                'Unknown option ''%s''. The options are Report and BlockingFeatures.', optionName);
    end
end
end % Ends fcn_INTERNAL_readOptions

%% fcn_INTERNAL_asChar
function textOut = fcn_INTERNAL_asChar(textIn)
% char text from char or a string scalar; anything else gives '' so the
% caller's own check reports it. isa(...,'string') is false on releases
% that have no strings, so this works there too.
if ischar(textIn)
    textOut = textIn;
elseif isa(textIn, 'string') && isscalar(textIn)
    textOut = char(textIn);
else
    textOut = '';
end
end % Ends fcn_INTERNAL_asChar

%% fcn_INTERNAL_releaseNumber
function releaseNumber = fcn_INTERNAL_releaseNumber(releaseText, whatItIs)
% 'R2025a' or '2025a' (any case) -> a number that sorts releases in order:
% the year times 2, plus 1 for "b". '2025a' -> 4050, '2025b' -> 4051.
textIn = fcn_INTERNAL_asChar(releaseText);
tokens = regexp(textIn, '^[Rr]?(\d{4})([abAB])$', 'tokens', 'once');
if isempty(tokens)
    error('DebugTools:checkMATLABRelease:badRelease', ...
        'The release in %s must be written like ''R2025a'' or ''2025a''.', whatItIs);
end
releaseNumber = 2*str2double(tokens{1}) + strcmpi(tokens{2}, 'b');
end % Ends fcn_INTERNAL_releaseNumber

%% fcn_INTERNAL_releaseText
function releaseText = fcn_INTERNAL_releaseText(releaseNumber)
% 4050 -> 'R2025a', 4051 -> 'R2025b'
yearNumber = floor(releaseNumber/2);
halfLetters = 'ab';
releaseText = sprintf('R%d%s', yearNumber, halfLetters(mod(releaseNumber, 2) + 1));
end % Ends fcn_INTERNAL_releaseText

%% fcn_INTERNAL_checkFeatures
function featureRows = fcn_INTERNAL_checkFeatures(blockingFeatures)
% Returns an N-by-2 cell array {feature, release text or ''}. Accepts a
% one-column list (names only), a two-column list, or {} for none.
if isempty(blockingFeatures)
    featureRows = cell(0, 2);
    return
end
if ischar(blockingFeatures) || isa(blockingFeatures, 'string')
    blockingFeatures = {fcn_INTERNAL_asChar(blockingFeatures)};
end
if ~iscell(blockingFeatures) || ~ismatrix(blockingFeatures) || size(blockingFeatures, 2) > 2
    error('DebugTools:checkMATLABRelease:badBlockingFeatures', ...
        'BlockingFeatures must be a cell array with one row per feature: {feature} or {feature, release}.');
end
if size(blockingFeatures, 2) == 1
    % Names only: no release, so each is always listed
    blockingFeatures = [blockingFeatures(:), repmat({''}, numel(blockingFeatures), 1)];
end
featureRows = cell(size(blockingFeatures, 1), 2);
for ith_feature = 1:size(blockingFeatures, 1)
    featureName = fcn_INTERNAL_asChar(blockingFeatures{ith_feature, 1});
    featureRelease = fcn_INTERNAL_asChar(blockingFeatures{ith_feature, 2});
    if isempty(featureName)
        error('DebugTools:checkMATLABRelease:badBlockingFeatures', ...
            'BlockingFeatures row %d: the feature must be text.', ith_feature);
    end
    if ~isempty(featureRelease)
        % Check its form now, so a typo is found on every release
        fcn_INTERNAL_releaseNumber(featureRelease, sprintf('BlockingFeatures row %d', ith_feature));
    end
    featureRows{ith_feature, 1} = featureName;
    featureRows{ith_feature, 2} = featureRelease;
end
end % Ends fcn_INTERNAL_checkFeatures

%% fcn_INTERNAL_detailedText
function messageText = fcn_INTERNAL_detailedText(firstLine, releaseFound, foundNumber, featureRows)
% The several-line message: the first line, then the blocking features
% missing from the release found (each with the release it needs), then
% what to do.
lineBreak = sprintf('\n'); %#ok<SPRINTFN> newline is R2016b; old releases must run this
featureLines = {};
for ith_feature = 1:size(featureRows, 1)
    featureRelease = featureRows{ith_feature, 2};
    if isempty(featureRelease)
        featureLines{end+1} = sprintf('  - %s', featureRows{ith_feature, 1}); %#ok<AGROW>
    elseif fcn_INTERNAL_releaseNumber(featureRelease, 'BlockingFeatures') > foundNumber
        featureLines{end+1} = sprintf('  - %s (from %s)', featureRows{ith_feature, 1}, ...
            fcn_INTERNAL_releaseText(fcn_INTERNAL_releaseNumber(featureRelease, 'BlockingFeatures'))); %#ok<AGROW>
    end
end
if isempty(featureLines)
    featureText = sprintf('None of the listed features is missing from %s; the minimum release was set by the calling code.', releaseFound);
else
    featureText = [sprintf('These features of the code are not in %s:', releaseFound) lineBreak strjoin(featureLines, lineBreak)];
end
messageText = [firstLine lineBreak featureText lineBreak ...
    sprintf('Please use a newer MATLAB, or ask the code''s owner for a version that works on %s.', releaseFound)];
end % Ends fcn_INTERNAL_detailedText
