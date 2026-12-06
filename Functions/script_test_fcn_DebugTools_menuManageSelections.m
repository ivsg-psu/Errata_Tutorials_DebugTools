% script_test_fcn_DebugTools_menuManageSelections.m
% Tests fcn_DebugTools_menuManageSelections, the text menu. Every case
% gives the menu its answers in advance (scripted answers, in the
% environment variable MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES), so the whole
% script runs with no person, also under matlab -batch. To try a menu by
% hand, build it as below and call the function with no list set:
%     selections = fcn_INTERNAL_homeworkSelections('Week01_Quiz01');
%     fcn_DebugTools_menuManageSelections(selections, 1)
% (run inside this script's folder, where the builder functions live).
%
% Written on 2026_01_12 by S. Brennan.
% Questions or comments? sbrennan@psu.edu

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

%% DEMO case: a homework menu, answered by a script
figNum = 10001;
fprintf(1,'\n\nDEMO %d: a homework menu, every question answered, then quit\n', figNum);
selections = fcn_INTERNAL_homeworkSelections('menuTest_homework');
% Each answer in turn: pick 1, answer 7; pick 2, answer Arthur; ...; quit
answers = fcn_INTERNAL_runMenu(selections, '1|7|2|Arthur|3|grail|4|42|q', 1);
assert(isequal(answers(1:4), {'7'; 'Arthur'; 'grail'; '42'}));

%% DEMO case: a quiz menu, answered and graded
figNum = 10002;
fprintf(1,'\n\nDEMO %d: a quiz menu, answered, graded, then quit\n', figNum);
selections = fcn_INTERNAL_quizSelections('menuTest_quiz');
% The grade line's "Press any key" pause does not wait while answers are
% scripted
answers = fcn_INTERNAL_runMenu(selections, '1|123|2|2|3|B|4|the holy grail|g|q', 1);
assert(isequal(answers(1:4), {'123'; '2'; 'B'; 'the holy grail'}));
assert(isequal(answers{5}, 'GRADED'), 'The grade line should have marked itself GRADED');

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
function answers = fcn_INTERNAL_runMenu(selections, responsesText, fid)
% Runs the menu with these scripted answers (separated by '|'), and clears
% the list afterwards, even after an error
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES', responsesText);
responsesCleanup = onCleanup(@() setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES', ''));
answers = fcn_DebugTools_menuManageSelections(selections, fid);
end % Ends fcn_INTERNAL_runMenu

%% fcn_INTERNAL_questionRow
function row = fcn_INTERNAL_questionRow(menuChar, name, text, answerType)
% One question line. answerType: 'integer' or 'text'.
row.MenuChar = menuChar;
row.Name = name;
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
function row = fcn_INTERNAL_actionRow(menuChar, name, text, answerDefault, functionSubmission)
% One action line (submit, grade, start over, quit)
row.MenuChar = menuChar;
row.Name = name;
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
	'studentNumberString = answers{1}; %%  Grab the student number - it is always the first answer';
	'resultString = cat(2,studentNumberString,overallScoreString);';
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
