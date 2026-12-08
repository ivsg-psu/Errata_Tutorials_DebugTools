% script_test_fcn_DebugTools_doStringsMatch
% Tests fcn_DebugTools_doStringsMatch
% Written in 2022_12_09 by S.Brennan
%
% IVSG template: test script v1.0 (2026-11-29)

% REVISION HISTORY:
%
% 2022_12_09
% - first write of the code
%
% 2023_01_17:
% - moved out of the AutoExam codeset, into DebugTools
%
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Formatted revision lists to Markdown format
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_doStringsMatch
%   % * TESTs 20001-20004: FigNum in every form (positional, Name=Value,
%   %   % 'Name',value, any case, short name), fast mode, an answer that
%   %   % reads like an option name, and wrong calls (W026, L016)
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_doStringsMatch (W027 c)
%   % * The template's layout, each case with a figure number and title:
%   %   % the first two cases are DEMOs 10001-10002, the next ten are
%   %   % TESTs 20001-20010; the W026 cases follow as TESTs 20011-20013,
%   %   % and their fast-mode case is now FAST 80001; BUG and Fail
%   %   % sections shown
%   % * The "IVSG template: test script v1.0" line added (W027 e); no change to the code

% TO-DO:
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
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

%% DEMO case: identical characters match
figNum = 10001;
fprintf(1,'Figure %.0f: DEMO case: identical characters match\n', figNum);
result = fcn_DebugTools_doStringsMatch('a','a');
assert(result);

%% DEMO case: identical characters, different cases, match
figNum = 10002;
fprintf(1,'Figure %.0f: DEMO case: identical characters, different cases, match\n', figNum);
student_answer = 'A';
correct_answers = 'a';
result = fcn_DebugTools_doStringsMatch(student_answer,correct_answers);
assert(result);

student_answer = 'a';
correct_answers = 'A';
result = fcn_DebugTools_doStringsMatch(student_answer,correct_answers);
assert(result);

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

%% TEST case: student answer is part of correct answer, so true
figNum = 20001;
fprintf(1,'Figure %.0f: TEST case: answer is part of the correct answers, so true\n', figNum);
student_answer = 'a';
correct_answers = 'abc';
result = fcn_DebugTools_doStringsMatch(student_answer,correct_answers);
assert(result);

%% TEST case: student answer is part of correct answer, so true, checking case
figNum = 20002;
fprintf(1,'Figure %.0f: TEST case: answer is part of the correct answers, other case, so true\n', figNum);
student_answer = 'A';
correct_answers = 'abc';
result = fcn_DebugTools_doStringsMatch(student_answer,correct_answers);
assert(result);

%% TEST case: student repeats a correct letter twice (FALSE)
figNum = 20003;
fprintf(1,'Figure %.0f: TEST case: a correct letter repeated twice is false\n', figNum);
student_answer = 'aa';
correct_answers = 'abc';
result = fcn_DebugTools_doStringsMatch(student_answer,correct_answers);
assert(result==false);

%% TEST case: student repeats a correct letter three times (FALSE)
figNum = 20004;
fprintf(1,'Figure %.0f: TEST case: a correct letter repeated three times is false\n', figNum);
student_answer = 'aaa';
correct_answers = 'abc';
result = fcn_DebugTools_doStringsMatch(student_answer,correct_answers);
assert(result==false);

%% TEST case: student answer is part of correct answer but too many guesses (FALSE)
figNum = 20005;
fprintf(1,'Figure %.0f: TEST case: too many guesses is false\n', figNum);
student_answer = 'ab';
correct_answers = 'abc';
result = fcn_DebugTools_doStringsMatch(student_answer,correct_answers);
assert(result==false);

%% TEST case: student answer and correct answer mixed up (FALSE)
figNum = 20006;
fprintf(1,'Figure %.0f: TEST case: answer and correct answers swapped is false\n', figNum);
student_answer = 'abc';
correct_answers = 'a';
result = fcn_DebugTools_doStringsMatch(student_answer,correct_answers);
assert(result==false);

%% TEST case: student answer and correct answer are complex strings
figNum = 20007;
fprintf(1,'Figure %.0f: TEST case: whole words match\n', figNum);
student_answer = 'yes';
correct_answers = 'yes';
result = fcn_DebugTools_doStringsMatch(student_answer,correct_answers);
assert(result);

%% TEST case: complex strings, case insensitive
figNum = 20008;
fprintf(1,'Figure %.0f: TEST case: whole words match, any case\n', figNum);
student_answer = 'YeS';
correct_answers = 'yes';
result = fcn_DebugTools_doStringsMatch(student_answer,correct_answers);
assert(result);

