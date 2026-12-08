function [flagSuccessful,cmdout] = fcn_DebugTools_fileTouch(fileNameString, fid, options)
%% fcn_DebugTools_fileTouch
% Given a file name, this tool "touches" the file similar such that either
% the file is created or the file, if it exists, has its date updated. The
% intent is to emulate the "touch" command in UNIX.
%
% FORMAT:
%
%      [flagSuccessful, cmdout] = fcn_DebugTools_fileTouch(fileNameString, (FID=fid))
%
%      Optional inputs are given as Name=Value pairs. Any option not given
%      takes its default. The older positional form,
%      fcn_DebugTools_fileTouch(fileNameString, (fid)), still works, for
%      existing callers.
%
% INPUTS:
%
%      fileNameString: a string containing the name of the file
%
%      (OPTIONAL INPUTS, given as Name=Value pairs)
%
%      FID: a FID number to print results (1 prints to the console). If
%      set to -1, skips any input checking or debugging, no prints will be
%      generated, and sets up code to maximize speed. Default is [], which
%      prints nothing.
%
% OUTPUTS:
%
%      flagSuccessful: true if the file was made or its date updated,
%      false if not
%
%      cmdout: for a new file, fopen's error message ('' when it worked);
%      for an existing file, the text printed by the system command that
%      updated its date
%
% DEPENDENCIES:
%
%      fcn_DebugTools_checkInputsToFunctions
%
% EXAMPLES:
%
% See the script: script_test_fcn_DebugTools_fileTouch
% for a full test suite.
%
% This function was written on 2025_12_18 by S. Brennan.
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: function v1.0 (2026-11-29)

% REVISION HISTORY:
%
% 2025_12_18 - S. Brennan
% - In fcn_DebugTools_fileTouch
%   % * first write of the function
%   %   % used fcn_DebugTools_debug+PrintStringToNCharacters as a starter
%
% 2026_12_07 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Header only (W019): OUTPUTS now say flagSuccessful is true on success
%   % (it said errors give a non-zero integer), and what cmdout holds;
%   % FORMAT shows both outputs
%
% 2026_12_07 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Fixed (B011): touching an EXISTING file failed when its path had a
%   % space ("The system cannot find the file specified"), and a '&' in
%   % the path made Windows run the rest of the path as a command. The
%   % path is now quoted in the system command: "..." on Windows,
%   % '...' on Mac and Linux (a ' in the name written as '\'')
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_fileTouch
%   % * Both-form inputs (W026, KIT-D031): FID may be given as a Name=Value
%   %   % option; the old positional fid still works. Giving both is an
%   %   % error (DebugTools:fileTouch:bothForms).
%   % * An arguments block names the inputs; narginchk and varargin are gone
%   % * Header: FID's default is [] (no print), as the code has always
%   %   % done; the header had said 1
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_fileTouch (W027 e)
%   % * Added the "IVSG template: function v1.0" line, as in the
%   %   % template's example files. No change to the code

% TO-DO:
% 2025_12_18 by Sean Brennan, sbrennan@psu.edu
% - fill in to-do items here.

% Declare the inputs. This block only names the inputs and sets the
% defaults: it has no class, size, or validator checks beyond
% mustBeNumeric, so it adds little time to each call. The real input
% checks are in the gated section below, which can be skipped with
% FID=-1.
arguments
    fileNameString                    % the file to touch
    fid {mustBeNumeric} = []          % OLD positional form, kept so existing calls still work
    options.FID {mustBeNumeric} = []  % NEW Name=Value form
    % mustBeNumeric: text such as a lone 'FID' (a name with no value)
    % lands in the positional slot; it must stop with an error, not pass
end

% Merge the two forms of FID (KIT-D031): use whichever was given; giving
% both is an error, since it is not clear which one was meant
if ~isempty(fid) && ~isempty(options.FID)
    error('DebugTools:fileTouch:bothForms', ...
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

        % Check the fileNameString input
        fcn_DebugTools_checkInputsToFunctions(fileNameString, '_of_char_strings');

    end
end
%
% % Does user want to specify NdigitsInCount?
% NdigitsInCount = 4; % Default is 4
% if (3 <= nargin)
%     temp = varargin{1};
%     if ~isempty(temp)
%         NdigitsInCount = temp;
%         % Check the N_chars input
%         fcn_DebugTools_checkInputsToFunctions(NdigitsInCount, 'strictlypositive_1column_of_integers',[1 1]);
%     end
% end
%
% % Does user want to specify typeExtension?
% fileExtensionString = '.mat'; % Default
% if (4 <= nargin)
%     temp = varargin{2};
%     if ~isempty(temp)
%         fileExtensionString = temp;
%     end
% end

% Check to see if user specifies fid?
flag_do_plots = 0; % Default is to NOT print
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

if ~exist(fileNameString, 'file')
    % Open then close the file. This works in all system environments
    [fileID,errmsg] = fopen(fileNameString, 'w');
    if isempty(errmsg)
        flagSuccessful = true;
    else
        flagSuccessful = false;
    end
    cmdout = errmsg;
    if flagSuccessful
        status = fclose(fileID);
        if 0~=status
            flagSuccessful = false;
        end
    end

else
    % File exists. Depending on the environment, need to "touch" it
    % The path goes through the system's command line, so it is quoted:
    % without quotes, a space splits it into two names, and on Windows a
    % '&' starts a second command (B011)
    if ispc
        % Windows does not allow " in a file name, so no escaping is needed
        quotedName = cat(2,'"',char(fileNameString),'"');
        sysCommand = cat(2,'copy /b ',quotedName,'+,, ',quotedName);
        [status,cmdout] = system(sysCommand);
    elseif isunix || ismac
        % Inside '...' nothing is special except ' itself, which is written
        % as '\'' (end the quote, an escaped ', start a new quote)
        quotedName = cat(2,'''',strrep(char(fileNameString),'''','''\'''''),'''');
        [status,cmdout] = system(cat(2,'touch ',quotedName));
    else
        status = 1;
        cmdout = sprintf('Unknown operating system encountered. Cannot touch file: %s\n',fileNameString);
    end
    if 0==status
        flagSuccessful = true;
    else
        flagSuccessful = false;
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
if 1 == flag_do_plots
    if flagSuccessful
        fprintf(fid,'Success in touching file:\n\t%s\n', fileNameString);
    else
        fprintf(fid,'Failure in touching file:\n\t%s\n cmdout is: %s\n',fileNameString, cmdout);
    end
end % Ends the flag_do_plot if statement

if flag_do_debug
    fprintf(1,'ENDING function: %s, in file: %s\n\n',st(1).name,st(1).file);
end

end % Ends the function

