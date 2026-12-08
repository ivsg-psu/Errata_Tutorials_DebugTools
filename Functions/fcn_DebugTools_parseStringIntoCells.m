function [outputCells,outputCellsString] = fcn_DebugTools_parseStringIntoCells(inputString, figNum, options)
%% fcn_DebugTools_parseStringIntoCells(inputString)
% Takes an input string, and distributes the outputs into cells.
%
% FORMAT:
%
%      [outputCells,outputCellsString] = fcn_DebugTools_parseStringIntoCells(inputString, (FigNum=figNum))
%
%      Optional inputs are given as Name=Value pairs. Any option not given
%      takes its default. The older positional form,
%      fcn_DebugTools_parseStringIntoCells(inputString, (figNum)), still
%      works, for existing callers.
%
% INPUTS:
%
%      inputString: the value to start with
%
%      (OPTIONAL INPUTS, given as Name=Value pairs)
%
%      FigNum: a figure number to plot results. If set to -1, skips any
%      input checking or debugging, no figures will be generated, and sets
%      up code to maximize speed. Default is [] (no plot).
%
% OUTPUTS:
%
%
%      outputCells: an array of cells representing the parsing of the input
%      string
%
%      outputCellsString: a string created from the inputs, pushed into a cell
%
% DEPENDENCIES:
%
%      fcn_DebugTools_checkInputsToFunctions
%
% EXAMPLES:
%
%     See the script: script_test_fcn_DebugTools_parseStringIntoCells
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
% 2023_01_18 by Sean Brennan, sbrennan@psu.edu
% - migrated code out of AutoExam and into DebugTools
% - Added improved comments
% - Add test scripts
% - Add input argument checking
% 
% 2025_11_12 by Sean Brennan, sbrennan@psu.edu
% - Updated debug flags
% - Added figNum input
% - Fixed variable naming for clarity:
%   % * input_variable to inputVariable
%
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Formatted revision lists to Markdown format
% - Fixed variable naming for clarity:
%   % * fig_+num to figNum
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_parseStringIntoCells
%   % * Both-form inputs (W026, KIT-D031): FigNum may be given as a
%   %   % Name=Value option; the old positional figNum still works. Giving
%   %   % both is an error (DebugTools:parseStringIntoCells:bothForms).
%   % * An arguments block names the inputs; narginchk and varargin are gone
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_parseStringIntoCells (W027 e)
%   % * Added the "IVSG template: function v1.0" line, as in the
%   %   % template's example files. No change to the code

% TO-DO:
%
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - fill in to-do items here.

% Declare the inputs. This block only names the inputs and sets the
% defaults: it has no class, size, or validator checks beyond
% mustBeNumeric, so it adds little time to each call. The real input
% checks are in the gated section below, which can be skipped with
% FigNum=-1.
arguments
    inputString                          % comma-separated text
    figNum {mustBeNumeric} = []          % OLD positional form, kept so existing calls still work
    options.FigNum {mustBeNumeric} = []  % NEW Name=Value form
    % mustBeNumeric: text such as a lone 'FigNum' (a name with no value)
    % lands in the positional slot; it must stop with an error, not pass
end

% Merge the two forms of FigNum (KIT-D031): use whichever was given;
% giving both is an error, since it is not clear which one was meant
if ~isempty(figNum) && ~isempty(options.FigNum)
    error('DebugTools:parseStringIntoCells:bothForms', ...
        'FigNum was given twice, as the old positional input (%s) and as FigNum=%s. Give it once, as FigNum=...', ...
        mat2str(figNum), mat2str(options.FigNum));
end
if isempty(figNum)
    figNum = options.FigNum;
end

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

        % Check the inputString input, make sure is character type
        if iscell(inputString)
            inputString = inputString{1};
        end
        fcn_DebugTools_checkInputsToFunctions(inputString, '_of_chars');


    end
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


if iscell(inputString)
    inputString = inputString{1};
end

% Check for complex string cases in answer

% Parse answer by commas OR by spaces
expression = '[\s\,]'; % Split by comma (\c) or any whitespace character (\s)
outputRegexp = regexp(inputString,expression,'split','forceCellOutput');
if ~isempty(outputRegexp)
    outputCellArray = outputRegexp{1};
else
    outputCellArray = '';    
end


good_output = [];
for ith_cell = 1:length(outputCellArray)
    if ~isempty(outputCellArray{ith_cell})
        good_output = [good_output,{outputCellArray{ith_cell}}]; %#ok<AGROW> 
    end
end

outputCells = good_output;

% Construct a string of correct answers - this is useful because sometimes
% the student selects "C" out of answers "B" "C", and it could get counted
% wrong unless we check each student answer is checked against the entire
% list
outputCellsString = [];
for ith_part = 1:length(outputCells)
    outputCellsString = [outputCellsString,lower(outputCells{ith_part})]; %#ok<AGROW>
end

% 
% % Check to see if student answer  is a number. If so, print student answer
% % to string number (no decimal place) if the correct answer is a string.
% StudentAnswer = regexprep(StudentAnswerIn,' +',' '); % Remove extra spaces, if any, in the student answer
% cleanedAnswer_string = StudentAnswer;
% if ischar(CorrectAnswer) && (~ischar(cleanedAnswer_string))
%     cleanedAnswer_string = sprintf('%.0f',StudentAnswer);
% elseif isnumeric(cleanedAnswer_string) && length(StudentAnswer) == 1
%     cleanedAnswer_string = sprintf('%f',StudentAnswer);
% end
% 
% % Check to see if there are spaces in the correct answer
% if length(CorrectAnswer)>1
%     cleanedAnswer_cellarray = regexp(char(cleanedAnswer_string),'\s','split');
% else
%     cleanedAnswer_cellarray = {cleanedAnswer_string};
% end
% 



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
