% script_test_fcn_DebugTools_queryGitHubRateLimit
% Tests: fcn_DebugTools_queryGitHubRateLimit
% Asking GitHub for the count does not use up a request, so these tests
% use none of the 60 requests per hour.
%
% IVSG template: test script v1.0 (2026-11-29)

% REVISION HISTORY:
%
% 2026_12_04 by Sean Brennan (drafted with Claude)
% - first write of script (W010)
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_queryGitHubRateLimit (W027 e)
%   % * Added the "IVSG template: test script v1.0" line, as in the
%   %   % template's example files. No change to the code

% TO-DO:
% 2026_12_04 by Sean Brennan (drafted with Claude)
% - (none yet)

%% Set up the workspace
close all

% Any faked count left over from an earlier run would change the results
setenv('MATLABFLAG_DEBUGTOOLS_TEST_RATELIMIT_REMAINING','');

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

%% DEMO case: ask GitHub, and print the answer
figNum = 10001;
titleString = sprintf('DEMO case: ask GitHub, and print the answer');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

[remaining, resetTime, limit] = fcn_DebugTools_queryGitHubRateLimit(figNum);

% Check variable types and sizes. When online, the numbers are known;
% offline they are NaN/NaT (the function must not error either way)
assert(isnumeric(remaining) && isscalar(remaining));
assert(isdatetime(resetTime) && isscalar(resetTime));
assert(isnumeric(limit) && isscalar(limit));
if ~isnan(remaining)
    assert(remaining >= 0 && remaining <= limit);
    assert(~isnat(resetTime));
end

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

%% TEST case: a faked count (for tests of the installer) is returned as is
figNum = 20001;
titleString = sprintf('TEST case: a faked count (for tests of the installer) is returned as is');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

setenv('MATLABFLAG_DEBUGTOOLS_TEST_RATELIMIT_REMAINING','7');
[remaining, resetTime, limit] = fcn_DebugTools_queryGitHubRateLimit([]);
setenv('MATLABFLAG_DEBUGTOOLS_TEST_RATELIMIT_REMAINING','');

assert(isequal(remaining, 7));
assert(isequal(limit, 60));
% About 30 minutes from now
minutesToReset = minutes(resetTime - datetime('now','TimeZone','local'));
assert(minutesToReset > 29 && minutesToReset <= 30);

%% TEST case: with the fake removed, GitHub is asked again
figNum = 20002;
titleString = sprintf('TEST case: with the fake removed, GitHub is asked again');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

[remaining, ~, limit] = fcn_DebugTools_queryGitHubRateLimit([]);
% Either GitHub's real answer, or unknown when offline: never the fake 7
% with a limit of 60 from the fake (a real limit of 60 with 7 left is
% possible but would need GitHub to say so)
assert(isnan(remaining) || (remaining >= 0 && remaining <= limit));
fprintf(1,'\tGitHub says %d requests remaining\n', remaining);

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

setenv('MATLABFLAG_DEBUGTOOLS_TEST_RATELIMIT_REMAINING','3');
remaining = fcn_DebugTools_queryGitHubRateLimit([]);
setenv('MATLABFLAG_DEBUGTOOLS_TEST_RATELIMIT_REMAINING','');
assert(isequal(remaining, 3));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

%% Basic fast mode - NO FIGURE, FAST MODE
figNum = 80002;
fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);

setenv('MATLABFLAG_DEBUGTOOLS_TEST_RATELIMIT_REMAINING','3');
remaining = fcn_DebugTools_queryGitHubRateLimit(-1);
setenv('MATLABFLAG_DEBUGTOOLS_TEST_RATELIMIT_REMAINING','');
assert(isequal(remaining, 3));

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
    %% FAIL case: too many inputs
    remaining = fcn_DebugTools_queryGitHubRateLimit(1, 2);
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
