% script_test_fcn_DebugTools_isOnlineByPing
% Tests fcn_DebugTools_isOnlineByPing
% Written on 2026_12_02 by S. Brennan, drafted with Claude
%
% The ping results of each system are faked (FakeStatus, FakeOutput), so
% the Windows, macOS and Linux verdicts are all tested on any computer.
% The faked texts follow each system's ping printout; the IP addresses in
% them are documentation addresses, not real computers.
%
% IVSG template: test script v1.0 (2026-11-29)

% REVISION HISTORY:
%
% 2026_12_02 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_isOnlineByPing
%   * Wrote the code originally (VDCore W068)
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_isOnlineByPing
%   % * New TEST 20011: the options as Name=Value, 'Name',value and any
%   %   % case give the same result (W033, L016)
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_isOnlineByPing (W027 e)
%   % * Added the "IVSG template: test script v1.0" line, as in the
%   %   % template's example files. No change to the code

% TO-DO:
%
% 2026_12_02 by Sean Brennan, sbrennan@psu.edu
% - Replace the faked macOS and Linux texts with ones captured on real
%   computers (VDCore T009).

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

%% DEMO case: real ping from this computer, with printout
figNum = 10001;
titleString = sprintf('DEMO case: real ping from this computer, with printout');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% Call the function
[isOnline, pingCommand, pingOutput] = fcn_DebugTools_isOnlineByPing(FigNum=figNum);

% Check variable types
assert(islogical(isOnline));
assert(ischar(pingCommand));
assert(ischar(pingOutput));

% Check variable sizes
assert(isequal(size(isOnline),[1 1]));

% Check variable values: the command matches this computer's system
if ispc
	assert(startsWith(pingCommand,'ping -n 1 -w 1000 '));
else
	assert(startsWith(pingCommand,'ping -c 1 '));
end
assert(endsWith(pingCommand,'8.8.8.8'));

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

%% TEST case: Windows reply with TTL is online
figNum = 20001;
titleString = sprintf('TEST case: Windows reply with TTL is online');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

fakeOutput = sprintf(['Pinging 8.8.8.8 with 32 bytes of data:\n' ...
	'Reply from 8.8.8.8: bytes=32 time=12ms TTL=117\n']);
[isOnline, pingCommand] = fcn_DebugTools_isOnlineByPing(OSName='windows', FakeStatus=0, FakeOutput=fakeOutput, FigNum=[]);

assert(islogical(isOnline));
assert(isOnline==true);
assert(strcmp(pingCommand,'ping -n 1 -w 1000 8.8.8.8'));

figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% TEST case: Windows "Destination host unreachable" with exit 0 is offline
figNum = 20002;
titleString = sprintf('TEST case: Windows Destination host unreachable with exit 0 is offline');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% The reply comes from this computer or a router, not from 8.8.8.8, and
% has no TTL. Windows ping may still exit with 0 here.
fakeOutput = sprintf(['Pinging 8.8.8.8 with 32 bytes of data:\n' ...
	'Reply from 192.0.2.10: Destination host unreachable.\n']);
[isOnline] = fcn_DebugTools_isOnlineByPing(OSName='windows', FakeStatus=0, FakeOutput=fakeOutput, FigNum=[]);

assert(islogical(isOnline));
assert(isOnline==false);

figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% TEST case: Windows "Request timed out" is offline
figNum = 20003;
titleString = sprintf('TEST case: Windows Request timed out is offline');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

fakeOutput = sprintf(['Pinging 8.8.8.8 with 32 bytes of data:\n' ...
	'Request timed out.\n']);
[isOnline] = fcn_DebugTools_isOnlineByPing(OSName='windows', FakeStatus=1, FakeOutput=fakeOutput, FigNum=[]);

assert(isOnline==false);

figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% TEST case: Windows "General failure" (no network adapter) is offline
figNum = 20004;
titleString = sprintf('TEST case: Windows General failure is offline');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

fakeOutput = sprintf(['Pinging 8.8.8.8 with 32 bytes of data:\n' ...
	'General failure.\n']);
