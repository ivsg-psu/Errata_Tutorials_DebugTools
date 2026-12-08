function [flag_keepGoing, timeEstimateInSeconds] = fcn_DebugTools_confirmTimeToProcessDirectory(directory_listing, bytesPerSecond, indexRange, fid, options)
% fcn_DebugTools_confirmTimeToProcessDirectory
% Calculates the time it takes to process a directory listing and confirms
% with the user that this is acceptable.
%
% FORMAT:
%
%      [flag_keepGoing, timeEstimateInSeconds] = fcn_DebugTools_confirmTimeToProcessDirectory(directory_listing, bytesPerSecond, (IndexRange=indexRange), (FID=fid))
%
%      Optional inputs are given as Name=Value pairs. Any option not given
%      takes its default. The older positional form,
%      fcn_DebugTools_confirmTimeToProcessDirectory(directory_listing,
%      bytesPerSecond, (indexRange), (fid)), still works, for existing
%      callers.
%
% INPUTS:
%
%      directory_listing: a structure that is the output of MATLAB's "dir"
%      command that includes filename, bytes, etc.
%
%      bytesPerSecond: how many bytes are processed each second
%
%      (OPTIONAL INPUTS, given as Name=Value pairs)
%
%      IndexRange: which indicies to include in the count. Default is to use
%      all files in the directory listing.
%
%      FID: the fileID where to print. Default is 0, to NOT print results to
%      the console. If set to -1, skips any input checking or debugging, no
%      prints will be generated, and sets up code to maximize speed. (The
%      time estimate and the Y/N question are always shown.)
%
% OUTPUTS:
%
%      flag_keepGoing: outputs a 1 if user accepts, 0 otherwise
%
%      timeEstimateInSeconds: how many seconds the processing is estimated
%      to take
%
% DEPENDENCIES:
%
%      fcn_DebugTools_countBytesInDirectoryListing
%      fcn_DebugTools_getTypedInput
%
%      SCRIPTED ANSWER, so a test can run with no person:
%      setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','y') before the call,
%      setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','') after it.
%
% EXAMPLES:
%
%     See the script: script_test_fcn_DebugTools_confirmTimeToProcessDirectory
%     for a full test suite.
%
% This function was written on 2024_10_24 by S. Brennan
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: function v1.0 (2026-11-29)

% REVISION HISTORY:
% 
% 2024_10_24 by Sean Brennan, sbrennan@psu.edu
% - wrote the code originally, copying out of DataClean library
%
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Formatted revision lists to Markdown format
% - Fixed variable naming for clarity:
%   % * fig_+num to figNum
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - The Y/N answer is read with fcn_DebugTools_getTypedInput (W025), so a
%   % test can answer it from MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES. With no
%   % list set, a person types as before.
% - getTypedInput is called with CallerName=... (Name=Value, Q102: A)
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_confirmTimeToProcessDirectory
%   % * Both-form inputs (W026, KIT-D031): IndexRange and FID may be given
%   %   % as Name=Value options; the old positional inputs still work.
%   %   % Giving one both ways is an error
%   %   % (DebugTools:confirmTimeToProcessDirectory:bothForms).
%   % * An arguments block names the inputs; narginchk and varargin are gone
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_confirmTimeToProcessDirectory (W027 e)
%   % * Added the "IVSG template: function v1.0" line, as in the
%   %   % template's example files. No change to the code

% TO-DO:
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - fill in to-do items here.

% Declare the inputs. This block only names the inputs and sets the
% defaults: it has no class, size, or validator checks beyond
% mustBeNumeric, so it adds little time to each call. The real input
% checks are in the gated section below, which can be skipped with
% FID=-1.
arguments
    directory_listing                        % the output of MATLAB's dir
    bytesPerSecond                           % bytes processed each second
    indexRange {mustBeNumeric} = []          % OLD positional form, kept so existing calls still work
    fid {mustBeNumeric} = []                 % OLD positional form
    options.IndexRange {mustBeNumeric} = []  % NEW Name=Value form
    options.FID {mustBeNumeric} = []         % NEW Name=Value form
    % mustBeNumeric: text such as a lone 'FID' (a name with no value)
    % lands in a positional slot; it must stop with an error, not pass
