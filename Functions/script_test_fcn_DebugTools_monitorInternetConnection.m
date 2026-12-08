% script_test_fcn_DebugTools_monitorInternetConnection
% Tests fcn_DebugTools_monitorInternetConnection
% Written on 2026_12_03 by S. Brennan, drafted with Claude
%
% Most cases use a stand-in online check (CheckFunction) with a made-up
% series of online/offline results, so they need no network and give the
% same answer on every computer. The stop window is tested by "pressing a
% key" in it from code. The live, run-until-a-key-is-pressed demo is at
% the top, switched off by default (it waits for a person).
%
% IVSG template: test script v1.0 (2026-11-29)

% REVISION HISTORY:
%
% 2026_12_03 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_monitorInternetConnection
%   * Wrote the code originally
%   * TEST 20006-20008: the STOP button and a mouse click stop the
%   % checks, in the stop window and on the plot figure (Sean, 14:17)
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_monitorInternetConnection
%   % * New TEST 20009: the options as Name=Value, 'Name',value and any
%   %   % case give the same result (W033, L016)
%   % * New TEST 20010: ShowCtrlCHint=false leaves the Ctrl+C advice out;
%   %   % the default keeps it (VDCore W084, DebugTools W037)
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_monitorInternetConnection (W027 e)
%   % * Added the "IVSG template: test script v1.0" line, as in the
%   %   % template's example files. No change to the code

% TO-DO:
%
% 2026_12_03 by Sean Brennan, sbrennan@psu.edu
% - (none yet)

%% Code demos start here
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%   _____                              ____   __    _____          _
%  |  __ \                            / __ \ / _|  / ____|        | |
%  | |  | | ___ _ __ ___   ___  ___  | |  | | |_  | |     ___   __| | ___
%  | |  | |/ _ \ '_ ` _ \ / _ \/ __| | |  | |  _| | |    / _ \ / _` |/ _ \
%  | |__| |  __/ | | | | | (_) \__ \ | |__| | |   | |___| (_) | (_| |  __/
%  |_____/ \___|_| |_| |_|\___/|___/  \____/|_|    \_____\___/ \__,_|\___|
%
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Demos%20Of%20Code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Figures start with 1

close all;
fprintf(1,'Figure: 1XXXXXX: DEMO cases\n');

%% DEMO case: watch the connection until a key is pressed (the real use)
% This is how a student uses the function: start it, then change one
% setting at a time (Wi-Fi off, cable out, OneDrive on/off, VPN on/off)
% and watch the lines. OFFLINE lines are red. It waits for a person, so
% it is switched off here: set flag_runLiveDemo = 1 to try it.
flag_runLiveDemo = 0;
if flag_runLiveDemo
	figNum = 10001; %#ok<UNRCH> % runs only when flag_runLiveDemo = 1
	titleString = sprintf('DEMO case: watch the connection until a key is pressed');
	fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
	results = fcn_DebugTools_monitorInternetConnection(PauseSeconds=2, FigNum=figNum);
	fprintf(1,'%d checks were made.\n', numel(results));
end

%% DEMO case: three real checks, with a plot
figNum = 10002;
titleString = sprintf('DEMO case: three real checks, with a plot');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

results = fcn_DebugTools_monitorInternetConnection(MaxChecks=3, PauseSeconds=0.5, FigNum=figNum);

% Check variable types
assert(isstruct(results));
assert(all(isfield(results, {'Time','IsOnline','DecidedBy','ProbeResults'})));
assert(islogical(results(1).IsOnline));
assert(isdatetime(results(1).Time));
assert(ischar(results(1).DecidedBy));

% Check variable sizes
assert(isequal(size(results),[1 3]));

% Check variable values: times go forward; "decided by" fits the result
assert(all(diff([results.Time]) > 0));
for ith_check = 1:3
	if results(ith_check).IsOnline
		assert(~strcmp(results(ith_check).DecidedBy,'none'));
	else
		assert(strcmp(results(ith_check).DecidedBy,'none'));
	end
end

% Make sure plot opened up
assert(isscalar(findall(groot, 'Type','figure', 'Number', figNum)));


%% Test cases start here. These are very simple, usually trivial
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%  _______ ______  _____ _______ _____
% |__   __|  ____|/ ____|__   __/ ____|
%    | |  | |__  | (___    | | | (___
%    | |  |  __|  \___ \   | |  \___ \
%    | |  | |____ ____) |  | |  ____) |
%    |_|  |______|_____/   |_| |_____/
%
%
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=TESTS
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Figures start with 2

close all;
fprintf(1,'Figure: 2XXXXXX: TEST mode cases\n');

