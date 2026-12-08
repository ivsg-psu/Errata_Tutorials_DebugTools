% script_test_fcn_DebugTools_number2string
% This is a script to exercise the function: fcn_DebugTools_number2string.m
% This function was written on 2021_12_12 by S. Brennan
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: test script v1.0 (2026-11-29)

% REVISION HISTORY:
%
% 2022_11_14:
% - wrote the code originally by copying out of old Exam2 code
%
% 2021_12_12:
% - first write of the script
%
% 2023_02_17
% - copied code out of AutoExam and into DebugTools
%
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Formatted revision lists to Markdown format
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_number2string
%   % * Put in the DEMO/TEST/FAST/BUG layout; every earlier case kept, as
%   %   % TEST 20001-20007
%   % * New TESTs 20008-20011 for the both-form inputs (W026 pilot): the old
%   %   % positional figNum and FigNum=... give the same result, in normal
%   %   % and fast mode; giving both is an error; too many inputs is an error
%   % * New TESTs 20012-20017, one labeled section per Name=Value form
%   %   % (L016): FigNum=5; 'FigNum',5 and "FigNum",5; any case; fast
%   %   % mode in each form; a short start of the name (Fig=5) works; an
%   %   % unknown name and a name with no value are errors
%   % * FAST 80001: normal and fast mode, both forms, timed and printed
%   % * DEMO 10001 is the plain call a student would type, its input
%   %   % explained (L018)
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_number2string (W027 e)
%   % * Added the "IVSG template: test script v1.0" line, as in the
%   %   % template's example files. No change to the code

% TO-DO:
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - fill in to-do items here.

%% Set up the workspace
close all;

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

%% DEMO case: a number with many decimals prints with two
figNum = 10001;
fprintf(1,'Figure %.0f: DEMO case: a number with many decimals prints with two\n', figNum);

% The number to print; the result is text, with a sensible number of
% decimal places for the number's size
stringNumber = fcn_DebugTools_number2string(2.333333333);

% Check the result
assert(ischar(stringNumber));
assert(isequal(stringNumber,'2.33'));
fprintf(1,'%s\n',stringNumber);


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

fprintf(1,'Figure: 2XXXXXX: TEST mode cases\n');

%% TEST case: an empty number gives a space
fprintf(1,'Figure 20001: TEST case: an empty number gives a space\n');
stringNumber = fcn_DebugTools_number2string([]);
assert(isequal(stringNumber,' '));

%% TEST case: many forms of zero
fprintf(1,'Figure 20002: TEST case: many forms of zero\n');
assert(isequal(fcn_DebugTools_number2string(0),'0'));
assert(isequal(fcn_DebugTools_number2string(0.0000),'0'));
assert(isequal(fcn_DebugTools_number2string(00.0000),'0'));
assert(isequal(fcn_DebugTools_number2string(0.0),'0'));
assert(isequal(fcn_DebugTools_number2string(0.),'0'));

%% TEST case: "round" numbers print with no decimals
fprintf(1,'Figure 20003: TEST case: "round" numbers print with no decimals\n');
assert(isequal(fcn_DebugTools_number2string(12.000),'12'));
assert(isequal(fcn_DebugTools_number2string(985.000),'985'));
assert(isequal(fcn_DebugTools_number2string(2.0000),'2'));
assert(isequal(fcn_DebugTools_number2string(555.0),'555'));
assert(isequal(fcn_DebugTools_number2string(-32),'-32'));

%% TEST case: "small" numbers print in full
fprintf(1,'Figure 20004: TEST case: "small" numbers print in full\n');
assert(isequal(fcn_DebugTools_number2string(0.234),'0.234000'));

%% TEST case: between 1 and 10, two decimal places
fprintf(1,'Figure 20005: TEST case: between 1 and 10, two decimal places\n');
assert(isequal(fcn_DebugTools_number2string(2.234),'2.23'));
assert(isequal(fcn_DebugTools_number2string(-2.237),'-2.24'));

%% TEST case: between 10 and 100, one decimal place
fprintf(1,'Figure 20006: TEST case: between 10 and 100, one decimal place\n');
assert(isequal(fcn_DebugTools_number2string(12.234),'12.2'));
assert(isequal(fcn_DebugTools_number2string(-98.237),'-98.2'));

%% TEST case: 100 and above, no decimal places
fprintf(1,'Figure 20007: TEST case: 100 and above, no decimal places\n');
assert(isequal(fcn_DebugTools_number2string(122.234),'122'));
assert(isequal(fcn_DebugTools_number2string(-988.237),'-988'));

%% TEST case: both forms of FigNum give the same result (W026)
fprintf(1,'Figure 20008: TEST case: both forms of FigNum give the same result\n');
testNumbers = {[], 0, 12, 0.234, 2.234, -98.237, 122.234};
for ith_number = 1:numel(testNumbers)
    thisNumber = testNumbers{ith_number};
    expected = fcn_DebugTools_number2string(thisNumber);
    assert(isequal(fcn_DebugTools_number2string(thisNumber, []), expected));         % old form, empty
    assert(isequal(fcn_DebugTools_number2string(thisNumber, FigNum=[]), expected));  % new form, empty
    assert(isequal(fcn_DebugTools_number2string(thisNumber, 5), expected));          % old form, a figure number
    assert(isequal(fcn_DebugTools_number2string(thisNumber, FigNum=5), expected));   % new form
    assert(isequal(fcn_DebugTools_number2string(thisNumber, 'FigNum', 5), expected));% new form, written as a pair
    assert(isequal(fcn_DebugTools_number2string(thisNumber, -1), expected));         % old fast mode
    assert(isequal(fcn_DebugTools_number2string(thisNumber, FigNum=-1), expected));  % new fast mode
