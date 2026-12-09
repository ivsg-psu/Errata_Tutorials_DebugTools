function plotFormat = fcn_DebugTools_extractPlotFormatFromString(formatString, figNum, options)
%% fcn_DebugTools_extractPlotFormatFromString
% Reads the color, line style and marker from a plot format string such as
% 'r--o'.
%
% FORMAT:
%
%      plotFormat = fcn_DebugTools_extractPlotFormatFromString(formatString, (FigNum=figNum))
%
%      Optional inputs are given as Name=Value pairs. Any option not given
%      takes its default. The older positional form,
%      fcn_DebugTools_extractPlotFormatFromString(formatString, (figNum)),
%      still works, for existing callers.
%
% INPUTS:
%
%      formatString: a format string, e.g. 'b-', that dictates the plot
%      style, following MATLAB's convention. Any other character stops
%      with an error that names it.
%
%      (OPTIONAL INPUTS, given as Name=Value pairs)
%
%      FigNum: a figure number to plot results. If set to -1, skips any
%      input checking or debugging, no figures will be generated, and sets
%      up code to maximize speed. Default is [] (no plot).
%
% OUTPUTS:
%
%      plotFormat: a structure with a field for each part the string
%      gives: Color (an RGB row, e.g. [1 0 0] for 'r'), LineStyle (e.g.
%      '--') and Marker (e.g. 'o'). A part not in the string has no field;
%      an empty string gives [].
%
% DEPENDENCIES:
%
%      (none)
%
% EXAMPLES:
%
%       See the script:
%
%       script_test_fcn_DebugTools_extractPlotFormatFromString
%
%       for a full test suite.
%
% This function was written on 2024_08_12 by Sean Brennan
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: function v1.0 (2026-11-29)

% REVISION HISTORY:
% 
% 2024_08_12 by Sean Brennan, sbrennan@psu.edu
% - Created function
% 
% 2025_11_12 by Sean Brennan, sbrennan@psu.edu
% - Updated debug flags
% - Added figNum input
% - Fixed variable naming for clarity:
%
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Formatted revision lists to Markdown format
% - Fixed variable naming for clarity:
%   % * fig_+num to figNum
%
% 2026_12_07 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - BUG FIX (B006): every marker came back as '.', and '-' followed by
%   % any character was read as '-.': the line styles and markers were
%   % used as regular expressions, where '.' matches any character. They
%   % are now matched literally (regexptranslate). The marker list had
%   % 'o.' where 'o' was meant.
% - Header: line 2 and OUTPUTS now say what the function does and returns
%   % (W019)
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - BUG FIX (B012): a format string with characters that are not a color,
%   % line style or marker (e.g. 'r--q') now stops with an error naming
%   % them (identifier DebugTools:extractPlotFormatFromString:unknownCharacters).
%   % The leftover check used the last marker search's result instead of
%   % what was left of the whole string, so such strings passed silently.
% - In fcn_DebugTools_extractPlotFormatFromString
%   % * Both-form inputs (W026, KIT-D031): FigNum may be given as a
%   %   % Name=Value option; the old positional figNum still works. Giving
%   %   % both is an error
%   %   % (DebugTools:extractPlotFormatFromString:bothForms).
%   % * An arguments block names the inputs; narginchk and varargin are gone
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_extractPlotFormatFromString (W042)
%   % * Layout: the title line names the file, the main code is under
%   %   % "Start of main code" (it was "Solve for the Maxs and Mins"), and
%   %   % the "IVSG template" line is added. No change to the code

% TO-DO:
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - fill in to-do items here.

% Declare the inputs. This block only names the inputs and sets the
% defaults: it has no class, size, or validator checks beyond
% mustBeNumeric, so it adds little time to each call. The real input
% checks are in the gated section below, which can be skipped with
% FigNum=-1.
arguments
    formatString                         % e.g. 'r--o'
    figNum {mustBeNumeric} = []          % OLD positional form, kept so existing calls still work
    options.FigNum {mustBeNumeric} = []  % NEW Name=Value form
    % mustBeNumeric: text such as a lone 'FigNum' (a name with no value)
    % lands in the positional slot; it must stop with an error, not pass
end

