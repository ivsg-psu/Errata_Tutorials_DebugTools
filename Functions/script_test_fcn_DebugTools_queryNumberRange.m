% script_test_fcn_DebugTools_queryNumberRange
% Tests: fcn_DebugTools_queryNumberRange
% Every answer is scripted in MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES (W025),
% so every case runs with no person, also under matlab -batch.
% Run from the repo root (TEST 20008 lists the Functions folder).
%
% IVSG template: test script v1.0 (2026-11-29)

% REVISION HISTORY:
% 2024_10_24 by Sean Brennan, sbrennan@psu.edu
% - wrote the code originally, using the DataClean library's loadRawDataFromDirectories as starter
%
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Formatted revision lists to Markdown format
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Put into the standard DEMO/TEST/FAST form (W025). Every answer is
%   % scripted and every case checks the range chosen, so no case waits
%   % for a person. A fixed flag list replaces the Functions-folder
%   % listing, so the expected answers do not change as files are added.
% - TEST 20007 (B014): calling with exactly three inputs works
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_queryNumberRange (L018)
%   % * DEMO 10001: the scripted-answer line says it is for automatic
%   %   % testing only, and each input of the call is explained
% - In script_test_fcn_DebugTools_queryNumberRange
%   % * TESTs 20009-20011 (W026, L016): every form of the options gives
%   %   % the same range; DirectoryFilelist in both forms; wrong calls
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_queryNumberRange (W027 e)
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

% Flags used by most cases: 1 = "done", 0 = "not done". The first 0 is at
% 3, so the default start is 3; the next 1 after it is at 6, so the
% default end is 5.
flags_toCheck = [1 1 0 0 0 1 1 0 0 1]';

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

%% DEMO case: proceed with the default range
figNum = 10001;
fprintf(1,'Figure %.0f: DEMO case: proceed (P) with the default range 3 to 5\n', figNum);

% For automatic testing only: the next line answers 'p' (proceed) as if a
% person typed it. To type the answer yourself, skip it and run only the call.
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','p');

% flags_toCheck (made at the top): 1 = done, 0 = not done. The text is
% added to the questions; 1 = confirm before redoing items already done;
% [] = no file list; the last 1 = print to the screen
[flag_keepGoing, indiciesSelected] = fcn_DebugTools_queryNumberRange(flags_toCheck, ' of the file(s) to parse', 1, [], 1);

setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');   % back to normal: a person types

