function [isOnline, pingCommand, pingOutput] = fcn_DebugTools_isOnlineByPing(options)
%% fcn_DebugTools_isOnlineByPing
% Sends ONE ping with the operating system's own ping command and says
% whether a real reply came back. The ping commands differ by system
% (Windows: -n count, -w wait in ms; macOS: -c count, -t timeout in s;
% Linux: -c count, -W wait in s), and so do their results, so a
% Windows-only command and check calls an offline Mac "online" (VDCore
% W068). The rule here is the same on every system: ONLINE only when
% ping exits with 0, and on Windows only when the output also holds
% "TTL=" (Windows ping can exit with 0 for "Destination host
% unreachable", which is not a reply from the address).
%
% FORMAT:
%
%      [isOnline, pingCommand, pingOutput] = fcn_DebugTools_isOnlineByPing( ...
%          Address=..., TimeoutMs=..., OSName=..., FakeStatus=..., FakeOutput=..., FigNum=...)
%
% INPUTS:
%
%      (none required)
%
%      (OPTIONAL INPUTS, as Name=Value)
%
%      Address: the address to ping. Default: '8.8.8.8' (Google's public
%      DNS server).
%
%      TimeoutMs: how long to wait for the reply, in milliseconds.
%      Default: 1000. (macOS and Linux take whole seconds: rounded up,
%      at least 1.)
%
%      OSName: 'windows', 'mac' or 'linux'. Default: this computer's.
%
%      FakeStatus, FakeOutput: FOR TESTS ONLY. If both are given, ping is
%      not run; this exit status and output text are judged instead, so
%      each system's results can be tested on any computer.
%
%      FigNum: if a number, prints the command, the exit status and the
%      verdict (no figure). -1 skips input checks. Default: [].
%
% OUTPUTS:
%
%      isOnline: true if a real ping reply came back, false otherwise.
%
%      pingCommand: the command that was (or would have been) run.
%
%      pingOutput: the text ping printed (or FakeOutput).
%
% DEPENDENCIES:
%
%      (none outside MATLAB)
%
% EXAMPLES:
%
%     See the script: script_test_fcn_DebugTools_isOnlineByPing
%     for a full test suite.
%
% This function was written on 2026_12_02 by S. Brennan, drafted with Claude
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: function v1.0 (2026-11-29)

% REVISION HISTORY:
%
% 2026_12_02 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_isOnlineByPing
%   % * First write (VDCore W068): the ping probe of
%   %   fcn_DebugTools_isThisComputerOnline, made right on Windows, macOS
%   %   and Linux.
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_isOnlineByPing (W042)
%   % * Layout: the OSName check is now a gated input check
%   %   % (flag_check_inputs, from MATLABFLAG_DEBUGTOOLS_FLAG_CHECK_INPUTS),
%   %   % skipped in fast mode (FigNum=-1) like every other check, and
%   %   % the "IVSG template" line is added

% TO-DO:
%
% 2026_12_02 by Sean Brennan, sbrennan@psu.edu
% - Confirm on a real Mac and a real Linux computer, offline and online
%   (VDCore T009).

arguments
	options.Address (1,:) char = '8.8.8.8'
	options.TimeoutMs (1,1) double {mustBePositive} = 1000
	options.OSName (1,:) char = ''
	options.FakeStatus = []
	options.FakeOutput = []
	options.FigNum = []
end

%% Debugging and Input checks
flag_max_speed = isequal(options.FigNum,-1);
flag_check_inputs = 1;
flag_do_debug = 0;
if ~flag_max_speed
	MATLABFLAG_DEBUGTOOLS_FLAG_CHECK_INPUTS = getenv("MATLABFLAG_DEBUGTOOLS_FLAG_CHECK_INPUTS");
	MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG = getenv("MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG");
	if ~isempty(MATLABFLAG_DEBUGTOOLS_FLAG_CHECK_INPUTS) && ~isempty(MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG)
		flag_do_debug = str2double(MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG);
		flag_check_inputs = str2double(MATLABFLAG_DEBUGTOOLS_FLAG_CHECK_INPUTS);
	end
else
	flag_check_inputs = 0;
end

if flag_do_debug
	st = dbstack; %#ok<*UNRCH>
	fprintf(1,'STARTING function: %s, in file: %s\n',st(1).name,st(1).file);
end

flag_do_plots = ~isempty(options.FigNum) && ~flag_max_speed;

% Which system?
if isempty(options.OSName)
	if ispc
		options.OSName = 'windows';
	elseif ismac
		options.OSName = 'mac';
	else
		options.OSName = 'linux';
	end
end
options.OSName = lower(options.OSName);

% Input checks (skipped in fast mode, FigNum=-1)
if flag_check_inputs
	if ~any(strcmp(options.OSName, {'windows','mac','linux'}))
		error('fcn_DebugTools_isOnlineByPing:badOS', ...
			'OSName must be ''windows'', ''mac'' or ''linux'', not ''%s''.', options.OSName);
	end
end
flag_fake = ~isempty(options.FakeStatus) && ~isempty(options.FakeOutput);

%% Main code starts here

% One ping, with this system's own options
timeoutSeconds = max(1, ceil(options.TimeoutMs/1000));
switch options.OSName
	case 'windows'
		% -n count, -w wait for the reply in milliseconds
		pingCommand = sprintf('ping -n 1 -w %d %s', round(options.TimeoutMs), options.Address);
	case 'mac'
		% -c count, -t whole run time in seconds (macOS has no -w)
		pingCommand = sprintf('ping -c 1 -t %d %s', timeoutSeconds, options.Address);
	case 'linux'
		% -c count, -W wait for the reply in seconds
		pingCommand = sprintf('ping -c 1 -W %d %s', timeoutSeconds, options.Address);
end

if flag_fake
	pingStatus = options.FakeStatus;
	pingOutput = char(options.FakeOutput);
else
	try
		[pingStatus, pingOutput] = system(pingCommand);
	catch
		pingStatus = -1;
		pingOutput = '';
	end
end

% Online only for a real reply: exit status 0 on every system. Windows
% ping can also exit with 0 when a router or this computer answers
% "Destination host unreachable", so there a reply line with "TTL=" is
% required as well (it is printed in every Windows language).
isOnline = (pingStatus==0);
if strcmp(options.OSName,'windows')
	isOnline = isOnline && contains(pingOutput, 'TTL=', 'IgnoreCase', true);
end

%% Plot the results (for debugging)?
if flag_do_plots
	% No figure: print what happened
	fprintf(1,'Ping check (%s): %s\n', options.OSName, pingCommand);
	fprintf(1,'  exit status %d -> %s\n', pingStatus, fcn_INTERNAL_word(isOnline));
end

if flag_do_debug
	fprintf(1,'ENDING function: %s, in file: %s\n\n',st(1).name,st(1).file);
end

end % Ends main function

%% Functions follow
%   ______                _   _
%  |  ____|              | | (_)
%  | |__ _   _ _ __   ___| |_ _  ___  _ __  ___
%  |  __| | | | '_ \ / __| __| |/ _ \| '_ \/ __|
%  | |  | |_| | | | | (__| |_| | (_) | | | \__ \
%  |_|   \__,_|_| |_|\___|\__|_|\___/|_| |_|___/
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Functions

%% fcn_INTERNAL_word
function word = fcn_INTERNAL_word(isOnline)
if isOnline
	word = 'online';
else
	word = 'offline';
end
end % Ends fcn_INTERNAL_word