% Merge the two forms of FigNum (KIT-D031): use whichever was given;
% giving both is an error, since it is not clear which one was meant
if ~isempty(figNum) && ~isempty(options.FigNum)
    error('DebugTools:extractPlotFormatFromString:bothForms', ...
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

        if ~ischar(formatString)
            error('The formatString input must be a character type, for example: ''b-'' , not "b-" ');
        end

    end
end


% Check to see if user specifies figNum?
flag_do_plots = 0; % Default is to NOT show plots
if (0==flag_max_speed) && ~isempty(figNum)
    flag_do_plots = 1;
end


%% Start of main code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   __  __       _
%  |  \/  |     (_)
%  | \  / | __ _ _ _ __
%  | |\/| |/ _` | | '_ \
%  | |  | | (_| | | | | |
%  |_|  |_|\__,_|_|_| |_|
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


% Initialize the outputs
formatColor = [];
formatMarkerStyle = [];
formatLineStyle = [];
plotFormat = [];

formatStringRemainder = formatString;

% Get the lineStyle
lineTypes = {'--','-.','-',':'};
for ith_lineType = 1:length(lineTypes)
    thisType = lineTypes{ith_lineType};
    [outputString, flag_matchFound] = fcn_INTERNAL_findResults(formatStringRemainder,thisType);
    if 1==flag_matchFound
        formatStringRemainder = outputString;
        plotFormat.LineStyle = thisType;
        formatLineStyle = thisType;
    end
end


% Get the color
colorTypes = {'b','g','r','c','m','y','k','w'};
for ith_lineType = 1:length(colorTypes)
    thisType = colorTypes{ith_lineType};
    [outputString, flag_matchFound] = fcn_INTERNAL_findResults(formatStringRemainder,thisType);
    if 1==flag_matchFound
        formatStringRemainder = outputString;
        switch thisType
            case 'b'
                plotFormat.Color = [0 0 1];
            case 'g'
                plotFormat.Color = [0 1 0];
            case 'r'
                plotFormat.Color = [1 0 0];
            case 'c'
                plotFormat.Color = [0 1 1];
            case 'm'
                plotFormat.Color = [1 0 1];
            case 'y'
                plotFormat.Color = [1 1 0];
            case 'k'
                plotFormat.Color = [0 0 0];
            case 'w'
                plotFormat.Color = [1 1 1];
            otherwise
                warning('on','backtrace');
                warning('An unkown input format is detected - throwing an error.')
                error('Unknown plotFormat input detected')
        end
        formatColor = plotFormat.Color;
    end
end

% Get the markerType
markerTypes = {'.','o','x','+','*','s','d','v','^','<','>','p','h'};
for ith_lineType = 1:length(markerTypes)
    thisType = markerTypes{ith_lineType};
    [outputString, flag_matchFound] = fcn_INTERNAL_findResults(formatStringRemainder,thisType);
    if 1==flag_matchFound
        formatStringRemainder = outputString;
        plotFormat.Marker = thisType;
        formatMarkerStyle = thisType;
    end
end

% Anything left over after taking out the line style, color and marker is
% not a plot format character. (Before B012 this checked outputString, the
% result of the LAST marker search only, so 'r--q' passed silently.)
if ~isempty(formatStringRemainder)
    error('DebugTools:extractPlotFormatFromString:unknownCharacters', ...
        'The format string ''%s'' has characters that are not a MATLAB color, line style or marker: ''%s''.', ...
        formatString, formatStringRemainder);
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

    fprintf(1,'\n\nRESULTS:\n');
    fprintf(1,'\tInput string: \t%s\n', formatString);
    if ~isempty(formatColor)
        fprintf(1,'\tColor: \t%.0f %.0f %.0f\n', formatColor(1),  formatColor(2), formatColor(3));
    end
    if ~isempty(formatMarkerStyle)
        fprintf(1,'\tMarker: \t%s\n', formatMarkerStyle);
    end
    if ~isempty(formatLineStyle)
        fprintf(1,'\tLineStyle: \t%s\n', formatLineStyle);
    end

end % Ends check if plotting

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

%% fcn_INTERNAL_findResults
function [outputString, flag_matchFound] = fcn_INTERNAL_findResults(str,expression)
% Looks for the characters in "expression" (a line style, color or marker,
% such as '-.' or '*') in str. If found, outputString is str without them.
% The characters are matched literally: '.', '*', '+' and '^' have special
% meanings in a regular expression, so they are escaped first (B006).
flag_matchFound = 0;
outputString = [];
[matchResult, remainderCells] = regexp(str,regexptranslate('escape',expression),'match','split','forcecelloutput');
if ~isempty(matchResult{1})
    flag_matchFound = 1;
    outputString = '';
    remainderThisCell = remainderCells{1};
    for ith_cell = 1:length(remainderThisCell)

        outputString = cat(2,outputString, remainderThisCell{ith_cell});
    end
end

end % Ends fcn_INTERNAL_findResults

