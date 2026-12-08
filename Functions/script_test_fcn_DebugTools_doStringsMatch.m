% script_test_fcn_DebugTools_doStringsMatch
% Tests fcn_DebugTools_doStringsMatch
% Written in 2022_12_09 by S.Brennan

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

% TO-DO:
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - fill in to-do items here.

% Test cases
%% simple string comparisons, identical characters that are same
result = fcn_DebugTools_doStringsMatch('a','a');
assert(result);

%% simple string comparisons, identical characters that are same, but different cases
student_answer = 'A';
correct_answers = 'a';
result = fcn_DebugTools_doStringsMatch(student_answer,correct_answers);
assert(result);

student_answer = 'a';
correct_answers = 'A';
result = fcn_DebugTools_doStringsMatch(student_answer,correct_answers);
assert(result);

%% simple string comparisons, student answer is part of correct answer so true
student_answer = 'a';
correct_answers = 'abc';
result = fcn_DebugTools_doStringsMatch(student_answer,correct_answers);
assert(result);

%% simple string comparisons, student answer is part of correct answer so true, checking case
student_answer = 'A';
correct_answers = 'abc';
result = fcn_DebugTools_doStringsMatch(student_answer,correct_answers);
assert(result);

%% simple string comparisons, student answer is part of correct answer so true, checking to produce false result if student repeats (FALSE)
student_answer = 'aa';
correct_answers = 'abc';
result = fcn_DebugTools_doStringsMatch(student_answer,correct_answers);
assert(result==false);

%% simple string comparisons, student answer is part of correct answer so true, checking repeats (FALSE)
student_answer = 'aaa';
correct_answers = 'abc';
result = fcn_DebugTools_doStringsMatch(student_answer,correct_answers);
assert(result==false);

%% simple string comparisons, student answer is part of correct answer but too many guesses (FALSE)
student_answer = 'ab';
correct_answers = 'abc';
result = fcn_DebugTools_doStringsMatch(student_answer,correct_answers);
assert(result==false);

%% simple string comparisons, student answer and correct answer mixed up (FALSE)
student_answer = 'abc';
correct_answers = 'a';
result = fcn_DebugTools_doStringsMatch(student_answer,correct_answers);
assert(result==false);

%% simple string comparisons, student answer and correct answer are complex strings
student_answer = 'yes';
correct_answers = 'yes';
result = fcn_DebugTools_doStringsMatch(student_answer,correct_answers);
assert(result);

%% simple string comparisons, student answer and correct answer are complex strings, case insensitive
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

student_answer = 'NO';
correct_answers = 'no';
result = fcn_DebugTools_doStringsMatch(student_answer,correct_answers);
assert(result);

%% Checking N/A entries, that they don't trigger correct answers (if "A" is an answer)
student_answer = 'N/A';
correct_answers = 'abc';
result = fcn_DebugTools_doStringsMatch(student_answer,correct_answers);
assert(result==false);

%% TEST case: every form of FigNum gives the same result (W026, L016)
fprintf(1,'Figure 20001: TEST case: every form of FigNum gives the same result\n');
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

%% TEST case: fast mode in every form, FigNum=-1 (W026, L016)
fprintf(1,'Figure 20002: TEST case: fast mode in every form\n');
assert(fcn_DebugTools_doStringsMatch('A', 'abc', -1));             % old positional form
assert(fcn_DebugTools_doStringsMatch('A', 'abc', FigNum=-1));      % Name=Value
assert(fcn_DebugTools_doStringsMatch('A', 'abc', 'FigNum', -1));   % 'Name',value pair

%% TEST case: a correct answer that reads like an option name stays a value (W026)
% Required inputs are always read by position, so text such as 'FigNum'
% given as the answers is compared, not read as an option name
fprintf(1,'Figure 20003: TEST case: an answer that reads like an option name stays a value\n');
assert(fcn_DebugTools_doStringsMatch('FigNum', 'FigNum'));

%% TEST case: wrong calls stop with an error (W026, L016)
fprintf(1,'Figure 20004: TEST case: wrong calls stop with an error\n');
% FigNum given both ways
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_doStringsMatch('a', 'abc', 5, FigNum=6)), ...
    'DebugTools:doStringsMatch:bothForms'));
% An option name with no value
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_doStringsMatch('a', 'abc', 'FigNum'))));
% An unknown option name
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_doStringsMatch('a', 'abc', Color=5))));
% Too many inputs
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_doStringsMatch('a', 'abc', 5, 6))));

%% Functions follow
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