student_answer = 'YeS';
correct_answers = 'YES';
result = fcn_DebugTools_doStringsMatch(student_answer,correct_answers);
assert(result);

student_answer = 'Y';
correct_answers = 'YES';
result = fcn_DebugTools_doStringsMatch(student_answer,correct_answers);
assert(result);

student_answer = 'N';
correct_answers = 'No';
result = fcn_DebugTools_doStringsMatch(student_answer,correct_answers);
assert(result);

%% TEST case: complex strings, all capitals against all lower case
figNum = 20009;
fprintf(1,'Figure %.0f: TEST case: all capitals against all lower case\n', figNum);
student_answer = 'NO';
correct_answers = 'no';
result = fcn_DebugTools_doStringsMatch(student_answer,correct_answers);
assert(result);

%% TEST case: N/A entries don't trigger correct answers (if "A" is an answer)
figNum = 20010;
fprintf(1,'Figure %.0f: TEST case: N/A does not match an answer A\n', figNum);
student_answer = 'N/A';
correct_answers = 'abc';
result = fcn_DebugTools_doStringsMatch(student_answer,correct_answers);
assert(result==false);

%% TEST case: every form of FigNum gives the same result (W026, L016)
figNum = 20011;
fprintf(1,'Figure %.0f: TEST case: every form of FigNum gives the same result\n', figNum);
for expected = [true false]
    if expected
        student_answer = 'A';   % a match
    else
        student_answer = 'ab';  % not a match: too many guesses
    end
    correct_answers = 'abc';
    assert(isequal(fcn_DebugTools_doStringsMatch(student_answer, correct_answers), expected));               % no FigNum
    assert(isequal(fcn_DebugTools_doStringsMatch(student_answer, correct_answers, []), expected));           % old positional form, empty
    assert(isequal(fcn_DebugTools_doStringsMatch(student_answer, correct_answers, 5), expected));            % old positional form
    assert(isequal(fcn_DebugTools_doStringsMatch(student_answer, correct_answers, FigNum=5), expected));     % Name=Value
    assert(isequal(fcn_DebugTools_doStringsMatch(student_answer, correct_answers, FigNum=[]), expected));    % Name=Value, empty
    assert(isequal(fcn_DebugTools_doStringsMatch(student_answer, correct_answers, 'FigNum', 5), expected));  % 'Name',value pair
    assert(isequal(fcn_DebugTools_doStringsMatch(student_answer, correct_answers, "FigNum", 5), expected));  % "Name",value pair
    assert(isequal(fcn_DebugTools_doStringsMatch(student_answer, correct_answers, 'fignum', 5), expected));  % any case
    assert(isequal(fcn_DebugTools_doStringsMatch(student_answer, correct_answers, Fig=5), expected));        % a short start of the name
end

%% TEST case: a correct answer that reads like an option name stays a value (W026)
figNum = 20012;
fprintf(1,'Figure %.0f: TEST case: an answer that reads like an option name stays a value\n', figNum);
% Required inputs are always read by position, so text such as 'FigNum'
% given as the answers is compared, not read as an option name
assert(fcn_DebugTools_doStringsMatch('FigNum', 'FigNum'));

%% TEST case: wrong calls stop with an error (W026, L016)
figNum = 20013;
fprintf(1,'Figure %.0f: TEST case: wrong calls stop with an error\n', figNum);
% FigNum given both ways
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_doStringsMatch('a', 'abc', 5, FigNum=6)), ...
    'DebugTools:doStringsMatch:bothForms'));
% An option name with no value
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_doStringsMatch('a', 'abc', 'FigNum'))));
% An unknown option name
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_doStringsMatch('a', 'abc', Color=5))));
% Too many inputs
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_doStringsMatch('a', 'abc', 5, 6))));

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

%% FAST case: fast mode in every form, FigNum=-1 (W026, L016)
figNum = 80001;
fprintf(1,'Figure %.0f: FAST case: fast mode in every form\n', figNum);
assert(fcn_DebugTools_doStringsMatch('A', 'abc', -1));             % old positional form
assert(fcn_DebugTools_doStringsMatch('A', 'abc', FigNum=-1));      % Name=Value
assert(fcn_DebugTools_doStringsMatch('A', 'abc', 'FigNum', -1));   % 'Name',value pair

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
    %% ERROR for too few inputs (no correct answers)
    fcn_DebugTools_doStringsMatch('a');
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
