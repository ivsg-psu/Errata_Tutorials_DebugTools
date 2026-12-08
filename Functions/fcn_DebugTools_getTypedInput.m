function userText = fcn_DebugTools_getTypedInput(promptText, varargin)
% fcn_DebugTools_getTypedInput    asks a person to type an answer, or takes it from a scripted list
%
%   The one place DebugTools functions ask a person for typed text. A
%   test can answer in place of the person: it lists the answers first in
%   the environment variable MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES,
%   separated by '|', the same list fcn_DebugTools_menuManageSelections
%   reads, so one list can drive a menu and these prompts in one run.
%
%   - List set: the next answer is taken from it, printed after the prompt
%     (as a person would see it), and removed from the list. An empty
%     answer ('y||n') is the same as pressing Enter.
%   - List not set: MATLAB's input(promptText,'s'), as before. Under
%     matlab -batch, where nobody can type, it stops at once with the
%     error DebugTools:<callerName>:needsPerson instead.
%   - List used up: the error DebugTools:<callerName>:outOfResponses.
%
%   Clear the list after a test with
%   setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','').
%
% FORMAT:
%
%      userText = fcn_DebugTools_getTypedInput(promptText, (callerName), (fid))
%
% INPUTS:
%
%      promptText: the question shown to the person, as text
%
%      (OPTIONAL INPUTS)
%
%      callerName: a short name used in the error identifiers, usually
%      the calling function's name without 'fcn_DebugTools_' (e.g.
%      'queryNumberRange'). Default is 'getTypedInput'.
%
%      fid: where a scripted answer is printed. Default is 1 (the Command
%      Window). If set to -1, skips any input checking or debugging, no
%      prints will be generated, and sets up code to maximize speed.
%
% OUTPUTS:
%
%      userText: the answer, as a character row ('' for Enter)
%
% DEPENDENCIES:
%
%      (none)
%
% EXAMPLES:
%
%      setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','y');
%      answer = fcn_DebugTools_getTypedInput('Continue? Y/N [N]:', 'myScript');
%      setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');
%
%      See the script: script_test_fcn_DebugTools_getTypedInput
%      for a full test suite.
%
% This function was written on 2026_12_08 by Sean Brennan (drafted with
% Claude), for W025.
% Questions or comments? sbrennan@psu.edu

% REVISION HISTORY:
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - first write of the function (W025), from the scripted-answer code
%   % that fcn_DebugTools_menuManageSelections has had since W022 (its
%   % fcn_INTERNAL_getInput); the same markers, so both read one list

% TO-DO:
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - (none yet)

%% Debugging and Input checks

% Check if flag_max_speed set. This occurs if the fid variable input
% argument (varargin) is given a number of -1, which is not a valid file
% ID.
MAX_NARGIN = 3; % The largest Number of argument inputs to the function
flag_max_speed = 0;
if (nargin==MAX_NARGIN && isequal(varargin{end},-1))
    flag_do_debug = 0; %     % Flag to plot the results for debugging
    flag_check_inputs = 0; % Flag to perform input checking
    flag_max_speed = 1;
else
    % Check to see if we are externally setting debug mode to be "on"
    flag_do_debug = 0; %     % Flag to plot the results for debugging
    flag_check_inputs = 1; % Flag to perform input checking
    MATLABFLAG_DEBUGTOOLS_FLAG_CHECK_INPUTS = getenv("MATLABFLAG_DEBUGTOOLS_FLAG_CHECK_INPUTS");
    MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG = getenv("MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG");
    if ~isempty(MATLABFLAG_DEBUGTOOLS_FLAG_CHECK_INPUTS) && ~isempty(MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG)
        flag_do_debug = str2double(MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG);
        flag_check_inputs  = str2double(MATLABFLAG_DEBUGTOOLS_FLAG_CHECK_INPUTS);
    end
end

% flag_do_debug = 1;

