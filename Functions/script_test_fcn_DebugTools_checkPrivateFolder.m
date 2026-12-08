% script_test_fcn_DebugTools_checkPrivateFolder.m
% tests fcn_DebugTools_checkPrivateFolder.m: before a script writes private
% output, git itself must say the folder is ignored and holds no tracked
% file, and the repo's CLAUDE.md must list it under "## Never open"
% (kit W037, DebugTools W028; global rule "Verify, don't trust").
%
% HOW TO RUN: from the DebugTools root, after the demo's path setup:
%     script_test_fcn_DebugTools_checkPrivateFolder
% It takes a few seconds and needs git on the system path. Every case ends
% with an assert, so the script stops at the first failure; reaching the
% last line means every case passed.
%
% DEPARTURES FROM THE TEMPLATE, ON PURPOSE (kept from the Kit's copy):
%   - No "close all" and no figures: the function prints, never plots.
%   - Every TEST case's work runs inside a local function, so it leaves no
%     variables in the workspace. The DEMO case does not: it shows the call
%     in the open, as a student would write it (L018).
%   - Each case builds its own throwaway git repository under tempdir.
%     The commit identity is set by environment variables for this test
%     only and put back afterward; no git config is changed. The
%     throwaway repositories are removed at the end (if Windows refuses,
%     they are left in tempdir, which Windows clears, and a note says so).
%
% IVSG template: test script v1.0 (2026-11-29)

% REVISION HISTORY:
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - first write of the code, as script_test_fcn_Kit_checkPrivateFolder
%   % (kit W037, Q211 A).
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_checkPrivateFolder
%   % * Carried into DebugTools (W028, REQ__Kit_W037): DebugTools names
%   %   % and error identifiers
%   % * New TEST 20009: a Never-open note in brackets is not read as a path
%   % * The throwaway repositories are removed at the end
%   % * DEMO 10001 written out in the open instead of inside a local
%   %   % function, so the call is visible (Sean Brennan, 11:51 AM, L018)
%   % * New TEST 20010: FigNum as Name=Value, 'Name',value and any case
%   %   % give the same result (W033, L016)
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_checkPrivateFolder (W027 e)
%   % * Added the "IVSG template: test script v1.0" line, as in the
%   %   % template's example files. No change to the code

% TO-DO:
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu
% - (none yet)


%% Set up the workspace
% (no "close all": see DEPARTURES above)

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

%% DEMO case: a folder that is ignored, untracked and on the Never-open list is safe
figNum = 10001;
fprintf(1,'Figure %.0f: DEMO case: a folder that is ignored, untracked and on the Never-open list is safe\n', figNum);

% For automatic testing only: make a throwaway git repo whose .gitignore
% and CLAUDE.md "Never open" list both name the folder PrivateOutput. In
% your own repo, outputFolder is simply the folder you will write to.
repoRoot = fcn_INTERNAL_makeRepo(figNum, {'PrivateOutput/'}, {'PrivateOutput'});
outputFolder = fullfile(repoRoot, 'PrivateOutput');
mkdir(outputFolder);

[isSafe, problems] = fcn_DebugTools_checkPrivateFolder(outputFolder, FigNum=figNum);

% Check variable types, sizes and values
assert(islogical(isSafe) && isscalar(isSafe));
assert(iscell(problems) && isempty(problems));
assert(isSafe);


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

%% TEST case: a folder git does not ignore is not safe
fcn_INTERNAL_testNotIgnored(20001);

%% TEST case: a folder missing from the Never-open list is not safe
fcn_INTERNAL_testNotListed(20002);

%% TEST case: a folder made later (not on disk yet) is checked the same way
fcn_INTERNAL_testFolderNotMadeYet(20003);

%% TEST case: a tracked file inside an ignored folder is not safe
fcn_INTERNAL_testTrackedFileInside(20004);

%% TEST case: a subfolder of a listed, ignored folder is safe; "/**" in the list counts
fcn_INTERNAL_testSubfolderAndStarForm(20005);

%% TEST case: an ignore rule for some files only (*.csv) does not make the folder safe
fcn_INTERNAL_testPartialIgnore(20006);

%% TEST case: a folder outside any git repository is safe (git cannot commit it)
fcn_INTERNAL_testOutsideRepo(20007);

%% TEST case: called with no outputs, an unsafe folder stops the script with an error
fcn_INTERNAL_testGuardLineErrors(20008);

%% TEST case: a Never-open note in brackets, "- (none so far: ...)", is not read as a path
fcn_INTERNAL_testBracketNoteSkipped(20009);

%% TEST case: FigNum as Name=Value, as 'Name',value, and in any case, gives the same result
fcn_INTERNAL_testOptionForms(20010);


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

%% Basic fast mode - NO FIGURE, FAST MODE
fcn_INTERNAL_fastModeSameResult(80001);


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

%% Clean up the throwaway repositories
fcn_INTERNAL_removeTestRoot();

%% Fail conditions
if 1==0

    %% Fails because folderPath is empty
    fcn_DebugTools_checkPrivateFolder('');

    %% Fails because folderPath is a number
    fcn_DebugTools_checkPrivateFolder(3);

end

fprintf(1,'\nscript_test_fcn_DebugTools_checkPrivateFolder: ALL CASES PASSED.\n\n');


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

%% fcn_INTERNAL_testNotIgnored
function fcn_INTERNAL_testNotIgnored(figNum)
fcn_INTERNAL_printCaseTitle(figNum, 'TEST case: a folder git does not ignore is not safe');
repoRoot = fcn_INTERNAL_makeRepo(figNum, {}, {'PrivateOutput'});   % the .gitignore line was "lost"
outputFolder = fullfile(repoRoot, 'PrivateOutput');
mkdir(outputFolder);
[isSafe, problems] = fcn_DebugTools_checkPrivateFolder(outputFolder, FigNum=figNum);
assert(~isSafe);
assert(isscalar(problems) && contains(problems{1}, 'does NOT ignore'));
end % Ends fcn_INTERNAL_testNotIgnored

%% fcn_INTERNAL_testNotListed
function fcn_INTERNAL_testNotListed(figNum)
fcn_INTERNAL_printCaseTitle(figNum, 'TEST case: a folder missing from the Never-open list is not safe');
repoRoot = fcn_INTERNAL_makeRepo(figNum, {'PrivateOutput/'}, {});
outputFolder = fullfile(repoRoot, 'PrivateOutput');
mkdir(outputFolder);
[isSafe, problems] = fcn_DebugTools_checkPrivateFolder(outputFolder, FigNum=figNum);
assert(~isSafe);
assert(isscalar(problems) && contains(problems{1}, 'Never open'));
end % Ends fcn_INTERNAL_testNotListed

%% fcn_INTERNAL_testFolderNotMadeYet
function fcn_INTERNAL_testFolderNotMadeYet(figNum)
fcn_INTERNAL_printCaseTitle(figNum, 'TEST case: a folder made later (not on disk yet) is checked the same way');
repoRoot = fcn_INTERNAL_makeRepo(figNum, {'PrivateOutput/'}, {'PrivateOutput'});
outputFolder = fullfile(repoRoot, 'PrivateOutput', 'Run1');   % neither folder exists yet
assert(~isfolder(fullfile(repoRoot, 'PrivateOutput')));
[isSafe, problems] = fcn_DebugTools_checkPrivateFolder(outputFolder, FigNum=figNum);
assert(isSafe, 'A not-yet-made folder under an ignored, listed folder should be safe: %s', strjoin(problems, '; '));

repoRoot = fcn_INTERNAL_makeRepo(figNum, {}, {'PrivateOutput'});
[isSafe, ~] = fcn_DebugTools_checkPrivateFolder(fullfile(repoRoot, 'PrivateOutput'), FigNum=figNum);
assert(~isSafe, 'A not-yet-made folder that git does not ignore must not be safe.');
end % Ends fcn_INTERNAL_testFolderNotMadeYet

%% fcn_INTERNAL_testTrackedFileInside
function fcn_INTERNAL_testTrackedFileInside(figNum)
fcn_INTERNAL_printCaseTitle(figNum, 'TEST case: a tracked file inside an ignored folder is not safe');
% A file committed BEFORE the folder was ignored stays tracked
repoRoot = fcn_INTERNAL_makeRepo(figNum, {}, {'PrivateOutput'});
outputFolder = fullfile(repoRoot, 'PrivateOutput');
mkdir(outputFolder);
fcn_INTERNAL_writeText(fullfile(outputFolder, 'old.txt'), 'committed by mistake');
fcn_INTERNAL_git(repoRoot, 'add -A');
fcn_INTERNAL_git(repoRoot, 'commit -q -m tracked');
fcn_INTERNAL_writeText(fullfile(repoRoot, '.gitignore'), 'PrivateOutput/');
[isSafe, problems] = fcn_DebugTools_checkPrivateFolder(outputFolder, FigNum=figNum);
assert(~isSafe);
assert(isscalar(problems) && contains(problems{1}, 'already tracked'));
end % Ends fcn_INTERNAL_testTrackedFileInside

%% fcn_INTERNAL_testSubfolderAndStarForm
function fcn_INTERNAL_testSubfolderAndStarForm(figNum)
fcn_INTERNAL_printCaseTitle(figNum, 'TEST case: a subfolder of a listed, ignored folder is safe; "/**" in the list counts');
repoRoot = fcn_INTERNAL_makeRepo(figNum, {'/Data/Private/'}, {'`/Data/Private/**`'});
outputFolder = fullfile(repoRoot, 'Data', 'Private', 'Week10');
mkdir(outputFolder);
[isSafe, problems] = fcn_DebugTools_checkPrivateFolder(outputFolder, FigNum=figNum);
assert(isSafe, 'Expected safe: %s', strjoin(problems, '; '));
% A folder that only starts with the same letters is NOT below it
[isSafe, ~] = fcn_DebugTools_checkPrivateFolder(fullfile(repoRoot, 'Data', 'PrivateNotes'), FigNum=figNum);
assert(~isSafe, 'Data/PrivateNotes is not below Data/Private.');
end % Ends fcn_INTERNAL_testSubfolderAndStarForm

%% fcn_INTERNAL_testPartialIgnore
function fcn_INTERNAL_testPartialIgnore(figNum)
fcn_INTERNAL_printCaseTitle(figNum, 'TEST case: an ignore rule for some files only (*.csv) does not make the folder safe');
repoRoot = fcn_INTERNAL_makeRepo(figNum, {'PrivateOutput/*.csv'}, {'PrivateOutput'});
outputFolder = fullfile(repoRoot, 'PrivateOutput');
mkdir(outputFolder);
[isSafe, problems] = fcn_DebugTools_checkPrivateFolder(outputFolder, FigNum=figNum);
assert(~isSafe);
assert(any(contains(problems, 'does NOT ignore')));
end % Ends fcn_INTERNAL_testPartialIgnore

%% fcn_INTERNAL_testOutsideRepo
function fcn_INTERNAL_testOutsideRepo(figNum)
fcn_INTERNAL_printCaseTitle(figNum, 'TEST case: a folder outside any git repository is safe (git cannot commit it)');
[~, uniqueName] = fileparts(tempname);
plainFolder = fullfile(fcn_INTERNAL_testRoot(), sprintf('plain_%d_%s', figNum, uniqueName));
mkdir(plainFolder);
[status, ~] = system(sprintf('git -C "%s" rev-parse --show-toplevel', plainFolder));
if status == 0
    fprintf(1,'  SKIPPED: tempdir is itself inside a git repository on this computer.\n');
    return
end
[isSafe, problems] = fcn_DebugTools_checkPrivateFolder(plainFolder, FigNum=figNum);
assert(isSafe && isempty(problems));
end % Ends fcn_INTERNAL_testOutsideRepo

%% fcn_INTERNAL_testGuardLineErrors
function fcn_INTERNAL_testGuardLineErrors(figNum)
fcn_INTERNAL_printCaseTitle(figNum, 'TEST case: called with no outputs, an unsafe folder stops the script with an error');
repoRoot = fcn_INTERNAL_makeRepo(figNum, {}, {});
didError = false;
try
    fcn_DebugTools_checkPrivateFolder(fullfile(repoRoot, 'PrivateOutput'));
catch err
    didError = strcmp(err.identifier, 'DebugTools:checkPrivateFolder:notSafe');
    fprintf(1,'  the guard line stopped with: %s\n', strtok(err.message, newline));
end
assert(didError, 'Expected the guard line to stop with DebugTools:checkPrivateFolder:notSafe.');
% ... and a safe folder passes the guard line silently
repoRoot = fcn_INTERNAL_makeRepo(figNum, {'PrivateOutput/'}, {'PrivateOutput'});
fcn_DebugTools_checkPrivateFolder(fullfile(repoRoot, 'PrivateOutput'));
end % Ends fcn_INTERNAL_testGuardLineErrors

%% fcn_INTERNAL_testBracketNoteSkipped
function fcn_INTERNAL_testBracketNoteSkipped(figNum)
fcn_INTERNAL_printCaseTitle(figNum, 'TEST case: a Never-open note in brackets, "- (none so far: ...)", is not read as a path');
% The note line reads "- (none so far: private test output)". Read as a
% path, it would list a folder named "(none so far"; it must not.
repoRoot = fcn_INTERNAL_makeRepo(figNum, {'(none so far/'}, {'(none so far'});
outputFolder = fullfile(repoRoot, '(none so far');
mkdir(outputFolder);
[isSafe, problems] = fcn_DebugTools_checkPrivateFolder(outputFolder, FigNum=figNum);
assert(~isSafe);
assert(isscalar(problems) && contains(problems{1}, 'Never open'));
end % Ends fcn_INTERNAL_testBracketNoteSkipped

%% fcn_INTERNAL_testOptionForms
function fcn_INTERNAL_testOptionForms(figNum)
fcn_INTERNAL_printCaseTitle(figNum, 'TEST case: FigNum as Name=Value, as ''Name'',value, and in any case, gives the same result');
% One labeled check per way of writing the option (L016). An unsafe
% folder (not on the Never-open list), so there is a problem to compare.
repoRoot = fcn_INTERNAL_makeRepo(figNum, {'PrivateOutput/'}, {});
outputFolder = fullfile(repoRoot, 'PrivateOutput');
[isSafeNameValue, problemsNameValue] = fcn_DebugTools_checkPrivateFolder(outputFolder, FigNum=figNum);      % Name=Value
[isSafePair,      problemsPair]      = fcn_DebugTools_checkPrivateFolder(outputFolder, 'FigNum', figNum);   % 'Name',value
[isSafeLower,     problemsLower]     = fcn_DebugTools_checkPrivateFolder(outputFolder, fignum=figNum);      % any case
[isSafeFastPair,  problemsFastPair]  = fcn_DebugTools_checkPrivateFolder(outputFolder, 'FigNum', -1);       % fast mode, 'Name',value
assert(~isSafeNameValue && ~isempty(problemsNameValue));
assert(isequal(isSafeNameValue, isSafePair, isSafeLower, isSafeFastPair));
assert(isequal(problemsNameValue, problemsPair, problemsLower, problemsFastPair));
end % Ends fcn_INTERNAL_testOptionForms

%% fcn_INTERNAL_fastModeSameResult
function fcn_INTERNAL_fastModeSameResult(figNum)
fcn_INTERNAL_printCaseTitle(figNum, 'FAST mode, FigNum=-1, gives the same result');
repoRoot = fcn_INTERNAL_makeRepo(figNum, {'PrivateOutput/'}, {});
outputFolder = fullfile(repoRoot, 'PrivateOutput');
[isSafeNormal, problemsNormal] = fcn_DebugTools_checkPrivateFolder(outputFolder);
[isSafeFast,   problemsFast]   = fcn_DebugTools_checkPrivateFolder(outputFolder, FigNum=-1);
assert(isequal(isSafeNormal, isSafeFast) && isequal(problemsNormal, problemsFast), 'Fast mode gave a different result.');
end % Ends fcn_INTERNAL_fastModeSameResult

%% fcn_INTERNAL_makeRepo
function repoRoot = fcn_INTERNAL_makeRepo(figNum, ignoreLines, neverOpenLines)
% A throwaway git repository with one commit: a .gitignore with
% ignoreLines, and a CLAUDE.md whose "## Never open" section lists
% neverOpenLines (plus the template's placeholder line, which must be
% skipped).
[~, uniqueName] = fileparts(tempname);   % a fresh name every call
repoRoot = fullfile(fcn_INTERNAL_testRoot(), sprintf('repo_%d_%s', figNum, uniqueName));
mkdir(repoRoot);
fcn_INTERNAL_writeText(fullfile(repoRoot, '.gitignore'), strjoin([{'Utilities/'}, ignoreLines], newline));
claudeLines = [{'# Test repo', '', '## Never open', '- <path from the repo root>: <why>'}, ...
    cellfun(@(p) ['- ' p ': private test output'], neverOpenLines, 'UniformOutput', false), ...
    {'', '## Git', '- **Git mode: branch mode**'}];
fcn_INTERNAL_writeText(fullfile(repoRoot, 'CLAUDE.md'), strjoin(claudeLines, newline));
fcn_INTERNAL_git(repoRoot, 'init -q');
fcn_INTERNAL_git(repoRoot, 'add -A');
fcn_INTERNAL_git(repoRoot, 'commit -q -m start');
end % Ends fcn_INTERNAL_makeRepo

%% fcn_INTERNAL_testRoot
function testRoot = fcn_INTERNAL_testRoot()
testRoot = fullfile(tempdir, 'DebugTools_checkPrivateFolder_test');
if ~isfolder(testRoot)
    mkdir(testRoot);
end
end % Ends fcn_INTERNAL_testRoot

%% fcn_INTERNAL_removeTestRoot
function fcn_INTERNAL_removeTestRoot()
% Removes the throwaway repositories this script made. Git marks some of
% its own files read-only, which can stop the removal on Windows; then
% the folder is left in tempdir and a note says so.
testRoot = fullfile(tempdir, 'DebugTools_checkPrivateFolder_test');
if isfolder(testRoot)
    [isRemoved, removeMessage] = rmdir(testRoot, 's');
    if ~isRemoved
        fprintf(1,'  note: the test repositories were left in %s (%s)\n', testRoot, removeMessage);
    end
end
end % Ends fcn_INTERNAL_removeTestRoot

%% fcn_INTERNAL_git
function fcn_INTERNAL_git(repoRoot, gitArguments)
% Runs one git command in the throwaway repo. The commit identity comes
% from environment variables set for this call only, then put back.
names = {'GIT_AUTHOR_NAME','GIT_AUTHOR_EMAIL','GIT_COMMITTER_NAME','GIT_COMMITTER_EMAIL'};
values = {'DebugTools test','debugtools-test@example.invalid','DebugTools test','debugtools-test@example.invalid'};
oldValues = cellfun(@getenv, names, 'UniformOutput', false);
cleanupEnv = onCleanup(@() cellfun(@setenv, names, oldValues));
cellfun(@setenv, names, values);
[status, output] = system(sprintf('git -C "%s" %s', repoRoot, gitArguments));
assert(status==0, 'git %s failed in the test repo: %s', gitArguments, output);
end % Ends fcn_INTERNAL_git

%% fcn_INTERNAL_writeText
function fcn_INTERNAL_writeText(fileName, textToWrite)
fid = fopen(fileName, 'w');
fprintf(fid, '%s\n', textToWrite);
fclose(fid);
end % Ends fcn_INTERNAL_writeText

%% fcn_INTERNAL_printCaseTitle
function fcn_INTERNAL_printCaseTitle(figNum, titleString)
fprintf(1,'Figure %.0f: %s\n', figNum, titleString);
end % Ends fcn_INTERNAL_printCaseTitle
