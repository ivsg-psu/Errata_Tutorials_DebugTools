% script_test_fcn_DebugTools_timeQueryNTPserver.m
% tests fcn_DebugTools_timeQueryNTPserver.m
%
% IVSG template: test script v1.0 (2026-11-29)

% REVISION HISTORY:
%
% 2026_01_19 by Sean Brennan, sbrennan@psu.edu
% - Wrote the code originally, using breakDataIntoLaps as starter
%
% 2026_02_01 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_DebugTools_timeQueryNTPserver
%   % * Fixed wrong capitalization in function name
%
% 2026_10_12 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_DebugTools_timeQueryNTPserver
%   % * Updated test case to check for internet off condition
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_timeQueryNTPserver
%   % * TESTs 20002-20004 (W026, L016): Port, TimeoutSecs and FigNum in
%   %   % every form give a time; a no-answer port with a short timeout
%   %   % stops the same way, quickly, in both forms; wrong calls
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_timeQueryNTPserver (W027 e)
%   % * Added the "IVSG template: test script v1.0" line, as in the
%   %   % template's example files. No change to the code

% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Every section now sets the variables it uses, so it also passes when the
%   % release check runs it on its own (W077). No check changed

% TO-DO:
%
% 2026_01_19 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)


%% Set up the workspace
close all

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

%% DEMO case: basic example with defaults
figNum = 10001;
titleString = sprintf('DEMO case: basic example with defaults');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
% figure(figNum); clf;

% Set input arguments
server = 'pool.ntp.org';
port = [];
timeoutSecs = [];

%%%%%%%%%%
% Call the function
UTCdatetime = fcn_DebugTools_timeQueryNTPserver(server, (port), (timeoutSecs), (figNum));

% sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(isdatetime(UTCdatetime));

% Check variable sizes
assert(isequal(size(UTCdatetime),[1 1]));

% Check variable values
currentTime = datetime('now','TimeZone', 'UTC');
differenceInTime = abs(currentTime-UTCdatetime);
assert(differenceInTime<hours(24));

% % Make sure plot opened up
% assert(isequal(get(gcf,'Number'),figNum));


%% DEMO case: basic example with different server (time.nist.gov)
figNum = 10002;
titleString = sprintf('DEMO case: basic example with different server (time.nist.gov)');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
% figure(figNum); clf;

% Set input arguments
server = 'time.nist.gov';
port = [];
timeoutSecs = [];

%%%%%%%%%%
% Call the function
UTCdatetime = fcn_DebugTools_timeQueryNTPserver(server, (port), (timeoutSecs), (figNum));

% sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(isdatetime(UTCdatetime));

% Check variable sizes
assert(isequal(size(UTCdatetime),[1 1]));

% Check variable values
currentTime = datetime('now','TimeZone', 'UTC');
differenceInTime = abs(currentTime-UTCdatetime);
assert(differenceInTime<hours(24));

% % Make sure plot opened up
% assert(isequal(get(gcf,'Number'),figNum));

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

%% DEMO case: No internet result
if 1==0
	figNum = 20001;
	titleString = sprintf('TEST case: no internet (make sure internet is off)');
	fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
	% figure(figNum); clf;

	% Set input arguments
	server = 'pool.ntp.org';
	port = [];
	timeoutSecs = [];

	%%%%%%%%%%
	% Call the function
	UTCdatetime = fcn_DebugTools_timeQueryNTPserver(server, (port), (timeoutSecs), (figNum));

	% sgtitle(titleString, 'Interpreter','none');

	% Check variable types
	assert(isnan(UTCdatetime));

	% Check variable sizes
	assert(isequal(size(UTCdatetime),[1 1]));

	% % Check variable values
	% currentTime = datetime('now','TimeZone', 'UTC');
	% differenceInTime = abs(currentTime-UTCdatetime);
	% assert(differenceInTime<hours(24));

	% % Make sure plot opened up
	% assert(isequal(get(gcf,'Number'),figNum));
end

%% TEST case: every form of the options gives a time (W026, L016)
fprintf(1,'Figure 20002: TEST case: every form of the options gives a time\n');
% (each call asks the server again, so the times differ by a little; each
% must be a time within a day of now, as in the DEMO cases)
server = 'pool.ntp.org';
callsToTry = {
    @() fcn_DebugTools_timeQueryNTPserver(server, 123, 3, [])                     % old positional form
    @() fcn_DebugTools_timeQueryNTPserver(server, Port=123, TimeoutSecs=3)        % Name=Value
    @() fcn_DebugTools_timeQueryNTPserver(server, TimeoutSecs=3, Port=123)        % Name=Value in any order
    @() fcn_DebugTools_timeQueryNTPserver(server, 'Port', 123, 'TimeoutSecs', 3)  % 'Name',value pairs
    @() fcn_DebugTools_timeQueryNTPserver(server, 'port', 123, 'timeoutsecs', 3)  % any case
    @() fcn_DebugTools_timeQueryNTPserver(server, 123, TimeoutSecs=3)             % positional port, Name=Value timeout
    @() fcn_DebugTools_timeQueryNTPserver(server, FigNum=-1)                      % fast mode, Name=Value
    @() fcn_DebugTools_timeQueryNTPserver(server, [], [], -1)                     % fast mode, old positional form
    };
for ith_call = 1:numel(callsToTry)
    UTCdatetime = callsToTry{ith_call}();
    assert(isdatetime(UTCdatetime) && isscalar(UTCdatetime));
    assert(abs(datetime('now','TimeZone','UTC') - UTCdatetime) < hours(24));
