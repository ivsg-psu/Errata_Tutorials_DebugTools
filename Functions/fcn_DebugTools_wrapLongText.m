function wrappedText = fcn_DebugTools_wrapLongText(originalText, wrapLength, fid, options)
% fcn_DebugTools_wrapLongText
% given an input character array, originalText, and an allowable
% wrapLength, saves the original text as wrapped characters inserting the
% \n to break the text up at the first space before the wrapLength. If
% there is no space, the text has a '...\n' added instead of '\n'
%
% FORMAT:
%
%      wrappedText = fcn_DebugTools_wrapLongText(originalText, wrapLength, (FID=fid))
%
%      Optional inputs are given as Name=Value pairs. Any option not given
%      takes its default. The older positional form,
%      fcn_DebugTools_wrapLongText(originalText, wrapLength, (fid)), still
%      works, for existing callers.
%
% INPUTS:
%
%      originalText: the text to wrap
%
%      wrapLength: the length at which the character whould be wrapped
%
%      (OPTIONAL INPUTS, given as Name=Value pairs)
%
%      FID: a FID number to print results. If set to -1, skips any
%      input checking or debugging, no prints will be generated, and sets
%      up code to maximize speed. Default is [].
%
% OUTPUTS:
%
%      wrappedText: the text with the two characters '\' and 'n' (not a
%      newline character) inserted at each break, ready for sprintf or
%      split(wrappedText,'\n'). The line before each break keeps its
%      trailing space.
%
% DEPENDENCIES:
%
%      fcn_DebugTools_checkInputsToFunctions
%
% EXAMPLES:
%
% See the script: script_test_fcn_DebugTools_wrapLongText
% for a full test suite.
%
% This function was written on 2026_01_18 by S. Brennan.
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: function v1.0 (2026-11-29)

% REVISION HISTORY: 
% 
% 2026_01_18 by Sean Brennan, sbrennan@psu.edu
% - first write of the code fcn_DebugTools_wrapLongText
%   % * given an input character array, originalText, and an allowable
%   %   wrapLength, saves the original text as wrapped characters
%   % * insertsg the '\n' to break the text up at the first space before 
%   %   the wrapLength. 
%   % * If there is no space, the text has a '...\n' added instead of '\n'
%
% 2026_02_01 by Sean Brennan, sbrennan@psu.edu
% - In fcn_DebugTools_wrapLongText
%   % * Fixed wrong capitalization in function name
%
% 2026_12_07 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Header only (W019): OUTPUTS now describe wrappedText (it said none)
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_wrapLongText
%   % * Both-form inputs (W026, KIT-D031): FID may be given as a Name=Value
%   %   % option; the old positional fid still works. Giving both is an
%   %   % error (DebugTools:wrapLongText:bothForms).
%   % * An arguments block names the inputs; narginchk and varargin are gone
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_wrapLongText (W027 e)
%   % * Added the "IVSG template: function v1.0" line, as in the
%   %   % template's example files. No change to the code

% TO-DO:
% 2026_01_12 by Sean Brennan, sbrennan@psu.edu
% (add items here)

% Declare the inputs. This block only names the inputs and sets the
% defaults: it has no class, size, or validator checks beyond
% mustBeNumeric, so it adds little time to each call. The real input
% checks are in the gated section below, which can be skipped with
% FID=-1.
arguments
    originalText                      % the text to wrap
    wrapLength                        % the line length to wrap at
    fid {mustBeNumeric} = []          % OLD positional form, kept so existing calls still work
    options.FID {mustBeNumeric} = []  % NEW Name=Value form
    % mustBeNumeric: text such as a lone 'FID' (a name with no value)
    % lands in the positional slot; it must stop with an error, not pass
end

% Merge the two forms of FID (KIT-D031): use whichever was given; giving
% both is an error, since it is not clear which one was meant
if ~isempty(fid) && ~isempty(options.FID)
    error('DebugTools:wrapLongText:bothForms', ...
        'FID was given twice, as the old positional input (%s) and as FID=%s. Give it once, as FID=...', ...
        mat2str(fid), mat2str(options.FID));
end
if isempty(fid)
    fid = options.FID;
end

%% Debugging and Input checks

% Check if flag_max_speed set. This occurs if FID is given a value of -1,
% which is not a valid file ID.
flag_max_speed = 0;
if isequal(fid,-1)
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

        % Check the originalText input
        fcn_DebugTools_checkInputsToFunctions(originalText, '_of_chars');

        % Check the wrapLength input
        fcn_DebugTools_checkInputsToFunctions(wrapLength, '1column_of_integers',[1 1]);

    end
end


% Check to see if user specifies fid?
flag_do_plots = 0; % Default is to NOT show plots
if (0==flag_max_speed) && ~isempty(fid)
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
if size(originalText,2)<=wrapLength
	wrappedText = originalText;
else
	
	textToCheckForSpaces = originalText(1:wrapLength);

	% Find the last point in this text that is equal to a space
	breakSpace = find(textToCheckForSpaces == ' ',1,'last');
	flagSpaceFound = true;
	if isempty(breakSpace)
		breakSpace = wrapLength;
		insertionString = '...\n';
		flagSpaceFound = false;
	else
		insertionString = '\n';
	end
	beforeSpaceText = textToCheckForSpaces(1:breakSpace);

	if flagSpaceFound && breakSpace<size(textToCheckForSpaces,2)
		afterSpaceText = cat(2,textToCheckForSpaces(breakSpace+1:end));
	else
		afterSpaceText = '';
	end

	if size(originalText,2)>wrapLength
		afterSpaceText = cat(2,afterSpaceText,originalText(wrapLength+1:end));
	end

	wrappedText = cat(2,beforeSpaceText, insertionString, fcn_DebugTools_wrapLongText(afterSpaceText, wrapLength));

end % Ends fcn_INTERNAL_wrapLongText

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
if 1 == flag_do_plots
    %     figure(figNum);
    %     clf;
    %     hold on;
    %     grid on;
    %
    %        
    
end % Ends the flag_do_plot if statement

if flag_do_debug
    fprintf(1,'ENDING function: %s, in file: %s\n\n',st(1).name,st(1).file); 
end

end % Ends the main function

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
