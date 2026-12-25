% script_test_fcn_DebugTools_menuManageSelections.m
% Tests fcn_DebugTools_menuManageSelections, the text menu. Every case
% gives the menu its answers in advance (scripted answers, in the
% environment variable MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES), so the whole
% script runs with no person, also under matlab -batch. To try a menu by
% hand, run DEMO 10001's lines without its setenv line: the menu then
% waits for typing.
%
% Written on 2026_01_12 by S. Brennan.
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: test script v1.0 (2026-11-29)

% REVISION HISTORY:
%
% 2026_01_12 by Sean Brennan, sbrennan@psu.edu
% - First write of the code using the Laps repo as a starter: a homework
%   menu and a quiz menu, both answered by a person
%
% 2026_12_06 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_menuManageSelections (W022)
%   % * The two menus are now built by local functions and answered by
%   %   % scripted answers, so they run with no person (DEMOs 10001-10002)
%   % * New TESTs 20001-20009: the old 's' submit check, IsSubmit on
%   %   % another line, IsDefaultWhenDone, running out of answers, no Data
%   %   % file and no change of folder, too many bad choices, the -batch
%   %   % error, pause put back; FAST 80001
%
% 2026_12_07 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_menuManageSelections (W023)
%   % * DEMO 10003: a quiz with header lines and question breaks
%   % * New TESTs 20010-20016: MenuHeader, a blank-gap break, a break in
%   %   % the question column, a full-width break, grading unchanged,
%   %   % breaks on the first and last lines, mistakes in the new fields;
%   %   % FAST 80002
%   % * The layout tests check the menu's third output, screens (every
%   %   % screen shown, as plain text), so they run the same way in the
%   %   % desktop and under matlab -batch, with nothing skipped (B009)
%   % * New TEST 20017: '%' and '\' print as typed; screens holds every
%   %   % screen shown
%
% 2026_12_07 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_menuManageSelections (L013)
%   % * TEST 20009 ends with 'clear pauseCleanup' again (a stray edit in
%   %   % release DebugTools_2026_12_07 made it 'scriclear pauseCleanup',
%   %   % which stopped the script there)
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_menuManageSelections (L018)
%   % * DEMOs rewritten so a student sees the whole thing: DEMO 10001
%   %   % builds a two-question menu line by line and calls the function
%   %   % directly; DEMO 10002 adds a header and breaks to it. The scripted
%   %   % answers are one commented line before each call.
%   % * The graded quiz and the four-question homework menu (the old DEMOs)
%   %   % are now TESTs 20018 and 20019
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_menuManageSelections
%   % * TESTs 20020-20021 (W026, L016): FID in every form gives the same
%   %   % answers and screens; wrong calls
%   % * TEST 20022 (W031, D078): code strings see the answers as answers
%   %   % and as responses, with the same value
%   % * The examples' tag field is ProblemTagString (was Name), and the
%   %   % grade line's variable is submissionCodeString (was
%   %   % studentNumberString): the menu reads neither, so the caller picks
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_menuManageSelections (W027 e)
%   % * Added the "IVSG template: test script v1.0" line, as in the
%   %   % template's example files. No change to the code
%
% 2026_12_12 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_menuManageSelections (W051)
%   % * TEST 20023: which screens ClearScreen clears, in every form of the
%   %   % option, and the error for a value that is not one of the three
%
% 2026_12_22 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_menuManageSelections (W068, VDCore's
%   request W005)
%   % * TEST 20024: the "really submit?" question starts on its own line

% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Every section now sets the variables it uses, so it also passes when the
%   % release check runs it on its own (W077). No check changed

% TO-DO:
%
% 2026_12_06 by Sean Brennan, sbrennan@psu.edu
% - (none yet)

%% Set up the workspace
close all

