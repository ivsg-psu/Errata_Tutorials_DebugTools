% script_test_fcn_DebugTools_isThisComputerOnline
% Tests fcn_DebugTools_isThisComputerOnline
% Written in 2026_10_07 by S.Brennan
%
% IVSG template: test script v1.0 (2026-11-29)


% REVISION HISTORY:
% 
% 2026_10_07 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_DebugTools_isThisComputerOnline
%   * Wrote the code originally
%   * Used script_test_fcn_DebugTools_is+OnlineFromThisComputerAndUser as starter
% 
% 2026_11_16 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_DebugTools_isThisComputerOnline
%   * Fixed bug where seed variable was used instead of isOnline 
% 
% 2026_11_17 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_DebugTools_isThisComputerOnline
%   * Added more test cases since the ping method works even with bad URLs
%
% 2026_12_02 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_isThisComputerOnline
%   * Added TEST 20003 and 20004 for the new second output, probeResults
%   % (VDCore W068). The offline cases on a Mac and on Windows with
%   % OneDrive open need a person (VDCore T009, T010); the ping verdicts
%   % for each system are tested in
%   % script_test_fcn_DebugTools_isOnlineByPing with faked outputs.
%
% 2026_12_03 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_isThisComputerOnline
%   * Added TEST 20005: a site that never answers must give up quickly
%   % (BUG B001: the timeout was read as seconds, so one check took 44 s)
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_isThisComputerOnline (W027 b)
%   * Figure numbers are unique: the last DEMO is 10005 (was a second
%   % 10004), the first TEST is 20001 (was a second 20002)
%   % * The "IVSG template: test script v1.0" line added (W027 e); no change to the code

% TO-DO:
% 2026_10_07 by Sean Brennan, sbrennan@psu.edu
% - Add to-do items here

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

%% DEMO case: basic call
figNum = 10001;
titleString = sprintf('DEMO case: basic call');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% Set the input arguments
url = [];
timeout = [];

% Call the function
[isOnline] = fcn_DebugTools_isThisComputerOnline((url), (timeout), (figNum));

% sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(islogical(isOnline));

% Check variable sizes
assert(size(isOnline,1)==1); 
assert(size(isOnline,2)==1); 

% Check variable values
assert(isOnline==true);  

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% DEMO case: specifying good URL
figNum = 10002;
titleString = sprintf('DEMO case: specifying good URL');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% Set the input arguments
url = 'cnn.com';
timeout = [];

% Call the function
[isOnline] = fcn_DebugTools_isThisComputerOnline((url), (timeout), (figNum));

% sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(islogical(isOnline));

% Check variable sizes
assert(size(isOnline,1)==1); 
assert(size(isOnline,2)==1); 

% Check variable values
assert(isOnline==true);  

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% DEMO case: specifying bad URL
figNum = 10003;
titleString = sprintf('DEMO case: specifying bad URL');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% Set the input arguments
url = 'a;ldkjfadskljf.com';
timeout = [];

% Call the function
[isOnline] = fcn_DebugTools_isThisComputerOnline((url), (timeout), (figNum));

% sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(islogical(isOnline));

% Check variable sizes
assert(size(isOnline,1)==1); 
assert(size(isOnline,2)==1); 

% Check variable values
assert(isOnline==true);  

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% DEMO case: specifying good URL with long timeout
figNum = 10004;
titleString = sprintf('DEMO case: specifying good URL with long timeout');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% Set the input arguments
url = 'cnn.com';
timeout = 10000;

% Call the function
[isOnline] = fcn_DebugTools_isThisComputerOnline((url), (timeout), (figNum));

% sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(islogical(isOnline));

% Check variable sizes
assert(size(isOnline,1)==1); 
assert(size(isOnline,2)==1); 

% Check variable values
assert(isOnline==true);  

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));



%% DEMO case: specifying bad URL with long timeout
figNum = 10005;
titleString = sprintf('DEMO case: specifying bad URL with long timeout');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% Set the input arguments
url = 'afhfhfhfhfkdkdjfkjfjkdjfkj.com';
timeout = 5000;

% Call the function
[isOnline] = fcn_DebugTools_isThisComputerOnline((url), (timeout), (figNum));

% sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(islogical(isOnline));

% Check variable sizes
assert(size(isOnline,1)==1); 
assert(size(isOnline,2)==1); 

% Check variable values
assert(isOnline==true);   

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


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


%% TEST case: disconnected internet with good URL
figNum = 20001;
titleString = sprintf('TEST case: disconnected internet with good URL');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

if 1==0
	% Set the input arguments
	url = [];
	timeout = [];

	% Call the function
	[isOnline] = fcn_DebugTools_isThisComputerOnline((url), (timeout), (figNum));

	% sgtitle(titleString, 'Interpreter','none');

	% Check variable types
	assert(islogical(isOnline));

	% Check variable sizes
	assert(size(isOnline,1)==1);
	assert(size(isOnline,2)==1);

	% Check variable values
	assert(isOnline==false);

	% Make sure plot did NOT open up
	figHandles = get(groot, 'Children');
	assert(~any(figHandles==figNum));
end


%% TEST case: disconnected internet with bad URL and long timeout
figNum = 20002;
titleString = sprintf('TEST case: disconnected internet with bad URL and long timeout');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