%% TEST case: online, offline, online (the offline line prints in red)
figNum = 20001;
titleString = sprintf('TEST case: online, offline, online');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

fakeCheck = @(k) fcn_INTERNAL_fakeCheck(k, [1 0 1]);
results = fcn_DebugTools_monitorInternetConnection(MaxChecks=3, PauseSeconds=0, CheckFunction=fakeCheck, FigNum=[]);

assert(isequal(size(results),[1 3]));
assert(isequal([results.IsOnline],[true false true]));
assert(strcmp(results(1).DecidedBy,'WebreadSecure'));
assert(strcmp(results(2).DecidedBy,'none'));
assert(isequal(results(2).ProbeResults.Ping, 0));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% TEST case: with a plot, the figure shows the results
figNum = 20002;
titleString = sprintf('TEST case: with a plot, the figure shows the results');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

fakeCheck = @(k) fcn_INTERNAL_fakeCheck(k, [1 1 0 0 1]);
results = fcn_DebugTools_monitorInternetConnection(MaxChecks=5, PauseSeconds=0, CheckFunction=fakeCheck, FigNum=figNum);

assert(isequal([results.IsOnline],[true true false false true]));
figHandle = findall(groot, 'Type','figure', 'Number', figNum);
assert(isscalar(figHandle));
axesHandle = findobj(figHandle, 'Type','axes');
assert(isscalar(axesHandle));
stairsHandle = findobj(axesHandle, 'Type','stair');
assert(isequal(stairsHandle.YData, [1 1 0 0 1]));


%% TEST case: a key pressed in the stop window stops the checks
figNum = 20003;
titleString = sprintf('TEST case: a key pressed in the stop window stops the checks');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% No MaxChecks: runs until stopped. The stand-in check "presses a key"
% in the stop window during check 4.
fakeCheck = @(k) fcn_INTERNAL_fakeCheckThatStops(k, 4, 'key');
results = fcn_DebugTools_monitorInternetConnection(PauseSeconds=0, CheckFunction=fakeCheck, FigNum=[]);

assert(isequal(size(results),[1 4]));
% The stop window it opened is closed again
assert(isempty(findall(groot, 'Type','figure', 'Name','Internet monitor: click STOP to stop')));


%% TEST case: closing the stop window stops the checks
figNum = 20004;
titleString = sprintf('TEST case: closing the stop window stops the checks');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

fakeCheck = @(k) fcn_INTERNAL_fakeCheckThatStops(k, 2, 'close');
results = fcn_DebugTools_monitorInternetConnection(PauseSeconds=0, CheckFunction=fakeCheck, FigNum=[]);

assert(isequal(size(results),[1 2]));
assert(isempty(findall(groot, 'Type','figure', 'Name','Internet monitor: click STOP to stop')));


%% TEST case: a key press during the wait stops it early
figNum = 20005;
titleString = sprintf('TEST case: a key press during the wait stops it early');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% 30 s between checks, but the key is "pressed" during check 1: the wait
% must end at once, not after 30 s
fakeCheck = @(k) fcn_INTERNAL_fakeCheckThatStops(k, 1, 'key');
startTime = tic;
results = fcn_DebugTools_monitorInternetConnection(PauseSeconds=30, CheckFunction=fakeCheck, FigNum=[]);
assert(isequal(size(results),[1 1]));
assert(toc(startTime) < 5);


%% TEST case: the STOP button stops the checks
figNum = 20006;
titleString = sprintf('TEST case: the STOP button stops the checks');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% The stand-in check "clicks" the STOP button during check 3
fakeCheck = @(k) fcn_INTERNAL_fakeCheckThatStops(k, 3, 'button');
results = fcn_DebugTools_monitorInternetConnection(PauseSeconds=0, CheckFunction=fakeCheck, FigNum=[]);

assert(isequal(size(results),[1 3]));
assert(isempty(findall(groot, 'Type','figure', 'Name','Internet monitor: click STOP to stop')));


%% TEST case: a mouse click anywhere in the stop window stops the checks
figNum = 20007;
titleString = sprintf('TEST case: a mouse click anywhere in the stop window stops the checks');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% A click, not a key, did nothing before (Sean, 2026-12-03 14:17)
fakeCheck = @(k) fcn_INTERNAL_fakeCheckThatStops(k, 2, 'click');
results = fcn_DebugTools_monitorInternetConnection(PauseSeconds=0, CheckFunction=fakeCheck, FigNum=[]);

assert(isequal(size(results),[1 2]));
assert(isempty(findall(groot, 'Type','figure', 'Name','Internet monitor: click STOP to stop')));


%% TEST case: the STOP button on the plot figure stops the checks
figNum = 20008;
titleString = sprintf('TEST case: the STOP button on the plot figure stops the checks');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

