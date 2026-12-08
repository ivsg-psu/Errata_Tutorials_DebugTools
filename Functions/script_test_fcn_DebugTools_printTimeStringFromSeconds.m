% script_test_fcn_DebugTools_printTimeStringFromSeconds.m
% Tests fcn_DebugTools_printTimeStringFromSeconds
%
% IVSG template: test script v1.0 (2026-11-29)


% REVISION HISTORY:
% 2026_04_11 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_DebugTools_printTimeStringFromSeconds
%   % * wrote the code originally, using fcn_DebugTools_parseStringIntoCells as
%   %   % a starter
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_printTimeStringFromSeconds
%   % * TESTs 20001-20002 (W026, L016): FigNum in every form gives the
%   %   % same result; wrong calls. (The full DEMO/TEST/FAST layout is
%   %   % W027 c.)
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_printTimeStringFromSeconds (W027 c)
%   % * The template's layout, each case with a figure number and title:
%   %   % new DEMO 10001 (90 seconds, no options); the four cases called
%   %   % with -1 are FAST 80001-80004; BUG and Fail sections shown
%   % * The "IVSG template: test script v1.0" line added (W027 e); no change to the code

% TO-DO:
% 2026_04_11 by Sean Brennan, sbrennan@psu.edu
% - fill in to-do items here.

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

%% DEMO case: 90 seconds is printed in minutes
figNum = 10001;
fprintf(1,'Figure %.0f: DEMO case: 90 seconds is printed in minutes\n', figNum);
result = fcn_DebugTools_printTimeStringFromSeconds(90);
fprintf(1,'  90 seconds is: %s\n', result);
assert(strcmp(result,'1.5 minutes'));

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

%% TEST case: every form of FigNum gives the same result (W026, L016)
figNum = 20001;
fprintf(1,'Figure %.0f: TEST case: every form of FigNum gives the same result\n', figNum);
callsToTry = {
    @() fcn_DebugTools_printTimeStringFromSeconds(90)              % no option
    @() fcn_DebugTools_printTimeStringFromSeconds(90, [])          % old positional form, empty
    @() fcn_DebugTools_printTimeStringFromSeconds(90, 5)           % old positional form
    @() fcn_DebugTools_printTimeStringFromSeconds(90, FigNum=5)    % Name=Value
    @() fcn_DebugTools_printTimeStringFromSeconds(90, FigNum=[])   % Name=Value, empty
    @() fcn_DebugTools_printTimeStringFromSeconds(90, 'FigNum', 5) % 'Name',value pair
    @() fcn_DebugTools_printTimeStringFromSeconds(90, "FigNum", 5) % "Name",value pair
    @() fcn_DebugTools_printTimeStringFromSeconds(90, fignum=5)    % any case
    @() fcn_DebugTools_printTimeStringFromSeconds(90, Fig=5)       % a short prefix of the name
    @() fcn_DebugTools_printTimeStringFromSeconds(90, -1)          % fast mode, old positional form
    @() fcn_DebugTools_printTimeStringFromSeconds(90, FigNum=-1)   % fast mode, Name=Value
    };
for ith_call = 1:numel(callsToTry)
    assert(strcmp(callsToTry{ith_call}(), '1.5 minutes'));
end
close all;

%% TEST case: wrong calls stop with an error (W026, L016)
figNum = 20002;
fprintf(1,'Figure %.0f: TEST case: wrong calls stop with an error\n', figNum);
% FigNum given both ways
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_printTimeStringFromSeconds(90, 5, FigNum=5)), ...
    'DebugTools:printTimeStringFromSeconds:bothForms'));
% An option name with no value
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_printTimeStringFromSeconds(90, 'FigNum'))));
% An unknown option name
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_printTimeStringFromSeconds(90, Color=5))));
% Too many inputs
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_printTimeStringFromSeconds(90, [], 3))));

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

%% FAST case: seconds
figNum = 80001;
fprintf(1,'Figure %.0f: FAST case: seconds\n', figNum);
result = fcn_DebugTools_printTimeStringFromSeconds(45, -1);
assert(strcmp(result,'45.0 seconds'));

%% FAST case: minutes
figNum = 80002;
fprintf(1,'Figure %.0f: FAST case: minutes\n', figNum);
result = fcn_DebugTools_printTimeStringFromSeconds(90, -1);
assert(strcmp(result,'1.5 minutes'));

%% FAST case: hours
figNum = 80003;
fprintf(1,'Figure %.0f: FAST case: hours\n', figNum);
result = fcn_DebugTools_printTimeStringFromSeconds(4000, -1);
assert(strcmp(result,'1.1 hours'));

%% FAST case: days
figNum = 80004;
fprintf(1,'Figure %.0f: FAST case: days\n', figNum);
result = fcn_DebugTools_printTimeStringFromSeconds(500000, -1);
assert(strcmp(result,'5.8 days'));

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

%% BUG
% (none yet)

%% Fail conditions
if 1==0
    %% ERROR for no inputs
    fcn_DebugTools_printTimeStringFromSeconds();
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
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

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