if 1==0
	% Set the input arguments
	url = 'afhfhfhfhfkdkdjfkjfjkdjfkj.com';
	timeout = 5000;

	% Call the function
	[isOnline] = fcn_DebugTools_isThisComputerOnline((url), (timeout), (figNum));

	% sgtitle(titleString, 'Interpreter','none');

	% Check variable types
	assert(islogical(isOnline));

	% Check variable sizes
	assert(size(isOnline,1)==1);
	assert(size(isOnline,2)==1);

	% Check variable values
	assert(isOnline==false);

	% Make sure plot did NOT open up
	figHandles = get(groot, 'Children');
	assert(~any(figHandles==figNum));
end


%% TEST case: probeResults says which check decided (good URL)
figNum = 20003;
titleString = sprintf('TEST case: probeResults says which check decided (good URL)');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% Set the input arguments
url = [];
timeout = [];

% Call the function
[isOnline, probeResults] = fcn_DebugTools_isThisComputerOnline((url), (timeout), ([]));

% Check variable types
assert(islogical(isOnline));
assert(isstruct(probeResults));

% Check variable sizes
assert(isequal(size(probeResults),[1 1]));
assert(all(isfield(probeResults, {'JavaIsReachable','WebreadSecure', ...
	'WebreadUnsecure','Ping','PingCommand','PingOutput','DecidedBy'})));

% Check variable values: this test computer is online, so some check
% other than Java decided, and isOnline agrees with it
assert(isOnline==true);
assert(any(strcmp(probeResults.DecidedBy, {'WebreadSecure','WebreadUnsecure','Ping'})));
assert(probeResults.(probeResults.DecidedBy)==1);

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% TEST case: bad URL, so only the ping can decide
figNum = 20004;
titleString = sprintf('TEST case: bad URL, so only the ping can decide');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% Set the input arguments
url = 'afhfhfhfhfkdkdjfkjfjkdjfkj.com';
timeout = [];

% Call the function
[isOnline, probeResults] = fcn_DebugTools_isThisComputerOnline((url), (timeout), ([]));

% Check variable types
assert(islogical(isOnline));
assert(isstruct(probeResults));

% Check variable sizes
assert(isequal(size(probeResults),[1 1]));

% Check variable values: the web checks fail on a made-up name, so an
% online test computer must have been found online by its own ping
assert(probeResults.WebreadSecure==0);
assert(probeResults.WebreadUnsecure==0);
assert(isOnline==true);
assert(strcmp(probeResults.DecidedBy,'Ping'));
assert(~isempty(probeResults.PingCommand));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% TEST case: a site that never answers gives up quickly (BUG B001)
figNum = 20005;
titleString = sprintf('TEST case: a site that never answers gives up quickly');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% 10.255.255.1 is a private address that normally never answers, like a
% web site when the network is down. With a 1000 ms timeout, each web
% check must give up after about 1 s. Before the B001 fix, weboptions got
% 1000 (meant as ms, read as SECONDS), and one check took 44 s on Windows.
url = '10.255.255.1';
timeout = 1000;

startTime = tic;
[isOnline, probeResults] = fcn_DebugTools_isThisComputerOnline((url), (timeout), ([]));
elapsedSeconds = toc(startTime);
fprintf(1,'\tOne check took %.1f s\n', elapsedSeconds);

% Check variable types
assert(islogical(isOnline));
assert(isstruct(probeResults));

% Check variable values: both web checks failed, and quickly. The limit
% (15 s) leaves room for the Java check, the ping and a slow computer,
% but is far below the 44 s of the bug.
assert(probeResults.WebreadSecure==0);
assert(probeResults.WebreadUnsecure==0);
assert(elapsedSeconds < 15);

% Each check's time is reported (B002), and the parts add up to about
% the whole
assert(isstruct(probeResults.Seconds));
partSeconds = [probeResults.Seconds.JavaIsReachable, probeResults.Seconds.WebreadSecure, ...
	probeResults.Seconds.WebreadUnsecure, probeResults.Seconds.Ping];
fprintf(1,'\tJava %.1f s, https %.1f s, http %.1f s, ping %.1f s\n', partSeconds);
assert(all(~isnan(partSeconds)));
assert(sum(partSeconds) <= elapsedSeconds + 0.5);

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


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

% Set the input arguments
url = [];
timeout = [];

% Call the function
[isOnline] = fcn_DebugTools_isThisComputerOnline((url), (timeout), ([]));

% sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(islogical(isOnline));

% Check variable sizes
assert(size(isOnline,1)==1); 
assert(size(isOnline,2)==1); 

% Check variable values
assert(isOnline==true);  

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% Basic fast mode - NO FIGURE, FAST MODE
figNum = 80002;
fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
figure(figNum); close(figNum);

% Set the input arguments
url = [];
timeout = [];

% Call the function
[isOnline] = fcn_DebugTools_isThisComputerOnline((url), (timeout), (-1));

% sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(islogical(isOnline));

% Check variable sizes
assert(size(isOnline,1)==1); 
assert(size(isOnline,2)==1); 

% Check variable values
assert(isOnline==true);  

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% Compare speeds of pre-calculation versus post-calculation versus a fast variant
figNum = 80003;
fprintf(1,'Figure: %.0f: FAST mode comparisons\n',figNum);
figure(figNum);
close(figNum);

% Set the input arguments
url = [];
timeout = [];

Niterations = 10;

% Do calculation without pre-calculation
tic;
for ith_test = 1:Niterations
	% Call the function
	[isOnline] = fcn_DebugTools_isThisComputerOnline((url), (timeout), ([]));
end
slow_method = toc;

% Do calculation with pre-calculation, FAST_MODE on
tic;
for ith_test = 1:Niterations
	% Call the function
	[isOnline] = fcn_DebugTools_isThisComputerOnline((url), (timeout), (-1));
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
