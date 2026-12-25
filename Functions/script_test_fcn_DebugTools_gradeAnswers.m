% script_test_fcn_DebugTools_gradeAnswers.m
% This is a script to exercise the function: fcn_DebugTools_gradeAnswers
% It runs with no person at the keyboard: the one case that uses the menu
% gives it scripted answers (MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES), so the
% whole script also runs under matlab -batch.
%
% IVSG template: test script v1.0 (2026-11-29)

% REVISION HISTORY:
%
% 2026_01_12 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_DebugTools_gradeAnswers
%   % * First write of the code
%
% 2026_01_18 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_DebugTools_gradeAnswers
%   % * Reset bad input counter if good input detected
%   % * Allow multi-line questions if wrap-around needed for long text
%   % * Fixed bug where only part of line is being highlighted bold
%
% 2026_01_19 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_DebugTools_gradeAnswers
%   % * Now checks for empty entries prior to submitting
%   % * Now allows cell array of eval commands instead of one string
%   % * Now saves answers thus far into a holding "answers" data file
%   % * Saves the timeLog now
%
% 2026_01_26 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_DebugTools_gradeAnswers
%   % * Fixed bug where deactivated questions were still printing as active
%
% 2026_01_27 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_DebugTools_gradeAnswers
%   % * Updated the previous answers datafile naming to avoid prior
%   %   % assignments putting data into future assignments.
%
% 2026_02_02 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_DebugTools_gradeAnswers
%   % * Fixed incorrect capitalization in fcn_DebugTools_wrapLongText
%
% 2026_09_04 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_DebugTools_gradeAnswers
%   % * Added 'within range' grading option
%   % * Added outputs to allow individual problem scores to be seen
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_gradeAnswers (W025, L012, L018)
%   % * Rewritten in the DEMO/TEST/FAST/BUG layout, so it runs with no
%   %   % person: no input() (the seed that picks the quiz question is
%   %   % fixed), no pause, and the quiz menu gets scripted answers
%   % * DEMOs a student can copy: grading a two-question quiz; making the
%   %   % grade code; making the codes for a class list (the original's
%   %   % list of folder numbers, unchanged, D066)
%   % * TESTs: each grading type, the original example quiz (0.75, then
%   %   % 1.00 with IgnoreCase), which lines are graded, the printout, the
%   %   % original quiz run through the menu, unknown grading types
%   % * The original's last loop used flagOutputs, which that script never
%   %   % set, so it stopped with an error; the DEMO now calls hashStrings
%   %   % with two inputs
%   % * W031 (D078): the examples' tag field is ProblemTagString (was
%   %   % Name) and the grade line's variable is submissionCodeString (was
%   %   % studentNumberString); neither function reads them
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_gradeAnswers (W027 e)
%   % * Added the "IVSG template: test script v1.0" line, as in the
%   %   % template's example files. No change to the code

% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Every section now sets the variables it uses, so it also passes when the
%   % release check runs it on its own (W077). No check changed

% TO-DO:
% 2026_01_12 by Sean Brennan, sbrennan@psu.edu
% - (add items here)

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

%% DEMO case: grade a two-question quiz
figNum = 10001;
titleString = sprintf('DEMO case: grade a two-question quiz');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% Each numbered line of the menu is one question. The grading fields say
% what is correct, how many points it is worth, and how to compare.
selections = struct();
selections(1).MenuChar = '1';
selections(1).Text = ') What is 1+1?';
selections(1).AnswerGradingCorrect = '2';
selections(1).AnswerGradingPoints = 1;
selections(1).AnswerGradingType = 'exact match';
selections(1).AnswerGradingOptions = {[]};

selections(2).MenuChar = '2';
selections(2).Text = ') What is your quest?';
selections(2).AnswerGradingCorrect = 'grail';
selections(2).AnswerGradingPoints = 1;
selections(2).AnswerGradingType = 'contains word';
selections(2).AnswerGradingOptions = {'IgnoreCase'};

% A line whose MenuChar is a letter (here, quit) is not graded
selections(3).MenuChar = 'q';
selections(3).Text = '(Q)uit this menu.';