end

% Merge the two forms (KIT-D031): use whichever was given for each input;
% giving one input both ways is an error, since it is not clear which one
% was meant
indexRange = fcn_INTERNAL_mergeForms('IndexRange', indexRange, options.IndexRange);
fid        = fcn_INTERNAL_mergeForms('FID',        fid,        options.FID);

%% Debugging and Input checks

% Check if flag_max_speed set. This occurs if FID is given a value of -1,
% which is not a valid file ID.
flag_max_speed = 0;
if isequal(fid,-1)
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

if (0 == flag_max_speed)
    if flag_check_inputs == 1
        % (The number of inputs is checked by MATLAB, from the arguments
        % block above.)

    end
end

% Does user want to specify indexRange?
if isempty(indexRange)
    indexRange = (1:length(directory_listing))'; % Default is every file
end

% Does user want to specify fid?
if isempty(fid) || (1 == flag_max_speed)
    fid = 0; % Default is to NOT print to console
end

flag_do_plots = 0; %#ok<NASGU> % Nothing to plot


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


% Add the number of bytes to parse
totalBytes = fcn_DebugTools_countBytesInDirectoryListing(directory_listing, indexRange);

% Estimate the time
timeEstimateInSeconds = totalBytes/bytesPerSecond;

if timeEstimateInSeconds<60
    fprintf(1,'\nTotal estimated time to process these %.0f files: %.2f seconds \n',                                                 length(indexRange), timeEstimateInSeconds);
elseif timeEstimateInSeconds>=60 && timeEstimateInSeconds<(60*60)
    fprintf(1,'\nTotal estimated time to process these %.0f files: %.2f seconds (e.g. %.2f minutes) \n',                             length(indexRange), timeEstimateInSeconds, timeEstimateInSeconds/60);
elseif timeEstimateInSeconds>=(60*60) && timeEstimateInSeconds<(60*60*24)
    fprintf(1,'\nTotal estimated time to process these %.0f files: %.2f seconds (e.g. %.2f minutes, or %.2f hours) \n',              length(indexRange), timeEstimateInSeconds, timeEstimateInSeconds/60, timeEstimateInSeconds/3600);
else
    fprintf(1,'\nTotal estimated time to process these %.0f files: %.2f seconds (e.g. %.2f minutes, or %.2f hours, or %.2f days) \n',length(indexRange), timeEstimateInSeconds, timeEstimateInSeconds/60, timeEstimateInSeconds/3600, timeEstimateInSeconds/(3600*24));
end

flag_goodReply = 0;
flag_keepGoing = 0;
while 0==flag_goodReply
    % A person types the answer, or a test lists it first in
    % MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES (see fcn_DebugTools_getTypedInput)
    acceptTimeString = fcn_DebugTools_getTypedInput('Is this time acceptable (you MUST type "Y" or "y" to continue)? Y/N [N]:', CallerName='confirmTimeToProcessDirectory');
    if isempty(acceptTimeString)
        flag_goodReply = 1;
    else
        acceptTimeString = lower(acceptTimeString);
        if isscalar(acceptTimeString) && (strcmp(acceptTimeString,'n')||strcmp(acceptTimeString,'y'))
            flag_goodReply = 1;
        end
        if strcmp(acceptTimeString,'y')
            flag_keepGoing = 1;
        end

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
if (1==fid)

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
    error('DebugTools:confirmTimeToProcessDirectory:bothForms', ...
        '%s was given twice, as the old positional input (%s) and as %s=%s. Give it once, as %s=...', ...
        inputName, mat2str(positionalValue), inputName, mat2str(optionValue), inputName);
end
if isempty(positionalValue)
    mergedValue = optionValue;
else
    mergedValue = positionalValue;
end
end % Ends fcn_INTERNAL_mergeForms