%% Code demos start here
%   _____                              _____  _             _
%  |  __ \                            / ____|| |           | |
%  | |  | |  ___  _ __ ___    ___   | (___  | |_  __ _  _ __| |_
%  | |  | | / _ \| '_ ` _ \  / _ \   \___ \ | __|/ _` || '__| __|
%  | |__| ||  __/| | | | | || (_) |  ____) || |_| (_| || |  | |_
%  |_____/  \___||_| |_| |_| \___/  |_____/  \__|\__,_||_|   \__|
%
% Figures in DEMO range 1XXXX (no figures are made by this function)

%% DEMO case: a menu of two questions and a quit line
figNum = 10001;
fprintf(1,'\n\nDEMO %d: a menu of two questions and a quit line\n', figNum);

% Each element of selections is one menu line.
% Line 1: a question whose answer is a whole number
selections = struct;
selections(1).MenuChar = '1';                           % typed to pick this line
selections(1).ProblemTagString = 'FavoriteNumber';      % a short tag for the line (any field name: the menu does not read it)
selections(1).Text = ') What is your favorite integer?'; % shown in the menu
selections(1).AnswerDefault = '-missing-';              % shown until answered
selections(1).AnswerType = '1column_of_integers';       % how the answer is checked
selections(1).AnswerConversionFunction = 'str2double';  % typed text to a number
selections(1).AnswerTypeOptions = [1 1];
selections(1).AnswerPrintFormat = '%.0f';               % how the answer is shown
selections(1).FunctionMore = '';                        % nothing extra to explain
selections(1).FunctionMoreInputs = [];
selections(1).FunctionSubmission = '[answers, numBadOptionInputs, flag_exitMain] = fcn_INTERNAL_enterData(answers, selections, selectedOptionCharacters, numBadOptionInputs)'; % asks for the answer
selections(1).FunctionSubmissionOptions = {'.'};
selections(1).isAllowableMenuOption = true;
selections(1).AssignmentString = 'menuDemo';            % name the answers are saved under

% Line 2: a question whose answer is text (a copy of line 1, changed)
selections(2) = selections(1);
selections(2).MenuChar = '2';
selections(2).ProblemTagString = 'YourName';
selections(2).Text = ') What is your name?';
selections(2).AnswerType = '_of_char_strings';
selections(2).AnswerConversionFunction = '';
selections(2).AnswerTypeOptions = [];
selections(2).AnswerPrintFormat = '%s';

% Line 3: quit (picking it runs the code in FunctionSubmission)
selections(3) = selections(1);
selections(3).MenuChar = 'q';
selections(3).ProblemTagString = 'Quit';
selections(3).Text = '(Q)uit this menu.';
selections(3).AnswerDefault = ' ';
selections(3).FunctionSubmission = 'flag_exitMain = 1;';

% For automatic testing only: these answers are used as if typed (pick 1,
% type 7; pick 2, type Arthur; pick q). Skip this line to type them yourself.
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','1|7|2|Arthur|q');

answers = fcn_DebugTools_menuManageSelections(selections, 1);

setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');   % back to normal: a person types

% Check the answers
assert(isequal(answers(1:2), {'7'; 'Arthur'}));

%% DEMO case: the same menu with header lines and question breaks
figNum = 10002;
fprintf(1,'\n\nDEMO %d: the same menu with header lines and question breaks\n', figNum);

% The menu of DEMO 10001 (each field is explained there)
selections = struct;
selections(1).MenuChar = '1';
selections(1).ProblemTagString = 'FavoriteNumber';
selections(1).Text = ') What is your favorite integer?';
selections(1).AnswerDefault = '-missing-';
selections(1).AnswerType = '1column_of_integers';
selections(1).AnswerConversionFunction = 'str2double';
selections(1).AnswerTypeOptions = [1 1];
selections(1).AnswerPrintFormat = '%.0f';
selections(1).FunctionMore = '';
selections(1).FunctionMoreInputs = [];
selections(1).FunctionSubmission = '[answers, numBadOptionInputs, flag_exitMain] = fcn_INTERNAL_enterData(answers, selections, selectedOptionCharacters, numBadOptionInputs)';
selections(1).FunctionSubmissionOptions = {'.'};
selections(1).isAllowableMenuOption = true;
selections(1).AssignmentString = 'menuDemo';

selections(2) = selections(1);
selections(2).MenuChar = '2';
selections(2).ProblemTagString = 'YourName';
selections(2).Text = ') What is your name?';
selections(2).AnswerType = '_of_char_strings';
selections(2).AnswerConversionFunction = '';
selections(2).AnswerTypeOptions = [];
selections(2).AnswerPrintFormat = '%s';

selections(3) = selections(1);
selections(3).MenuChar = 'q';
selections(3).ProblemTagString = 'Quit';
selections(3).Text = '(Q)uit this menu.';
selections(3).AnswerDefault = ' ';
selections(3).FunctionSubmission = 'flag_exitMain = 1;';

% Lines above the table: one entry per line ('' is a blank line)
selections(1).MenuHeader = {'Week 1 Homework: a warm-up', ...
	'Answer both questions, then pick q to quit.'};
% Instructions before question 2, wrapped in the question column
selections(2).BreakBefore = 'For the next question, give your full name:';
selections(2).BreakWrap = 'question';   % or 'full': across the whole table
% A blank gap that sets the quit line apart
selections(3).BreakBefore = true;

% For automatic testing only: quit at once, as if q were typed
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','q');

answers = fcn_DebugTools_menuManageSelections(selections, 1);

setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');   % back to normal: a person types

% Check the answers: none given
assert(all(cellfun(@isempty, answers(1:2))));

%% Code tests start here
%   _______          _          _____  _             _
%  |__   __|        | |        / ____|| |           | |
%     | |  ___  ___ | |_  ___ | (___  | |_  __ _  _ __| |_
%     | | / _ \/ __|| __|/ __| \___ \ | __|/ _` || '__| __|
%     | ||  __/\__ \| |_ \__ \ ____) || |_| (_| || |  | |_
%     |_| \___||___/ \__||___/|_____/  \__|\__,_||_|   \__|
%
% Figures in TEST range 2XXXX (no figures are made by this function)

%% TEST case: no IsSubmit field, so 's' asks "really submit?" as before
figNum = 20001;
fprintf(1,'\n\nTEST %d: the old behavior: ''s'' with an unanswered question asks first\n', figNum);
selections = fcn_INTERNAL_homeworkSelections('menuTest_oldSubmit');
selections(5).FunctionSubmission = 'answers{5} = ''SUBMITTED'';';  % (not the file-saving submit)
assert(~isfield(selections, 'IsSubmit'));
% Answer "no": nothing is submitted
answers = fcn_INTERNAL_runMenu(selections, '1|7|s|n|q', 1);
assert(~isequal(answers{5}, 'SUBMITTED'), 'Answering n must not submit');
% Answer "yes": submitted
answers = fcn_INTERNAL_runMenu(selections, '1|7|s|y|q', 1);
assert(isequal(answers{5}, 'SUBMITTED'), 'Answering y must submit');

%% TEST case: IsSubmit on 'x', so 's' (start over) no longer asks
figNum = 20002;
fprintf(1,'\n\nTEST %d: IsSubmit marks the submit line; ''s'' runs at once\n', figNum);
selections = fcn_INTERNAL_submitAndStartOverSelections('menuTest_isSubmit', true);
% 1 = 7; s clears every answer at once (if it asked "really submit?", the
% 'x' would be taken as that answer and answer 1 would stay '7'); x asks,
% because question 1 is empty again; n; quit
answers = fcn_INTERNAL_runMenu(selections, '1|7|s|x|n|q', 1);
assert(isempty(answers{1}), '''s'' should have cleared the answers without asking');
assert(~isequal(answers{5}, 'SUBMITTED'), 'Answering n must not submit');

%% TEST case: IsDefaultWhenDone, so Enter quits once all is answered
figNum = 20003;
fprintf(1,'\n\nTEST %d: IsDefaultWhenDone: Enter picks ''q'' once every question has an answer\n', figNum);
selections = fcn_INTERNAL_submitAndStartOverSelections('menuTest_defaultWhenDone', true);
% The last answer is empty: Enter. If the default were still 's', the menu
% would start over and then run out of answers (an error).
answers = fcn_INTERNAL_runMenu(selections, '1|7|2|A|3|B|4|4|', 1);
assert(isequal(answers(1:4), {'7'; 'A'; 'B'; '4'}));

%% TEST case: IsSubmit with no IsDefaultWhenDone: Enter submits once done
figNum = 20004;
fprintf(1,'\n\nTEST %d: with no IsDefaultWhenDone, Enter picks the IsSubmit line\n', figNum);
selections = fcn_INTERNAL_submitAndStartOverSelections('menuTest_defaultIsSubmit', false);
answers = fcn_INTERNAL_runMenu(selections, '1|7|2|A|3|B|4|4||q', 1);
assert(isequal(answers{5}, 'SUBMITTED'), 'Enter should have picked the submit line');

%% TEST case: running out of scripted answers is an error, not a wait
figNum = 20005;
fprintf(1,'\n\nTEST %d: too few scripted answers stops with an error\n', figNum);
selections = fcn_INTERNAL_homeworkSelections('menuTest_outOfAnswers');
errorID = '';
try
	fcn_INTERNAL_runMenu(selections, '1|7', 1);
catch ME
	errorID = ME.identifier;
end
assert(strcmp(errorID, 'DebugTools:menuManageSelections:outOfResponses'), 'Expected the out-of-answers error, got: %s', errorID);

%% TEST case: a scripted run writes no Data file and does not change folder
figNum = 20006;
fprintf(1,'\n\nTEST %d: no saved-answers file, no change of folder\n', figNum);
assignmentString = sprintf('menuTest_noFile_%s', char(datetime('now','Format','HHmmssSSS')));
answersFile = fullfile(pwd, 'Data', ['answersSoFar_' assignmentString '.mat']);
folderBefore = pwd;
selections = fcn_INTERNAL_homeworkSelections(assignmentString);
fcn_INTERNAL_runMenu(selections, '1|7|q', 1);
assert(~isfile(answersFile), 'A scripted run must not save answers to the Data folder');
assert(strcmp(pwd, folderBefore), 'A scripted run must not change the current folder');

%% TEST case: four bad choices in a row end the menu
figNum = 20007;
fprintf(1,'\n\nTEST %d: four unrecognized choices end the menu\n', figNum);
selections = fcn_INTERNAL_homeworkSelections('menuTest_badChoices');
answers = fcn_INTERNAL_runMenu(selections, 'z|z|z|z', 1);
assert(all(cellfun(@isempty, answers(1:4))));

%% TEST case: under matlab -batch with no scripted answers, a clear error
figNum = 20008;
fprintf(1,'\n\nTEST %d: -batch and no scripted answers\n', figNum);
if batchStartupOptionUsed
	selections = fcn_INTERNAL_homeworkSelections('menuTest_needsPerson');
	setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES', '');
	errorID = '';
	try
		fcn_DebugTools_menuManageSelections(selections, 1);
	catch ME
		errorID = ME.identifier;
	end
	assert(strcmp(errorID, 'DebugTools:menuManageSelections:needsPerson'), 'Expected the needs-a-person error, got: %s', errorID);
else
	fprintf(1,'Skipped: this MATLAB was not started with -batch (here the menu would wait for a person).\n');
end

%% TEST case: the pause setting comes back after a scripted run
figNum = 20009;
fprintf(1,'\n\nTEST %d: pause is turned back on after a scripted run, even after an error\n', figNum);
pauseBefore = pause('on');
pauseCleanup = onCleanup(@() pause(pauseBefore));
selections = fcn_INTERNAL_homeworkSelections('menuTest_pauseState');
fcn_INTERNAL_runMenu(selections, '1|7|q', 1);
assert(strcmp(pause('query'), 'on'), 'pause should be on again after the menu');
try
	fcn_INTERNAL_runMenu(selections, '1', 1);   % runs out: an error
catch
end
assert(strcmp(pause('query'), 'on'), 'pause should be on again after an error in the menu');
clear pauseCleanup

%% TEST case: MenuHeader lines go between the script name and the table
figNum = 20010;
fprintf(1,'\n\nTEST %d: MenuHeader as text, and as a cell array with a long line\n', figNum);
% (TESTs 20010-20013, 20015 and 20017 check the menu's third output,
% screens: each screen shown, as the plain text lines on the screen. It is
% the same in the desktop and under matlab -batch, so nothing is skipped.
% The colors are not in it: a person checks those.)
selections = fcn_INTERNAL_homeworkSelections('menuTest_header');
tableWithoutHeader = fcn_INTERNAL_firstScreen(selections, 'q');
% Text: one line
selections(1).MenuHeader = 'One header line';
tableLines = fcn_INTERNAL_firstScreen(selections, 'q');
assert(strcmp(tableLines{2}, 'One header line'), 'The header should follow the script name');
assert(isempty(strtrim(tableLines{3})), 'A blank line should follow the header');
assert(isequal(tableLines(4:end), tableWithoutHeader(2:end)), 'A header must not change the table');
% A cell array: one entry per line, '' a blank line, a long line wraps
selections(1).MenuHeader = {'First header line', '', ...
	['A long second header line that goes on and on, ' repmat('with more words ', 1, 10)]};
tableLines = fcn_INTERNAL_firstScreen(selections, 'q');
titleRow = find(startsWith(tableLines, 'Selection'), 1);
tableWidth = length(tableLines{titleRow}) - 1;  % each column ends with one space
headerLines = tableLines(2:titleRow-2);
assert(strcmp(headerLines{1}, 'First header line'));
assert(isempty(headerLines{2}));
assert(numel(headerLines) >= 4, 'The long header line should have wrapped');
assert(all(cellfun(@length, headerLines) <= tableWidth), 'Header lines must fit the table width');
assert(isequal(tableLines(titleRow:end), tableWithoutHeader(2:end)), 'A header must not change the table');

%% TEST case: BreakBefore = true leaves a blank gap, and answers are unchanged
figNum = 20011;
fprintf(1,'\n\nTEST %d: a blank-gap break before question 2\n', figNum);
selections = fcn_INTERNAL_homeworkSelections('menuTest_gap');
selections(2).BreakBefore = true;
[answers, screens] = fcn_INTERNAL_runMenu(selections, '1|7|2|Arthur|q', 1);
assert(isequal(answers(1:2), {'7'; 'Arthur'}), 'answers{k} must still belong to selections(k)');
tableLines = screens{1};
rowQuestion2 = find(contains(tableLines, ') What is your name?'), 1);
assert(isempty(strtrim(tableLines{rowQuestion2-1})), 'A blank line should come before question 2');
assert(contains(tableLines{rowQuestion2-2}, ') What is folder number sent to you?'), 'Only one blank line');

%% TEST case: a break with text, wrapped in the question column
figNum = 20012;
fprintf(1,'\n\nTEST %d: a break in the question column (the default)\n', figNum);
selections = fcn_INTERNAL_homeworkSelections('menuTest_breakInColumn');
selections(3).BreakBefore = fcn_INTERNAL_breakText();
tableLines = fcn_INTERNAL_firstScreen(selections, 'q');
questionColumn = strfind(tableLines{startsWith(tableLines, 'Selection')}, 'Question:');
firstBreakRow = find(contains(tableLines, 'For the above'), 1);
lastBreakRow  = find(contains(tableLines, 'meter:'), 1);
rowQuestion3  = find(contains(tableLines, ') What is your quest?'), 1);
assert(strfind(tableLines{firstBreakRow}, 'For the above') == questionColumn, 'The break should start in the question column');
assert(isempty(strtrim(tableLines{firstBreakRow-1})) && isempty(strtrim(tableLines{lastBreakRow+1})), 'A blank line above and below the break');
assert(rowQuestion3 == lastBreakRow + 2, 'The break should come just before question 3');
breakTexts = strtrim(tableLines(firstBreakRow:lastBreakRow));
assert(all(cellfun(@length, breakTexts) <= 50), 'Break lines wrap at 50 characters, as questions do');
assert(any(cellfun(@isempty, breakTexts)), 'The '''' entry should be a blank line');

%% TEST case: a break with text, wrapped across the whole table
figNum = 20013;
fprintf(1,'\n\nTEST %d: BreakWrap = ''full''\n', figNum);
selections = fcn_INTERNAL_homeworkSelections('menuTest_breakFull');
tableWithoutBreak = fcn_INTERNAL_firstScreen(selections, 'q');
selections(3).BreakBefore = fcn_INTERNAL_breakText();
selections(3).BreakWrap = 'full';
tableLines = fcn_INTERNAL_firstScreen(selections, 'q');
titleRows = find(startsWith(tableLines, 'Selection'));
tableWidth = length(tableLines{titleRows(1)}) - 1;
firstBreakRow = find(contains(tableLines, 'For the above'), 1);
lastBreakRow  = find(contains(tableLines, 'meter:'), 1);
assert(isscalar(titleRows), 'The column titles are printed once');
assert(startsWith(tableLines{firstBreakRow}, 'For the above'), 'A full-width break starts at the left edge');
breakTexts = tableLines(firstBreakRow:lastBreakRow);
assert(all(cellfun(@length, breakTexts) <= tableWidth), 'Break lines must fit the table width');
assert(any(cellfun(@length, breakTexts) > 50), 'A full-width break uses more than the question column');
% Without the break lines and their blank lines, the table is as before
tableRowsOnly = tableLines([1:firstBreakRow-2, lastBreakRow+2:end]);
assert(isequal(tableRowsOnly, tableWithoutBreak), 'The table rows must line up as before');

%% TEST case: a quiz with breaks grades as before
figNum = 20014;
fprintf(1,'\n\nTEST %d: header and breaks do not change answers or grading\n', figNum);
selections = fcn_INTERNAL_quizSelections('menuTest_gradeWithBreaks');
selections(1).MenuHeader = 'Week 1 Quiz';
selections(2).BreakBefore = true;
selections(3).BreakBefore = fcn_INTERNAL_breakText();
selections(4).BreakBefore = 'One more note.';
selections(4).BreakWrap = 'full';
selections(5).BreakBefore = true;
answers = fcn_INTERNAL_runMenu(selections, '1|123|2|2|3|B|4|the holy grail|g|q', 1);
assert(isequal(answers(1:4), {'123'; '2'; 'B'; 'the holy grail'}));
assert(isequal(answers{5}, 'GRADED'), 'The grade line should have marked itself GRADED');

%% TEST case: breaks before the first and the last lines
figNum = 20015;
fprintf(1,'\n\nTEST %d: a full-width break before line 1, a column break before ''q''\n', figNum);
selections = fcn_INTERNAL_homeworkSelections('menuTest_breakEnds');
selections(1).BreakBefore = 'Start here.';
selections(1).BreakWrap = 'full';
selections(6).BreakBefore = 'Done? Quit below.';
tableLines = fcn_INTERNAL_firstScreen(selections, 'q');
titleRows = find(startsWith(tableLines, 'Selection'));
assert(isscalar(titleRows), 'The column titles are printed once');
rowStart = find(strcmp(tableLines, 'Start here.'), 1);
rowQuestion1 = find(contains(tableLines, ') What is folder number sent to you?'), 1);
assert(titleRows < rowStart && rowStart < rowQuestion1, 'The first break goes between the titles and line 1');
rowDone = find(contains(tableLines, 'Done? Quit below.'), 1);
rowQuit = find(contains(tableLines, '(Q)uit this menu.'), 1);
assert(rowQuit == rowDone + 2, 'The last break goes just before the quit line');

%% TEST case: mistakes in the new fields stop with a clear error
figNum = 20016;
fprintf(1,'\n\nTEST %d: a wrong MenuHeader, BreakBefore or BreakWrap is an error\n', figNum);
badCases = { ...
	'MenuHeader',  1, 42,         'DebugTools:menuManageSelections:badMenuHeader';
	'BreakBefore', 2, {42},       'DebugTools:menuManageSelections:badBreakBefore';
	'BreakBefore', 2, [1 1],      'DebugTools:menuManageSelections:badBreakBefore';
	'BreakWrap',   2, 'columns',  'DebugTools:menuManageSelections:badBreakWrap'};
for ith_case = 1:size(badCases,1)
	selections = fcn_INTERNAL_homeworkSelections('menuTest_badFields');
	selections(badCases{ith_case,2}).(badCases{ith_case,1}) = badCases{ith_case,3};
	if strcmp(badCases{ith_case,1}, 'BreakWrap')
		selections(2).BreakBefore = 'A note.';
	end
	errorID = '';
	try
		fcn_INTERNAL_runMenu(selections, 'q', 1);
	catch ME
		errorID = ME.identifier;
	end
	assert(strcmp(errorID, badCases{ith_case,4}), 'Case %d: expected %s, got: %s', ith_case, badCases{ith_case,4}, errorID);
end

%% TEST case: '%' and '\' print as typed, and screens holds every screen
figNum = 20017;
fprintf(1,'\n\nTEST %d: ''%%'' and ''\\'' in a question, header and breaks; one screen per menu shown\n', figNum);
selections = fcn_INTERNAL_homeworkSelections('menuTest_percent');
selections(1).Text = ') What is 50% of 10? Save it in C:\temp.';
selections(1).MenuHeader = 'Header: 100% of the questions count; files go in C:\temp';
selections(2).BreakBefore = 'Column break: 10% \ 20%';
selections(3).BreakBefore = 'Full break: 30% \ 40%';
selections(3).BreakWrap = 'full';
% Shown three times: at the start, after answering 1, after the bad
% choice z (then q quits)
[answers, screens] = fcn_INTERNAL_runMenu(selections, '1|5|z|q', 1);
assert(isequal(answers{1}, '5'));
assert(numel(screens) == 3, 'Expected 3 screens, one per time the menu was shown; got %d', numel(screens));
tableLines = screens{1};
assert(strcmp(tableLines{1}, 'fcn_INTERNAL_runMenu '), 'The first line names the calling function');
assert(strcmp(tableLines{2}, 'Header: 100% of the questions count; files go in C:\temp'), 'The header must print as typed');
assert(any(contains(tableLines, ') What is 50% of 10? Save it in C:\temp.')), 'The question must print as typed');
assert(any(contains(tableLines, 'Column break: 10% \ 20%')), 'The column break must print as typed');
assert(any(strcmp(tableLines, 'Full break: 30% \ 40%')), 'The full-width break must print as typed');
% The answer column of question 1: the default before, the answer after
rowQuestion1 = @(lines) lines{find(contains(lines, ') What is 50%'), 1)};
assert(endsWith(deblank(rowQuestion1(screens{1})), '-missing-'), 'Before answering, question 1 shows its default');
assert(endsWith(deblank(rowQuestion1(screens{2})), '5'), 'After answering, question 1 shows 5');

%% TEST case: a quiz menu, answered and graded (was DEMO 10002)
figNum = 20018;
fprintf(1,'\n\nTEST %d: a quiz menu, answered, graded, then quit\n', figNum);
selections = fcn_INTERNAL_quizSelections('menuTest_quiz');
% The grade line's "Press any key" pause does not wait while answers are
% scripted
answers = fcn_INTERNAL_runMenu(selections, '1|123|2|2|3|B|4|the holy grail|g|q', 1);
assert(isequal(answers(1:4), {'123'; '2'; 'B'; 'the holy grail'}));
assert(isequal(answers{5}, 'GRADED'), 'The grade line should have marked itself GRADED');

%% TEST case: the four-question homework menu, every question answered (was DEMO 10001)
figNum = 20019;
fprintf(1,'\n\nTEST %d: a homework menu, every question answered, then quit\n', figNum);
selections = fcn_INTERNAL_homeworkSelections('menuTest_homework');
answers = fcn_INTERNAL_runMenu(selections, '1|7|2|Arthur|3|grail|4|42|q', 1);
assert(isequal(answers(1:4), {'7'; 'Arthur'; 'grail'; '42'}));

%% TEST case: every form of FID gives the same answers and screens (W026, L016)
figNum = 20020;
fprintf(1,'\n\nTEST %d: every form of FID gives the same answers and screens\n', figNum);
selections = fcn_INTERNAL_homeworkSelections('menuTest_forms');
responsesText = '1|7|2|Arthur|q';
[expectedAnswers, expectedScreens] = fcn_INTERNAL_answerAndCall(responsesText, ...
	@() fcn_DebugTools_menuManageSelections(selections));
assert(isequal(expectedAnswers(1:2), {'7'; 'Arthur'}));
callsToTry = {
	@() fcn_DebugTools_menuManageSelections(selections, [])          % old positional form, empty
	@() fcn_DebugTools_menuManageSelections(selections, 1)           % old positional form
	@() fcn_DebugTools_menuManageSelections(selections, FID=1)       % Name=Value
	@() fcn_DebugTools_menuManageSelections(selections, FID=[])      % Name=Value, empty
	@() fcn_DebugTools_menuManageSelections(selections, 'FID', 1)    % 'Name',value pair
	@() fcn_DebugTools_menuManageSelections(selections, "FID", 1)    % "Name",value pair
	@() fcn_DebugTools_menuManageSelections(selections, fid=1)       % any case
	@() fcn_DebugTools_menuManageSelections(selections, -1)          % fast mode, old positional form
	@() fcn_DebugTools_menuManageSelections(selections, FID=-1)      % fast mode, Name=Value
	};
for ith_call = 1:numel(callsToTry)
	[answers, screens] = fcn_INTERNAL_answerAndCall(responsesText, callsToTry{ith_call});
	assert(isequal(answers, expectedAnswers), 'Call %d gave different answers', ith_call);
	% Every screen is the same after its first line, which names the
	% calling function (here, always the same anonymous call)
	assert(numel(screens) == numel(expectedScreens), 'Call %d showed a different number of screens', ith_call);
	for ith_screen = 1:numel(screens)
		assert(isequal(screens{ith_screen}(2:end), expectedScreens{ith_screen}(2:end)), ...
			'Call %d, screen %d is different', ith_call, ith_screen);
	end
end

%% TEST case: wrong calls stop with an error (W026, L016)
figNum = 20021;
fprintf(1,'\n\nTEST %d: wrong calls stop with an error\n', figNum);
selections = fcn_INTERNAL_homeworkSelections('menuTest_wrongCalls');
% FID given both ways
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_INTERNAL_answerAndCall('q', @() fcn_DebugTools_menuManageSelections(selections, 1, FID=1))), ...
	'DebugTools:menuManageSelections:bothForms'));
% An option name with no value
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_INTERNAL_answerAndCall('q', @() fcn_DebugTools_menuManageSelections(selections, 'FID')))));
% An unknown option name
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_INTERNAL_answerAndCall('q', @() fcn_DebugTools_menuManageSelections(selections, Color=5)))));
% Too many inputs
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_INTERNAL_answerAndCall('q', @() fcn_DebugTools_menuManageSelections(selections, 1, 4)))));

%% TEST case: code strings see the answers as answers and as responses (W031)
figNum = 20022;
fprintf(1,'\n\nTEST %d: code strings see the answers as answers and as responses\n', figNum);
% Line c checks, inside the menu, that both names give the same value
selections = fcn_INTERNAL_responsesSelections('menuTest_responses');
% r changes an answer through responses, a through answers, c checks both
% names and then makes a responses of its own (left alone)
answers = fcn_INTERNAL_runMenu(selections, '1|7|r|a|c|q', 1);
assert(isequal(answers(1:3), {'7'; 'set by responses'; 'set by answers'}));
% A string that changes both: answers wins
answers = fcn_INTERNAL_runMenu(selections, 'b|q', 1);
assert(isequal(answers{1}, 'set by answers'), 'When both names change, answers should win');
% A pre-menu string sees responses too
selections(1).FunctionPreMenu = 'if isempty(responses{3}), responses{3} = ''set before the menu''; end';
answers = fcn_INTERNAL_runMenu(selections, 'q', 1);
assert(isequal(answers{3}, 'set before the menu'));

%% TEST case: ClearScreen sets which screens the Command Window is cleared before (W051)
figNum = 20023;
fprintf(1,'\n\nTEST %d: ClearScreen sets which screens are cleared\n', figNum);
% Each of these shows three screens (after the start, the 7, and the name).
% With scripted answers nothing is really cleared: the fourth output says
% where the Command Window would have been
selections = fcn_INTERNAL_homeworkSelections('menuTest_clearScreen');
callsToTry = {
	@() fcn_DebugTools_menuManageSelections(selections),                              [false; true; true]    % the default
	@() fcn_DebugTools_menuManageSelections(selections, 1),                           [false; true; true]    % the default, old form of FID
	@() fcn_DebugTools_menuManageSelections(selections, ClearScreen="afterFirst"),    [false; true; true]
	@() fcn_DebugTools_menuManageSelections(selections, ClearScreen="always"),        [true; true; true]
	@() fcn_DebugTools_menuManageSelections(selections, ClearScreen="never"),         [false; false; false]
	@() fcn_DebugTools_menuManageSelections(selections, 'ClearScreen', 'never'),      [false; false; false]  % 'Name',value pair
	@() fcn_DebugTools_menuManageSelections(selections, clearscreen='ALWAYS'),        [true; true; true]     % any case
	@() fcn_DebugTools_menuManageSelections(selections, 1, ClearScreen="never"),      [false; false; false]  % with the old form of FID
	@() fcn_DebugTools_menuManageSelections(selections, FID=-1, ClearScreen="always"),[true; true; true]     % fast mode
	};
for ith_call = 1:size(callsToTry,1)
	setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','1|7|2|Arthur|q');
	[answers, ~, screens, flagsScreenCleared] = callsToTry{ith_call,1}();
	setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');
	assert(isequal(answers(1:2), {'7'; 'Arthur'}));
	assert(numel(screens)==3);
	assert(isequal(flagsScreenCleared, callsToTry{ith_call,2}), 'Call %d cleared the wrong screens', ith_call);
end
% A value that is not one of the three stops with a clear error
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_INTERNAL_answerAndCall('q', @() fcn_DebugTools_menuManageSelections(selections, ClearScreen="sometimes"))), ...
	'DebugTools:menuManageSelections:badClearScreen'));

%% TEST case: the "really submit?" question starts on its own line (W068)
figNum = 20024;
fprintf(1,'\n\nTEST %d: the submit question starts on its own line, after the warning\n', figNum);
selections = fcn_INTERNAL_homeworkSelections('menuTest_submitLineBreak'); %#ok<NASGU> (used in the evalc text)
% s with nothing answered prints the warning, then asks; n; quit.
% (In the desktop the red warning may not come back in printedText; the
% check needs only the character just before the question.)
printedText = evalc('fcn_INTERNAL_runMenu(selections, ''s|n|q'', 1);');
startOfQuestion = strfind(printedText, 'Do you really want to submit this?');
assert(isscalar(startOfQuestion), 'The submit question should be asked once');
assert(printedText(startOfQuestion-1)==newline, 'The submit question should start on its own line');

%% Fast Mode Tests
%   ______        _     __  __           _        _______        _
%  |  ____|      | |   |  \/  |         | |      |__   __|      | |
%  | |__ __ _ ___| |_  | \  / | ___   __| | ___     | | ___  ___| |_ ___
%  |  __/ _` / __| __| | |\/| |/ _ \ / _` |/ _ \    | |/ _ \/ __| __/ __|
%  | | | (_| \__ \ |_  | |  | | (_) | (_| |  __/    | |  __/\__ \ |_\__ \
%  |_|  \__,_|___/\__| |_|  |_|\___/ \__,_|\___|    |_|\___||___/\__|___/
%
% Figures in FAST range 8XXXX (no figures are made by this function)

%% FAST case: fid = -1 (no input checks)
figNum = 80001;
fprintf(1,'\n\nFAST %d: fid = -1\n', figNum);
selections = fcn_INTERNAL_homeworkSelections('menuTest_fast');
answers = fcn_INTERNAL_runMenu(selections, '1|7|q', -1);
assert(isequal(answers{1}, '7'));

%% FAST case: fid = -1 with a header and breaks
figNum = 80002;
fprintf(1,'\n\nFAST %d: fid = -1, with a header and both kinds of break\n', figNum);
selections = fcn_INTERNAL_homeworkSelections('menuTest_fastBreaks');
selections(1).MenuHeader = 'Header';
selections(2).BreakBefore = true;
selections(3).BreakBefore = fcn_INTERNAL_breakText();
selections(3).BreakWrap = 'full';
answers = fcn_INTERNAL_runMenu(selections, '1|7|q', -1);
assert(isequal(answers{1}, '7'));

%% BUG cases
% (none)

%% Fail conditions
if 1==0
	% A menu with no lines
	fcn_DebugTools_menuManageSelections(struct([]), 1);
end

%% Functions follow
%   ______                _   _
%  |  ____|              | | (_)
%  | |__ _   _ _ __   ___| |_ _  ___  _ __  ___
%  |  __| | | | '_ \ / __| __| |/ _ \| '_ \/ __|
%  | |  | |_| | | | | (__| |_| | (_) | | | \__ \
%  |_|   \__,_|_| |_|\___|\__|_|\___/|_| |_|___/
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Functions

%% fcn_INTERNAL_runMenu
function [answers, screens] = fcn_INTERNAL_runMenu(selections, responsesText, fid)
% Runs the menu with these scripted answers (separated by '|'), and clears
% the list afterwards, even after an error. screens: every screen the menu
% showed, as plain text lines (the menu's third output).
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES', responsesText);
responsesCleanup = onCleanup(@() setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES', ''));
[answers, ~, screens] = fcn_DebugTools_menuManageSelections(selections, fid);
end % Ends fcn_INTERNAL_runMenu

%% fcn_INTERNAL_answerAndCall
function [answers, screens] = fcn_INTERNAL_answerAndCall(responsesText, callToTry)
% Like fcn_INTERNAL_runMenu, but runs a given call of the menu (any form
% of its inputs) with these scripted answers, and clears the list
% afterwards, even after an error
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES', responsesText);
responsesCleanup = onCleanup(@() setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES', ''));
[answers, ~, screens] = callToTry();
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

%% fcn_INTERNAL_firstScreen
function tableLines = fcn_INTERNAL_firstScreen(selections, responsesText)
% Runs the menu with scripted answers and returns the first screen it
% showed: the line naming the calling function, any header lines, the
% column titles and the rows, one cell per line
[~, screens] = fcn_INTERNAL_runMenu(selections, responsesText, 1);
tableLines = screens{1};
end % Ends fcn_INTERNAL_firstScreen

%% fcn_INTERNAL_breakText
function breakText = fcn_INTERNAL_breakText()
% A break with notes about the questions above and the questions below
breakText = { ...
	'For the above questions, students are encouraged to use scratch paper to record their methods and intermediate steps', ...
	'', ...
	'For the following questions, assume a vehicle of length 2 meters and width of 1 meter:'};
end % Ends fcn_INTERNAL_breakText

%% fcn_INTERNAL_questionRow
function row = fcn_INTERNAL_questionRow(menuChar, problemTagString, text, answerType)
% One question line. answerType: 'integer' or 'text'. problemTagString: a
% short tag for the question (the menu does not read it).
row.MenuChar = menuChar;
row.ProblemTagString = problemTagString;
row.Text = text;
row.AnswerDefault = '-missing-';
if strcmp(answerType, 'integer')
	row.AnswerType = '1column_of_integers';
	row.AnswerConversionFunction = 'str2double';
	row.AnswerTypeOptions = [1 1];
	row.AnswerPrintFormat = '%.0f';
else
	row.AnswerType = '_of_char_strings';
	row.AnswerConversionFunction = '';
	row.AnswerTypeOptions = [];
	row.AnswerPrintFormat = '%s';
end
row.FunctionMore = 'why';
row.FunctionMoreInputs = {30};
row.FunctionSubmission = '[answers, numBadOptionInputs, flag_exitMain] = fcn_INTERNAL_enterData(answers, selections, selectedOptionCharacters, numBadOptionInputs)';
row.FunctionSubmissionOptions = {'.'};
row.isAllowableMenuOption = true;
end % Ends fcn_INTERNAL_questionRow

%% fcn_INTERNAL_actionRow
function row = fcn_INTERNAL_actionRow(menuChar, problemTagString, text, answerDefault, functionSubmission)
% One action line (submit, grade, start over, quit)
row.MenuChar = menuChar;
row.ProblemTagString = problemTagString;
row.Text = text;
row.AnswerDefault = answerDefault;
row.AnswerType = '1column_of_integers';
row.AnswerConversionFunction = 'str2double';
row.AnswerTypeOptions = [1 1];
row.AnswerPrintFormat = '%.0f';
row.FunctionMore = '';
row.FunctionMoreInputs = [];
row.FunctionSubmission = functionSubmission;
row.FunctionSubmissionOptions = {'.'};
row.isAllowableMenuOption = true;
end % Ends fcn_INTERNAL_actionRow

%% fcn_INTERNAL_homeworkSelections
function selections = fcn_INTERNAL_homeworkSelections(assignmentString)
% The homework menu of the original test: four questions, submit, quit.
% Its submit line saves Week1_HW1Answers_<answer 1>.mat in the current
% folder, so the tests do not pick it.
selections = fcn_INTERNAL_questionRow('1', 'WhatNumber', ') What is folder number sent to you?', 'integer');
selections(2) = fcn_INTERNAL_questionRow('2', 'WhatName', ') What is your name?', 'text');
selections(3) = fcn_INTERNAL_questionRow('3', 'WhatQuest', ') What is your quest?', 'text');
selections(4) = fcn_INTERNAL_questionRow('4', 'WhatNumber', ') What is your favorite integer?', 'integer');
selections(4).FunctionMore = '';
selections(4).FunctionMoreInputs = [];
selections(5) = fcn_INTERNAL_actionRow('s', 'Submit', '(S)ubmit this assignment.', '-unsubmitted-', 'answers = fcn_INTERNAL_prepDataForSave(answers)');
selections(6) = fcn_INTERNAL_actionRow('q', 'Quit', '(Q)uit this menu.', ' ', 'flag_exitMain = 1; fprintf(1,''Quitting\\n'');');
selections(1).AssignmentString = assignmentString;
end % Ends fcn_INTERNAL_homeworkSelections

%% fcn_INTERNAL_quizSelections
function selections = fcn_INTERNAL_quizSelections(assignmentString)
% The quiz menu of the original test (script_Week01_Quiz01, 2026_08_24):
% four graded questions, grade, submit, quit
selections = fcn_INTERNAL_questionRow('1', 'CanvasNumber', ') What is your Canvas number?', 'integer');
selections(2) = fcn_INTERNAL_questionRow('2', 'WhatNumber', ') What is 1+1?', 'integer');
selections(3) = fcn_INTERNAL_questionRow('3', 'WhatName', ') What is the letter after "A"?', 'text');
selections(4) = fcn_INTERNAL_questionRow('4', 'WhatQuest', ') What is your quest?', 'text');
gradeLines = { ...
	'overallScore = fcn_DebugTools_gradeAnswers(selections,answers);';
	'assignmentString = selections(1).AssignmentString;';
	'overallScoreString = sprintf(''%%.2f'',overallScore);';
	'submissionCodeString = answers{1}; %%  The submission code - it is always the first answer';
	'resultString = cat(2,submissionCodeString,overallScoreString);';
	'gradeHash = fcn_DebugTools_hashStrings(assignmentString, resultString, ([]));';
	'fcn_DebugTools_cprintf(''*Green'',''Grading completed.'');';
	'fprintf(1,''\\nThe assignment: \\t%%s\\nwas just graded.\\n'',assignmentString)';
	'fprintf(1,''Your score:\\t%%s\\n'',overallScoreString)';
	'fprintf(1,''As the final step, please enter the following code into Canvas for this assignment.\\n%%s\\n'',gradeHash);';
	'fprintf(1,''Press any key to continue\\n'');';
	'pause;';
	'answers{end-2} = ''GRADED'';';
	};
selections(5) = fcn_INTERNAL_actionRow('g', 'Grade', '(G)rade this assignment.', '-unsubmitted-', gradeLines);
selections(5).AnswerPrintFormat = '%s';
selections(6) = fcn_INTERNAL_actionRow('s', 'Submit', '(S)ubmit this assignment.', '-unsubmitted-', 'answers = fcn_INTERNAL_prepDataForSave(answers)');
selections(7) = fcn_INTERNAL_actionRow('q', 'Quit', '(Q)uit this menu.', ' ', 'flag_exitMain = 1; fprintf(1,''Quitting\\n'');');

% How each answer is graded (fcn_DebugTools_gradeAnswers)
[selections.AnswerGradingCorrect] = deal([]);
[selections.AnswerGradingPoints]  = deal(0);
[selections.AnswerGradingType]    = deal('');
[selections.AnswerGradingOptions] = deal({[]});
selections(1).AnswerGradingCorrect = nan;  selections(1).AnswerGradingType = 'not empty';
selections(2).AnswerGradingCorrect = '2';     selections(2).AnswerGradingPoints = 1; selections(2).AnswerGradingType = 'exact match';
selections(3).AnswerGradingCorrect = 'B';     selections(3).AnswerGradingPoints = 1; selections(3).AnswerGradingType = 'exact match';
selections(4).AnswerGradingCorrect = 'grail'; selections(4).AnswerGradingPoints = 1; selections(4).AnswerGradingType = 'contains word';
selections(1).AssignmentString = assignmentString;
end % Ends fcn_INTERNAL_quizSelections

%% fcn_INTERNAL_responsesSelections
function selections = fcn_INTERNAL_responsesSelections(assignmentString)
% Three questions, then lines whose code strings change the answers under
% one name or the other (W031): r through responses, a through answers,
% b through both, c checks that both names hold the same value and then
% sets a responses of its own (text, not the answers), q quits
selections = fcn_INTERNAL_questionRow('1', 'WhatNumber', ') What is your favorite integer?', 'integer');
selections(2) = fcn_INTERNAL_questionRow('2', 'WhatColor', ') What is your favorite color?', 'text');
selections(3) = fcn_INTERNAL_questionRow('3', 'WhatQuest', ') What is your quest?', 'text');
selections(4) = fcn_INTERNAL_actionRow('r', 'SetByResponses', 'Set answer 2 through responses', ' ', 'responses{2} = ''set by responses'';');
selections(5) = fcn_INTERNAL_actionRow('a', 'SetByAnswers', 'Set answer 3 through answers', ' ', 'answers{3} = ''set by answers'';');
selections(6) = fcn_INTERNAL_actionRow('b', 'SetByBoth', 'Set answer 1 through both names', ' ', ...
	'answers{1} = ''set by answers''; responses{1} = ''set by responses'';');
selections(7) = fcn_INTERNAL_actionRow('c', 'CheckBoth', 'Check that both names agree', ' ', { ...
	'assert(isequal(responses, answers), ''responses and answers differ inside the menu'');';
	'responses = ''text of the code string''''s own'';'});
selections(8) = fcn_INTERNAL_actionRow('q', 'Quit', '(Q)uit this menu.', ' ', 'flag_exitMain = 1;');
selections(1).AssignmentString = assignmentString;
end % Ends fcn_INTERNAL_responsesSelections

%% fcn_INTERNAL_submitAndStartOverSelections
function selections = fcn_INTERNAL_submitAndStartOverSelections(assignmentString, flagMarkDefault)
% Four questions, then: x submits (IsSubmit), s starts over, q quits.
% flagMarkDefault true marks q as IsDefaultWhenDone.
% (The homework's four questions, without its AssignmentString field, so
% the new lines, which lack that field, can be added to the array.)
selections = rmfield(fcn_INTERNAL_homeworkSelections(assignmentString), 'AssignmentString');
selections = selections(1:4);
selections(5) = fcn_INTERNAL_actionRow('x', 'Submit', 'Submit (x)', '-unsubmitted-', 'answers{5} = ''SUBMITTED'';');
selections(6) = fcn_INTERNAL_actionRow('s', 'StartOver', 'Start over: clear every answer', ' ', 'answers = cell(size(answers));');
selections(7) = fcn_INTERNAL_actionRow('q', 'Quit', '(Q)uit this menu.', ' ', 'flag_exitMain = 1; fprintf(1,''Quitting\\n'');');
selections(1).AssignmentString = assignmentString;
[selections.IsSubmit] = deal(false);
selections(5).IsSubmit = true;
if flagMarkDefault
	[selections.IsDefaultWhenDone] = deal(false);
	selections(7).IsDefaultWhenDone = true;
end
end % Ends fcn_INTERNAL_submitAndStartOverSelections