fakeCheck = @(k) fcn_INTERNAL_fakeCheckThatStops(k, 2, 'button', figNum);
results = fcn_DebugTools_monitorInternetConnection(PauseSeconds=0, CheckFunction=fakeCheck, FigNum=figNum);

assert(isequal(size(results),[1 2]));
% The plot figure stays open, with its plot
figHandle = findall(groot, 'Type','figure', 'Number', figNum);
assert(isscalar(figHandle));
assert(isscalar(findobj(figHandle, 'Type','axes')));


%% TEST case: options as Name=Value, as 'Name',value, and in any case, give the same result
figNum = 20009;
titleString = sprintf('TEST case: options as Name=Value, as ''Name'',value, and in any case');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% One labeled call per way of writing the options (L016)
fakeCheck = @(k) fcn_INTERNAL_fakeCheck(k, [1 0 1]);
resultsNameValue = fcn_DebugTools_monitorInternetConnection(MaxChecks=3, PauseSeconds=0, CheckFunction=fakeCheck, FigNum=[]);
resultsPair = fcn_DebugTools_monitorInternetConnection('MaxChecks', 3, 'PauseSeconds', 0, 'CheckFunction', fakeCheck, 'FigNum', []);
resultsLower = fcn_DebugTools_monitorInternetConnection(maxchecks=3, pauseseconds=0, checkfunction=fakeCheck, fignum=[]);
assert(isequal([resultsNameValue.IsOnline], [resultsPair.IsOnline], [resultsLower.IsOnline], [true false true]));
assert(isequal({resultsNameValue.DecidedBy}, {resultsPair.DecidedBy}, {resultsLower.DecidedBy}));


