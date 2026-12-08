% script_test_fcn_DebugTools_addStringToEnd.m
% This is a script to exercise the function: fcn_DebugTools_addStringToEnd.m
% This function was written on 2021_12_12 by S. Brennan
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: test script v1.0 (2026-11-29)


% REVISION HISTORY:
%
% 2021_12_12 by Sean Brennan, sbrennan@psu.edu
% - first write of the function
%
% 2023_01_17 by Sean Brennan, sbrennan@psu.edu
% - first write of the script
%
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Formatted revision lists to Markdown format
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_addStringToEnd
%   % * Put in the DEMO/TEST/FAST/BUG layout; the three earlier cases kept,
%   %   % as TEST 20001-20003
%   % * New TESTs 20004-20008 for the both-form inputs (W026 pilot): Index
%   %   % and FigNum, old positional and Name=Value, give the same result;
%   %   % one input given both ways is an error; a text valueToAdd that
%   %   % reads like an option name is still a value
%   % * New TESTs 20009-20013, one labeled section per Name=Value form
%   %   % (L016): Index=2 and FigNum=5 in any order; 'Index',2 pairs
%   %   % (char and string names); any case; mixed with positional; an
%   %   % unknown name and a name with no value are errors
%   % * FAST 80001: both forms of fast mode, timed and printed
%   % * DEMO 10001 explains each input of the call (L018)
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_addStringToEnd (W027 e)
%   % * Added the "IVSG template: test script v1.0" line, as in the
%   %   % template's example files. No change to the code

% TO-DO:
%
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

%% DEMO case: add the second cell of a cell array
figNum = 10001;
fprintf(1,'Figure %.0f: DEMO case: add the second cell of a cell array\n', figNum);

% 'Speed is'        : the text to add to
% {'slow','fast'}   : the values to choose from
% Index=2           : which value to add (here the 2nd, 'fast')
outputString = fcn_DebugTools_addStringToEnd('Speed is', {'slow','fast'}, Index=2);

% Check the result
assert(ischar(outputString));
assert(isequal(outputString,'Speed is fast'));
fprintf(1,'%s\n', outputString);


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

%% TEST case: numeric (adds a space)
fprintf(1,'Figure 20001: TEST case: numeric (adds a space)\n');
outputString = fcn_DebugTools_addStringToEnd('test', 2);
assert(isequal(outputString,'test 2'));

%% TEST case: cell (adds a space)
fprintf(1,'Figure 20002: TEST case: cell (adds a space)\n');
outputString = fcn_DebugTools_addStringToEnd('test', {'2'});
assert(isequal(outputString,'test 2'));

%% TEST case: string (adds a space)
fprintf(1,'Figure 20003: TEST case: string (adds a space)\n');
outputString = fcn_DebugTools_addStringToEnd('test', '2');
assert(isequal(outputString,'test 2'));

%% TEST case: Index, old positional and Name=Value, give the same result (W026)
fprintf(1,'Figure 20004: TEST case: Index, old positional and Name=Value, give the same result\n');
cellValues = {'a','b','c'};
for ith_index = 1:3
    expected = ['test ' cellValues{ith_index}];
    assert(isequal(fcn_DebugTools_addStringToEnd('test', cellValues, ith_index), expected));            % old form
    assert(isequal(fcn_DebugTools_addStringToEnd('test', cellValues, Index=ith_index), expected));      % new form
    assert(isequal(fcn_DebugTools_addStringToEnd('test', cellValues, 'Index', ith_index), expected));   % new form, as a pair
    assert(isequal(fcn_DebugTools_addStringToEnd('test', cellValues, ith_index, []), expected));        % old form, empty figNum
    assert(isequal(fcn_DebugTools_addStringToEnd('test', cellValues, ith_index, -1), expected));        % old fast mode
    assert(isequal(fcn_DebugTools_addStringToEnd('test', cellValues, Index=ith_index, FigNum=-1), expected)); % new fast mode
    assert(isequal(fcn_DebugTools_addStringToEnd('test', cellValues, ith_index, FigNum=-1), expected)); % mixed: old Index, new FigNum
end
% Index left out means the first cell, in both forms
assert(isequal(fcn_DebugTools_addStringToEnd('test', cellValues, [], 5), 'test a'));
assert(isequal(fcn_DebugTools_addStringToEnd('test', cellValues, FigNum=5), 'test a'));

%% TEST case: Index given both ways is an error (W026)
fprintf(1,'Figure 20005: TEST case: Index given both ways is an error\n');
errorID = '';
try
    fcn_DebugTools_addStringToEnd('test', {'a','b'}, 2, Index=1);
catch thisError
    errorID = thisError.identifier;
    fprintf(1,'  stopped with: %s\n', thisError.message);
end
assert(strcmp(errorID,'DebugTools:addStringToEnd:bothForms'));

%% TEST case: FigNum given both ways is an error (W026)
fprintf(1,'Figure 20006: TEST case: FigNum given both ways is an error\n');
errorID = '';
try
    fcn_DebugTools_addStringToEnd('test', 2, [], 5, FigNum=6);
catch thisError
    errorID = thisError.identifier;
end
assert(strcmp(errorID,'DebugTools:addStringToEnd:bothForms'));

