% script_test_fcn_DebugTools_checkMATLABRelease.m
% tests fcn_DebugTools_checkMATLABRelease.m: is the MATLAB running new
% enough for the calling code (W058)?
%
% HOW TO RUN: from the DebugTools root, after the demo's path setup:
%     script_test_fcn_DebugTools_checkMATLABRelease
% It takes a second. Every case ends with an assert, so the script stops at
% the first failure; reaching the last line means every case passed.
%
% DEPARTURES FROM THE TEMPLATE, ON PURPOSE:
%   - This script must run on OLD releases too (W064: Sean installs older
%     MATLAB releases to test on; D107), so, like the function, it uses
%     only old syntax: no Name=Value calls, no double-quoted text, no
%     contains or startsWith. The one Name=Value call is inside eval and
%     runs only on R2021a or newer, so older releases can still read this
%     file.
%   - No "close all" and no figures: the function prints, never plots.
%   - No release is faked (D107): every case works out the release that is
%     running, and asks for one older or newer than it.
%   - No FAST mode cases: the function has no figNum/fid input (D106).
%
% IVSG template: test script v1.0 (2026-11-29)

% REVISION HISTORY:
%
% 2026_12_14 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - first write of the code (W058, D105-D108)
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Run on R2019a, R2024b and R2025b: every case passes (W064). No change
%   % to the code

% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Every section now sets the variables it uses, so it also passes when the
%   % release check runs it on its own (W077). No check changed

% TO-DO:
%
% 2026_12_14 by Sean Brennan, sbrennan@psu.edu
% - (none open)


% The release running, and the next one after it, worked out here so the
% cases need no fake release. This is above the first section title on
% purpose: when the release check runs each section on its own, MATLAB runs
% this part before every one of them (W077).
thisRelease = ['R' version('-release')];
nextRelease = fcn_INTERNAL_nextRelease(thisRelease);

%% Set up the workspace
% (no "close all": see DEPARTURES above)
fprintf(1,'Testing on MATLAB %s (the next release would be %s)\n', thisRelease, nextRelease);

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

fprintf(1,'Figure: 1XXXXXX: DEMO cases\n');

%% DEMO case: is this MATLAB R2019a or newer?
figNum = 10001;
fprintf(1,'Figure %.0f: DEMO case: is this MATLAB R2019a or newer?\n', figNum);

[isNewEnough, releaseFound] = fcn_DebugTools_checkMATLABRelease('R2019a');
fprintf(1,'  R2019a or newer: %d (MATLAB %s is running)\n', isNewEnough, releaseFound);

% Check variable types, sizes and values
assert(islogical(isNewEnough) && isscalar(isNewEnough));
assert(ischar(releaseFound) && strcmp(releaseFound, thisRelease));
assert(isNewEnough);   % W064 installs nothing older than R2019a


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

fprintf(1,'Figure: 2XXXXXX: TEST cases\n');

%% TEST case: the release running passes; the next release fails
fcn_INTERNAL_testPassAndFail(20001, thisRelease, nextRelease);

%% TEST case: 'R2025a', '2025a' and 'r2025A' are the same release
fcn_INTERNAL_testReleaseForms(20002);

%% TEST case: simpleWarning gives one line naming both releases
fcn_INTERNAL_testSimpleWarning(20003, thisRelease, nextRelease);

%% TEST case: simpleError stops with the same line
fcn_INTERNAL_testSimpleError(20004, thisRelease, nextRelease);

%% TEST case: detailedWarning lists only the features missing from the release running
fcn_INTERNAL_testDetailedWarning(20005, thisRelease, nextRelease);

%% TEST case: detailedError stops with the same message
fcn_INTERNAL_testDetailedError(20006, nextRelease);

%% TEST case: a release that is new enough prints nothing at any level
fcn_INTERNAL_testPassIsQuiet(20007);

%% TEST case: a detailed level with no BlockingFeatures stops, even when new enough
fcn_INTERNAL_testDetailedNeedsFeatures(20008);

%% TEST case: badly written inputs stop with a clear error
fcn_INTERNAL_testBadInputs(20009);

%% TEST case: option names in any case; Name=Value on R2021a or newer
fcn_INTERNAL_testOptionForms(20010, nextRelease);

%% TEST case: names longer than 63 characters work exactly when R2025a or newer is running (D101)
fcn_INTERNAL_testLongNames(20011);

%% TEST case: features given as names only are always listed
fcn_INTERNAL_testNamesOnly(20012, thisRelease, nextRelease);