%% TEST case: ShowCtrlCHint=false leaves the Ctrl+C advice out (VDCore W084)
figNum = 20010;
titleString = sprintf('TEST case: ShowCtrlCHint=false leaves the Ctrl+C advice out');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% Runs until stopped (no MaxChecks), so the stop advice is printed; the
% stand-in check "presses a key" in the stop window during check 1.
% evalc captures the printout so it can be checked.
fakeCheck = @(k) fcn_INTERNAL_fakeCheckThatStops(k, 1, 'key'); %#ok<NASGU> % used inside the evalc text below
printedDefault = evalc('fcn_DebugTools_monitorInternetConnection(PauseSeconds=0, CheckFunction=fakeCheck, FigNum=[]);');
printedNoHint  = evalc('fcn_DebugTools_monitorInternetConnection(PauseSeconds=0, CheckFunction=fakeCheck, ShowCtrlCHint=false, FigNum=[]);');
printedPair    = evalc('fcn_DebugTools_monitorInternetConnection(''PauseSeconds'', 0, ''CheckFunction'', fakeCheck, ''ShowCtrlCHint'', false, ''FigNum'', []);');
assert(contains(printedDefault, 'or close it. Ctrl+C also works.'), 'The default keeps the Ctrl+C advice');
assert(contains(printedNoHint, 'or close it.') && ~contains(printedNoHint, 'Ctrl+C'), 'ShowCtrlCHint=false must leave Ctrl+C out');
assert(contains(printedPair, 'or close it.') && ~contains(printedPair, 'Ctrl+C'), '''ShowCtrlCHint'',false must leave Ctrl+C out');
assert(isempty(findall(groot, 'Type','figure', 'Name','Internet monitor: click STOP to stop')));


%% Fast Mode Tests
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%  ______        _     __  __           _        _______        _
% |  ____|      | |   |  \/  |         | |      |__   __|      | |
% | |__ __ _ ___| |_  | \  / | ___   __| | ___     | | ___  ___| |_ ___
% |  __/ _` / __| __| | |\/| |/ _ \ / _` |/ _ \    | |/ _ \/ __| __/ __|
% | | | (_| \__ \ |_  | |  | | (_) | (_| |  __/    | |  __/\__ \ |_\__ \
% |_|  \__,_|___/\__| |_|  |_|\___/ \__,_|\___|    |_|\___||___/\__|___/
%
%
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=Fast%20Mode%20Tests
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Figures start with 8

close all;
fprintf(1,'Figure: 8XXXXXX: FAST mode cases\n');

%% Basic example - NO FIGURE
figNum = 80001;
fprintf(1,'Figure: %.0f: FAST mode, empty figNum\n',figNum);
figure(figNum); close(figNum);

fakeCheck = @(k) fcn_INTERNAL_fakeCheck(k, [0 1]);
results = fcn_DebugTools_monitorInternetConnection(MaxChecks=2, PauseSeconds=0, CheckFunction=fakeCheck, FigNum=[]);
assert(isequal([results.IsOnline],[false true]));

figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% Basic fast mode - NO FIGURE, FAST MODE
figNum = 80002;
fprintf(1,'Figure: %.0f: FAST mode, FigNum=-1\n',figNum);
figure(figNum); close(figNum);

fakeCheck = @(k) fcn_INTERNAL_fakeCheck(k, [0 1]);
results = fcn_DebugTools_monitorInternetConnection(MaxChecks=2, PauseSeconds=0, CheckFunction=fakeCheck, FigNum=-1);
assert(isequal([results.IsOnline],[false true]));

figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% BUG cases
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%  ____  _    _  _____
% |  _ \| |  | |/ ____|
% | |_) | |  | | |  __    ___ __ _ ___  ___  ___
% |  _ <| |  | | | |_ |  / __/ _` / __|/ _ \/ __|
% | |_) | |__| | |__| | | (_| (_| \__ \  __/\__ \
% |____/ \____/ \_____|  \___\__,_|___/\___||___/
%
% See: http://patorjk.com/software/taag/#p=display&v=0&f=Big&t=BUG%20cases
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% All bug case figures start with the number 9

%% BUG case: (none yet)

%% Fail conditions
if 1==0
	%% FAIL 1: MaxChecks not a whole number
	fcn_DebugTools_monitorInternetConnection(MaxChecks=2.5);

	%% FAIL 2: CheckFunction not a function handle
	fcn_DebugTools_monitorInternetConnection(MaxChecks=1, CheckFunction='notAHandle');
end

% Checked here, outside the if: each must error with its own ID
didError = false;
try
	fcn_DebugTools_monitorInternetConnection(MaxChecks=2.5);
catch errorInfo
	didError = strcmp(errorInfo.identifier,'fcn_DebugTools_monitorInternetConnection:badMaxChecks');
end
assert(didError);

didError = false;
try
	fcn_DebugTools_monitorInternetConnection(MaxChecks=1, CheckFunction='notAHandle');
catch errorInfo
	didError = strcmp(errorInfo.identifier,'fcn_DebugTools_monitorInternetConnection:badCheckFunction');
end
assert(didError);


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
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% fcn_INTERNAL_fakeCheck
function [isOnline, probeResults] = fcn_INTERNAL_fakeCheck(checkNumber, onlineSeries)
% Stand-in for fcn_DebugTools_isThisComputerOnline: check number k gives
% onlineSeries(k) (1 online, 0 offline), with matching probe results
isOnline = logical(onlineSeries(checkNumber));
if isOnline
	probeResults = struct('JavaIsReachable',1, 'WebreadSecure',1, 'WebreadUnsecure',-1, ...
		'Ping',-1, 'PingCommand','', 'PingOutput','', 'DecidedBy','WebreadSecure');
else
	probeResults = struct('JavaIsReachable',1, 'WebreadSecure',0, 'WebreadUnsecure',0, ...
		'Ping',0, 'PingCommand','ping -n 1 -w 1000 8.8.8.8', 'PingOutput','Request timed out.', 'DecidedBy','none');
end
end % Ends fcn_INTERNAL_fakeCheck

%% fcn_INTERNAL_fakeCheckThatStops
function [isOnline, probeResults] = fcn_INTERNAL_fakeCheckThatStops(checkNumber, stopAtCheck, howToStop, figNum)
% Always online; at check stopAtCheck it acts like the user: presses a key
% in the stop window ('key'), closes it ('close'), clicks its STOP button
% ('button') or clicks anywhere in it ('click'). With figNum, the stop
% window is that numbered plot figure.
[isOnline, probeResults] = fcn_INTERNAL_fakeCheck(1, 1);
if checkNumber == stopAtCheck
	if nargin < 4
		stopWindow = findall(groot, 'Type','figure', 'Name','Internet monitor: click STOP to stop');
	else
		stopWindow = findall(groot, 'Type','figure', 'Number', figNum);
	end
	assert(isscalar(stopWindow), 'The stop window was not found');
	switch howToStop
		case 'key'
			keyPressCallback = get(stopWindow,'KeyPressFcn');
			keyPressCallback(stopWindow, struct('Key','space'));
		case 'click'
			clickCallback = get(stopWindow,'WindowButtonDownFcn');
			clickCallback(stopWindow, []);
		case 'button'
			stopButton = findobj(stopWindow, 'Style','pushbutton', 'String','STOP');
			assert(isscalar(stopButton), 'The STOP button was not found');
			buttonCallback = get(stopButton,'Callback');
			buttonCallback(stopButton, []);
		otherwise
			close(stopWindow);
	end
end
end % Ends fcn_INTERNAL_fakeCheckThatStops
