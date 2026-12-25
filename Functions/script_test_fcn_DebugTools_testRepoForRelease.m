% script_test_fcn_DebugTools_testRepoForRelease.m
% Tests fcn_DebugTools_testRepoForRelease
% Written in 2026_01_22 by S.Brennan
%
% IVSG template: test script v1.0 (2026-11-29)

% REVISION HISTORY:
% 
% 2026_01_22 by Sean Brennan, sbrennan@psu.edu
% - wrote the code originally using
%   % fcn_DebugTools_autoIn+stallRepos as a starter
%
% 2026_12_06 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - TESTs 20001-20002 guard B007: the check runs to its end on a tiny
%   made-up repo whose dependencies.json is [], or lists a repo never
%   called (seconds, not the full DebugTools check)
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_testRepoForRelease (W027 e)
%   % * Added the "IVSG template: test script v1.0" line, as in the
%   %   % template's example files. No change to the code
%
% 2026_12_13 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_testRepoForRelease (W060, D100)
%   % * Took out commented-out fast-mode cases copied from another
%   %   % library's tests, which named that library's functions. No test
%   %   % that runs changed
%
% 2026_12_22 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_testRepoForRelease (W067, PlotRoad's
%   request W030)
%   % * TESTs 20003-20005: the dependency check skips names in comments,
%   %   % still finds real calls, and counts a library used through its class
%   % * The tiny made-up repo takes lines of code and extra files
%
% 2026_12_23 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_testRepoForRelease
%   % * TEST 20006: a repo that calls DebugTools must list it (W069)
%   % * TESTs 20007-20009: long history entries of past releases (W056)
%   % * TEST 20010: a forbidden text stops the check, a warning text does
%   %   % not (W055: the check has its own text search now)
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_testRepoForRelease (W076, Templates'
%   request W056)
%   % * TESTs 20011-20013: the count of test sections at the end, with a
%   %   % failed section, with none failed, and with no test scripts
%
% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Every section now sets the variables it uses, so it also passes when it
%   % is run on its own (W077). No check changed

% TO-DO:
% 
% 2026_01_22 by Sean Brennan, sbrennan@psu.edu
% - Add items here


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

%% DEMO case: basic test case 
figNum = 10001;
titleString = sprintf('DEMO case: basic test case');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
% figure(figNum); clf;

% Set input arguments
repoShortName = '_DebugTools_';

% Call the function
fcn_DebugTools_testRepoForRelease(repoShortName, (figNum));

% sgtitle(titleString, 'Interpreter','none');

% % Check variable types
% assert(isnumeric(visibilityMatrix));
% assert(isstruct(visibilityDetailsEachFromPoint));
% 
% % Check variable sizes
% NpolyVertices = length([polytopes.xv]);
% assert(size(visibilityMatrix,1)==NpolyVertices+2);
% assert(size(visibilityMatrix,2)==NpolyVertices+2);
% assert(size(visibilityDetailsEachFromPoint,2)==NpolyVertices+2);
% 
% % Check variable values
% % Check manually
% 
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

%% TEST case: B007 guard, dependencies.json is [] (an empty list)
% A repo that needs no other repo ships a dependencies.json of
% just []. Before the B007 fix, that stopped the whole check with "Index
% exceeds array bounds". Runs in seconds: the check is run on a tiny
% made-up repo in tempdir, not on DebugTools.
figNum = 20001;
titleString = sprintf('TEST case: B007 guard, dependencies.json is []');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% The tiny repo's code calls a function of a repo named Other, which the
% empty list does not name: the check must warn, then go on to the end
flagFinished = fcn_INTERNAL_checkTinyRepo('[]', figNum);

% Check variable values
assert(flagFinished);

%% TEST case: B007 guard, dependencies.json lists a repo never called
% The second warning loop, with a list of one repo the code never calls
figNum = 20002;
titleString = sprintf('TEST case: B007 guard, dependencies.json lists a repo never called');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

