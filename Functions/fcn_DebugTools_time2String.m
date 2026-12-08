function timeString = fcn_DebugTools_time2String(timeInput, figNum, options)
%% fcn_DebugTools_time2String
% Converts a time input into a string of the format YYYYMMDD_HHmmSS. Uses
% the YYYYMMDD function to create the first part. Second part is created
% from [H,M,S] = hms.
%
% FORMAT:
%
%      timeString = fcn_DebugTools_time2String((TimeInput=timeInput), (FigNum=figNum))
%
%      Optional inputs are given as Name=Value pairs. Any option not given
%      takes its default. The older positional form,
%      fcn_DebugTools_time2String((timeInput), (figNum)), still works, for
%      existing callers.
%
% INPUTS:
%
%      (OPTIONAL INPUTS, given as Name=Value pairs)
%
%      TimeInput: the datetime value to convert. Default is 'now'.
%
%      FigNum: a figure number to plot results. If set to -1, skips any
%      input checking or debugging, no figures will be generated, and sets
%      up code to maximize speed. Default is [].
%
% OUTPUTS:
%
%      timeString: a char row of the form YYYYMMDD_HHmmSS, for example
%      '20261207_154900'
%
% DEPENDENCIES:
%
%      fcn_DebugTools_checkInputsToFunctions
%
% EXAMPLES:
%
%     See the script: script_test_fcn_DebugTools_time2String
%     for a full test suite.
%
% This function was written on 2026_01_09 by S. Brennan
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: function v1.0 (2026-11-29)

% REVISION HISTORY:
% 
% 2026_01_09 by Sean Brennan, sbrennan@psu.edu
% - wrote the code originally by copying out of fcn_DebugTools_addStringToEnd
%
% 2026_12_07 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Header only (W019): OUTPUTS now describe timeString (it described the
%   % input of fcn_DebugTools_addStringToEnd)
% - B010: called with no inputs, it gave the error 'Output argument
%   % "timeString" ... not assigned'. An end was missing after the
%   % timeInput check, so the 'Ends main function' end closed
%   % 'if 1 <= nargin' instead, and with no inputs the main code was skipped
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_time2String
%   % * Both-form inputs (W026, KIT-D031): TimeInput and FigNum may be
%   %   % given as Name=Value options; the old positional (timeInput),
%   %   % (figNum) still work. Giving one input both ways is an error
%   %   % (DebugTools:time2String:bothForms).
%   % * An arguments block names the inputs; narginchk and varargin are gone
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_time2String (W027 e)
%   % * Added the "IVSG template: function v1.0" line, as in the
%   %   % template's example files. No change to the code

% TO-DO:
% 2026_01_09 by Sean Brennan, sbrennan@psu.edu
% - Add input argument checking

% Declare the inputs. This block only names the inputs and sets the
% defaults: it has no class, size, or validator checks beyond
% mustBeNumeric, so it adds little time to each call. The real input
% checks are in the gated section below, which can be skipped with
% FigNum=-1.
arguments
    timeInput = []                         % OLD positional form, kept so existing calls still work
    figNum {mustBeNumeric} = []            % OLD positional form
    options.TimeInput = []                 % NEW Name=Value form
    options.FigNum {mustBeNumeric} = []    % NEW Name=Value form
    % mustBeNumeric: text such as a lone 'FigNum' (a name with no value)
    % lands in a positional slot; it must stop with an error, not pass
end

% Merge the two forms (KIT-D031): use whichever was given for each input;
% giving one input both ways is an error, since it is not clear which one
% was meant
timeInput = fcn_INTERNAL_mergeForms('TimeInput', timeInput, options.TimeInput);
figNum    = fcn_INTERNAL_mergeForms('FigNum',    figNum,    options.FigNum);

%% Debugging and Input checks

% Check if flag_max_speed set. This occurs if FigNum is given a value of
% -1, which is not a valid figure number.
flag_max_speed = 0;
if isequal(figNum,-1)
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
    debug_figNum = 999978; %#ok<NASGU>
else
    debug_figNum = []; %#ok<NASGU>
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
        % (The number of inputs is checked by MATLAB, from the arguments
        % block above.)

        % if nargin>=2
        %     % Check the variableTypeString input, make sure it is characters
        %     if ~ischar(variableTypeString)
        %         error('The variableTypeString input must be a character type, for example: ''Path'' ');
        %     end
        % end

    end
end

% Does user want to specify the timeInput input?
if isempty(timeInput)
    timeInput = datetime('now'); % Default is 'now'
elseif flag_check_inputs == 1
    if ~isdatetime(timeInput)
        warning('on','backtrace');
        warning('Bad input detected - throwing an error');
        error('First input should be a datetime value.')
    end
end % Ends the timeInput check (B010: this end was missing)

% Check to see if user specifies figNum?
flag_do_plots = 0; % Default is to NOT show plots
if (0==flag_max_speed) && ~isempty(figNum)
    flag_do_plots = 1;
end


%% Main code starts here
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   __  __       _
%  |  \/  |     (_)
%  | \  / | __ _ _ _ __
%  | |\/| |/ _` | | '_ \
%  | |  | | (_| | | | | |
%  |_|  |_|\__,_|_|_| |_|
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


YYYYMMDDnumber = yyyymmdd(timeInput);
[H,M,S] = hms(timeInput);
S = floor(S); % Round down second fractions to produce integer

hourString = sprintf('%02d',H);
minuteString = sprintf('%02d',M);
secondString = sprintf('%02d',S);
timeString = sprintf('%d_%s%s%s',YYYYMMDDnumber, hourString, minuteString, secondString);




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
    fprintf(1,'Input time:\n');
    disp(timeInput);
    fprintf(1,'Resulting string: %s\n', timeString);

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
%  |_|   \__,_|_| |_|\___|\__|_|\___/|_| |_|___/
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Functions
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%§

%% fcn_INTERNAL_mergeForms
function mergedValue = fcn_INTERNAL_mergeForms(inputName, positionalValue, optionValue)
% One input given two ways (old positional, new Name=Value): use the one
% given; both given is an error
if ~isempty(positionalValue) && ~isempty(optionValue)
    error('DebugTools:time2String:bothForms', ...
        '%s was given twice, as the old positional input (%s) and as %s=%s. Give it once, as %s=...', ...
        inputName, fcn_INTERNAL_valueText(positionalValue), inputName, ...
        fcn_INTERNAL_valueText(optionValue), inputName);
end
if isempty(positionalValue)
    mergedValue = optionValue;
else
    mergedValue = positionalValue;
end
end % Ends fcn_INTERNAL_mergeForms

%% fcn_INTERNAL_valueText
function valueText = fcn_INTERNAL_valueText(value)
% A short text form of a value, for error messages (mat2str cannot print
% a datetime)
if isdatetime(value)
    valueText = char(value);
elseif isnumeric(value) || islogical(value)
    valueText = mat2str(value);
else
    valueText = char(string(value));
end
end % Ends fcn_INTERNAL_valueText