end

%% TEST case: Port and TimeoutSecs reach the code, in both forms (W026, L016)
fprintf(1,'Figure 20003: TEST case: Port and TimeoutSecs reach the code, in both forms\n');
server = 'pool.ntp.org';
% Port 9 does not answer NTP, so a short wait ends in a timeout error.
% Both forms must stop the same way, and quickly (TimeoutSecs is used).
tic;
errorOld = fcn_INTERNAL_errorID(@() fcn_DebugTools_timeQueryNTPserver(server, 9, 0.5));
errorNew = fcn_INTERNAL_errorID(@() fcn_DebugTools_timeQueryNTPserver(server, Port=9, TimeoutSecs=0.5));
elapsedSeconds = toc;
assert(~isempty(errorOld) && strcmp(errorOld, errorNew));
assert(elapsedSeconds < 2*3, 'Two 0.5 s timeouts took %.1f s: TimeoutSecs seems not to be used', elapsedSeconds);

%% TEST case: wrong calls stop with an error (W026, L016)
fprintf(1,'Figure 20004: TEST case: wrong calls stop with an error\n');
server = 'pool.ntp.org';
% Each input given both ways
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_timeQueryNTPserver(server, 123, Port=123)), ...
    'DebugTools:timeQueryNTPserver:bothForms'));
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_timeQueryNTPserver(server, 123, 3, TimeoutSecs=3)), ...
    'DebugTools:timeQueryNTPserver:bothForms'));
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_timeQueryNTPserver(server, 123, 3, -1, FigNum=-1)), ...
    'DebugTools:timeQueryNTPserver:bothForms'));
% An option name with no value
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_timeQueryNTPserver(server, 'Port'))));
% An unknown option name
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_timeQueryNTPserver(server, Color=5))));
% Too many inputs
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_timeQueryNTPserver(server, 123, 3, [], 6))));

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

% Set input arguments
server = 'pool.ntp.org';
port = [];
timeoutSecs = [];

%%%%%%%%%%
% Call the function
UTCdatetime = fcn_DebugTools_timeQueryNTPserver(server, (port), (timeoutSecs), ([]));

% sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(isdatetime(UTCdatetime));

% Check variable sizes
assert(isequal(size(UTCdatetime),[1 1]));

% Check variable values
currentTime = datetime('now','TimeZone', 'UTC');
differenceInTime = abs(currentTime-UTCdatetime);
assert(differenceInTime<hours(24));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% Basic fast mode - NO FIGURE, FAST MODE
figNum = 80002;
fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
figure(figNum); close(figNum);

% Set input arguments
server = 'pool.ntp.org';
port = [];
timeoutSecs = [];

%%%%%%%%%%
% Call the function
UTCdatetime = fcn_DebugTools_timeQueryNTPserver(server, (port), (timeoutSecs), (-1));

% sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(isdatetime(UTCdatetime));

% Check variable sizes
assert(isequal(size(UTCdatetime),[1 1]));

% Check variable values
currentTime = datetime('now','TimeZone', 'UTC');
differenceInTime = abs(currentTime-UTCdatetime);
assert(differenceInTime<hours(24));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% Compare speeds of pre-calculation versus post-calculation versus a fast variant
figNum = 80003;
fprintf(1,'Figure: %.0f: FAST mode comparisons\n',figNum);
figure(figNum);
close(figNum);

% Set input arguments
server = 'pool.ntp.org';
port = [];
timeoutSecs = [];

Niterations = 3;

% Do calculation without pre-calculation
tic;
for ith_test = 1:Niterations
    %%%%%%%%%%
    % Call the function
    UTCdatetime = fcn_DebugTools_timeQueryNTPserver(server, (port), (timeoutSecs), ([]));
end
slow_method = toc;

% Do calculation with pre-calculation, FAST_MODE on
tic;
for ith_test = 1:Niterations
    %%%%%%%%%%
    % Call the function
    UTCdatetime = fcn_DebugTools_timeQueryNTPserver(server, (port), (timeoutSecs), (-1));
end
fast_method = toc;

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

% Plot results as bar chart
figure(373737);
clf;
hold on;

X = categorical({'Normal mode','Fast mode'});
X = reordercats(X,{'Normal mode','Fast mode'}); % Forces bars to appear in this exact order, not alphabetized
Y = [slow_method fast_method ]*1000/Niterations;
bar(X,Y)
ylabel('Execution time (Milliseconds)')


% Make sure plot did NOT open up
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

% close all;

%% BUG

%% Fail conditions
if 1==0

end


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

%% fcn_INTERNAL_errorID
function errorID = fcn_INTERNAL_errorID(callToTry)
% Runs callToTry and returns the identifier of the error it stops with,
% or '' when it runs without an error
errorID = '';
try
    callToTry();
catch thisError
    errorID = thisError.identifier;
    if isempty(errorID)
        errorID = 'noIdentifier';
    end
    fprintf(1,'  stopped with: %s\n', thisError.message);
end
end % Ends fcn_INTERNAL_errorID

% %% fcn_INTERNAL_loadExampleData
% function rosterTable = fcn_INTERNAL_loadExampleData_createSubmissionFolders
% 
% % Use the last data
% CSVPath = fullfile(cd,'Data','roster_2026_01_06.csv');
% rosterTable = fcn_LoadRoster_rosterTableFromCSV(CSVPath, (-1));
% 
% 
% end % Ends fcn_INTERNAL_loadExampleData