end

%% TEST case: fast mode skips the input check, in both forms (W026)
fprintf(1,'Figure 20009: TEST case: fast mode skips the input check, in both forms\n');
% A text input fails the input check (not a number), but fast mode does
% not check it, and the main code still runs on it
errorID = '';
try
    fcn_DebugTools_number2string('5');
catch thisError
    errorID = thisError.identifier;
end
assert(~isempty(errorID), 'With checks on, a text input should stop with an error.');
fastOld = fcn_DebugTools_number2string('5', -1);         % old form: no check, no error
fastNew = fcn_DebugTools_number2string('5', FigNum=-1);  % new form: no check, no error
assert(isequal(fastOld, fastNew));

%% TEST case: FigNum given both ways is an error (W026)
fprintf(1,'Figure 20010: TEST case: FigNum given both ways is an error\n');
errorID = '';
try
    fcn_DebugTools_number2string(2.5, 5, FigNum=6);
catch thisError
    errorID = thisError.identifier;
    fprintf(1,'  stopped with: %s\n', thisError.message);
end
assert(strcmp(errorID,'DebugTools:number2string:bothForms'));

%% TEST case: too many inputs is an error, as before (W026)
fprintf(1,'Figure 20011: TEST case: too many inputs is an error, as before\n');
errorID = '';
try
    fcn_DebugTools_number2string(2.5, 5, 6);
catch thisError
    errorID = thisError.identifier;
end
assert(~isempty(errorID));

%% TEST case: Name=Value syntax, FigNum=5 (W026, L016)
fprintf(1,'Figure 20012: TEST case: Name=Value syntax, FigNum=5\n');
stringNumber = fcn_DebugTools_number2string(12.234, FigNum=5);
assert(isequal(stringNumber,'12.2'));
stringNumber = fcn_DebugTools_number2string(12.234, FigNum=[]);
assert(isequal(stringNumber,'12.2'));

%% TEST case: name-value pair syntax, 'FigNum',5 (W026, L016)
fprintf(1,'Figure 20013: TEST case: name-value pair syntax, ''FigNum'',5\n');
stringNumber = fcn_DebugTools_number2string(12.234, 'FigNum', 5);   % char name
assert(isequal(stringNumber,'12.2'));
stringNumber = fcn_DebugTools_number2string(12.234, "FigNum", 5);   % string name
assert(isequal(stringNumber,'12.2'));
stringNumber = fcn_DebugTools_number2string(12.234, 'FigNum', []);  % empty value
assert(isequal(stringNumber,'12.2'));

%% TEST case: the option name in any case, 'fignum',5 (W026, L016)
fprintf(1,'Figure 20014: TEST case: the option name in any case\n');
assert(isequal(fcn_DebugTools_number2string(12.234, 'fignum', 5),'12.2'));
assert(isequal(fcn_DebugTools_number2string(12.234, 'FIGNUM', -1),'12.2'));

%% TEST case: fast mode in each Name=Value syntax, FigNum=-1 and 'FigNum',-1 (W026, L016)
fprintf(1,'Figure 20015: TEST case: fast mode in each Name=Value syntax\n');
% A text input stops with an error when checked; fast mode skips the
% check, so no error in either syntax
assert(isequal(fcn_DebugTools_number2string('5', FigNum=-1), fcn_DebugTools_number2string('5', 'FigNum', -1)));

%% TEST case: an unknown option name is an error; a short start of a name is not (W026, L016)
fprintf(1,'Figure 20016: TEST case: an unknown option name is an error; a short start of a name is not\n');
% MATLAB accepts any start of an option name that matches only one option
% (found 2026-12-08: Fig=5 is read as FigNum=5), in both syntaxes
assert(isequal(fcn_DebugTools_number2string(12.234, Fig=5),'12.2'));
assert(isequal(fcn_DebugTools_number2string(12.234, 'fig', -1),'12.2'));
errorID = '';
try
    fcn_DebugTools_number2string(12.234, Color=5);
catch thisError
    errorID = thisError.identifier;
    fprintf(1,'  stopped with: %s\n', thisError.message);
end
assert(~isempty(errorID));

%% TEST case: an option name with no value is an error (W026, L016)
fprintf(1,'Figure 20017: TEST case: an option name with no value is an error\n');
errorID = '';
try
    fcn_DebugTools_number2string(12.234, 'FigNum');
catch thisError
    errorID = thisError.identifier;
    fprintf(1,'  stopped with: %s\n', thisError.message);
end
assert(~isempty(errorID));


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

%% Compare speeds: normal and fast mode, old and new forms (printed, not asserted)
figNum = 80001;
fprintf(1,'Figure %.0f: FAST mode comparisons\n', figNum);
Niterations = 2000;
tic; for ith_test = 1:Niterations, fcn_DebugTools_number2string(2.333); end; normalNoFigNum = toc;
tic; for ith_test = 1:Niterations, fcn_DebugTools_number2string(2.333, -1); end; fastOld = toc;
tic; for ith_test = 1:Niterations, fcn_DebugTools_number2string(2.333, FigNum=-1); end; fastNew = toc;
fprintf(1,'  per call: normal %.1f us; fast, old form %.1f us; fast, FigNum=-1 %.1f us\n', ...
    1e6*normalNoFigNum/Niterations, 1e6*fastOld/Niterations, 1e6*fastNew/Niterations);

% Make sure no figure opened
assert(~ishandle(figNum));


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
    %% Bad input
    stringNumber = fcn_DebugTools_number2string('abc');
end