if flag_do_debug
    st = dbstack; %#ok<*UNRCH>
    fprintf(1,'STARTING function: %s, in file: %s\n',st(1).name,st(1).file);
end

%% check input arguments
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

if 0 == flag_max_speed
    if flag_check_inputs == 1
        % Are there the right number of inputs?
        narginchk(1,MAX_NARGIN);

        if ~(ischar(promptText) || (isstring(promptText) && isscalar(promptText)))
            error('DebugTools:getTypedInput:badPrompt', 'The promptText input must be text, for example: ''Continue? Y/N [N]:''');
        end
    end
end

% Does the user give a callerName?
callerName = 'getTypedInput';
if 2 <= nargin
    temp = varargin{1};
    if ~isempty(temp)
        callerName = char(temp);
    end
end

% Does the user give a fid?
fid = 1; % Default: scripted answers are printed to the Command Window
if (0 == flag_max_speed) && (3 <= nargin)
    temp = varargin{end};
    if ~isempty(temp)
        fid = temp;
    end
end

flag_do_plots = 0; %#ok<NASGU> % Nothing to plot

%% Start of main code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   __  __       _
%  |  \/  |     (_)
%  | \  / | __ _ _ _ __
%  | |\/| |/ _` | | '_ \
%  | |  | | (_| | | | | |
%  |_|  |_|\__,_|_|_| |_|
%
%See: http://patorjk.com/software/taag/#p=display&f=Big&t=Main
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%§

promptText = char(promptText);

% Two markers stand in for list states that an empty text cannot show (an
% empty environment variable means "no list"). They are the same as in
% fcn_DebugTools_menuManageSelections, so the two can share one list.
markerNoneLeft  = '<no scripted answers left>';
markerOneEnter  = '<one scripted Enter left>';

responsesText = getenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES');
if isempty(responsesText)
    % A person answers
    if fcn_INTERNAL_isBatchMATLAB()
        error(sprintf('DebugTools:%s:needsPerson', callerName), ...
            ['This step needs a person to type an answer, and this MATLAB was started with -batch. ' ...
            'For a test, list the answers first, for example: setenv(''MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES'',''y'')\n' ...
            'The prompt was: %s'], promptText);
    end
    userText = input(promptText,'s');
else
    % A scripted answer
    if strcmp(responsesText, markerNoneLeft)
        error(sprintf('DebugTools:%s:outOfResponses', callerName), ...
            ['The scripted answers in MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES ran out at the prompt: %s\n' ...
            '(Clear the list with setenv(''MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES'','''') to answer by hand.)'], promptText);
    end
    if strcmp(responsesText, markerOneEnter)
        responses = {''};
    else
        responses = strsplit(responsesText, '|', 'CollapseDelimiters', false);
    end
    userText = responses{1};

    % Store what is left
    remainingResponses = responses(2:end);
    if isempty(remainingResponses)
        remainingText = markerNoneLeft;
    elseif isscalar(remainingResponses) && isempty(remainingResponses{1})
        remainingText = markerOneEnter;
    else
        remainingText = strjoin(remainingResponses, '|');
    end
    setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES', remainingText);

    % Show the prompt and its answer, as a person would see them
    if 0 == flag_max_speed && fid > 0
        fprintf(fid,'%s%s   (scripted answer)\n', promptText, userText);
    end
end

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

% Nothing to plot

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
%  |_|   \__,_|_| |_|\___|\__|_|\___/|_| |_|___/
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Functions
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%§

%% fcn_INTERNAL_isBatchMATLAB
function flagIsBatch = fcn_INTERNAL_isBatchMATLAB()
% True when MATLAB was started with -batch, where nobody can type
try
    flagIsBatch = batchStartupOptionUsed;
catch
    % (batchStartupOptionUsed is in MATLAB R2019a and later)
    flagIsBatch = false;
end
end % Ends fcn_INTERNAL_isBatchMATLAB