dependencyText = '[{"Name": "Unused", "URL": "https://github.com/ivsg-psu/Unused", "Subfolders": ["Functions"]}]';
flagFinished = fcn_INTERNAL_checkTinyRepo(dependencyText, figNum);

% Check variable values
assert(flagFinished);

%% TEST case: W067 dependency check, names in comments are not calls
% PlotRoad's request W030: every "call" the check reported was in a comment
figNum = 20003;
titleString = sprintf('TEST case: W067 dependency check, names in comments are not calls');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

codeLines = { ...
    '% old call: fcn_Other_go(x)'; ...
    'y = x; % was fcn_Other_go(x)'; ...
    'y = [x, ... was fcn_Other_go(x)'; ...
    '     x]; '; ...
    '%{'; ...
    'y = fcn_Other_go(x);'; ...
    '%}'; ...
    'fprintf(1, ''100%% of it''); % not fcn_Other_go'; ...
    'y = x''; % it''s not fcn_Other_go'};
[flagFinished, dependencyWarnings] = fcn_INTERNAL_checkTinyRepo('[]', figNum, codeLines);

% Check variable values
assert(flagFinished);
assert(isempty(dependencyWarnings), 'Unexpected: %s', strjoin(dependencyWarnings, ' | '));

%% TEST case: W067 dependency check, real calls are still found
% A '%' inside quotes, or a transpose, does not start a comment or a text,
% so the call after it on the same line must still be seen
figNum = 20004;
titleString = sprintf('TEST case: W067 dependency check, real calls are still found');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