% Check the answers
assert(flag_keepGoing==1);
assert(isequal(indiciesSelected(:)', 3:5));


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

%% TEST case: Q and Enter quit with nothing selected
figNum = 20001;
fprintf(1,'Figure %.0f: TEST case: Q and Enter quit with nothing selected\n', figNum);

for thisList = {'q', '<one scripted Enter left>'}
    setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES', thisList{1});
    [flag_keepGoing, indiciesSelected] = fcn_DebugTools_queryNumberRange(flags_toCheck, '', 1, [], 1);
    setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');
    assert(flag_keepGoing==0);
    assert(isempty(indiciesSelected));
end

%% TEST case: A selects every "not done" index
figNum = 20002;
fprintf(1,'Figure %.0f: TEST case: A selects every "not done" index\n', figNum);

setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','a');
[flag_keepGoing, indiciesSelected] = fcn_DebugTools_queryNumberRange(flags_toCheck, '', 1, [], 1);
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');

assert(flag_keepGoing==1);
assert(isequal(indiciesSelected(:)', [3 4 5 8 9]));

%% TEST case: a new start past a "done" index asks to confirm the overwrite (Y)
figNum = 20003;
fprintf(1,'Figure %.0f: TEST case: start at 6 ("done"), confirm the overwrite with Y\n', figNum);

% S, then 6: the end (5) is before the new start, so it moves to 6 (the
% last index before the next "done" one, 7). P, then Y to overwrite 6.
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','s|6|p|y');
[flag_keepGoing, indiciesSelected] = fcn_DebugTools_queryNumberRange(flags_toCheck, '', 1, [], 1);
listLeft = getenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES');
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');

assert(flag_keepGoing==1);
assert(isequal(indiciesSelected(:)', 6));
assert(strcmp(listLeft, '<no scripted answers left>'), 'All four answers should have been used');

%% TEST case: declining the overwrite (N) stops
figNum = 20004;
fprintf(1,'Figure %.0f: TEST case: declining the overwrite (N) stops\n', figNum);

setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','s|6|p|n');
flag_keepGoing = fcn_DebugTools_queryNumberRange(flags_toCheck, '', 1, [], 1);
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');

assert(flag_keepGoing==0);

%% TEST case: a new end, with overwrite checking turned off
figNum = 20005;
fprintf(1,'Figure %.0f: TEST case: end at 9 with flag_confirmOverwrite = 0 (no Y/N asked)\n', figNum);

setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','e|9|p');
[flag_keepGoing, indiciesSelected] = fcn_DebugTools_queryNumberRange(flags_toCheck, '', 0, [], 1);
listLeft = getenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES');
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');

assert(flag_keepGoing==1);
assert(isequal(indiciesSelected(:)', 3:9));
assert(strcmp(listLeft, '<no scripted answers left>'), 'No Y/N should have been asked');

%% TEST case: wrong answers are asked again, and four in a row quit
figNum = 20006;
fprintf(1,'Figure %.0f: TEST case: wrong answers are asked again; four in a row quit\n', figNum);

% A start index out of range (99) is asked again; 4 is then accepted
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','s|99|4|p');
[flag_keepGoing, indiciesSelected] = fcn_DebugTools_queryNumberRange(flags_toCheck, '', 1, [], 1);
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');
assert(flag_keepGoing==1);
assert(isequal(indiciesSelected(:)', 4:5));

% Four menu answers that are not S, E, P, A or Q: the function gives up
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','x|x|x|x');
[flag_keepGoing, indiciesSelected] = fcn_DebugTools_queryNumberRange(flags_toCheck, '', 1, [], 1);
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');
assert(flag_keepGoing==0);
assert(isempty(indiciesSelected));

%% TEST case: exactly three inputs (B014)
figNum = 20007;
fprintf(1,'Figure %.0f: TEST case: exactly three inputs work (B014)\n', figNum);

% Before B014's fix, a call with three inputs read a fourth input that
% was not given ("Index exceeds the number of array elements").
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','p');
[flag_keepGoing, indiciesSelected] = fcn_DebugTools_queryNumberRange(flags_toCheck, ' of the files', 0);
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');

assert(flag_keepGoing==1);
assert(isequal(indiciesSelected(:)', 3:5));

%% TEST case: with a directory listing, the files to be overwritten are listed
figNum = 20008;
fprintf(1,'Figure %.0f: TEST case: with a directory listing, the files to be overwritten are listed\n', figNum);

directory_filelist = dir(fullfile(cd, 'Functions', 'fcn_DebugTools_*.m'));
directory_filelist = directory_filelist(1:10);
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','s|6|p|y');
printedText = evalc('[flag_keepGoing, indiciesSelected] = fcn_DebugTools_queryNumberRange(flags_toCheck, '''', 1, directory_filelist, 1);');
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');

assert(flag_keepGoing==1);
assert(isequal(indiciesSelected(:)', 6));
assert(contains(printedText, directory_filelist(6).name), 'The file at index 6 should be listed as overwritten');

%% TEST case: every form of the options gives the same result (W026, L016)
figNum = 20009;
fprintf(1,'Figure %.0f: TEST case: every form of the options gives the same result\n', figNum);

% Each call answers S, 4, P: start at 4, proceed, so the range is 4 to 5.
% The query text must reach the question about the starting index.
callsToTry = {
    @() fcn_DebugTools_queryNumberRange(flags_toCheck, ' of the files', 1, [], 1)                                   % old positional form
    @() fcn_DebugTools_queryNumberRange(flags_toCheck, QueryEndString=' of the files', FlagConfirmOverwrite=1, FID=1) % Name=Value
    @() fcn_DebugTools_queryNumberRange(flags_toCheck, FID=1, FlagConfirmOverwrite=1, QueryEndString=' of the files') % Name=Value in any order
    @() fcn_DebugTools_queryNumberRange(flags_toCheck, 'QueryEndString', ' of the files', 'FID', 1)                 % 'Name',value pairs
    @() fcn_DebugTools_queryNumberRange(flags_toCheck, "QueryEndString", ' of the files', "FID", 1)                 % "Name",value pairs
    @() fcn_DebugTools_queryNumberRange(flags_toCheck, queryendstring=' of the files', fid=1)                         % any case
    @() fcn_DebugTools_queryNumberRange(flags_toCheck, Query=' of the files', FlagConf=1, FID=1)                     % short prefixes of the names
    @() fcn_DebugTools_queryNumberRange(flags_toCheck, ' of the files', FID=1)                                       % mixed forms
    @() fcn_DebugTools_queryNumberRange(flags_toCheck, ' of the files', 1, [], -1)                                   % fast mode, old positional form
    @() fcn_DebugTools_queryNumberRange(flags_toCheck, QueryEndString=' of the files', FID=-1)                       % fast mode, Name=Value
    };
for ith_call = 1:numel(callsToTry)
    [flag_keepGoing, indiciesSelected, printedText] = fcn_INTERNAL_answerAndCall('s|4|p', callsToTry{ith_call});
    assert(flag_keepGoing==1);
    assert(isequal(indiciesSelected(:)', 4:5));
    assert(contains(printedText, 'starting index of the files'));
end

% FlagConfirmOverwrite reaches the code in both forms: with 0, a start
% at 6 ("done") asks no Y/N
for thisCall = {@() fcn_DebugTools_queryNumberRange(flags_toCheck, '', 0), ...
        @() fcn_DebugTools_queryNumberRange(flags_toCheck, FlagConfirmOverwrite=0)}
    [flag_keepGoing, indiciesSelected] = fcn_INTERNAL_answerAndCall('s|6|p', thisCall{1});
    assert(flag_keepGoing==1);
    assert(isequal(indiciesSelected(:)', 6));
end

%% TEST case: DirectoryFilelist in both forms lists the files to be overwritten (W026, L016)
figNum = 20010;
fprintf(1,'Figure %.0f: TEST case: DirectoryFilelist in both forms lists the files to be overwritten\n', figNum);

directory_filelist = dir(fullfile(cd, 'Functions', 'fcn_DebugTools_*.m'));
directory_filelist = directory_filelist(1:10);
for thisCall = {@() fcn_DebugTools_queryNumberRange(flags_toCheck, '', 1, directory_filelist), ...
        @() fcn_DebugTools_queryNumberRange(flags_toCheck, DirectoryFilelist=directory_filelist)}
    [flag_keepGoing, indiciesSelected, printedText] = fcn_INTERNAL_answerAndCall('s|6|p|y', thisCall{1});
    assert(flag_keepGoing==1);
    assert(isequal(indiciesSelected(:)', 6));
    assert(contains(printedText, directory_filelist(6).name));
end

%% TEST case: wrong calls stop with an error (W026, L016)
figNum = 20011;
fprintf(1,'Figure %.0f: TEST case: wrong calls stop with an error\n', figNum);

directory_filelist = dir(fullfile(cd, 'Functions', 'fcn_DebugTools_*.m'));
directory_filelist = directory_filelist(1:10);
% A quit answer is listed, so a call that wrongly runs would quit, not wait
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','q');
% Each input given both ways
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_queryNumberRange(flags_toCheck, ' x', QueryEndString=' x')), ...
    'DebugTools:queryNumberRange:bothForms'));
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_queryNumberRange(flags_toCheck, '', 1, FlagConfirmOverwrite=1)), ...
    'DebugTools:queryNumberRange:bothForms'));
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_queryNumberRange(flags_toCheck, '', 1, directory_filelist, DirectoryFilelist=directory_filelist)), ...
    'DebugTools:queryNumberRange:bothForms'));
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_queryNumberRange(flags_toCheck, '', 1, [], 1, FID=1)), ...
    'DebugTools:queryNumberRange:bothForms'));
% An option name with no value: in the text slot, and in a later slot
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_queryNumberRange(flags_toCheck, 'FID')), ...
    'DebugTools:queryNumberRange:nameWithoutValue'));
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_queryNumberRange(flags_toCheck, '', 1, 'FID'))));
% An unknown option name (it lands as the text and the flag)
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_queryNumberRange(flags_toCheck, Color=5)), ...
    'DebugTools:queryNumberRange:badFlag'));
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_queryNumberRange(flags_toCheck, Color='red'))));
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_queryNumberRange(flags_toCheck, '', 1, Color=5))));
% Too many inputs
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_queryNumberRange(flags_toCheck, '', 1, [], [], 4))));
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');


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

setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','p');
[flag_keepGoing, indiciesSelected] = fcn_DebugTools_queryNumberRange(flags_toCheck, '', 1, [], -1);
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');

assert(flag_keepGoing==1);
assert(isequal(indiciesSelected(:)', 3:5));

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

% (B014 is guarded by TEST 20007)

%% Fail conditions
if 1==0
    %% A person must type: no list set, desktop MATLAB
    fcn_DebugTools_queryNumberRange(flags_toCheck);
end

%% Put back the list that was set before this script
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES', responsesBeforeTest);
fprintf(1,'script_test_fcn_DebugTools_queryNumberRange: ALL CASES PASSED\n');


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

%% fcn_INTERNAL_answerAndCall
function [flag_keepGoing, indiciesSelected, printedText] = fcn_INTERNAL_answerAndCall(answers, callToTry) %#ok<STOUT,INUSD>
% Lists the scripted answers, runs callToTry and keeps what it printed,
% then clears the list again (also when the call errors). (The outputs
% and callToTry are used inside the evalc text, which Code Analyzer
% cannot see; hence the %#ok above.)
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES', answers);
try
    printedText = evalc('[flag_keepGoing, indiciesSelected] = callToTry();');
catch thisError
    setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');
    rethrow(thisError);
end
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');
end % Ends fcn_INTERNAL_answerAndCall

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
