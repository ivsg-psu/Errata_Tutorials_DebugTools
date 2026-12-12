function [isOnline, probeResults] = fcn_DebugTools_isThisComputerOnline(varargin)

% fcn_DebugTools_isThisComputerOnline
% returns true if this computer is online, false if not. It tries these
% checks in order and stops at the first one that finds the internet:
%  * the "webread" command with a secure "https://" prefix (a real web
%    page came back);
%  * the "webread" command with an unsecure "http://" prefix;
%  * one system-level "ping" to '8.8.8.8', the Google Public DNS server,
%    with this operating system's own ping command, counted only for a
%    real reply (fcn_DebugTools_isOnlineByPing).
% If all these fail, it marks the computer as being offline.
% The Java "isReachable" check is also run and reported in probeResults,
% but it does NOT decide: it can say "reachable" with no network (an
% open OpenJDK bug report says so for an unplugged cable; without
% administrator rights it falls back to a TCP connection on port 7, and a
% refused connection counts as reachable).
%
% FORMAT:
%
%     [isOnline, probeResults] = fcn_DebugTools_isThisComputerOnline((url), (timeout), (figNum))
%
% INPUTS:
%
%      (none)
%
%      (OPTIONAL INPUTS)
%
%      url: if given as a string, the URL to use for testing, without
%      "https://". Default is 'google.com'.
%
%      timeout: the timeout in milliseconds to use. Default is 1000 ms.
%
%      figNum: a figure number to plot results. If set to -1, skips any
%      input checking or debugging, no figures will be generated, and sets
%      up code to maximize speed. 
%
% OUTPUTS:
%
%      isOnline: a logical value that is true if the computer is online,
%      false if not
%
%      probeResults: a structure saying what each check found, so a
%      wrong answer can be traced to its check: fields JavaIsReachable,
%      WebreadSecure, WebreadUnsecure, Ping (each 1 online, 0 offline,
%      -1 not run), PingCommand, PingOutput, and DecidedBy (the name of
%      the check that found the internet, or 'none'), and Seconds (how
%      long each check took, with the same four field names; NaN if not
%      run).
%
% DEPENDENCIES:
%
%      fcn_DebugTools_checkInputsToFunctions
%      fcn_DebugTools_isOnlineByPing
%
% EXAMPLES:
%
%     See the script: script_test_fcn_DebugTools_isThisComputerOnline
%     for a full test suite.
%
% This function was written on 2026_10_07 by S. Brennan
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: function v1.0 (2026-11-29)