linesWithACall = { ...
    'y = fcn_Other_go(x);'; ...
    'fprintf(1, ''100%% of it''); y = fcn_Other_go(x);'; ...
    'fprintf(1, "100%% of it"); y = fcn_Other_go(x);'; ...
    'fprintf(1, ''it''''s 100%%''); y = fcn_Other_go(x);'; ...
    'y = x''; y = fcn_Other_go(y''); % it''s a call'; ...
    'y = feval(''fcn_Other_go'', x);'};
for ith_line = 1:numel(linesWithACall)
    [flagFinished, dependencyWarnings] = fcn_INTERNAL_checkTinyRepo('[]', figNum, linesWithACall(ith_line));
    assert(flagFinished);
    assert(isscalar(dependencyWarnings) && contains(dependencyWarnings{1}, 'fcn_Other_'), ...
        'The call in this line was missed: %s', linesWithACall{ith_line});
end

%% TEST case: W067 dependency check, a library used through its class
% The listed library, Lib, holds a class (GadgetClass) and is never called
% through a fcn_Lib_ function
figNum = 20005;
titleString = sprintf('TEST case: W067 dependency check, a library used through its class');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

dependencyText = '[{"Name": "Lib", "URL": "https://github.com/ivsg-psu/Lib", "Subfolders": ["Functions"]}]';
classFile = {fullfile('Utilities','Lib_2026_01_01','Functions','GadgetClass.m'), ...
    sprintf('%% A made-up class\nclassdef GadgetClass < handle\nend\n')};

% Used in a function: no warning
[~, dependencyWarnings] = fcn_INTERNAL_checkTinyRepo(dependencyText, figNum, {'g = GadgetClass(x);'}, classFile);
assert(isempty(dependencyWarnings), 'Unexpected: %s', strjoin(dependencyWarnings, ' | '));

% Used only in a demo, in DemoScripts: no warning
demoFile = {fullfile('DemoScripts','script_demo_Tiny_gadget.m'), sprintf('g = GadgetClass(1);\n')};
[~, dependencyWarnings] = fcn_INTERNAL_checkTinyRepo(dependencyText, figNum, {}, [classFile; demoFile]);
assert(isempty(dependencyWarnings), 'Unexpected: %s', strjoin(dependencyWarnings, ' | '));

% Named only in a comment, in quotes, or as part of a longer name: a warning
[~, dependencyWarnings] = fcn_INTERNAL_checkTinyRepo(dependencyText, figNum, ...
    {'% g = GadgetClass(x);'; 'y = ''GadgetClass''; '; 'myGadgetClass = x;'}, classFile);
assert(isscalar(dependencyWarnings) && contains(dependencyWarnings{1}, 'lists Lib'));

% Not installed, so its classes cannot be looked up: the warning says so
[~, dependencyWarnings] = fcn_INTERNAL_checkTinyRepo(dependencyText, figNum, {'g = GadgetClass(x);'});
assert(isscalar(dependencyWarnings) && contains(dependencyWarnings{1}, 'not installed'));

%% TEST case: W069 dependency check, a repo that calls DebugTools must list it
% Since the template's bootstrap v1.6, a repo with an empty list installs no
% DebugTools. Without this warning it would pass here, where DebugTools is
% on the path, and fail on a student's computer (Templates' request W047)
figNum = 20006;
titleString = sprintf('TEST case: W069 dependency check, a repo that calls DebugTools must list it');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

callDebugTools = {'fcn_DebugTools_cprintf(''*Red'', ''text'');'};
listDebugTools = '[{"Name": "DebugTools", "URL": "https://github.com/ivsg-psu/Errata_Tutorials_DebugTools", "Subfolders": ["Functions","Data"]}]';

% Called and not listed: one warning, naming the call and both ways out
[~, dependencyWarnings] = fcn_INTERNAL_checkTinyRepo('[]', figNum, callDebugTools);
assert(isscalar(dependencyWarnings));
assert(contains(dependencyWarnings{1}, 'fcn_DebugTools_cprintf in fcn_Tiny_one.m'));
assert(contains(dependencyWarnings{1}, 'Replace') && contains(dependencyWarnings{1}, 'list DebugTools'));

% Called and listed: no warning
[~, dependencyWarnings] = fcn_INTERNAL_checkTinyRepo(listDebugTools, figNum, callDebugTools);
assert(isempty(dependencyWarnings), 'Unexpected: %s', strjoin(dependencyWarnings, ' | '));

% Called only in the main demo's bootstrap block and in its release
% section, which run only when DebugTools is there: no warning
demoHead = sprintf('%% script_demo_Tiny\n%% REVISION HISTORY:\n%% TO-DO:\n%% MATLABFLAG_TINY_FLAG_CHECK_INPUTS MATLABFLAG_TINY_FLAG_DO_DEBUG\n');
standardParts = sprintf(['%%%% Check if repo is ready for release\nfcn_DebugTools_testRepoForRelease(''_Tiny_'');\n' ...
    '%%%% Start of Demo Code\ndisp(1);\n' ...
    '%%%% IVSG BOOTSTRAP v1.7 (2026-12-22) BEGIN %%%%%%%%\nfcn_DebugTools_cleanPath();\n' ...
    '%%%% IVSG BOOTSTRAP v1.7 (2026-12-22) END %%%%%%%%\n']);
[~, dependencyWarnings] = fcn_INTERNAL_checkTinyRepo('[]', figNum, {}, {'script_demo_Tiny.m', [demoHead standardParts]});
assert(isempty(dependencyWarnings), 'Unexpected: %s', strjoin(dependencyWarnings, ' | '));

% Called in the main demo between those two parts: a warning
ownDemoCode = strrep(standardParts, 'disp(1);', 'fcn_DebugTools_time2String();');
[~, dependencyWarnings] = fcn_INTERNAL_checkTinyRepo('[]', figNum, {}, {'script_demo_Tiny.m', [demoHead ownDemoCode]});
assert(isscalar(dependencyWarnings) && contains(dependencyWarnings{1}, 'fcn_DebugTools_time2String in script_demo_Tiny.m'));

%% TEST case: W056 history check, long entries of past releases are listed
% VDClass's request W102. The made-up repo is not on GitHub, so the last
% release's date comes from its README: 2026-05-10 (no internet needed)
figNum = 20007;
titleString = sprintf('TEST case: W056 history check, long entries of past releases are listed');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

readmeFile = {'README.md', sprintf(['# Tiny\nStarted 2027-01-01.\n## Release notes\n' ...
    'The 2026-05-10 release:\n* a change\n\nThe 2026-03-01 release:\n* a change\n## License\nSince 2027-02-02\n'])};

% Two long entries, one of each kind of date; one of 6 lines, which may stay
longPast   = [fcn_INTERNAL_historyEntry('2026_03_01', 7), fcn_INTERNAL_historyEntry('2026_04_01', 6), ...
    fcn_INTERNAL_historyEntry('2026_05_10', 9)];
inProgress = [fcn_INTERNAL_historyEntry('2026_05_10b', 20), fcn_INTERNAL_historyEntry('2026_06_01', 20)];
historyWarnings = fcn_INTERNAL_checkTinyHistory([longPast inProgress], readmeFile, figNum);
assert(numel(historyWarnings)==3);
assert(contains(historyWarnings{1}, '2026_03_01') && contains(historyWarnings{1}, '7 lines'));
assert(contains(historyWarnings{2}, '2026_05_10 ') && contains(historyWarnings{2}, '9 lines'));
assert(contains(historyWarnings{3}, 'release notes'), 'The last line should say what to do');

% The last entry may be the release in progress: not listed, even when it
% is dated on the day of the last release
historyWarnings = fcn_INTERNAL_checkTinyHistory(fcn_INTERNAL_historyEntry('2026_05_10', 9), readmeFile, figNum);
assert(isempty(historyWarnings), 'Unexpected: %s', strjoin(historyWarnings, ' | '));

% An undated "Next release" entry is an entry of its own: the one before it
% is no longer the last, and does not grow by its lines
nextRelease = sprintf('%% Next release (in progress) by A Person:\n%%   - one\n%%   - two\n');
historyWarnings = fcn_INTERNAL_checkTinyHistory([fcn_INTERNAL_historyEntry('2026_05_10', 9) nextRelease], readmeFile, figNum);
assert(numel(historyWarnings)==2 && contains(historyWarnings{1}, '9 lines'));

%% TEST case: W056 history check, a README with no release notes
figNum = 20008;
titleString = sprintf('TEST case: W056 history check, a README with no release notes');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% The README and histories of TEST 20007
readmeFile = {'README.md', sprintf(['# Tiny\nStarted 2027-01-01.\n## Release notes\n' ...
    'The 2026-05-10 release:\n* a change\n\nThe 2026-03-01 release:\n* a change\n## License\nSince 2027-02-02\n'])};
longPast   = [fcn_INTERNAL_historyEntry('2026_03_01', 7), fcn_INTERNAL_historyEntry('2026_04_01', 6), ...
    fcn_INTERNAL_historyEntry('2026_05_10', 9)];
inProgress = [fcn_INTERNAL_historyEntry('2026_05_10b', 20), fcn_INTERNAL_historyEntry('2026_06_01', 20)];

shortHistory = fcn_INTERNAL_historyEntry('2026_03_01', 1);
% No release notes at all: one warning
historyWarnings = fcn_INTERNAL_checkTinyHistory(shortHistory, {'README.md', '# Tiny'}, figNum);
assert(isscalar(historyWarnings) && contains(historyWarnings{1}, 'no release notes'));
% The older heading, or a link to a file of release notes: no warning
for readmeText = {sprintf('# Tiny\n## Major release versions\n'), 'See [notes](Documents/Documentation_Tiny_ReleaseNotes.md).'}
    historyWarnings = fcn_INTERNAL_checkTinyHistory(shortHistory, {'README.md', readmeText{1}}, figNum);
    assert(isempty(historyWarnings), 'Unexpected: %s', strjoin(historyWarnings, ' | '));
end
% The linked file's dates count as release dates
linkedFiles = {'README.md', 'See [notes](Documents/Documentation_Tiny_ReleaseNotes.md).'; ...
    fullfile('Documents','Documentation_Tiny_ReleaseNotes.md'), '## Tiny_2026_05_10'};
historyWarnings = fcn_INTERNAL_checkTinyHistory([longPast inProgress], linkedFiles, figNum);
assert(numel(historyWarnings)==3);
% A history with no dates at all: no error, no warning
historyWarnings = fcn_INTERNAL_checkTinyHistory(sprintf('%% first version\n'), readmeFile, figNum);
assert(isempty(historyWarnings));

%% TEST case: W056 history check, the last release is read from GitHub
% Uses the internet. The made-up repo gives DebugTools' GitHub address as
% its own; DebugTools' newest release is 2026_12_22 or later, while the
% README's newest is 2026-05-10
figNum = 20009;
titleString = sprintf('TEST case: W056 history check, the last release is read from GitHub');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

readmeFile = {'README.md', sprintf('# Tiny\n## Release notes\nThe 2026-05-10 release:\n* a change\n')};
gitConfig = {fullfile('.git','config'), ...
    sprintf('[remote "origin"]\n\turl = https://github.com/ivsg-psu/Errata_Tutorials_DebugTools.git\n')};
historyWarnings = fcn_INTERNAL_checkTinyHistory( ...
    [fcn_INTERNAL_historyEntry('2026_12_22', 9), fcn_INTERNAL_historyEntry('2099_01_01', 9), fcn_INTERNAL_historyEntry('2099_01_02', 9)], ...
    [readmeFile; gitConfig], figNum);
assert(numel(historyWarnings)==2 && contains(historyWarnings{1}, '2026_12_22'));

%% TEST case: W055 text search, a forbidden text stops the check, a warning text does not
figNum = 20010;
titleString = sprintf('TEST case: W055 text search, forbidden and warning texts');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% The texts are put together from pieces, so that this script does not hold
% them itself. Each forbidden one must stop the check
forbiddenTexts = {cat(2,'cl','c'), cat(2,'clear',' all')};
for ith_text = 1:numel(forbiddenTexts)
    errorMessage = '';
    try
        fcn_INTERNAL_checkTinyRepo('[]', figNum, forbiddenTexts(ith_text));
    catch thisError
        errorMessage = thisError.message;
    end
    assert(contains(errorMessage, sprintf('A "%s" forbidden string was found', forbiddenTexts{ith_text})));
end

% A warning text is reported, and the check goes on to its end
warningText = cat(2,'fig_','num');
lastwarn('');
flagFinished = fcn_INTERNAL_checkTinyRepo('[]', figNum, {[warningText ' = 1;']});
assert(flagFinished);
assert(contains(lastwarn, sprintf('A "%s" string was found', warningText)));

%% TEST case: W076 test results, a failed section is counted and named
% Templates' request W056. The failure is in the first of two test scripts,
% where it used to scroll away while the second one printed
figNum = 20011;
titleString = sprintf('TEST case: W076 test results, a failed section is counted and named');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

failingTest = {fullfile('Functions','script_test_fcn_Tiny_one.m'), ...
    sprintf('%% script_test_fcn_Tiny_one\n%%%% Good section\nassert(fcn_Tiny_one(2)==2);\n%%%% Bad section\nassert(fcn_Tiny_one(2)==3);\n')};
[flagFinished, ~, ~, testResults, printedText] = fcn_INTERNAL_checkTinyRepo('[]', figNum, {}, [fcn_INTERNAL_secondFunctionFiles; failingTest]);

% Check variable values. The check still runs to its end, without an error
assert(flagFinished);
assert(isequal([testResults.Passed], [true false true]));
assert(contains(testResults(2).Name, 'script_test_fcn_Tiny_one'));
% The summary comes after everything else, and names the failed section
summaryText = extractAfter(printedText, 'TEST RESULTS:');
assert(contains(summaryText, '3 test sections run, 2 passed, 1 did not pass'));
assert(contains(summaryText, testResults(2).Name));
assert(~contains(summaryText, testResults(1).Name) && ~contains(summaryText, testResults(3).Name));

%% TEST case: W076 test results, all sections pass
figNum = 20012;
titleString = sprintf('TEST case: W076 test results, all sections pass');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

[~, ~, ~, testResults, printedText] = fcn_INTERNAL_checkTinyRepo('[]', figNum, {}, fcn_INTERNAL_secondFunctionFiles);

% Check variable values
assert(numel(testResults)==2 && all([testResults.Passed]));
summaryText = extractAfter(printedText, 'TEST RESULTS:');
assert(contains(summaryText, '2 test sections run, 2 passed, 0 did not pass'));
assert(~contains(summaryText, 'script_test_'));

%% TEST case: W076 test results, a repo with no test scripts
% Nothing was tested, so the summary must not read as a pass
figNum = 20013;
titleString = sprintf('TEST case: W076 test results, a repo with no test scripts');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

noTest = {fullfile('Functions','script_test_fcn_Tiny_one.m'), []};
[flagFinished, ~, ~, testResults, printedText] = fcn_INTERNAL_checkTinyRepo('[]', figNum, {}, noTest);

% Check variable values
assert(flagFinished);
assert(isempty(testResults) && isempty([testResults.Passed]));
summaryText = extractAfter(printedText, 'TEST RESULTS:');
assert(contains(summaryText, 'no test sections were run'));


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

% (No fast-mode cases yet. Commented-out cases copied from another
% library's tests were taken out, 2026_12_13, W060.)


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

%% fcn_INTERNAL_historyEntry
function entryText = fcn_INTERNAL_historyEntry(dateText, numLines)
% One made-up entry of a revision history: its date line, numLines lines
% of notes, and the empty comment line that ends it
entryText = [sprintf('%% %s by A Person, person@example.com\n', dateText), ...
    repmat(sprintf('%% - a note\n'), 1, numLines), sprintf('%%\n')];
end % Ends fcn_INTERNAL_historyEntry

%% fcn_INTERNAL_checkTinyHistory
function historyWarnings = fcn_INTERNAL_checkTinyHistory(historyText, extraFiles, figNum)
% Runs the release check on the tiny made-up repo with this text as its
% demo's revision history, and returns the check's history warnings
demoText = [sprintf('%% script_demo_Tiny\n\n%% REVISION HISTORY:\n%%\n'), historyText, ...
    sprintf('\n%% TO-DO:\n%% 2020_01_01 not history\n%% MATLABFLAG_TINY_FLAG_CHECK_INPUTS MATLABFLAG_TINY_FLAG_DO_DEBUG\n')];
[~, ~, historyWarnings] = fcn_INTERNAL_checkTinyRepo('[]', figNum, {}, [{'script_demo_Tiny.m', demoText}; extraFiles]);
end % Ends fcn_INTERNAL_checkTinyHistory

%% fcn_INTERNAL_secondFunctionFiles
function extraFiles = fcn_INTERNAL_secondFunctionFiles
% A second function for the tiny made-up repo, and its test script, which
% passes: one row per file, {path in the repo, text}
extraFiles = { ...
    fullfile('Functions','fcn_Tiny_two.m'), ...
    sprintf('function y = fcn_Tiny_two(x)\n%% REVISION HISTORY:\n%% TO-DO:\n%% MATLABFLAG_TINY_FLAG_CHECK_INPUTS MATLABFLAG_TINY_FLAG_DO_DEBUG\ny = 2*x;\nend\n'); ...
    fullfile('Functions','script_test_fcn_Tiny_two.m'), ...
    sprintf('%% script_test_fcn_Tiny_two\n%%%% Test 1\nassert(fcn_Tiny_two(2)==4);\n')};
end % Ends fcn_INTERNAL_secondFunctionFiles

%% fcn_INTERNAL_checkTinyRepo
function [flagFinished, dependencyWarnings, historyWarnings, testResults, printedText] = fcn_INTERNAL_checkTinyRepo(dependencyText, figNum, codeLines, extraFiles)
% Makes a tiny made-up repo, Tiny, in tempdir (a demo, a README, one
% function, its test script, and a dependencies.json holding
% dependencyText), runs the release check on it, and removes it. Returns
% true when the check ran to its end, the check's two lists of warnings, its
% test results and, only when asked for, the text it printed.
% The current folder and the path are put back even if the check errors.
%   codeLines: lines of code put into the function, where they are read by
%   the check but never run. Default: one call of fcn_Other_go.
%   extraFiles: more files to make, one per row: {path in the repo, text}.
%   A file already made is replaced, or removed when its text is [].
if nargin < 3
    codeLines = {'y = fcn_Other_go(x);'};
end
if nargin < 4
    extraFiles = cell(0,2);
end
tinyRoot = fullfile(tempdir, sprintf('testRepoForRelease_tinyRepo_%.0f', figNum));
if isfolder(tinyRoot)
    rmdir(tinyRoot, 's');
end
mkdir(fullfile(tinyRoot,'Functions'));
fcn_INTERNAL_writeText(fullfile(tinyRoot,'dependencies.json'), dependencyText);
fcn_INTERNAL_writeText(fullfile(tinyRoot,'README.md'), '# Tiny');
fcn_INTERNAL_writeText(fullfile(tinyRoot,'script_demo_Tiny.m'), ...
    sprintf('%% script_demo_Tiny\n%% REVISION HISTORY:\n%% TO-DO:\n%% MATLABFLAG_TINY_FLAG_CHECK_INPUTS MATLABFLAG_TINY_FLAG_DO_DEBUG\n'));
fcn_INTERNAL_writeText(fullfile(tinyRoot,'Functions','fcn_Tiny_one.m'), ...
    [sprintf(['function y = fcn_Tiny_one(x)\n%% fcn_Tiny_one\n%% REVISION HISTORY:\n%% TO-DO:\n' ...
    '%% MATLABFLAG_TINY_FLAG_CHECK_INPUTS MATLABFLAG_TINY_FLAG_DO_DEBUG\n' ...
    'y = x;\nif x < 0 %% never true in the test\n']), ...
    strjoin(reshape(codeLines, 1, []), newline), newline, 'end', newline, 'end', newline]);
fcn_INTERNAL_writeText(fullfile(tinyRoot,'Functions','script_test_fcn_Tiny_one.m'), ...
    sprintf('%% script_test_fcn_Tiny_one\n%%%% Test 1\nassert(fcn_Tiny_one(2)==2);\n'));
for ith_file = 1:size(extraFiles,1)
    thisFile = fullfile(tinyRoot, extraFiles{ith_file,1});
    if isnumeric(extraFiles{ith_file,2})
        delete(thisFile);
        continue
    end
    if ~isfolder(fileparts(thisFile))
        mkdir(fileparts(thisFile));
    end
    fcn_INTERNAL_writeText(thisFile, extraFiles{ith_file,2});
end

oldFolder = cd(tinyRoot);
addpath(fullfile(tinyRoot,'Functions'));
cleanupObj = onCleanup(@() fcn_INTERNAL_removeTinyRepo(oldFolder, tinyRoot));

% An error in the check stops here, before flagFinished is set
if nargout < 5
    [dependencyWarnings, historyWarnings, testResults] = fcn_DebugTools_testRepoForRelease('_Tiny_', []);
else
    [printedText, dependencyWarnings, historyWarnings, testResults] = ...
        evalc('fcn_DebugTools_testRepoForRelease(''_Tiny_'', [])');
    fprintf(1, '%s', printedText);
end
flagFinished = true;
end % Ends fcn_INTERNAL_checkTinyRepo

%% fcn_INTERNAL_writeText
function fcn_INTERNAL_writeText(fileName, textToWrite)
fid = fopen(fileName, 'w');
fprintf(fid, '%s', textToWrite);
fclose(fid);
end % Ends fcn_INTERNAL_writeText

%% fcn_INTERNAL_removeTinyRepo
function fcn_INTERNAL_removeTinyRepo(oldFolder, tinyRoot)
cd(oldFolder);
rmpath(fullfile(tinyRoot,'Functions'));
if isfolder(tinyRoot)
    rmdir(tinyRoot, 's');
end
end % Ends fcn_INTERNAL_removeTinyRepo

