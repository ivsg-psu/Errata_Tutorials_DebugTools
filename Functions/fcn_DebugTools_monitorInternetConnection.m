function results = fcn_DebugTools_monitorInternetConnection(options)
%% fcn_DebugTools_monitorInternetConnection
% Checks again and again whether this computer is online, with
% fcn_DebugTools_isThisComputerOnline, and prints one new line per check:
% the time, ONLINE or OFFLINE, and which check decided. OFFLINE lines are
% printed in red. It keeps going until the user clicks STOP in its small
% "Internet monitor" window, in the middle of the screen (or clicks
% anywhere in it, presses a key in it, or closes it). Ctrl+C also stops
% it, but inside another program (a menu, a quiz) it ends that program
% too: such callers give ShowCtrlCHint=false so the advice is left out.
%
% Why: to find out which computer settings fool the online check. Leave
% it running, then change one setting at a time (Wi-Fi off, cable out,
% OneDrive on or off, VPN on or off) and watch the lines. On 2026-12-02 an
% older version of the online check said "online" on a PC with no
% internet once OneDrive was turned on; this function makes such problems
% easy to see. Each line also shows what every single check found, so the
% check that was fooled can be seen.
%
% FORMAT:
%
%      results = fcn_DebugTools_monitorInternetConnection( ...
%          URL=..., TimeoutMs=..., PauseSeconds=..., MaxChecks=..., ...
%          CheckFunction=..., ShowCtrlCHint=..., FigNum=...)
%
% INPUTS:
%
%      (none required)
%
%      (OPTIONAL INPUTS, as Name=Value, or as 'Name',value; any case)
%
%      URL: the web site the online check reads, without "https://".
%      Default: 'google.com'.
%
%      TimeoutMs: how long each check waits, in milliseconds. Default: 1000.
%
%      PauseSeconds: the wait between checks, in seconds. Default: 2.
%
%      MaxChecks: stop after this many checks. Default: Inf, which means
%      "until the user stops it"; a small stop window is opened then.
%
%      CheckFunction: FOR TESTS ONLY. A function handle used in place of
%      the real online check: [isOnline, probeResults] = CheckFunction(k),
%      where k is the check number (1, 2, 3, ...). Lets the tests run the
%      monitor with a made-up series of online/offline results.
%
%      ShowCtrlCHint: true or false. When it runs until stopped, the
%      monitor prints how to stop it, ending "Ctrl+C also works." Give
%      false when calling it from inside another program (a menu, a quiz),
%      where Ctrl+C would end that program too: the line then ends after
%      "or close it." Default: true.
%
%      FigNum: if a number, that figure shows the results over time
%      (1 = online, 0 = offline) and is also the stop window. -1 skips
%      the input checks and the plot. Default: [] (no plot).
%
% OUTPUTS:
%
%      results: a structure array, one element per check, with fields
%      Time (datetime), IsOnline (logical), DecidedBy (text), and
%      ProbeResults (the second output of fcn_DebugTools_isThisComputerOnline).
%
% DEPENDENCIES:
%
%      fcn_DebugTools_isThisComputerOnline
%
% EXAMPLES:
%
%      % Watch the connection until a key is pressed in the stop window:
%      fcn_DebugTools_monitorInternetConnection;
%
%      % Check every 5 seconds, and plot the results in figure 1:
%      fcn_DebugTools_monitorInternetConnection(PauseSeconds=5, FigNum=1);
%
%      See the script: script_test_fcn_DebugTools_monitorInternetConnection
%      for a full test suite.
%
% This function was written on 2026_12_03 by S. Brennan, drafted with Claude
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: function v1.0 (2026-11-29)