% The answers, as the menu records them: text, one per line
answers = {'2'; 'To seek the Grail'; ''};

% Grade, and print each problem and the score to the console (fid = 1)
[overallScore, actualScoresEachQuestion, possibleScoresEachQuestion] = fcn_DebugTools_gradeAnswers(selections, answers, 1);

% Check variable values
assert(isequal(overallScore, 1));
assert(isequal(actualScoresEachQuestion, [1; 1]));
assert(isequal(possibleScoresEachQuestion, [1; 1]));

%% DEMO case: make the grade code a student enters in Canvas
figNum = 10002;
titleString = sprintf('DEMO case: make the grade code a student enters in Canvas');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% The code scrambles the folder number and the score, with the assignment
% name as the seed (fcn_DebugTools_hashStrings)
assignmentString = 'ExampleQuiz';
folderNumberString = '9000000';
overallScoreString = sprintf('%.2f', 1.00);
gradeCode = fcn_DebugTools_hashStrings(assignmentString, cat(2, folderNumberString, overallScoreString));
fprintf(1,'Grade code: %s\n', gradeCode);

% The instructor reads the code back with the same seed
assert(strcmp(fcn_DebugTools_hashStrings(assignmentString, gradeCode, 1), '90000001.00'));

%% DEMO case: make the codes for a class list (the instructor's step)
figNum = 10003;
titleString = sprintf('DEMO case: make the codes for a class list');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% The folder numbers handed out at the start of the semester (no meaning
% outside the course; D066)
CanvasIDs = [
    7085227
    7085590
    7145438
    7155055
    7156922
    7157589
    7194990
    7197975
    7199509
    7199628
    7199973
    7199975
    7202486
    7202507
    7203486
    7203748
    7204194
    7205689
    7205928
    7210018
    7213254
    7215457
    7220197
    7222040
    7223846
    7273950
    7363368
    9000000
    9111111
    9222222
    ];

% The code for a full score, for each number on the list
assignmentString = 'Week01_Quiz01';
overallScoreString = sprintf('%.2f',1.00);
fprintf(1,'\nGrade codes for: %s\n',assignmentString);
gradeCodes = cell(length(CanvasIDs),1);
for ith_ID = 1:length(CanvasIDs)
    folderNumberString = sprintf('%.0d',CanvasIDs(ith_ID));
    resultString = cat(2,folderNumberString,overallScoreString);
    gradeCodes{ith_ID} = fcn_DebugTools_hashStrings(assignmentString, resultString);
    fprintf(1,'%s\n',gradeCodes{ith_ID});
end

% Each code reads back to its number and the score
for ith_ID = 1:length(CanvasIDs)
    readBack = fcn_DebugTools_hashStrings(assignmentString, gradeCodes{ith_ID}, 1);
    assert(strcmp(readBack, cat(2, sprintf('%.0d',CanvasIDs(ith_ID)), overallScoreString)));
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

%% TEST case: each grading type gives the expected points
figNum = 20001;
titleString = sprintf('TEST case: each grading type gives the expected points');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% grading type, correct answer, options, answer given, points, points earned
gradingCases = {
    'not empty',     nan,     {[]},           'anything',          1, 1
    'not empty',     nan,     {[]},           '',                  1, 0
    'exact match',   '2',     {[]},           '2',                 1, 1
    'exact match',   'B',     {[]},           'b',                 1, 1   % case is ignored
    'exact match',   '2',     {[]},           '3',                 1, 0
    'exact match',   '2',     {[]},           '',                  1, 0
    'contains word', 'grail', {[]},           'the grail',         1, 1
    'contains word', 'grail', {[]},           'Grail',             1, 0   % case counts without IgnoreCase
    'contains word', 'grail', {'IgnoreCase'}, 'Grail',             1, 1
    'contains word', 'grail', {[]},           '',                  1, 0
    'within range',  [],      {[2 5]},        '2',                 1, 1   % the ends count
    'within range',  [],      {[2 5]},        '5',                 1, 1
    'within range',  [],      {[2 5]},        '2.5',               1, 1
    'within range',  [],      {[2 5]},        '5.1',               1, 0
    'within range',  [],      {[2 5]},        'not a number',      1, 0
    'exact match',   '2',     {[]},           '2',                 3, 3   % points are scaled
    'Exact Match',   '2',     {[]},           '2',                 1, 1   % the type's case is ignored
    };
for ith_case = 1:size(gradingCases,1)
    oneQuestion = fcn_INTERNAL_oneQuestion(gradingCases{ith_case,1}, gradingCases{ith_case,2}, gradingCases{ith_case,3}, gradingCases{ith_case,5});
    [~, actualScores, possibleScores] = fcn_DebugTools_gradeAnswers(oneQuestion, {gradingCases{ith_case,4}; ''});
    assert(isequal(actualScores, gradingCases{ith_case,6}), ...
        'Case %d (%s, answer ''%s''): expected %g points, got %g', ...
        ith_case, gradingCases{ith_case,1}, gradingCases{ith_case,4}, gradingCases{ith_case,6}, actualScores);
    assert(isequal(possibleScores, gradingCases{ith_case,5}));
end

%% TEST case: the original example quiz scores 0.75, then 1.00 with IgnoreCase
figNum = 20002;
titleString = sprintf('TEST case: the original example quiz scores 0.75, then 1.00 with IgnoreCase');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

selections = fcn_INTERNAL_exampleQuizSelections();
answers = cell(length(selections),1);
answers{1}= '900000000';
answers{2}= '2';
answers{3}= 'B';
answers{4}= 'Grail';
answers{5}= '2.5';

% Question 4 wants 'grail' and case counts, so 'Grail' is wrong
[overallScore, actualScoresEachQuestion, possibleScoresEachQuestion, correctAnswers] = fcn_DebugTools_gradeAnswers(selections,answers);
assert(isequal(round(overallScore,2),0.75))
assert(isequal(actualScoresEachQuestion, [0; 1; 1; 0; 1]));
assert(isequal(possibleScoresEachQuestion, [0; 1; 1; 1; 1]));
assert(isequal(size(correctAnswers), size(answers)));
assert(isequal(correctAnswers(2:4), {'2'; 'B'; 'grail'}));
assert(isnan(correctAnswers{1}));

% With IgnoreCase on question 4, every graded answer is right
selections(4).AnswerGradingOptions = {'IgnoreCase'};
overallScore = fcn_DebugTools_gradeAnswers(selections,answers);
assert(isequal(round(overallScore,2),1.00))

%% TEST case: only the numbered lines before the first letter are graded
figNum = 20003;
titleString = sprintf('TEST case: only the numbered lines before the first letter are graded');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% The example quiz has 5 numbered lines, then g, s and q: 5 scores
selections = fcn_INTERNAL_exampleQuizSelections();
answers = {'900000000'; '2'; 'B'; 'grail'; '2.5'; 'GRADED'; 'SUBMITTED'; ''};
[~, actualScoresEachQuestion, possibleScoresEachQuestion] = fcn_DebugTools_gradeAnswers(selections,answers);
assert(isequal(numel(actualScoresEachQuestion), 5));
assert(isequal(numel(possibleScoresEachQuestion), 5));

%% TEST case: what is printed, to the console and to a file
figNum = 20004;
titleString = sprintf('TEST case: what is printed, to the console and to a file');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

selections = fcn_INTERNAL_exampleQuizSelections();
answers = {'900000000'; '2'; 'B'; 'Grail'; '2.5'; ''; ''; ''};

% With no fid, nothing is printed
printedText = evalc('fcn_DebugTools_gradeAnswers(selections,answers);');
assert(isempty(printedText), 'With no fid, nothing should print; printed: %s', printedText);

% With a file's fid, each problem and the totals go to the file
testFile = [tempname '.txt'];
fid = fopen(testFile, 'w');
fcn_DebugTools_gradeAnswers(selections, answers, fid);
fclose(fid);
fileText = fileread(testFile);
delete(testFile);
assert(contains(fileText, 'Problem 2: ) What is 1+1?: Correct Answer: 2 Student Answer: 2'));
assert(contains(fileText, 'Correct Answer: Contains:grail Student Answer: Grail'));
assert(contains(fileText, 'Correct Answer: Between_2.00000_and_5.00000 Student Answer: 2.5'));
assert(contains(fileText, 'Total Points Earned: 3.0000'));
assert(contains(fileText, 'Total Points Possible: 4.0000'));
assert(contains(fileText, 'Overall score: 0.7500'));

%% TEST case: the original week-1 quiz, answered through the menu
figNum = 20005;
titleString = sprintf('TEST case: the original week-1 quiz, answered through the menu');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% The quiz picks its true/false question from a list, by a seed. The
% original asked a person for the seed; here it is fixed.
[selections, possibleQuestions, problemsToUse] = fcn_INTERNAL_week01QuizSelections(9000000);
correctAnswer = possibleQuestions(problemsToUse(1)).CorrectAnswer;

% Scripted answers: question 1 is 9000000, question 2 the right answer,
% then g grades and q quits. While answers are scripted, the grade line's
% "Press any key" pause does not wait.
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES', cat(2, '1|9000000|2|', correctAnswer, '|g|q'));
responsesCleanup = onCleanup(@() setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES', ''));
answers = fcn_DebugTools_menuManageSelections(selections, 1);
clear responsesCleanup

assert(isequal(answers(1:2), {'9000000'; correctAnswer}));
assert(isequal(answers{3}, 'GRADED'), 'The grade line should have marked itself GRADED');
overallScore = fcn_DebugTools_gradeAnswers(selections, answers);
assert(isequal(overallScore, 1));

% A wrong true/false answer scores half (two questions, one point each)
answers{2} = num2str(1 - str2double(correctAnswer));
overallScore = fcn_DebugTools_gradeAnswers(selections, answers);
assert(isequal(overallScore, 0.5));

%% TEST case: an unknown grading type, or a range with no ends, warns and scores 0
figNum = 20006;
titleString = sprintf('TEST case: an unknown grading type, or a range with no ends, warns and scores 0');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

lastwarn('');
oneQuestion = fcn_INTERNAL_oneQuestion('sounds like', 'grail', {[]}, 1);
[~, actualScores] = fcn_DebugTools_gradeAnswers(oneQuestion, {'grail'; ''});
assert(isequal(actualScores, 0));
assert(contains(lastwarn, 'Unable to find grading type'), 'Expected a warning naming the grading type');

lastwarn('');
oneQuestion = fcn_INTERNAL_oneQuestion('within range', [], {[]}, 1);
[~, actualScores] = fcn_DebugTools_gradeAnswers(oneQuestion, {'3'; ''});
assert(isequal(actualScores, 0));
assert(contains(lastwarn, 'Range option not given'), 'Expected a warning that the range is missing');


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

%% FAST case: fid = -1 gives the same scores and prints nothing
figNum = 80001;
fprintf(1,'Figure: %.0f: FAST mode, fid = -1\n',figNum);

selections = fcn_INTERNAL_exampleQuizSelections();
answers = {'900000000'; '2'; 'B'; 'Grail'; '2.5'; ''; ''; ''};
[overallScoreNormal, actualNormal, possibleNormal] = fcn_DebugTools_gradeAnswers(selections, answers);
printedText = evalc('[overallScoreFast, actualFast, possibleFast] = fcn_DebugTools_gradeAnswers(selections, answers, -1);');
assert(isempty(printedText));
assert(isequal(overallScoreFast, overallScoreNormal));
assert(isequal(actualFast, actualNormal));
assert(isequal(possibleFast, possibleNormal));

%% FAST case: compare the speed of normal and fast mode
figNum = 80002;
fprintf(1,'Figure: %.0f: FAST mode comparison\n',figNum);

selections = fcn_INTERNAL_exampleQuizSelections();
answers = {'900000000'; '2'; 'B'; 'Grail'; '2.5'; ''; ''; ''};
Niterations = 50;
tic;
for ith_test = 1:Niterations
    fcn_DebugTools_gradeAnswers(selections, answers);
end
slowMethod = toc;
tic;
for ith_test = 1:Niterations
    fcn_DebugTools_gradeAnswers(selections, answers, -1);
end
fastMethod = toc;
fprintf(1,'Normal mode: %.3f ms per call; fast mode: %.3f ms per call\n', ...
    1000*slowMethod/Niterations, 1000*fastMethod/Niterations);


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

% (none)

%% Fail conditions
if 1==0
    % No answers given
    fcn_DebugTools_gradeAnswers(fcn_INTERNAL_exampleQuizSelections());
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

%% fcn_INTERNAL_oneQuestion
function selections = fcn_INTERNAL_oneQuestion(gradingType, gradingCorrect, gradingOptions, gradingPoints)
% A menu of one graded question, then a quit line (not graded)
selections = struct();
selections(1).MenuChar = '1';
selections(1).Text = ') The one question';
selections(1).AnswerGradingCorrect = gradingCorrect;
selections(1).AnswerGradingPoints = gradingPoints;
selections(1).AnswerGradingType = gradingType;
selections(1).AnswerGradingOptions = gradingOptions;
selections(2).MenuChar = 'q';
selections(2).Text = '(Q)uit this menu.';
end % Ends fcn_INTERNAL_oneQuestion

%% fcn_INTERNAL_menuRow
function row = fcn_INTERNAL_menuRow(menuChar, problemTagString, text, answerType, gradingCorrect, gradingPoints, gradingType, gradingOptions)
% One numbered question of the original example quiz, with its grading
% fields. answerType: 'integer', 'number' or 'text'. problemTagString: a
% short tag for the question (neither the menu nor the grader reads it).
row.MenuChar = menuChar;
row.ProblemTagString = problemTagString;
row.Text = text;
row.AnswerDefault = '-missing-';
switch answerType
    case 'integer'
        row.AnswerType = '1column_of_integers';
        row.AnswerConversionFunction = 'str2double';
        row.AnswerTypeOptions = [1 1];
        row.AnswerPrintFormat = '%.0f';
    case 'number'
        row.AnswerType = '1column_of_numbers';
        row.AnswerConversionFunction = 'str2double';
        row.AnswerTypeOptions = [1 1];
        row.AnswerPrintFormat = '%.3f';
    otherwise
        row.AnswerType = '_of_char_strings';
        row.AnswerConversionFunction = '';
        row.AnswerTypeOptions = [];
        row.AnswerPrintFormat = '%s';
end
row.FunctionMore = 'why';
row.FunctionMoreInputs = {30};
row.FunctionSubmission = '[answers, numBadOptionInputs, flag_exitMain] = fcn_INTERNAL_enterData(answers, selections, selectedOptionCharacters, numBadOptionInputs);';
row.FunctionSubmissionOptions = {'.'};
row.isAllowableMenuOption = true;
row.AnswerGradingCorrect = gradingCorrect;
row.AnswerGradingPoints = gradingPoints;
row.AnswerGradingType = gradingType;
row.AnswerGradingOptions = gradingOptions;
end % Ends fcn_INTERNAL_menuRow

%% fcn_INTERNAL_actionRow
function row = fcn_INTERNAL_actionRow(menuChar, problemTagString, text, answerDefault, answerPrintFormat, functionSubmission)
% One action line (grade, submit, quit): not graded
row.MenuChar = menuChar;
row.ProblemTagString = problemTagString;
row.Text = text;
row.AnswerDefault = answerDefault;
row.AnswerType = '1column_of_integers';
row.AnswerConversionFunction = 'str2double';
row.AnswerTypeOptions = [1 1];
row.AnswerPrintFormat = answerPrintFormat;
row.FunctionMore = '';
row.FunctionMoreInputs = [];
row.FunctionSubmission = functionSubmission;
row.FunctionSubmissionOptions = {'.'};
row.isAllowableMenuOption = true;
row.AnswerGradingCorrect = [];
row.AnswerGradingPoints = 0;
row.AnswerGradingType = '';
row.AnswerGradingOptions = {[]};
end % Ends fcn_INTERNAL_actionRow

%% fcn_INTERNAL_gradeLines
function gradeLines = fcn_INTERNAL_gradeLines()
% The grade line's code, run by the menu: grade, make the grade code,
% print them, and mark the grade line GRADED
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
end % Ends fcn_INTERNAL_gradeLines

%% fcn_INTERNAL_exampleQuizSelections
function selections = fcn_INTERNAL_exampleQuizSelections()
% The original test's example quiz: 5 graded questions (the first, the
% folder number, worth 0 points), then grade, submit and quit
selections = fcn_INTERNAL_menuRow('1', 'CanvasNumber', ') What is your Canvas number?', 'integer', nan, 0, 'not empty', {[]});
selections(2) = fcn_INTERNAL_menuRow('2', 'WhatNumber', ') What is 1+1?', 'integer', '2', 1, 'exact match', {[]});
selections(3) = fcn_INTERNAL_menuRow('3', 'WhatName', ') What is the letter after "A"?', 'text', 'B', 1, 'exact match', {[]});
selections(4) = fcn_INTERNAL_menuRow('4', 'WhatQuest', ') What is your quest?', 'text', 'grail', 1, 'contains word', {[]});
selections(5) = fcn_INTERNAL_menuRow('5', 'WhatRange', ') What is a number between 2 and 5?', 'number', [], 1, 'within range', {[2 5]});
selections(6) = fcn_INTERNAL_actionRow('g', 'Grade', '(G)rade this assignment.', '-unsubmitted-', '%s', fcn_INTERNAL_gradeLines());
selections(7) = fcn_INTERNAL_actionRow('s', 'Submit', '(S)ubmit this assignment.', '-unsubmitted-', '%.0f', 'answers = fcn_INTERNAL_prepDataForSave(answers)');
selections(8) = fcn_INTERNAL_actionRow('q', 'Quit', '(Q)uit this menu.', ' ', '%.0f', 'flag_exitMain = 1; fprintf(1,''Quitting\\n'');');
selections(1).AssignmentString = 'ExampleQuiz';
end % Ends fcn_INTERNAL_exampleQuizSelections

%% fcn_INTERNAL_week01QuizSelections
function [selections, possibleQuestions, problemsToUse] = fcn_INTERNAL_week01QuizSelections(rngSeed)
% The original "Quiz type release" (script_Week01_Quiz01, 2026_08_24):
% the folder number, then one true/false question picked from a list by
% the seed; grade, submit and quit. The random number generator is put
% back as it was afterwards.

% The folder number (not graded for points beyond being there)
selections = fcn_INTERNAL_menuRow('1', 'WhatNumber', ') Identity information: What is the 7-digit folder number that was emailed to you?', 'integer', nan, 1, 'not empty', {[]});

% The true/false questions to pick from
numPossible = 0;
numPossible = numPossible+1;
possibleQuestions(numPossible).ProblemTagString ='Final';
possibleQuestions(numPossible).Text = ' Final: Is there a final in this class?  (1=yes, 0=no)';
possibleQuestions(numPossible).CorrectAnswer = '0';

numPossible = numPossible+1;
possibleQuestions(numPossible).ProblemTagString ='Emails';
possibleQuestions(numPossible).Text = ' Email: Will the emails to the professor, snb10@psu.edu and sbrennan@psu.edu go to the same inbox?  (1=yes, 0=no)';
possibleQuestions(numPossible).CorrectAnswer = '1';

numPossible = numPossible+1;
possibleQuestions(numPossible).ProblemTagString ='NumExams1';
possibleQuestions(numPossible).Text = ' : Are there 3 exams in this class?  (1=yes, 0=no)';
possibleQuestions(numPossible).CorrectAnswer = '1';

numPossible = numPossible+1;
possibleQuestions(numPossible).ProblemTagString ='NumExams2';
possibleQuestions(numPossible).Text = ' : Are there 4 exams in this class?  (1=yes, 0=no)';
possibleQuestions(numPossible).CorrectAnswer = '0';

numPossible = numPossible+1;
possibleQuestions(numPossible).ProblemTagString ='ClassNumber';
possibleQuestions(numPossible).Text = ' : Does the class number (452) go in every email subject line?  (1=yes, 0=no)';
possibleQuestions(numPossible).CorrectAnswer = '1';

numPossible = numPossible+1;
possibleQuestions(numPossible).ProblemTagString ='ExamsOpenNote';
possibleQuestions(numPossible).Text = ' : Are exams open-note?  (1=yes, 0=no)';
possibleQuestions(numPossible).CorrectAnswer = '0';

numPossible = numPossible+1;
possibleQuestions(numPossible).ProblemTagString ='AIonHW';
possibleQuestions(numPossible).Text = ' : Are AI tools allowed on the homework?  (1=yes, 0=no)';
possibleQuestions(numPossible).CorrectAnswer = '1';

numPossible = numPossible+1;
possibleQuestions(numPossible).ProblemTagString ='AIonExams';
possibleQuestions(numPossible).Text = ' : Are AI tools allowed on the exams?  (1=yes, 0=no)';
possibleQuestions(numPossible).CorrectAnswer = '0';

numPossible = numPossible+1;
possibleQuestions(numPossible).ProblemTagString ='MissClassReasonableExcuse';
possibleQuestions(numPossible).Text = ' : Can students miss two classes with reasonable excuses?  (1=yes, 0=no)';
possibleQuestions(numPossible).CorrectAnswer = '1';

numPossible = numPossible+1;
possibleQuestions(numPossible).ProblemTagString ='ThanksgivingFlight';
possibleQuestions(numPossible).Text = ' : Is getting a better Thanksgiving flight an excused reason to miss class?  (1=yes, 0=no)';
possibleQuestions(numPossible).CorrectAnswer = '0';

numPossible = numPossible+1;
possibleQuestions(numPossible).ProblemTagString ='StudnetsHelpEachOther';
possibleQuestions(numPossible).Text = ' : Are students allowed to help each other on the homework?  (1=yes, 0=no)';
possibleQuestions(numPossible).CorrectAnswer = '1';

% Pick the question by the seed, and put the generator back afterwards
numTrueFalse = 1;
rngBefore = rng;
rng(rngSeed);
problemsToUse = randperm(numPossible, numTrueFalse);
rng(rngBefore);

thisProblemID = problemsToUse(1);
selections(2) = fcn_INTERNAL_menuRow('2', possibleQuestions(thisProblemID).ProblemTagString,possibleQuestions(thisProblemID).Text, 'integer', ...
    possibleQuestions(thisProblemID).CorrectAnswer, 1, 'exact match', {[]});

% Grade, submit (packages the answers with another library; not used by
% the tests) and quit
selections(3) = fcn_INTERNAL_actionRow('g', 'Grade', '(G)rade this assignment.', '-unsubmitted-', '%s', fcn_INTERNAL_gradeLines());
selections(4) = fcn_INTERNAL_actionRow('s', 'Submit', '(S)ubmit this assignment.', '-unsubmitted-', '%s', { ...
    'submissionFileName = cat(2,''SUBMISSION_Week01_HW01_'',answers{1});';
    'zipName = fullfile(pwd,''Submissions'',submissionFileName);';
    'typeList = {''var'', ''var''};';
    'nameList = {''answers'', ''timelog''};';
    'fcn_PrepareSubmission_packageAnswers(zipName, typeList, nameList, answers, timelog, (1));';
    'fcn_DebugTools_cprintf(''*Green'',''Submission prepared.'');';
    'fprintf(1,''\\nThe file: \\n\\t%%s\\nwas just created.\\n'',zipName)';
    'fprintf(1,''Press any key to continue'');';
    'pause;';
    'answers{end-1} = ''SUBMITTED'';';
    });
selections(5) = fcn_INTERNAL_actionRow('q', 'Quit', '(Q)uit this menu.', ' ', '%.0f', 'flag_exitMain = 1; fprintf(1,''Quitting\\n'');');
selections(1).AssignmentString = 'Week01_Quiz01';
end % Ends fcn_INTERNAL_week01QuizSelections
