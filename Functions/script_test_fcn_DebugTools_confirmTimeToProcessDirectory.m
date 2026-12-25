% script_test_fcn_DebugTools_confirmTimeToProcessDirectory
% Tests: fcn_DebugTools_confirmTimeToProcessDirectory
% The Y/N answer is scripted in MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES (W025),
% so every case runs with no person, also under matlab -batch.
%
% IVSG template: test script v1.0 (2026-11-29)

% REVISION HISTORY:
%
% 2024_10_24 by Sean Brennan, sbrennan@psu.edu
% - wrote the code originally
%   % * using the DataClean library's loadRawDataFromDirectories as starter
%
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Formatted revision lists to Markdown format
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Put into the standard DEMO/TEST/FAST form (W025). Every answer is
%   % scripted, so no case waits for a person; each checks the result:
%   % 'y' keeps going, 'n' and Enter stop, a wrong answer is asked again,
%   % and the time is the byte count over the speed. A made-up listing is
%   % used, so the numbers do not depend on the current folder.
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_confirmTimeToProcessDirectory (L018)
%   % * DEMO 10001: the scripted-answer line says it is for automatic
%   %   % testing only, and each input of the call is explained
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_confirmTimeToProcessDirectory
%   % * TESTs 20005-20006 (W026, L016): IndexRange and FID in every form
%   %   % give the same result; wrong calls
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_confirmTimeToProcessDirectory (W027 e)
%   % * Added the "IVSG template: test script v1.0" line, as in the
%   %   % template's example files. No change to the code

% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Every section now sets the variables it uses, so it also passes when the
%   % release check runs it on its own (W077). No check changed

% TO-DO:
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - (none open)

% Used by most sections. This is above the first section title on purpose:
% when the release check runs each section on its own, MATLAB runs this
% part before every one of them (W077).

% Keep whatever list was set before this script
responsesBeforeTest = getenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES');

% A made-up directory listing: three files of 100, 200 and 700 bytes
directory_listing = struct( ...
    'name',  {'a.txt', 'b.txt', 'c.txt'}, ...
    'folder', {'C:\made\up', 'C:\made\up', 'C:\made\up'}, ...
    'bytes', {100, 200, 700}, ...
    'isdir', {false, false, false});

%% Set up the workspace
close all

% Start with no list of answers
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');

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
% DEMO figures start with 1

fprintf(1,'Figure: 1XXXX: DEMO cases\n');

%% DEMO case: the person accepts the time ('y')
figNum = 10001;
fprintf(1,'Figure %.0f: DEMO case: the person accepts the time\n', figNum);

% For automatic testing only: the next line answers 'y' as if a person
% typed it. To type the answer yourself, skip it and run only the call.
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','y');

% The files in directory_listing (made at the top: 1000 bytes in all), at
% 10 bytes per second; [] = all the files; 1 = print to the screen
[flag_keepGoing, timeEstimateInSeconds] = fcn_DebugTools_confirmTimeToProcessDirectory(directory_listing, 10, [], 1);

setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');   % back to normal: a person types

% Check the answers
assert(flag_keepGoing==1);
assert(timeEstimateInSeconds==100); % 1000 bytes at 10 bytes per second


%% Test cases start here. These are very simple, usually trivial
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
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
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% TEST figures start with 2

fprintf(1,'Figure: 2XXXXXX: TEST mode cases\n');

%% TEST case: 'n', 'N' and Enter all stop
figNum = 20001;
fprintf(1,'Figure %.0f: TEST case: ''n'', ''N'' and Enter all stop\n', figNum);

for thisAnswer = {'n', 'N', ''}
    if isempty(thisAnswer{1})
        setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','<one scripted Enter left>');
    else
        setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES',thisAnswer{1});
    end
    flag_keepGoing = fcn_DebugTools_confirmTimeToProcessDirectory(directory_listing, 10, [], 1);
    setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');
    assert(flag_keepGoing==0, 'Answer ''%s'' should stop', thisAnswer{1});
end

%% TEST case: a wrong answer is asked again
figNum = 20002;
fprintf(1,'Figure %.0f: TEST case: a wrong answer is asked again\n', figNum);

setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','maybe|yes|Y');
flag_keepGoing = fcn_DebugTools_confirmTimeToProcessDirectory(directory_listing, 10, [], 1);
listLeft = getenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES');
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');

assert(flag_keepGoing==1);
assert(strcmp(listLeft, '<no scripted answers left>'), 'All three answers should have been used');

%% TEST case: indexRange counts only the files chosen
figNum = 20003;
fprintf(1,'Figure %.0f: TEST case: indexRange counts only the files chosen\n', figNum);

setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','y');
[~, timeEstimateInSeconds] = fcn_DebugTools_confirmTimeToProcessDirectory(directory_listing, 10, [1; 3], 1);
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');

assert(timeEstimateInSeconds==80); % (100 + 700) bytes at 10 bytes per second

%% TEST case: long times are shown in minutes, hours and days
figNum = 20004;
fprintf(1,'Figure %.0f: TEST case: long times are shown in minutes, hours and days\n', figNum);

