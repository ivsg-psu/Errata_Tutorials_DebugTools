function indicies_cell_array = fcn_DebugTools_breakArrayByNans(input_array, figNum, options)
%% fcn_DebugTools_breakArrayByNans
%
% breaks data separated by nan into subdata organized into cell arrays. For
% example, 
%    test_data = [2; 3; 4; nan; 6; 7];
%    indicies_cell_array = fcn_DebugTools_breakArrayByNans(test_data);
% % Returns:
%    indicies_cell_array{1} = [1; 2; 3];
%    indicies_cell_array{2} = [5; 6];
%
% FORMAT:
%
%       indicies_cell_array = fcn_DebugTools_breakArrayByNans(input_array, (FigNum=figNum))
%
%      Optional inputs are given as Name=Value pairs. Any option not given
%      takes its default. The older positional form,
%      fcn_DebugTools_breakArrayByNans(input_array, (figNum)), still works,
%      for existing callers.
%
% INPUTS:
%
%       input_array: an Nx1 matrix where some rows contain NaN values
%
%      (OPTIONAL INPUTS, given as Name=Value pairs)
%
%      FigNum: a figure number to plot results. If set to -1, skips any
%      input checking or debugging, no figures will be generated, and sets
%      up code to maximize speed. Default is [] (no plot).
%
% OUTPUTS:
%
%       indicies_cell_array: a cell array of indicies, one array for each
%       section of the matrix that is separated by NaN values
%
% DEPENDENCIES:
%
%      (none)
%
% EXAMPLES:
%
%       See the script:
%       script_test_fcn_DebugTools_breakArrayByNans.m for a full
%       test suite.
%
% This function was written on 2023_07_14 by S. Brennan
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: function v1.0 (2026-11-29)

% REVISION HISTORY:
% 
% As: script_test_fcn_PlotRoad_breakArrayByNans
% 
% 2023_07_14 by Sean Brennan, sbrennan@psu.edu
% - start writing function
% 
% 2025_11_01 - Aneesh Batchu
% - Added MAX_NARGIN option to the function
% - Added debug tools to check the inputs
%
% As: script_test_fcn_DebugTools_breakArrayByNans
% 
% 2025_11_04 by Sean Brennan, sbrennan@psu.edu
% - added function to DebugTools library
% - updated docstrings
% - added explicit return statements in several subsections where these 
%   % were missing
% - bug fix in plotting input options (Nargin set wrong)
%
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Formatted revision lists to Markdown format
% - Fixed variable naming for clarity:
%   % * fig_+num to figNum
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_breakArrayByNans
%   % * Both-form inputs (W026, KIT-D031): FigNum may be given as a
%   %   % Name=Value option; the old positional figNum still works. Giving
%   %   % both is an error (DebugTools:breakArrayByNans:bothForms).
%   % * An arguments block names the inputs; narginchk and varargin are gone
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_breakArrayByNans (W042)
%   % * Layout: the title line names the file, the main code is under
%   %   % "Start of main code", and the "IVSG template" line is added
%   % * The main code no longer returns early from each case, so the
%   %   % debug section at the end runs too. The outputs are unchanged


% TO-DO:
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Add input argument checking

% Declare the inputs. This block only names the inputs and sets the
% defaults: it has no class, size, or validator checks beyond
% mustBeNumeric, so it adds little time to each call. The real input
% checks are in the gated section below, which can be skipped with
% FigNum=-1.
arguments
    input_array                          % Nx1, with NaN rows between sections
    figNum {mustBeNumeric} = []          % OLD positional form, kept so existing calls still work
    options.FigNum {mustBeNumeric} = []  % NEW Name=Value form
    % mustBeNumeric: text such as a lone 'FigNum' (a name with no value)
    % lands in the positional slot; it must stop with an error, not pass
end

% Merge the two forms of FigNum (KIT-D031): use whichever was given;
% giving both is an error, since it is not clear which one was meant
if ~isempty(figNum) && ~isempty(options.FigNum)
    error('DebugTools:breakArrayByNans:bothForms', ...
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
    flag_do_debug = 0; % % % % Flag to plot the results for debugging
    flag_check_inputs = 0; % Flag to perform input checking
    flag_max_speed = 1;
else
    % Check to see if we are externally setting debug mode to be "on"
    flag_do_debug = 0; % % % % Flag to plot the results for debugging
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
    debug_figNum = 999978;
else
    debug_figNum = [];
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

        if isscalar(input_array)
            error('input_array should be a vector')
        end

    end
end

% Check to see if user specifies figNum?
flag_do_plots = 0; % Default is to NOT show plots
if (0==flag_max_speed) && ~isempty(figNum)
    flag_do_plots = 1;
end

% Setup figures if there is debugging
if flag_do_debug
    fig_debug = 9999; 
else
    fig_debug = []; %#ok<*NASGU>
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

N_points = length(input_array(:,1));
good_indicies = find(~isnan(input_array(:,1)));
if isempty(good_indicies)
    % There is nothing but Nans
    indicies_cell_array = {[]};
elseif isequal(length(good_indicies),1)
    % Everything but 1 value is Nan
    indicies_cell_array = {good_indicies};
else
    jumps = find(diff(good_indicies)>1);
    if isempty(jumps)
        % Good indicies strictly increasing
        indicies_cell_array = {good_indicies};
    else
        % Initialize the array
        indicies_cell_array{length(jumps)+1} = [];
        prior_value = 1;
        for ith_jump = 1:length(jumps)
            current_jump = jumps(ith_jump);
            current_value = good_indicies(current_jump);
            indicies_cell_array{ith_jump} = (prior_value:current_value)';
            next_good_index = find(good_indicies>good_indicies(current_jump),1);
            if ~isempty(next_good_index)
                prior_value = good_indicies(next_good_index);
            else
                % Shift it past the end
                prior_value = N_points+1;
            end
        end
        if prior_value<=good_indicies(end)
            indicies_cell_array{length(jumps)+1} = (prior_value:good_indicies(end))';
        else
            indicies_cell_array{length(jumps)+1} = [];
        end
    end
end

%% Any debugging?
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
% Plot the inputs?    
if flag_do_plots

    
    % Nothing to do here!
end

if flag_do_debug
    fprintf(1,'ENDING function: %s, in file: %s\n\n',st(1).name,st(1).file);
end

end % Ends main function for  fcn_DebugTools_breakArrayByNans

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