%% TEST case: the function file uses only old syntax (it must run on old releases)
fcn_INTERNAL_testOldSyntaxOnly(20013);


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

fprintf(1,'Figure: 8XXXXXX: FAST mode cases\n');

% (None: the function has no figNum/fid input, so no fast mode; Report
% 'None' is its quiet mode, D106.)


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

    %% Fails because the release is written wrongly
    fcn_DebugTools_checkMATLABRelease('2025');

    %% Fails because a detailed report needs BlockingFeatures
    fcn_DebugTools_checkMATLABRelease('R2025a', 'Report', 'detailedError');

end

fprintf(1,'\nscript_test_fcn_DebugTools_checkMATLABRelease: ALL CASES PASSED on MATLAB %s.\n\n', thisRelease);


%% Functions follow
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   ______                _   _
%  |  ____|              | | (_)
%  | |__ _   _ _ __   ___| |_ _  ___  _ __  ___
%  |  __| | | | '_ \ / __| __| |/ _ \| '_ \/ __|
%  | |  | |_| | | | | (__| |_| | (_) | | | \__ \
%  |_|  |_|\__,_|_|_| |_|\___|\__|_|\___/|_| |_|___/
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Functions
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% fcn_INTERNAL_testPassAndFail
function fcn_INTERNAL_testPassAndFail(figNum, thisRelease, nextRelease)
fcn_INTERNAL_printCaseTitle(figNum, 'TEST case: the release running passes; the next release fails');
[isNewEnough, releaseFound] = fcn_DebugTools_checkMATLABRelease(thisRelease);
assert(isNewEnough && strcmp(releaseFound, thisRelease));
assert(fcn_DebugTools_checkMATLABRelease('R2006a'));
assert(~fcn_DebugTools_checkMATLABRelease(nextRelease));
assert(~fcn_DebugTools_checkMATLABRelease('R2099b'));
end % Ends fcn_INTERNAL_testPassAndFail

%% fcn_INTERNAL_testReleaseForms
function fcn_INTERNAL_testReleaseForms(figNum)
fcn_INTERNAL_printCaseTitle(figNum, 'TEST case: ''R2025a'', ''2025a'' and ''r2025A'' are the same release');
resultR = fcn_DebugTools_checkMATLABRelease('R2025a');
resultBare = fcn_DebugTools_checkMATLABRelease('2025a');
resultMixed = fcn_DebugTools_checkMATLABRelease('r2025A');
assert(isequal(resultR, resultBare, resultMixed));
end % Ends fcn_INTERNAL_testReleaseForms

%% fcn_INTERNAL_testSimpleWarning
function fcn_INTERNAL_testSimpleWarning(figNum, thisRelease, nextRelease)
fcn_INTERNAL_printCaseTitle(figNum, 'TEST case: simpleWarning gives one line naming both releases');
lastwarn('');
isNewEnough = fcn_DebugTools_checkMATLABRelease(nextRelease, 'Report', 'simpleWarning');
[warningText, warningId] = lastwarn;
assert(~isNewEnough);
assert(strcmp(warningId, 'DebugTools:checkMATLABRelease:tooOld'));
assert(~isempty(strfind(warningText, nextRelease)) && ~isempty(strfind(warningText, thisRelease))); %#ok<STREMP>
assert(isempty(strfind(warningText, sprintf('\n')))); %#ok<STREMP,SPRINTFN> (old releases run this script)
end % Ends fcn_INTERNAL_testSimpleWarning

%% fcn_INTERNAL_testSimpleError
function fcn_INTERNAL_testSimpleError(figNum, thisRelease, nextRelease)
fcn_INTERNAL_printCaseTitle(figNum, 'TEST case: simpleError stops with the same line');
errorId = '';
errorText = '';
try
    fcn_DebugTools_checkMATLABRelease(nextRelease, 'Report', 'simpleError');
catch thisError
    errorId = thisError.identifier;
    errorText = thisError.message;
end
assert(strcmp(errorId, 'DebugTools:checkMATLABRelease:tooOld'));
assert(~isempty(strfind(errorText, nextRelease)) && ~isempty(strfind(errorText, thisRelease))); %#ok<STREMP>
fprintf(1,'  stopped with: %s\n', errorText);
end % Ends fcn_INTERNAL_testSimpleError

%% fcn_INTERNAL_testDetailedWarning
function fcn_INTERNAL_testDetailedWarning(figNum, thisRelease, nextRelease)
fcn_INTERNAL_printCaseTitle(figNum, 'TEST case: detailedWarning lists only the features missing from the release running');
features = { ...
    'an old feature', 'R2006a'; ...
    'a feature from the next release', nextRelease; ...
    'a feature with no release given', ''};
lastwarn('');
isNewEnough = fcn_DebugTools_checkMATLABRelease(nextRelease, 'Report', 'detailedWarning', 'BlockingFeatures', features);
[warningText, warningId] = lastwarn;
assert(~isNewEnough);
assert(strcmp(warningId, 'DebugTools:checkMATLABRelease:tooOld'));
assert(~isempty(strfind(warningText, sprintf('\n')))); %#ok<STREMP,SPRINTFN> (old releases run this script)
assert(~isempty(strfind(warningText, thisRelease))); %#ok<STREMP>
assert(~isempty(strfind(warningText, ['a feature from the next release (from ' nextRelease ')']))); %#ok<STREMP>
assert(~isempty(strfind(warningText, 'a feature with no release given'))); %#ok<STREMP>
assert(isempty(strfind(warningText, 'an old feature'))); %#ok<STREMP>
end % Ends fcn_INTERNAL_testDetailedWarning

%% fcn_INTERNAL_testDetailedError
function fcn_INTERNAL_testDetailedError(figNum, nextRelease)
fcn_INTERNAL_printCaseTitle(figNum, 'TEST case: detailedError stops with the same message');
errorId = '';
errorText = '';
try
    fcn_DebugTools_checkMATLABRelease(nextRelease, 'Report', 'detailedError', ...
        'BlockingFeatures', {'a feature from the next release', nextRelease});
catch thisError
    errorId = thisError.identifier;
    errorText = thisError.message;
end
assert(strcmp(errorId, 'DebugTools:checkMATLABRelease:tooOld'));
assert(~isempty(strfind(errorText, 'a feature from the next release'))); %#ok<STREMP>
end % Ends fcn_INTERNAL_testDetailedError

%% fcn_INTERNAL_testPassIsQuiet
function fcn_INTERNAL_testPassIsQuiet(figNum)
fcn_INTERNAL_printCaseTitle(figNum, 'TEST case: a release that is new enough prints nothing at any level');
levels = {'None', 'simpleWarning', 'simpleError', 'detailedWarning', 'detailedError'};
for ith_level = 1:numel(levels)
    lastwarn('');
    printedText = evalc('isNewEnough = fcn_DebugTools_checkMATLABRelease(''R2006a'', ''Report'', levels{ith_level}, ''BlockingFeatures'', {''an old feature'', ''R2006a''});');
    assert(isNewEnough, 'R2006a must pass (level %s).', levels{ith_level});
    assert(isempty(printedText), 'A pass printed something at level %s.', levels{ith_level});
    assert(isempty(lastwarn), 'A pass warned at level %s.', levels{ith_level});
end
end % Ends fcn_INTERNAL_testPassIsQuiet

%% fcn_INTERNAL_testDetailedNeedsFeatures
function fcn_INTERNAL_testDetailedNeedsFeatures(figNum)
fcn_INTERNAL_printCaseTitle(figNum, 'TEST case: a detailed level with no BlockingFeatures stops, even when new enough');
levels = {'detailedWarning', 'detailedError'};
for ith_level = 1:numel(levels)
    errorId = '';
    try
        fcn_DebugTools_checkMATLABRelease('R2006a', 'Report', levels{ith_level});
    catch thisError
        errorId = thisError.identifier;
    end
    assert(strcmp(errorId, 'DebugTools:checkMATLABRelease:missingBlockingFeatures'), 'Level %s', levels{ith_level});
end
end % Ends fcn_INTERNAL_testDetailedNeedsFeatures

%% fcn_INTERNAL_testBadInputs
function fcn_INTERNAL_testBadInputs(figNum)
fcn_INTERNAL_printCaseTitle(figNum, 'TEST case: badly written inputs stop with a clear error');
% Each row: the inputs, then the error identifier expected
badCalls = { ...
    {'2025'},                                        'DebugTools:checkMATLABRelease:badRelease'; ...
    {'R2025c'},                                      'DebugTools:checkMATLABRelease:badRelease'; ...
    {2025},                                          'DebugTools:checkMATLABRelease:badRelease'; ...
    {'R2025a', 'Report', 'loud'},                    'DebugTools:checkMATLABRelease:badReport'; ...
    {'R2025a', 'Report'},                            'DebugTools:checkMATLABRelease:badOptions'; ...
    {'R2025a', 'Colour', 'red'},                     'DebugTools:checkMATLABRelease:badOptions'; ...
    {'R2025a', 'BlockingFeatures', {'dictionary', 'R22b'}}, 'DebugTools:checkMATLABRelease:badRelease'; ...
    {'R2025a', 'BlockingFeatures', {3, 'R2022b'}},   'DebugTools:checkMATLABRelease:badBlockingFeatures'; ...
    {'R2025a', 'BlockingFeatures', {'a', 'R2022b', 'x'}}, 'DebugTools:checkMATLABRelease:badBlockingFeatures'};
for ith_call = 1:size(badCalls, 1)
    errorId = '';
    try
        fcn_DebugTools_checkMATLABRelease(badCalls{ith_call, 1}{:});
    catch thisError
        errorId = thisError.identifier;
    end
    assert(strcmp(errorId, badCalls{ith_call, 2}), 'Bad call %d gave ''%s'', expected ''%s''.', ith_call, errorId, badCalls{ith_call, 2});
end
end % Ends fcn_INTERNAL_testBadInputs

%% fcn_INTERNAL_testOptionForms
function fcn_INTERNAL_testOptionForms(figNum, nextRelease)
fcn_INTERNAL_printCaseTitle(figNum, 'TEST case: option names in any case; Name=Value on R2021a or newer');
% One labeled check per way of writing the options (L016)
errorIdPair = fcn_INTERNAL_errorIdOf(nextRelease, 'Report', 'simpleError');      % 'Name',value
errorIdLower = fcn_INTERNAL_errorIdOf(nextRelease, 'report', 'SIMPLEERROR');     % any case
assert(strcmp(errorIdPair, 'DebugTools:checkMATLABRelease:tooOld'));
assert(strcmp(errorIdPair, errorIdLower));
if fcn_DebugTools_checkMATLABRelease('R2021a')
    % Name=Value is read only on R2021a or newer, so it is inside eval:
    % an older MATLAB would not be able to read this file otherwise
    errorIdNameValue = '';
    try
        eval(sprintf('fcn_DebugTools_checkMATLABRelease(''%s'', Report=''simpleError'');', nextRelease));
    catch thisError
        errorIdNameValue = thisError.identifier;
    end
    assert(strcmp(errorIdPair, errorIdNameValue));
else
    fprintf(1,'  Name=Value not checked: it needs R2021a or newer.\n');
end
end % Ends fcn_INTERNAL_testOptionForms

%% fcn_INTERNAL_testLongNames
function fcn_INTERNAL_testLongNames(figNum)
fcn_INTERNAL_printCaseTitle(figNum, 'TEST case: names longer than 63 characters work exactly when R2025a or newer is running (D101)');
% The real example behind W058: MathWorks' namelengthmax page, "R2025a:
% Maximum MATLAB identifier length increased to 2048". On every release
% tested, the function's answer for R2025a must match what MATLAB itself
% allows.
longName = ['flag_' repmat('A', 1, 65)];   % 70 characters, like the installer's flag (W061)
isNewEnough = fcn_DebugTools_checkMATLABRelease('R2025a');
fprintf(1,'  70-character name valid: %d; R2025a or newer: %d; namelengthmax = %d\n', isvarname(longName), isNewEnough, namelengthmax);
assert(isequal(isvarname(longName), isNewEnough));
assert(isequal(namelengthmax > 63, isNewEnough));
end % Ends fcn_INTERNAL_testLongNames

%% fcn_INTERNAL_testNamesOnly
function fcn_INTERNAL_testNamesOnly(figNum, thisRelease, nextRelease)
fcn_INTERNAL_printCaseTitle(figNum, 'TEST case: features given as names only are always listed');
lastwarn('');
fcn_DebugTools_checkMATLABRelease(nextRelease, 'Report', 'detailedWarning', ...
    'BlockingFeatures', {'first feature'; 'second feature'});
warningText = lastwarn;
assert(~isempty(strfind(warningText, 'first feature')) && ~isempty(strfind(warningText, 'second feature'))); %#ok<STREMP>
% A list where no feature is missing still says why it failed
lastwarn('');
fcn_DebugTools_checkMATLABRelease(nextRelease, 'Report', 'detailedWarning', ...
    'BlockingFeatures', {'an old feature', 'R2006a'});
warningText = lastwarn;
assert(~isempty(strfind(warningText, ['None of the listed features is missing from ' thisRelease]))); %#ok<STREMP>
end % Ends fcn_INTERNAL_testNamesOnly

%% fcn_INTERNAL_testOldSyntaxOnly
function fcn_INTERNAL_testOldSyntaxOnly(figNum)
fcn_INTERNAL_printCaseTitle(figNum, 'TEST case: the function file uses only old syntax (it must run on old releases)');
% Reads the function's code (text in quotes and comments taken out) and
% looks for syntax older releases cannot read. Not a proof: a run on an
% old release is (W064). This catches the usual slips early.
functionFile = which('fcn_DebugTools_checkMATLABRelease');
allLines = regexp(fileread(functionFile), '\r?\n', 'split');
problems = fcn_INTERNAL_oldSyntaxProblems(allLines);
assert(isempty(problems), 'The function uses syntax too new for old releases:\n%s', strjoin(problems, sprintf('\n'))); %#ok<SPRINTFN> (old releases run this script)

% The check itself must catch each kind of slip (a check that cannot fail
% proves nothing). Each sample line below must give exactly one problem;
% the last two are allowed (text in quotes, a comparison).
badLines = { ...
    'arguments', ...
    'x = "text";', ...
    'isThere = contains(a, b);', ...
    'fcn_Something(a, Report=1);'};
for ith_line = 1:numel(badLines)
    assert(isscalar(fcn_INTERNAL_oldSyntaxProblems(badLines(ith_line))), 'The old-syntax check missed: %s', badLines{ith_line});
end
goodLines = {'x = isa(y, ''string'');  % string is only text here', 'isSame = (a == b);'};
assert(isempty(fcn_INTERNAL_oldSyntaxProblems(goodLines)), 'The old-syntax check flagged a line that is fine.');
end % Ends fcn_INTERNAL_testOldSyntaxOnly

%% fcn_INTERNAL_oldSyntaxProblems
function problems = fcn_INTERNAL_oldSyntaxProblems(codeLines)
% One line of text per problem found in codeLines (a cell array of text)
tooNewNames = '(contains|startsWith|endsWith|strlength|isstring|newline|splitlines|extractAfter|extractBefore|isMATLABReleaseOlderThan|string|strings)';
problems = {};
for ith_line = 1:numel(codeLines)
    codeText = regexprep(codeLines{ith_line}, '''([^'']|'''')*''', '''''');   % text in quotes taken out
    codeText = regexprep(codeText, '%.*$', '');                               % comment taken out
    if ~isempty(regexp(codeText, '^\s*arguments\>', 'once'))
        problems{end+1} = sprintf('line %d: an arguments block needs R2019b', ith_line); %#ok<AGROW>
    end
    if ~isempty(strfind(codeText, '"')) %#ok<STREMP>
        problems{end+1} = sprintf('line %d: double-quoted text needs R2017a', ith_line); %#ok<AGROW>
    end
    if ~isempty(regexp(codeText, ['\<' tooNewNames '\s*\('], 'once'))
        problems{end+1} = sprintf('line %d: a function too new for old releases', ith_line); %#ok<AGROW>
    end
    if ~isempty(regexp(codeText, '[,(]\s*[A-Za-z]\w*\s*=[^=]', 'once'))
        problems{end+1} = sprintf('line %d: a Name=Value call needs R2021a', ith_line); %#ok<AGROW>
    end
end
end % Ends fcn_INTERNAL_oldSyntaxProblems

%% fcn_INTERNAL_errorIdOf
function errorId = fcn_INTERNAL_errorIdOf(varargin)
% The error identifier a call stops with ('' if it does not stop)
errorId = '';
try
    fcn_DebugTools_checkMATLABRelease(varargin{:});
catch thisError
    errorId = thisError.identifier;
end
end % Ends fcn_INTERNAL_errorIdOf

%% fcn_INTERNAL_nextRelease
function nextRelease = fcn_INTERNAL_nextRelease(thisRelease)
% 'R2025a' -> 'R2025b', 'R2025b' -> 'R2026a'
yearNumber = str2double(thisRelease(2:5));
if lower(thisRelease(6)) == 'a'
    nextRelease = sprintf('R%db', yearNumber);
else
    nextRelease = sprintf('R%da', yearNumber + 1);
end
end % Ends fcn_INTERNAL_nextRelease

%% fcn_INTERNAL_printCaseTitle
function fcn_INTERNAL_printCaseTitle(figNum, titleString)
fprintf(1,'Figure %.0f: %s\n', figNum, titleString);
end % Ends fcn_INTERNAL_printCaseTitle
