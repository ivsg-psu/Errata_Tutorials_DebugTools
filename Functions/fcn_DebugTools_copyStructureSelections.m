function toStructureAfterCopy = fcn_DebugTools_copyStructureSelections(...
    toStructure, fromStructure, rangeToPickFrom, numToPick, flagRandomizeSelections, figNum, options)
%% fcn_DebugTools_copyStructureSelections
% Given a from and to structure arrays, and a set of indicies in the from
% structure, appends the indicies to the to structure. Allows user to
% specify the number to pick and to randomize the selections within the
% given range.
%
% FORMAT:
%
%      toStructureAfterCopy = fcn_DebugTools_copyStructureSelections(...
%           toStructure, fromStructure, ...
%           (RangeToPickFrom=rangeToPickFrom), (NumToPick=numToPick), ...
%           (FlagRandomizeSelections=flagRandomizeSelections), (FigNum=figNum))
%
%      Optional inputs are given as Name=Value pairs. Any option not given
%      takes its default. The older positional form,
%      fcn_DebugTools_copyStructureSelections(toStructure, fromStructure,
%      (rangeToPickFrom), (numToPick), (flagRandomizeSelections), (figNum)),
%      still works, for existing callers.
%
% INPUTS:
%
%      toStructure: the structure array to copy to
%
%      fromStructure: the structure array to copy from
%
%
%      (OPTIONAL INPUTS, given as Name=Value pairs)
%
%      RangeToPickFrom: the possible indicies to use to copy from. Default
%      is 1:length(fromStructure)
%
%      NumToPick: how many to pick from the given range. Default is
%      length(rangeToPickFrom). Without randomizing, the first NumToPick
%      of the range are copied.
%
%      FlagRandomizeSelections: a flag (true/false) to randomize the
%      selection. Default is false.
%
%      FigNum: a figure number to plot results. If set to -1, skips any
%      input checking or debugging, no figures will be generated, and sets
%      up code to maximize speed. Default is [].
%
% OUTPUTS:
%
%      toStructureAfterCopy: the structure after copying is done
%
%
% DEPENDENCIES:
%
%      fcn_DebugTools_checkInputsToFunctions
%
% EXAMPLES:
%
%     See the script: script_test_fcn_DebugTools_copyStructureSelections
%     for a full test suite.
%
% This function was written on 2026_10_19 by S. Brennan
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: function v1.0 (2026-11-29)

% REVISION HISTORY:
%
% 2026_10_19 by Sean Brennan, sbrennan@psu.edu
% - In fcn_DebugTools_copyStructureSelections
%   % * First write of the script
%   % * Used fcn_DebugTools_addStringToEnd as starter
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_copyStructureSelections
%   % * Both-form inputs (W026, KIT-D031): RangeToPickFrom, NumToPick,
%   %   % FlagRandomizeSelections and FigNum may be given as Name=Value
%   %   % options; the old positional inputs still work. Giving one input
%   %   % both ways is an error
%   %   % (DebugTools:copyStructureSelections:bothForms).
%   % * An arguments block names the inputs; narginchk and varargin are gone
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_copyStructureSelections (W027 e)
%   % * Added the "IVSG template: function v1.0" line, as in the
%   %   % template's example files. No change to the code

% TO-DO:
%
% 2026_10_19 by Sean Brennan, sbrennan@psu.edu
% - fill in to-do items here.

% Declare the inputs. This block only names the inputs and sets the
% defaults: it has no class, size, or validator checks beyond
% mustBeNumeric (mustBeNumericOrLogical for the flag), so it adds little
% time to each call. The real input checks are in the gated section
% below, which can be skipped with FigNum=-1.
arguments
    toStructure                                                % the structure array to copy to
    fromStructure                                              % the structure array to copy from
    rangeToPickFrom {mustBeNumeric} = []                       % OLD positional form, kept so existing calls still work
    numToPick {mustBeNumeric} = []                             % OLD positional form
    flagRandomizeSelections {mustBeNumericOrLogical} = []      % OLD positional form
    figNum {mustBeNumeric} = []                                % OLD positional form
    options.RangeToPickFrom {mustBeNumeric} = []               % NEW Name=Value form
    options.NumToPick {mustBeNumeric} = []                     % NEW Name=Value form
    options.FlagRandomizeSelections {mustBeNumericOrLogical} = [] % NEW Name=Value form
    options.FigNum {mustBeNumeric} = []                        % NEW Name=Value form
    % mustBeNumeric: text such as a lone 'FigNum' (a name with no value)
    % lands in a positional slot; it must stop with an error, not pass
end

% Merge the two forms (KIT-D031): use whichever was given for each input;
% giving one input both ways is an error, since it is not clear which one
% was meant
rangeToPickFrom         = fcn_INTERNAL_mergeForms('RangeToPickFrom',         rangeToPickFrom,         options.RangeToPickFrom);
numToPick               = fcn_INTERNAL_mergeForms('NumToPick',               numToPick,               options.NumToPick);
flagRandomizeSelections = fcn_INTERNAL_mergeForms('FlagRandomizeSelections', flagRandomizeSelections, options.FlagRandomizeSelections);
figNum                  = fcn_INTERNAL_mergeForms('FigNum',                  figNum,                  options.FigNum);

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

% Does user want to specify the rangeToPickFrom input?
if isempty(rangeToPickFrom)
    rangeToPickFrom = 1:length(fromStructure); % Default is full structure
end

% Does user want to specify the numToPick input?
if isempty(numToPick)
    numToPick = length(rangeToPickFrom); % Default is to select them all
end

% Does user want to specify the flagRandomizeSelections input?
if isempty(flagRandomizeSelections)
    flagRandomizeSelections = false; % Default is to not randomize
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

toStructureAfterCopy = toStructure;
currentNumberOfToEntries = length(toStructureAfterCopy);
numberToPickFrom = length(rangeToPickFrom);

NproblemsToUse = numToPick; % numProblems;

if flagRandomizeSelections
    selectionsToCopy = randperm(numberToPickFrom, NproblemsToUse);
else
    selectionsToCopy = (1:NproblemsToUse)';
end


fieldNamesSource = fieldnames(fromStructure);
for ith_problem = 1:NproblemsToUse
    thisSelection = selectionsToCopy(ith_problem);
    thisFromIndex = rangeToPickFrom(thisSelection);
	currentNumberOfToEntries = currentNumberOfToEntries+1;

    % Copy fields over
    for k = 1:numel(fieldNamesSource)
        toStructureAfterCopy(currentNumberOfToEntries).(fieldNamesSource{k}) = fromStructure(thisFromIndex).(fieldNamesSource{k});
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
    error('DebugTools:copyStructureSelections:bothForms', ...
        '%s was given twice, as the old positional input (%s) and as %s=%s. Give it once, as %s=...', ...
        inputName, mat2str(positionalValue), inputName, mat2str(optionValue), inputName);
end
if isempty(positionalValue)
    mergedValue = optionValue;
else
    mergedValue = positionalValue;
end
end % Ends fcn_INTERNAL_mergeForms