% REVISION HISTORY:
% 
% 2026_10_07 by Sean Brennan, sbrennan@psu.edu
% - In fcn_DebugTools_isThisComputerOnline
%   * Wrote the code originally
%   * Used fcn_DebugTools_is+OnlineFromThisComputerAndUser as starter
% 
% 2026_11_16 by Sean Brennan, sbrennan@psu.edu
% - In fcn_DebugTools_isThisComputerOnline
%   * Changed default URL to Google's DNS to avoid issues with MacOS
% 
% 2026_11_17 by Sean Brennan, sbrennan@psu.edu
% - In fcn_DebugTools_isThisComputerOnline
%   * Added a multi-tier test to work across system OS installs including
%   % - Webread with secure URL
%   % - Webread with unsecure URL
%   % - Ping to googles DNS
%
% 2026_12_02 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_isThisComputerOnline
%   * BUG FIX (VDCore W068): offline Macs were always called online.
%   % The ping check ran the Windows command (ping -n 1 -w 1000) on
%   % every system and called the computer offline only for exit status
%   % 1 or the Windows text "Request timed out"; macOS has no -w, exits
%   % 2 for no reply, and never prints that text. The ping check is now
%   % fcn_DebugTools_isOnlineByPing: each system's own command, online
%   % only for exit status 0 (and "TTL=" on Windows, where "Destination
%   % host unreachable" can exit 0).
%   * Java isReachable no longer decides (it can report reachable with
%   % no network); it is still run and reported.
%   * New second output probeResults, and the printout, say which check
%   % decided, to trace false "online" results (OneDrive on Windows,
%   % VDCore W068).
%   * Header: the default URL is google.com (it said github.com).
%
% 2026_12_03 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_isThisComputerOnline
%   * BUG B001 fixed: weboptions counts Timeout in seconds, but timeout
%   % is in milliseconds, so 1000 ms became 1000 s and an offline check
%   % hung (44 s per check seen). Now passes timeout/1000.
%   * probeResults.Seconds: how long each check took, to find the check
%   % that still hangs with Wi-Fi off (B002, Sean 15:04: 20.4 s)
%   * BUG B002 fixed: the first check after the network dropped waited
%   % ~20 s in the https check, whatever the timeout, because it reused
%   % a connection left open by the check before. Web checks now ask for
%   % a new connection each time ("Connection: close"); with Wi-Fi off
%   % the first check took under 3 s (Sean, 15:23)
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_isThisComputerOnline (W027 e)
%   % * Added the "IVSG template: function v1.0" line, as in the
%   %   % template's example files. No change to the code
%
% 2026_12_11 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_isThisComputerOnline (W039, Q128)
%   % * Four starting values that are always replaced are marked as on
%   %   % purpose (%#ok<NASGU>), clearing Code Analyzer's messages. No
%   %   % change to the code

% TO-DO:
% 2026_10_07 by Sean Brennan, sbrennan@psu.edu
% - Add to-do items here

%% Debugging and Input checks

% Check if flag_max_speed set. This occurs if the figNum variable input
% argument (varargin) is given a number of -1, which is not a valid figure
% number.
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
        % Are there the right number of inputs?
        narginchk(0,MAX_NARGIN);

        % if nargin>=2
        %     % Check the variableTypeString input, make sure it is characters
        %     if ~ischar(variableTypeString)
        %         error('The variableTypeString input must be a character type, for example: ''Path'' ');
        %     end
        % end

    end
end

% Does user want to specify url?
url = 'google.com';
% url = 'github.com';
if 1 <= nargin
    input = varargin{1};
    if ~isempty(input)
		url = input;
    end
end

% Does user want to specify timeout?
timeout = 1000;
if 2 <= nargin
    input = varargin{2};
    if ~isempty(input)
		timeout = input;
    end
end


% Check to see if user specifies figNum?
flag_do_plots = 0; % Default is to NOT show plots
if (0==flag_max_speed) && (MAX_NARGIN == nargin) 
    temp = varargin{end};
    if ~isempty(temp)
        figNum = temp; %#ok<NASGU>
        flag_do_plots = 1;
    end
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

% Initialize variables. (The first two checks always run, so their
% starting values are always replaced; they are set here anyway, so every
% result has a value in one place. The %#ok pragmas say this is on purpose.)
isOnline = false;
isOnline_JavaIsReachable = -1; %#ok<NASGU>
isOnline_webreadSecure = -1; %#ok<NASGU>
isOnline_webreadUnsecure = -1;
isOnline_ping = -1;
pingCommand = '';
pingOutput = '';
decidedBy = 'none';
% Seconds each check took (NaN = not run), to find a check that hangs
% (B002: with Wi-Fi off, one whole check took 20 s)
seconds_Java = NaN; %#ok<NASGU>
seconds_webreadSecure = NaN; %#ok<NASGU>
seconds_webreadUnsecure = NaN;
seconds_ping = NaN;

% Java isReachable: run and REPORTED, but it does not decide. It can say
% "reachable" with no network: without administrator rights it tries a
% TCP connection on port 7, and a refused connection counts as reachable
% (OpenJDK bug JDK-5067312). VDCore W068.
probeTimer = tic;
try
	addr = java.net.InetAddress.getByName(url);
	isOnline_JavaIsReachable = double(addr.isReachable(timeout)); % timeout ms
catch
	isOnline_JavaIsReachable = 0;
end
seconds_Java = toc(probeTimer);

% Settings for both web checks.
% weboptions counts its Timeout in SECONDS; timeout is in
% milliseconds (B001: 1000 ms became 1000 s, so an offline check hung)
% "Connection: close" asks for a new connection every time (B002): a
% connection kept open from an earlier check, dead once the network
% drops, made the first check after a drop wait ~20 s whatever the
% timeout. Tested by Sean with Wi-Fi off, 2026-12-03 15:23.
options = weboptions('Timeout', timeout/1000, 'HeaderFields', {'Connection','close'});

% Check using webread secure: a real web page must come back
if ~isOnline
	probeTimer = tic;
	try

		%  webread('https://github.com', options);
		webread(cat(2,'https://',url), options);

		isOnline_webreadSecure = true;

	catch

		isOnline_webreadSecure = false;

	end
	seconds_webreadSecure = toc(probeTimer);

	isOnline = isOnline || isOnline_webreadSecure;
	if isOnline
		decidedBy = 'WebreadSecure';
	end

end


% Check again, using webread unsecure
if ~isOnline
	probeTimer = tic;
	try

		%  webread('https://github.com', options);
		webread(cat(2,'http://',url), options);

		isOnline_webreadUnsecure = true;

	catch

		isOnline_webreadUnsecure = false;

	end
	seconds_webreadUnsecure = toc(probeTimer);

	isOnline = isOnline || isOnline_webreadUnsecure;
	if isOnline
		decidedBy = 'WebreadUnsecure';
	end

end


% Check again, using one system-level ping to Google's DNS server - this
% could work if the web is blocked. Each operating system's own ping
% command, counted only for a real reply (VDCore W068: the old Windows-only
% command called every offline Mac "online").
if ~isOnline
	probeTimer = tic;
	try
		[isOnline_ping, pingCommand, pingOutput] = ...
			fcn_DebugTools_isOnlineByPing(Address='8.8.8.8', TimeoutMs=timeout, FigNum=-1);
		isOnline_ping = double(isOnline_ping);
	catch
		isOnline_ping = 0;
	end
	seconds_ping = toc(probeTimer);

	isOnline = isOnline || (isOnline_ping==1);
	if isOnline
		decidedBy = 'Ping';
	end

end

isOnline = logical(isOnline);

% What each check found, so a wrong answer can be traced to its check
probeResults = struct( ...
	'JavaIsReachable', isOnline_JavaIsReachable, ...
	'WebreadSecure',   isOnline_webreadSecure, ...
	'WebreadUnsecure', isOnline_webreadUnsecure, ...
	'Ping',            isOnline_ping, ...
	'PingCommand',     pingCommand, ...
	'PingOutput',      pingOutput, ...
	'DecidedBy',       decidedBy, ...
	'Seconds',         struct( ...
		'JavaIsReachable', seconds_Java, ...
		'WebreadSecure',   seconds_webreadSecure, ...
		'WebreadUnsecure', seconds_webreadUnsecure, ...
		'Ping',            seconds_ping));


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

    % Print results
	fprintf(1,'Test results for online verification: \n');
	fprintf(1,'\t isReachable method (Java, reported only) - online?: \t%s\n', fcn_INTERNAL_printOnlineStatus(isOnline_JavaIsReachable));
	fprintf(1,'\t webread secure method - online?:     \t%s\n', fcn_INTERNAL_printOnlineStatus(isOnline_webreadSecure));
	fprintf(1,'\t webread unsecure method - online?:   \t%s\n', fcn_INTERNAL_printOnlineStatus(isOnline_webreadUnsecure));
	fprintf(1,'\t ping method - online?:               \t%s\n', fcn_INTERNAL_printOnlineStatus(isOnline_ping));
	if ~isempty(pingCommand)
		fprintf(1,'\t ping command used: %s\n', pingCommand);
	end
	fprintf(1,'Overall, is computer online?: \t\t\t%s (decided by: %s)\n', ...
		fcn_INTERNAL_printOnlineStatus(isOnline), decidedBy);

end

if flag_do_debug
    fprintf(1,'ENDING function: %s, in file: %s\n\n',st(1).name,st(1).file);
end

end % Ends isThisComputerOnline function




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

%% fcn_INTERNAL_printOnlineStatus
function statusString = fcn_INTERNAL_printOnlineStatus(status)
if -1==status
	statusString = 'Untested';
elseif 0==status
	statusString = 'Offline';
elseif 1==status
	statusString = ' Online';
else
	error('Unknown status encountered: %.0d',status);
end
end % Ends fcn_INTERNAL_printOnlineStatus (used in isThisComputerOnline)