%% TEST case: a text valueToAdd that reads like an option name is still a value (W026)
fprintf(1,'Figure 20007: TEST case: a text valueToAdd that reads like an option name is still a value\n');
% valueToAdd is a required input, so MATLAB fills it first, whatever its text
assert(isequal(fcn_DebugTools_addStringToEnd('test', 'Index'), 'test Index'));
assert(isequal(fcn_DebugTools_addStringToEnd('test', 'FigNum'), 'test FigNum'));

%% TEST case: too many inputs is an error, as before (W026)
fprintf(1,'Figure 20008: TEST case: too many inputs is an error, as before\n');
errorID = '';
try
    fcn_DebugTools_addStringToEnd('test', 2, 1, 5, 6);
catch thisError
    errorID = thisError.identifier;
end
assert(~isempty(errorID));

%% TEST case: Name=Value syntax, Index=2 and FigNum=5 (W026, L016)
fprintf(1,'Figure 20009: TEST case: Name=Value syntax, Index=2 and FigNum=5\n');
assert(isequal(fcn_DebugTools_addStringToEnd('test', {'a','b'}, Index=2), 'test b'));
assert(isequal(fcn_DebugTools_addStringToEnd('test', {'a','b'}, FigNum=5), 'test a'));
assert(isequal(fcn_DebugTools_addStringToEnd('test', {'a','b'}, Index=2, FigNum=5), 'test b'));
assert(isequal(fcn_DebugTools_addStringToEnd('test', {'a','b'}, FigNum=5, Index=2), 'test b'));  % any order

%% TEST case: name-value pair syntax, 'Index',2 and 'FigNum',5 (W026, L016)
fprintf(1,'Figure 20010: TEST case: name-value pair syntax, ''Index'',2 and ''FigNum'',5\n');
assert(isequal(fcn_DebugTools_addStringToEnd('test', {'a','b'}, 'Index', 2), 'test b'));
assert(isequal(fcn_DebugTools_addStringToEnd('test', {'a','b'}, "Index", 2), 'test b'));            % string name
assert(isequal(fcn_DebugTools_addStringToEnd('test', {'a','b'}, 'Index', 2, 'FigNum', 5), 'test b'));
assert(isequal(fcn_DebugTools_addStringToEnd('test', {'a','b'}, 'FigNum', 5, 'Index', 2), 'test b'));  % any order

%% TEST case: the option names in any case (W026, L016)
fprintf(1,'Figure 20011: TEST case: the option names in any case\n');
assert(isequal(fcn_DebugTools_addStringToEnd('test', {'a','b'}, 'index', 2, 'fignum', 5), 'test b'));
assert(isequal(fcn_DebugTools_addStringToEnd('test', {'a','b'}, 'INDEX', 2), 'test b'));

%% TEST case: positional and Name=Value mixed (W026, L016)
fprintf(1,'Figure 20012: TEST case: positional and Name=Value mixed\n');
assert(isequal(fcn_DebugTools_addStringToEnd('test', {'a','b'}, 2, FigNum=5), 'test b'));
assert(isequal(fcn_DebugTools_addStringToEnd('test', {'a','b'}, 2, 'FigNum', 5), 'test b'));
assert(isequal(fcn_DebugTools_addStringToEnd('test', {'a','b'}, [], FigNum=5), 'test a'));

%% TEST case: an unknown option name, or a name with no value, is an error (W026, L016)
fprintf(1,'Figure 20013: TEST case: an unknown option name, or a name with no value, is an error\n');
% A short start of a name that matches only one option is that option
% (MATLAB's rule): Ind=2 is Index=2, 'fig',5 is FigNum=5
assert(isequal(fcn_DebugTools_addStringToEnd('test', {'a','b'}, Ind=2), 'test b'));
assert(isequal(fcn_DebugTools_addStringToEnd('test', {'a','b'}, 'ind', 2, 'fig', 5), 'test b'));
errorID = '';
try
    fcn_DebugTools_addStringToEnd('test', {'a','b'}, Position=2);
catch thisError
    errorID = thisError.identifier;
    fprintf(1,'  stopped with: %s\n', thisError.message);
end
assert(~isempty(errorID));
errorID = '';
try
    fcn_DebugTools_addStringToEnd('test', {'a','b'}, 2, 'FigNum');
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
tic; for ith_test = 1:Niterations, fcn_DebugTools_addStringToEnd('test', {'a','b'}, 2); end; normalOld = toc;
tic; for ith_test = 1:Niterations, fcn_DebugTools_addStringToEnd('test', {'a','b'}, 2, -1); end; fastOld = toc;
tic; for ith_test = 1:Niterations, fcn_DebugTools_addStringToEnd('test', {'a','b'}, Index=2, FigNum=-1); end; fastNew = toc;
fprintf(1,'  per call: normal %.1f us; fast, old form %.1f us; fast, Name=Value %.1f us\n', ...
    1e6*normalOld/Niterations, 1e6*fastOld/Niterations, 1e6*fastNew/Niterations);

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
    %% Bad input: Index past the end of the cell array
    outputString = fcn_DebugTools_addStringToEnd('test', {'a'}, Index=3);
end