% REVISION HISTORY:
%
% 2026_12_03 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_monitorInternetConnection
%   % * First write, so students can watch the online check while they
%   %   change settings on their computer (OneDrive case, VDCore W068)
%   % * A check that takes over 3 s says "(took N.N s)" on its line
%   %   (found with BUG B001, where an offline check hung)
%   % * Stopping made findable (Sean, 14:17: the window "did not pop up
%   %   anywhere near the terminal", and a click in it did not stop it):
%   %   a STOP button, a click anywhere in the window also stops, the
%   %   window opens in the middle of the screen, and a line is printed
%   %   at once when a stop is asked for
%   % * A slow check's line also says how long each part took (B002),
%   %   and a call with no output no longer prints "ans ="
%   % * A temporary DebugFlag option tried two fixes for B002 with Sean
%   %   (15:18-15:24); 'freshConnection' won and is now built into
%   %   fcn_DebugTools_isThisComputerOnline, so the option was removed
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_monitorInternetConnection
%   % * New option ShowCtrlCHint (default true, so nothing changes for
%   %   % other callers): false leaves "Ctrl+C also works." out of the
%   %   % stop advice, for callers running it inside a menu or quiz,
%   %   % where Ctrl+C ends the caller too (VDCore W084, DebugTools W037)
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_monitorInternetConnection (W027 e)
%   % * Added the "IVSG template: function v1.0" line, as in the
%   %   % template's example files. No change to the code

% TO-DO:
%
% 2026_12_03 by Sean Brennan, sbrennan@psu.edu
% - (none yet)

arguments
	options.URL (1,:) char = 'google.com'
	options.TimeoutMs (1,1) double {mustBePositive} = 1000
	options.PauseSeconds (1,1) double {mustBeNonnegative} = 2
	options.MaxChecks (1,1) double {mustBePositive} = Inf
	options.CheckFunction = []
	options.ShowCtrlCHint (1,1) logical = true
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

if flag_check_inputs
	% MaxChecks must be a whole number, or Inf
	if ~isinf(options.MaxChecks) && options.MaxChecks~=round(options.MaxChecks)
		error('fcn_DebugTools_monitorInternetConnection:badMaxChecks', ...
			'MaxChecks must be a whole number or Inf, not %g.', options.MaxChecks);
	end
	% CheckFunction must be empty or a function handle
	if ~isempty(options.CheckFunction) && ~isa(options.CheckFunction,'function_handle')
		error('fcn_DebugTools_monitorInternetConnection:badCheckFunction', ...
			'CheckFunction must be a function handle.');
	end
end

flag_do_plots = ~isempty(options.FigNum) && ~flag_max_speed;

% Which online check: the real one, or the tests' stand-in
if isempty(options.CheckFunction)
	checkFunction = @(~) fcn_DebugTools_isThisComputerOnline(options.URL, options.TimeoutMs, -1);
else
	checkFunction = options.CheckFunction;
end

%% Main code starts here

% The stop window: needed when the checks never end on their own. A key
% press in it, or closing it, sets its "stop" flag (see the functions at
% the end of this file).
flag_until_stopped = isinf(options.MaxChecks);
stopWindow = [];
% Ways to stop (any one): the STOP button, a mouse click anywhere in the
% window, a key press in it, or closing it. (A click alone did nothing
% before 2026-12-03, and the window opened in a corner where it was missed.)
if flag_do_plots
	stopWindow = figure(options.FigNum);
	clf(stopWindow);
	% Leave room at the bottom for the STOP button
	axes(stopWindow, 'OuterPosition', [0 0.12 1 0.88]);
	uicontrol(stopWindow, 'Style','pushbutton', 'Units','normalized', ...
		'Position',[0.02 0.02 0.2 0.08], 'FontSize',11, 'FontWeight','bold', ...
		'String','STOP', 'Callback', @fcn_INTERNAL_requestStop);
elseif flag_until_stopped
	stopWindow = figure('Name','Internet monitor: click STOP to stop', ...
		'NumberTitle','off', 'MenuBar','none', 'ToolBar','none', ...
		'Position',[100 100 420 160]);
	movegui(stopWindow, 'center');   % the middle of the screen, easy to find
	uicontrol(stopWindow, 'Style','text', 'Units','normalized', ...
		'Position',[0.05 0.55 0.9 0.4], 'FontSize',11, ...
		'String',{'Checking the internet connection.', ...
		'Click STOP (or anywhere here, or close this window).'});
	uicontrol(stopWindow, 'Style','pushbutton', 'Units','normalized', ...
		'Position',[0.3 0.1 0.4 0.35], 'FontSize',14, 'FontWeight','bold', ...
		'String','STOP', 'Callback', @fcn_INTERNAL_requestStop);
end
if ~isempty(stopWindow)
	setappdata(stopWindow,'flagStop',false);
	set(stopWindow, 'KeyPressFcn', @fcn_INTERNAL_requestStop, ...
		'WindowButtonDownFcn', @fcn_INTERNAL_requestStop, ...
		'CloseRequestFcn', @fcn_INTERNAL_closeAndStop);
	% Restore the normal close button if this function ends early (an
	% error or Ctrl+C), so the window can still be closed
	cleanupObj = onCleanup(@() fcn_INTERNAL_restoreClose(stopWindow));
end

if flag_until_stopped
	if flag_do_plots
		whereToStop = sprintf('figure %d', options.FigNum);
	else
		whereToStop = 'the "Internet monitor" window (middle of the screen)';
	end
	fprintf(1,'Checking the internet connection every %.1f s.\n', options.PauseSeconds);
	if options.ShowCtrlCHint
		fprintf(1,'To stop: click STOP in %s, or close it. Ctrl+C also works.\n', whereToStop);
	else
		% The caller runs this inside its own program (a menu, a quiz),
		% where Ctrl+C would end that program too (VDCore W084)
		fprintf(1,'To stop: click STOP in %s, or close it.\n', whereToStop);
	end
	fprintf(1,'A stop takes effect when the check under way finishes (a few seconds offline).\n');
else
	fprintf(1,'Checking the internet connection %d times, every %.1f s.\n', options.MaxChecks, options.PauseSeconds);
end
fprintf(1,'Each line: time, result, the check that decided, then what each check found\n');
fprintf(1,'(1 online, 0 offline, - not run). Java is shown but never decides.\n');

results = struct('Time',{}, 'IsOnline',{}, 'DecidedBy',{}, 'ProbeResults',{});
previousIsOnline = [];
checkNumber = 0;
while checkNumber < options.MaxChecks && ~fcn_INTERNAL_stopWanted(stopWindow)
	checkNumber = checkNumber + 1;

	% One check
	checkTimer = tic;
	[isOnline, probeResults] = checkFunction(checkNumber);
	checkSeconds = toc(checkTimer);
	isOnline = logical(isOnline);
	results(checkNumber).Time = datetime('now');
	results(checkNumber).IsOnline = isOnline;
	results(checkNumber).DecidedBy = fcn_INTERNAL_field(probeResults,'DecidedBy','none');
	results(checkNumber).ProbeResults = probeResults;

	% One line. OFFLINE goes to fid 2, which MATLAB prints in red.
	lineText = sprintf('[%s] check %4d: %-7s (decided by %s; Java %s, https %s, http %s, ping %s)', ...
		char(results(checkNumber).Time,'HH:mm:ss'), checkNumber, ...
		upper(fcn_INTERNAL_word(isOnline)), results(checkNumber).DecidedBy, ...
		fcn_INTERNAL_probeText(probeResults,'JavaIsReachable'), ...
		fcn_INTERNAL_probeText(probeResults,'WebreadSecure'), ...
		fcn_INTERNAL_probeText(probeResults,'WebreadUnsecure'), ...
		fcn_INTERNAL_probeText(probeResults,'Ping'));
	% A slow check is a clue in itself (a web check waiting for its
	% timeout), so say how long it took
	if checkSeconds > 3
		lineText = cat(2, lineText, sprintf(' (took %.1f s%s)', checkSeconds, ...
			fcn_INTERNAL_secondsText(probeResults)));
	end
	if ~isempty(previousIsOnline) && previousIsOnline~=isOnline
		lineText = cat(2, lineText, '  <-- CHANGED');
	end
	if isOnline
		fprintf(1,'%s\n', lineText);
	else
		fprintf(2,'%s\n', lineText);
	end
	previousIsOnline = isOnline;

	% Plot the results so far
	if flag_do_plots && ishandle(stopWindow)
		fcn_INTERNAL_plotResults(stopWindow, results);
	end

	% Wait before the next check, in short steps so a key press is seen soon
	if checkNumber < options.MaxChecks
		fcn_INTERNAL_waitOrStop(stopWindow, options.PauseSeconds);
	end
end

nOnline = sum([results.IsOnline]);
fprintf(1,'Stopped after %d checks: %d online, %d offline.\n', checkNumber, nOnline, checkNumber-nOnline);

% Close the stop window this function opened (a numbered figure stays,
% to show the plot)
if ~isempty(stopWindow) && ishandle(stopWindow)
	set(stopWindow, 'CloseRequestFcn', 'closereq', 'KeyPressFcn', '', 'WindowButtonDownFcn', '');
	if ~flag_do_plots
		delete(stopWindow);
	end
end

if flag_do_debug
	fprintf(1,'ENDING function: %s, in file: %s\n\n',st(1).name,st(1).file);
end

% Called with no output variable: return nothing, so MATLAB does not
% print the whole results array as "ans" after the lines
if nargout == 0
	clear results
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

%% fcn_INTERNAL_requestStop
function fcn_INTERNAL_requestStop(source, ~)
% The STOP button, a click or a key press in the stop window asks the
% loop to stop. source is the button or the window itself.
stopWindow = ancestor(source, 'figure');
if ~getappdata(stopWindow,'flagStop')
	% Said at once, so the user knows the stop was seen
	fprintf(1,'Stop asked for: stopping after the check under way.\n');
end
setappdata(stopWindow,'flagStop',true);
end % Ends fcn_INTERNAL_requestStop

%% fcn_INTERNAL_closeAndStop
function fcn_INTERNAL_closeAndStop(stopWindow, ~)
% Closing the stop window also asks the loop to stop
setappdata(stopWindow,'flagStop',true);
delete(stopWindow);
end % Ends fcn_INTERNAL_closeAndStop

%% fcn_INTERNAL_restoreClose
function fcn_INTERNAL_restoreClose(stopWindow)
% Puts back the normal close button (used if the function ends early)
if ishandle(stopWindow)
	set(stopWindow, 'CloseRequestFcn', 'closereq', 'KeyPressFcn', '', 'WindowButtonDownFcn', '');
end
end % Ends fcn_INTERNAL_restoreClose

%% fcn_INTERNAL_stopWanted
function flagStop = fcn_INTERNAL_stopWanted(stopWindow)
% True once the user pressed a key in the stop window or closed it
if isempty(stopWindow)
	flagStop = false;
	return
end
drawnow; % lets MATLAB run the key press and close callbacks
flagStop = ~ishandle(stopWindow) || getappdata(stopWindow,'flagStop');
end % Ends fcn_INTERNAL_stopWanted

%% fcn_INTERNAL_waitOrStop
function fcn_INTERNAL_waitOrStop(stopWindow, pauseSeconds)
% Waits pauseSeconds, but returns early once a stop is asked for
waitTimer = tic;
while toc(waitTimer) < pauseSeconds
	if fcn_INTERNAL_stopWanted(stopWindow)
		return
	end
	pause(min(0.1, pauseSeconds - toc(waitTimer)));
end
end % Ends fcn_INTERNAL_waitOrStop

%% fcn_INTERNAL_field
function value = fcn_INTERNAL_field(thisStruct, fieldName, defaultValue)
% Reads a field, or gives the default when the field is missing
if isstruct(thisStruct) && isfield(thisStruct, fieldName)
	value = thisStruct.(fieldName);
else
	value = defaultValue;
end
end % Ends fcn_INTERNAL_field

%% fcn_INTERNAL_probeText
function textOut = fcn_INTERNAL_probeText(probeResults, fieldName)
% One check's result as text: '1' online, '0' offline, '-' not run
value = fcn_INTERNAL_field(probeResults, fieldName, -1);
if isequal(value, -1)
	textOut = '-';
else
	textOut = sprintf('%d', double(value));
end
end % Ends fcn_INTERNAL_probeText

%% fcn_INTERNAL_secondsText
function textOut = fcn_INTERNAL_secondsText(probeResults)
% How long each check took, as text (': Java 10.0, https 10.1, http -,
% ping 0.2'), from probeResults.Seconds; '' if that is missing
textOut = '';
secondsStruct = fcn_INTERNAL_field(probeResults, 'Seconds', []);
if ~isstruct(secondsStruct)
	return
end
fieldNames = {'JavaIsReachable','WebreadSecure','WebreadUnsecure','Ping'};
shortNames = {'Java','https','http','ping'};
for ith_field = 1:length(fieldNames)
	value = fcn_INTERNAL_field(secondsStruct, fieldNames{ith_field}, NaN);
	if isnan(value)
		valueText = '-';
	else
		valueText = sprintf('%.1f', value);
	end
	if ith_field == 1
		textOut = cat(2, textOut, ': ');
	else
		textOut = cat(2, textOut, ', ');
	end
	textOut = cat(2, textOut, shortNames{ith_field}, ' ', valueText);
end
end % Ends fcn_INTERNAL_secondsText

%% fcn_INTERNAL_word
function word = fcn_INTERNAL_word(isOnline)
if isOnline
	word = 'online';
else
	word = 'offline';
end
end % Ends fcn_INTERNAL_word

%% fcn_INTERNAL_plotResults
function fcn_INTERNAL_plotResults(figHandle, results)
% Online (1) or offline (0) at each check, against the time of the check
axesHandle = findobj(figHandle, 'Type', 'axes');
if isempty(axesHandle)
	axesHandle = axes(figHandle);
end
axesHandle = axesHandle(1);
cla(axesHandle);
hold(axesHandle, 'on');
times = [results.Time];
isOnline = double([results.IsOnline]);
stairs(axesHandle, times, isOnline, 'k-');
plot(axesHandle, times(isOnline==1), isOnline(isOnline==1), 'g.', 'MarkerSize', 20);
plot(axesHandle, times(isOnline==0), isOnline(isOnline==0), 'r.', 'MarkerSize', 20);
set(axesHandle, 'YLim', [-0.2 1.2], 'YTick', [0 1], 'YTickLabel', {'offline','online'});
title(axesHandle, 'Internet connection (click STOP, or anywhere in this window, to stop)');
xlabel(axesHandle, 'Time of check');
grid(axesHandle, 'on');
end % Ends fcn_INTERNAL_plotResults
