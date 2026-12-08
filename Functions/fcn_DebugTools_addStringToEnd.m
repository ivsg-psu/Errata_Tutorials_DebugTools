function outputString = fcn_DebugTools_addStringToEnd(inputString, valueToAdd, index, figNum, options)
%% fcn_DebugTools_addStringToEnd
% Adds information to a string. The input is the starter string.
% The value to add can be a cell array, string, or numeric.
%
% If it is a cell array, the first index of the cell is appended. An
% optional index value can be given to specify a different cell.
%
% If it is a string or character, then it is appended
%
% If it is numeric, the numeric value is formatted to be "pretty" to read
% using fcn_DebugTools_number2string
%
% FORMAT:
%
%      outputString = fcn_DebugTools_addStringToEnd(inputString, valueToAdd, (Index=index), (FigNum=figNum))
%
%      Optional inputs are given as Name=Value pairs. Any option not given
%      takes its default. The older positional form,
%      fcn_DebugTools_addStringToEnd(inputString, valueToAdd, (index), (figNum)),
%      still works, for existing callers; it will be removed once no repo
%      uses it.
%
% INPUTS:
%
%      inputString: the string to start with
%
%      valueToAdd: the numeric, string, or cell value to add
%
%      (OPTIONAL INPUTS, given as Name=Value pairs)
%
%      Index: which cell of valueToAdd to add, when valueToAdd is a cell
%      array. Default is 1.
%
%      FigNum: a figure number to plot results. If set to -1, skips any
%      input checking or debugging, no figures will be generated, and sets
%      up code to maximize speed. Default is [].
%
% OUTPUTS:
%
%      outputString: inputString, a space, then the value added
%
% DEPENDENCIES:
%
%      fcn_DebugTools_number2string
%
%
% EXAMPLES:
%
%      outputString = fcn_DebugTools_addStringToEnd('test', 2);                     % 'test 2'
%      outputString = fcn_DebugTools_addStringToEnd('test', {'a','b'}, Index=2);   % 'test b'
%
%     See the script: script_test_fcn_DebugTools_addStringToEnd
%     for a full test suite.
%
% This function was written on 2022_11_14 by S. Brennan
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: function v1.0 (2026-11-29)

% REVISION HISTORY:
%
% 2022_11_14 by Sean Brennan, sbrennan@psu.edu
% - wrote the code originally by copying out of old Exam2 code
%
% 2023_01_17 by Sean Brennan, sbrennan@psu.edu
% - added code to the DebugTools repo
% - Add test scripts
%
% 2025_11_12 by Sean Brennan, sbrennan@psu.edu
% - Updated debug flags
% - Added figNum input
% - Fixed variable naming for clarity:
%   % * input_string to inputString
%   % * outputString to outputString
%   % * value_to_add to valueToAdd
%
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Formatted revision lists to Markdown format
% - Fixed variable naming for clarity:
%   % * fig_+num to figNum
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_addStringToEnd
%   % * Both-form inputs (W026 pilot, KIT-D031): Index and FigNum may be
%   %   % given as Name=Value options; the old positional (index),
%   %   % (figNum) still work. Giving one input both ways is an error
%   %   % (DebugTools:addStringToEnd:bothForms).
%   % * Header: valueToAdd and outputString described under INPUTS and
%   %   % OUTPUTS (they were swapped), and number2string named as the
%   %   % dependency
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_addStringToEnd (W027 e)
%   % * Added the "IVSG template: function v1.0" line, as in the
%   %   % template's example files. No change to the code

% TO-DO:
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Add input argument checking


% Declare the inputs. This block only names the inputs and sets the
% defaults: it has no class, size, or validator checks, so it adds little
% time to each call. The real input checks are in the gated section
% below, which can be skipped with FigNum=-1.
arguments
    inputString           % the string to start with
    valueToAdd            % the numeric, string, or cell value to add
    index {mustBeNumeric} = []           % OLD positional form, kept so existing calls still work
    figNum {mustBeNumeric} = []          % OLD positional form
    options.Index {mustBeNumeric} = []   % NEW Name=Value form
    options.FigNum {mustBeNumeric} = []  % NEW Name=Value form
    % mustBeNumeric: text such as a lone 'FigNum' (a name with no value)
    % lands in a positional slot; it must stop with an error, not pass
end

% Merge the two forms (KIT-D031): use whichever was given for each input;
% giving one input both ways is an error, since it is not clear which one
% was meant
index  = fcn_INTERNAL_mergeForms('Index',  index,  options.Index);
figNum = fcn_INTERNAL_mergeForms('FigNum', figNum, options.FigNum);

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
        % block above. No other checks yet: see TO-DO.)
    end
end

% Does user want to specify the index_value input?
index_value = 1; % Default is the first cell
if ~isempty(index)
    index_value = index;
end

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


if iscell(valueToAdd)
    outputString = cat(2,inputString,' ',valueToAdd{index_value});
elseif isstring(valueToAdd) || ischar(valueToAdd)
    outputString = cat(2,inputString,' ',valueToAdd);
elseif isnumeric(valueToAdd)
    outputString = cat(2,inputString,' ',fcn_DebugTools_number2string(valueToAdd));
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
if flag_do_plots

    % Nothing to do here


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
    error('DebugTools:addStringToEnd:bothForms', ...
        '%s was given twice, as the old positional input (%s) and as %s=%s. Give it once, as %s=...', ...
        inputName, mat2str(positionalValue), inputName, mat2str(optionValue), inputName);
end
if isempty(positionalValue)
    mergedValue = optionValue;
else
    mergedValue = positionalValue;
end
end % Ends fcn_INTERNAL_mergeForms