speedsAndWords = {1000/30, 'seconds'; 1000/600, 'minutes'; 1000/7200, 'hours'; 1000/(3*86400), 'days'};
for ith = 1:size(speedsAndWords, 1)
    setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','n');
    printedText = evalc('fcn_DebugTools_confirmTimeToProcessDirectory(directory_listing, speedsAndWords{ith,1}, [], 1);');
    setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');
    assert(contains(printedText, speedsAndWords{ith,2}), 'Expected the time in %s', speedsAndWords{ith,2});
end

%% TEST case: every form of the options gives the same result (W026, L016)
figNum = 20005;
fprintf(1,'Figure %.0f: TEST case: every form of the options gives the same result\n', figNum);

% Files 1 and 3 (100 + 700 bytes) at 10 bytes per second: 80 s, accepted
callsToTry = {
    @() fcn_DebugTools_confirmTimeToProcessDirectory(directory_listing, 10, [1; 3], 1)                   % old positional form
    @() fcn_DebugTools_confirmTimeToProcessDirectory(directory_listing, 10, IndexRange=[1; 3], FID=1)    % Name=Value
    @() fcn_DebugTools_confirmTimeToProcessDirectory(directory_listing, 10, FID=1, IndexRange=[1; 3])    % Name=Value in any order
    @() fcn_DebugTools_confirmTimeToProcessDirectory(directory_listing, 10, 'IndexRange', [1; 3])       % 'Name',value pair
    @() fcn_DebugTools_confirmTimeToProcessDirectory(directory_listing, 10, "IndexRange", [1; 3])       % "Name",value pair
    @() fcn_DebugTools_confirmTimeToProcessDirectory(directory_listing, 10, indexrange=[1; 3])          % any case
    @() fcn_DebugTools_confirmTimeToProcessDirectory(directory_listing, 10, Index=[1; 3])               % a short prefix of the name
    @() fcn_DebugTools_confirmTimeToProcessDirectory(directory_listing, 10, [1; 3], FID=1)              % mixed forms
    @() fcn_DebugTools_confirmTimeToProcessDirectory(directory_listing, 10, [1; 3], -1)                  % fast mode, old positional form
    @() fcn_DebugTools_confirmTimeToProcessDirectory(directory_listing, 10, IndexRange=[1; 3], FID=-1)   % fast mode, Name=Value
    };
for ith_call = 1:numel(callsToTry)
    setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','y');
    [flag_keepGoing, timeEstimateInSeconds] = callsToTry{ith_call}();
    setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');
    assert(flag_keepGoing==1);
    assert(timeEstimateInSeconds==80);
end

% With no options, every file counts, in every form (1000 bytes: 100 s)
for thisCall = {@() fcn_DebugTools_confirmTimeToProcessDirectory(directory_listing, 10), ...
        @() fcn_DebugTools_confirmTimeToProcessDirectory(directory_listing, 10, [], []), ...
        @() fcn_DebugTools_confirmTimeToProcessDirectory(directory_listing, 10, IndexRange=[], FID=[])}
    setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','y');
    [~, timeEstimateInSeconds] = thisCall{1}();
    setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');
    assert(timeEstimateInSeconds==100);
end

%% TEST case: wrong calls stop with an error (W026, L016)
figNum = 20006;
fprintf(1,'Figure %.0f: TEST case: wrong calls stop with an error\n', figNum);
% (Each stops before the question is asked, so no answer is needed.)
% Each input given both ways
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_confirmTimeToProcessDirectory(directory_listing, 10, [1; 3], IndexRange=[1; 3])), ...
    'DebugTools:confirmTimeToProcessDirectory:bothForms'));
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_confirmTimeToProcessDirectory(directory_listing, 10, [], 1, FID=1)), ...
    'DebugTools:confirmTimeToProcessDirectory:bothForms'));
% An option name with no value
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_confirmTimeToProcessDirectory(directory_listing, 10, 'FID'))));
% An unknown option name
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_confirmTimeToProcessDirectory(directory_listing, 10, Color=5))));
% Too many inputs
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_confirmTimeToProcessDirectory(directory_listing, 10, [], 1, 5))));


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
% FAST Mode figures start with 8

fprintf(1,'Figure: 8XXXXXX: FAST mode cases\n');

%% Basic example - FAST MODE
figNum = 80001;
fprintf(1,'Figure %.0f: FAST mode: fid = -1\n', figNum);

setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','y');
[flag_keepGoing, timeEstimateInSeconds] = fcn_DebugTools_confirmTimeToProcessDirectory(directory_listing, 10, [], -1);
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');

assert(flag_keepGoing==1);
assert(timeEstimateInSeconds==100);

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

% (none yet)

%% Fail conditions
if 1==0
    %% A person must type: no list set, desktop MATLAB
    fcn_DebugTools_confirmTimeToProcessDirectory(directory_listing, 10, [], 1);
end

%% Put back the list that was set before this script
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES', responsesBeforeTest);
fprintf(1,'script_test_fcn_DebugTools_confirmTimeToProcessDirectory: ALL CASES PASSED\n');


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
