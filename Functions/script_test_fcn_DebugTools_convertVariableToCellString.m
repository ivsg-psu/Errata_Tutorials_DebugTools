% script_test_fcn_DebugTools_convertVariableToCellString.m
% Tests fcn_DebugTools_convertVariableToCellString
% Written in 2023_01_18 by S.Brennan
%
% IVSG template: test script v1.0 (2026-11-29)


% REVISION HISTORY:
%
% 2023_01_18 by Sean Brennan, sbrennan@psu.edu
% - wrote the code originally,
%
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Formatted revision lists to Markdown format
%
% 2026_01_19 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_DebugTools_convertVariableToCellString
%   % * Fixed bad calls to AutoExam
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_convertVariableToCellString
%   % * TESTs 20001-20003: FigNum in every form (positional, Name=Value,
%   %   % 'Name',value, any case, short name), fast mode, and wrong calls
%   %   % (both forms, a name with no value, an unknown name, too many)
%   %   % (W026, L016)
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_convertVariableToCellString (W027 c)
%   % * The template's layout, each case with a figure number and title:
%   %   % the first three cases are DEMOs 10001-10003, the other eight are
%   %   % TESTs 20001-20008; the W026 cases follow as TESTs 20009-20010,
%   %   % and their fast-mode case is now FAST 80001; BUG and Fail
%   %   % sections shown
%   % * The "IVSG template: test script v1.0" line added (W027 e); no change to the code

% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Every section now sets the variables it uses, so it also passes when the
%   % release check runs it on its own (W077). No check changed

% TO-DO:
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - (none)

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

%% DEMO case: single character in cell array
figNum = 10001;
fprintf(1,'Figure %.0f: DEMO case: single character in cell array\n', figNum);
result = fcn_DebugTools_convertVariableToCellString({'A'});
assert(isequal(result,{'A'}));

%% DEMO case: single number in cell array - should convert to "pretty" view
figNum = 10002;
fprintf(1,'Figure %.0f: DEMO case: single number in cell array\n', figNum);
result = fcn_DebugTools_convertVariableToCellString({4});
assert(isequal(result,{'4'}));

%% DEMO case: two numbers in a cell array
figNum = 10003;
fprintf(1,'Figure %.0f: DEMO case: two numbers in a cell array\n', figNum);
inputCells = [{45},{9}];
result = fcn_DebugTools_convertVariableToCellString(inputCells);
assert(isequal(result,{'45, 9'}));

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

%% TEST case: single character in cell array
figNum = 20001;
fprintf(1,'Figure %.0f: TEST case: single character in cell array\n', figNum);
result = fcn_DebugTools_convertVariableToCellString({'D'});
assert(isequal(result,{'D'}));

%% TEST case: empty single input
figNum = 20002;
fprintf(1,'Figure %.0f: TEST case: empty single input\n', figNum);
result = fcn_DebugTools_convertVariableToCellString({''});
assert(isempty(result{1}));

%% TEST case: numeric single input
figNum = 20003;
fprintf(1,'Figure %.0f: TEST case: numeric single input\n', figNum);
result = fcn_DebugTools_convertVariableToCellString(2.34);
assert(isequal(result,{'2.34'}));

%% TEST case: multiple characters in cell array
figNum = 20004;
fprintf(1,'Figure %.0f: TEST case: multiple characters in cell array\n', figNum);
result = fcn_DebugTools_convertVariableToCellString([{'D'},{'abc'}]);
assert(isequal(result,{'D, abc'}));

%% TEST case: mixed character and numeric in cell array
figNum = 20005;
fprintf(1,'Figure %.0f: TEST case: mixed character and numeric in cell array\n', figNum);
result = fcn_DebugTools_convertVariableToCellString([{'D'},{2}]);
assert(isequal(result,{'D, 2'}));

%% TEST case: mixed character and numeric in cell array, ending in space
figNum = 20006;
fprintf(1,'Figure %.0f: TEST case: mixed, ending in a space\n', figNum);
result = fcn_DebugTools_convertVariableToCellString([{'D'},{2},'abc ']);
assert(isequal(result,{'D, 2, abc '}));

%% TEST case: mixed character and numeric in cell array, ending in string with commas
figNum = 20007;
fprintf(1,'Figure %.0f: TEST case: mixed, ending in a string with commas\n', figNum);
result = fcn_DebugTools_convertVariableToCellString([{'D'},{2},'abc , 123']);
assert(isequal(result,{'D, 2, abc , 123'}));

%% TEST case: character input
figNum = 20008;
fprintf(1,'Figure %.0f: TEST case: character input\n', figNum);
result = fcn_DebugTools_convertVariableToCellString('abc');
assert(isequal(result,{'abc'}));

%% TEST case: every form of FigNum gives the same result (W026, L016)
figNum = 20009;
fprintf(1,'Figure %.0f: TEST case: every form of FigNum gives the same result\n', figNum);
inputVariable = [{'D'},{2},'abc'];
expected = {'D, 2, abc'};
assert(isequal(fcn_DebugTools_convertVariableToCellString(inputVariable), expected));                 % no FigNum
assert(isequal(fcn_DebugTools_convertVariableToCellString(inputVariable, []), expected));             % old positional form, empty
assert(isequal(fcn_DebugTools_convertVariableToCellString(inputVariable, 5), expected));              % old positional form
assert(isequal(fcn_DebugTools_convertVariableToCellString(inputVariable, FigNum=5), expected));       % Name=Value
assert(isequal(fcn_DebugTools_convertVariableToCellString(inputVariable, FigNum=[]), expected));      % Name=Value, empty
assert(isequal(fcn_DebugTools_convertVariableToCellString(inputVariable, 'FigNum', 5), expected));    % 'Name',value pair
assert(isequal(fcn_DebugTools_convertVariableToCellString(inputVariable, "FigNum", 5), expected));    % "Name",value pair
assert(isequal(fcn_DebugTools_convertVariableToCellString(inputVariable, 'fignum', 5), expected));    % any case
assert(isequal(fcn_DebugTools_convertVariableToCellString(inputVariable, Fig=5), expected));          % a short start of the name

%% TEST case: wrong calls stop with an error (W026, L016)
figNum = 20010;
fprintf(1,'Figure %.0f: TEST case: wrong calls stop with an error\n', figNum);
% FigNum given both ways
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_convertVariableToCellString(2, 5, FigNum=6)), ...
    'DebugTools:convertVariableToCellString:bothForms'));
% An option name with no value
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_convertVariableToCellString(2, 'FigNum'))));
% An unknown option name
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_convertVariableToCellString(2, Color=5))));
% Too many inputs
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_convertVariableToCellString(2, 5, 6))));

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
inputVariable = [{'D'},{2},'abc'];
expected = {'D, 2, abc'};
assert(isequal(fcn_DebugTools_convertVariableToCellString(inputVariable, -1), expected));             % old positional form
assert(isequal(fcn_DebugTools_convertVariableToCellString(inputVariable, FigNum=-1), expected));      % Name=Value
assert(isequal(fcn_DebugTools_convertVariableToCellString(inputVariable, 'FigNum', -1), expected));   % 'Name',value pair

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
    %% ERROR for no inputs
    fcn_DebugTools_convertVariableToCellString();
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
