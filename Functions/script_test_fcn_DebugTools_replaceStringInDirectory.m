%% script_test_fcn_DebugTools_replaceStringInDirectory
% Tests: fcn_DebugTools_replaceStringInDirectory
% Every case works on made-up files in a folder under tempdir (never on
% the repo's own files), and every Y/N answer is scripted in
% MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES (W025), so no case needs a person.
%
% IVSG template: test script v1.0 (2026-11-29)

% REVISION HISTORY:
% 2025_11_20 by S. Brennan
% - Formatted revision lists to Markdown format
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Rewritten in the standard DEMO/TEST/FAST form (W025). The old cases
%   % changed this test script itself and were all turned off
%   % (if 1==0); the new ones change made-up files in tempdir, answer the
%   % Y/N questions from a scripted list, and check each file's text.
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_replaceStringInDirectory (L018)
%   % * DEMO 10001: each input explained in a comment; the check reads
%   %   % the files with readlines, in the open, not through a helper
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_replaceStringInDirectory (W027 e)
%   % * Added the "IVSG template: test script v1.0" line, as in the
%   %   % template's example files. No change to the code

% TO-DO:
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - (none open)

%% Set up the workspace
close all

% Keep whatever list was set before this script, and start with none
responsesBeforeTest = getenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES');
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');

% A folder of made-up files, made fresh for each case
testFolder = fullfile(tempdir, 'DebugTools_replaceStringInDirectory_test');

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

%% DEMO case: replace a word in every file whose name matches, no questions
figNum = 10001;
fprintf(1,'Figure %.0f: DEMO case: replace a word, no questions asked\n', figNum);

% For automatic testing only: a folder with two made-up files, each
% holding the word oldName
fcn_INTERNAL_makeFiles(testFolder, {'sample_a.m', 'other.m'}, {"x = oldName;", "y = oldName;"});

% In every file whose name contains 'sample', replace oldName with
% newName; the 0 means commented lines are changed too
fcn_DebugTools_replaceStringInDirectory(testFolder, 'oldName', 'newName', 'sample', 0);

% Check: sample_a.m changed, other.m did not
assert(strcmp(readlines(fullfile(testFolder, 'sample_a.m'), 'EmptyLineRule','skip'), "x = newName;"));
assert(strcmp(readlines(fullfile(testFolder, 'other.m'), 'EmptyLineRule','skip'), "y = oldName;"), 'A file whose name does not match must not change');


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

%% TEST case: with figNum given, each file is confirmed; Y changes it, N keeps it
figNum = 20001;
fprintf(1,'Figure %.0f: TEST case: Y changes the first file, N keeps the second\n', figNum);

fcn_INTERNAL_makeFiles(testFolder, {'sample_a.m', 'sample_b.m'}, {"x = oldName;", "y = oldName;"});
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','y|n');
fcn_DebugTools_replaceStringInDirectory(testFolder, 'oldName', 'newName', 'sample', 0, figNum);
listLeft = getenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES');
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');

assert(strcmp(fcn_INTERNAL_readText(testFolder, 'sample_a.m'), "x = newName;"));
assert(strcmp(fcn_INTERNAL_readText(testFolder, 'sample_b.m'), "y = oldName;"));
assert(strcmp(listLeft, '<no scripted answers left>'), 'One question per changed file');

%% TEST case: Enter keeps the file, and a wrong answer is asked again
figNum = 20002;
fprintf(1,'Figure %.0f: TEST case: Enter keeps the file; a wrong answer is asked again\n', figNum);

fcn_INTERNAL_makeFiles(testFolder, {'sample_a.m', 'sample_b.m'}, {"x = oldName;", "y = oldName;"});
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','|perhaps|Y');
fcn_DebugTools_replaceStringInDirectory(testFolder, 'oldName', 'newName', 'sample', 0, figNum);
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');

assert(strcmp(fcn_INTERNAL_readText(testFolder, 'sample_a.m'), "x = oldName;"), 'Enter means N');
assert(strcmp(fcn_INTERNAL_readText(testFolder, 'sample_b.m'), "y = newName;"));

%% TEST case: commented lines are skipped when asked
figNum = 20003;
fprintf(1,'Figure %.0f: TEST case: flagSkipCommentedLines = 1 leaves commented lines alone\n', figNum);

fcn_INTERNAL_makeFiles(testFolder, {'sample_a.m'}, {["% oldName in a comment"; "x = oldName;"]});
fcn_DebugTools_replaceStringInDirectory(testFolder, 'oldName', 'newName', 'sample', 1);

assert(isequal(fcn_INTERNAL_readText(testFolder, 'sample_a.m'), ["% oldName in a comment"; "x = newName;"]));

% And with the flag off, both lines change
fcn_DebugTools_replaceStringInDirectory(testFolder, 'oldName', 'newName', 'sample', 0);
assert(isequal(fcn_INTERNAL_readText(testFolder, 'sample_a.m'), ["% newName in a comment"; "x = newName;"]));

%% TEST case: a file with nothing to change is not asked about
figNum = 20004;
fprintf(1,'Figure %.0f: TEST case: no question for a file with nothing to change\n', figNum);

fcn_INTERNAL_makeFiles(testFolder, {'sample_a.m', 'sample_b.m'}, {"x = 1;", "y = oldName;"});
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','y');
fcn_DebugTools_replaceStringInDirectory(testFolder, 'oldName', 'newName', 'sample', 0, figNum);
listLeft = getenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES');
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');

assert(strcmp(fcn_INTERNAL_readText(testFolder, 'sample_a.m'), "x = 1;"));
assert(strcmp(fcn_INTERNAL_readText(testFolder, 'sample_b.m'), "y = newName;"));
assert(strcmp(listLeft, '<no scripted answers left>'));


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

%% Basic example - FAST MODE (figNum = -1): no questions
figNum = 80001;
fprintf(1,'Figure %.0f: FAST mode: figNum = -1, no questions\n', figNum);

fcn_INTERNAL_makeFiles(testFolder, {'sample_a.m'}, {"x = oldName;"});
fcn_DebugTools_replaceStringInDirectory(testFolder, 'oldName', 'newName', 'sample', 0, -1);
assert(strcmp(fcn_INTERNAL_readText(testFolder, 'sample_a.m'), "x = newName;"));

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
    %% Here's how it is typically used in a folder (changes real files!)
    fcn_DebugTools_replaceStringInDirectory(pwd, '_BOUNDASTAR_', '_BOUNDEDASTAR_', (''), (-1));
end

%% Clean up: the made-up folder, and the list set before this script
if isfolder(testFolder)
    rmdir(testFolder, 's');
end
assert(~isfolder(testFolder), 'The test folder should be gone');
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES', responsesBeforeTest);
fprintf(1,'script_test_fcn_DebugTools_replaceStringInDirectory: ALL CASES PASSED\n');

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

%% fcn_INTERNAL_makeFiles
function fcn_INTERNAL_makeFiles(testFolder, fileNames, fileTexts)
% Empties the test folder (made under tempdir by this script) and writes
% each made-up file, one string array of lines per file
if isfolder(testFolder)
    rmdir(testFolder, 's');
end
mkdir(testFolder);
for ith = 1:numel(fileNames)
    writelines(fileTexts{ith}, fullfile(testFolder, fileNames{ith}));
end
end % Ends fcn_INTERNAL_makeFiles

%% fcn_INTERNAL_readText
function fileText = fcn_INTERNAL_readText(testFolder, fileName)
% The file's lines as a string array, without the empty line that
% readlines gives for the final newline
fileText = readlines(fullfile(testFolder, fileName));
if ~isempty(fileText) && strlength(fileText(end)) == 0
    fileText = fileText(1:end-1);
end
end % Ends fcn_INTERNAL_readText