[isOnline] = fcn_DebugTools_isOnlineByPing(OSName='windows', FakeStatus=1, FakeOutput=fakeOutput, FigNum=[]);

assert(isOnline==false);

figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% TEST case: macOS reply is online
figNum = 20005;
titleString = sprintf('TEST case: macOS reply is online');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

fakeOutput = sprintf(['PING 8.8.8.8 (8.8.8.8): 56 data bytes\n' ...
	'64 bytes from 8.8.8.8: icmp_seq=0 ttl=117 time=12.3 ms\n' ...
	'1 packets transmitted, 1 packets received, 0.0%% packet loss\n']);
[isOnline, pingCommand] = fcn_DebugTools_isOnlineByPing(OSName='mac', FakeStatus=0, FakeOutput=fakeOutput, FigNum=[]);

assert(isOnline==true);
assert(strcmp(pingCommand,'ping -c 1 -t 1 8.8.8.8'));

figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% TEST case: macOS no reply (exit 2) is offline - THE W068 BUG
figNum = 20006;
titleString = sprintf('TEST case: macOS no reply (exit 2) is offline');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% macOS prints no "Request timed out" and exits with 2 when no reply
% comes back. The old check called this "online".
fakeOutput = sprintf(['PING 8.8.8.8 (8.8.8.8): 56 data bytes\n' ...
	'\n--- 8.8.8.8 ping statistics ---\n' ...
	'1 packets transmitted, 0 packets received, 100.0%% packet loss\n']);
[isOnline] = fcn_DebugTools_isOnlineByPing(OSName='mac', FakeStatus=2, FakeOutput=fakeOutput, FigNum=[]);

assert(isOnline==false);

figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% TEST case: macOS usage error (Windows options) is offline - THE W068 BUG
figNum = 20007;
titleString = sprintf('TEST case: macOS usage error is offline');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% What the old Windows-only command gives on a Mac: an option error and
% exit status 64 (not 1), which the old check called "online".
fakeOutput = sprintf('ping: illegal option -- w\nusage: ping [-AaDdfnoQqRrv] ...\n');
[isOnline] = fcn_DebugTools_isOnlineByPing(OSName='mac', FakeStatus=64, FakeOutput=fakeOutput, FigNum=[]);

assert(isOnline==false);

figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% TEST case: macOS "No route to host" (exit 68) is offline
figNum = 20008;
titleString = sprintf('TEST case: macOS No route to host is offline');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

fakeOutput = sprintf('ping: sendto: No route to host\n');
[isOnline] = fcn_DebugTools_isOnlineByPing(OSName='mac', FakeStatus=68, FakeOutput=fakeOutput, FigNum=[]);

assert(isOnline==false);

figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% TEST case: Linux reply is online, no reply is offline
figNum = 20009;
titleString = sprintf('TEST case: Linux reply is online, no reply is offline');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

fakeOutput = sprintf(['PING 8.8.8.8 (8.8.8.8) 56(84) bytes of data.\n' ...
	'64 bytes from 8.8.8.8: icmp_seq=1 ttl=117 time=12.3 ms\n']);
[isOnline, pingCommand] = fcn_DebugTools_isOnlineByPing(OSName='linux', FakeStatus=0, FakeOutput=fakeOutput, FigNum=[]);
assert(isOnline==true);
assert(strcmp(pingCommand,'ping -c 1 -W 1 8.8.8.8'));

fakeOutput = sprintf('1 packets transmitted, 0 received, 100%% packet loss, time 0ms\n');
[isOnline] = fcn_DebugTools_isOnlineByPing(OSName='linux', FakeStatus=1, FakeOutput=fakeOutput, FigNum=[]);
assert(isOnline==false);

figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% TEST case: timeout and address make the right command on each system
figNum = 20010;
titleString = sprintf('TEST case: timeout and address make the right command');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% 2500 ms: Windows keeps milliseconds; macOS and Linux round up to 3 s
[~, pingCommand] = fcn_DebugTools_isOnlineByPing(Address='1.1.1.1', TimeoutMs=2500, OSName='windows', FakeStatus=1, FakeOutput='x', FigNum=[]);
assert(strcmp(pingCommand,'ping -n 1 -w 2500 1.1.1.1'));
[~, pingCommand] = fcn_DebugTools_isOnlineByPing(Address='1.1.1.1', TimeoutMs=2500, OSName='mac', FakeStatus=1, FakeOutput='x', FigNum=[]);
assert(strcmp(pingCommand,'ping -c 1 -t 3 1.1.1.1'));
[~, pingCommand] = fcn_DebugTools_isOnlineByPing(Address='1.1.1.1', TimeoutMs=2500, OSName='linux', FakeStatus=1, FakeOutput='x', FigNum=[]);
assert(strcmp(pingCommand,'ping -c 1 -W 3 1.1.1.1'));

% Under one second still waits at least 1 s on macOS
[~, pingCommand] = fcn_DebugTools_isOnlineByPing(TimeoutMs=200, OSName='mac', FakeStatus=1, FakeOutput='x', FigNum=[]);
assert(strcmp(pingCommand,'ping -c 1 -t 1 8.8.8.8'));

% OSName is not case sensitive
[~, pingCommand] = fcn_DebugTools_isOnlineByPing(OSName='Windows', FakeStatus=1, FakeOutput='x', FigNum=[]);
assert(startsWith(pingCommand,'ping -n 1'));

figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

%% TEST case: options as Name=Value, as 'Name',value, and in any case, give the same result
figNum = 20011;
titleString = sprintf('TEST case: options as Name=Value, as ''Name'',value, and in any case');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% One labeled call per way of writing the options (L016)
[isOnlineNameValue, commandNameValue] = fcn_DebugTools_isOnlineByPing(Address='1.1.1.1', TimeoutMs=2500, OSName='mac', FakeStatus=2, FakeOutput='x', FigNum=[]);
[isOnlinePair, commandPair] = fcn_DebugTools_isOnlineByPing('Address', '1.1.1.1', 'TimeoutMs', 2500, 'OSName', 'mac', 'FakeStatus', 2, 'FakeOutput', 'x', 'FigNum', []);
[isOnlineLower, commandLower] = fcn_DebugTools_isOnlineByPing(address='1.1.1.1', timeoutms=2500, osname='mac', fakestatus=2, fakeoutput='x', fignum=[]);
assert(~isOnlineNameValue && strcmp(commandNameValue, 'ping -c 1 -t 3 1.1.1.1'));
assert(isequal(isOnlineNameValue, isOnlinePair, isOnlineLower));
assert(isequal(commandNameValue, commandPair, commandLower));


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

[isOnline] = fcn_DebugTools_isOnlineByPing(OSName='mac', FakeStatus=2, FakeOutput='x', FigNum=[]);
assert(islogical(isOnline));
assert(isOnline==false);

figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% Basic fast mode - NO FIGURE, FAST MODE
figNum = 80002;
fprintf(1,'Figure: %.0f: FAST mode, FigNum=-1\n',figNum);
figure(figNum); close(figNum);

[isOnline] = fcn_DebugTools_isOnlineByPing(OSName='mac', FakeStatus=2, FakeOutput='x', FigNum=-1);
assert(islogical(isOnline));
assert(isOnline==false);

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

%% BUG case: VDCore W068, macOS offline was called online
% Covered by TEST 20006 and 20007 above.

%% Fail conditions
if 1==0
	%% FAIL 1: unknown operating system name
	fcn_DebugTools_isOnlineByPing(OSName='amiga', FakeStatus=0, FakeOutput='x', FigNum=[]);
end

% Checked here, outside the if: a bad OSName must error with its own ID
didError = false;
try
	fcn_DebugTools_isOnlineByPing(OSName='amiga', FakeStatus=0, FakeOutput='x', FigNum=[]);
catch errorInfo
	didError = strcmp(errorInfo.identifier,'fcn_DebugTools_isOnlineByPing:badOS');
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
