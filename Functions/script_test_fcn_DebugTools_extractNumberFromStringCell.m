% script_test_fcn_DebugTools_extractNumberFromStringCell
% Tests fcn_DebugTools_extractNumberFromStringCell
% Written in 2022_11_15 by S.Brennan
%
% IVSG template: test script v1.0 (2026-11-29)


% REVISION HISTORY:
%
% 2022_11_15
% - first write of the code
%
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Formatted revision lists to Markdown format
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_extractNumberFromStringCell
%   % * TESTs 20001-20003: FigNum in every form (positional, Name=Value,
%   %   % 'Name',value, any case, short name), fast mode, and wrong calls
%   %   % (both forms, a name with no value, an unknown name, too many)
%   %   % (W026, L016)
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_extractNumberFromStringCell (W027 c)
%   % * The template's layout, each case with a figure number and title:
%   %   % the first two cases are DEMOs 10001-10002, the next nineteen are
%   %   % TESTs 20001-20019; the W026 cases follow as TESTs 20020-20021,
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

%% DEMO case: a number before a word
figNum = 10001;
fprintf(1,'Figure %.0f: DEMO case: a number before a word\n', figNum);
result = fcn_DebugTools_extractNumberFromStringCell({'1 turtle'});
assert(isequal(result,{'1'}));

%% DEMO case: decimal number in cell array
figNum = 10002;
fprintf(1,'Figure %.0f: DEMO case: decimal number in cell array\n', figNum);
result = fcn_DebugTools_extractNumberFromStringCell({'0.4'});
assert(isequal(result,{'0.4'}));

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

%% TEST case: empty character in cell array
figNum = 20001;
fprintf(1,'Figure %.0f: TEST case: empty character in cell array\n', figNum);
result = fcn_DebugTools_extractNumberFromStringCell({''});
assert(isempty(result));

%% TEST case: no number characters in cell array
figNum = 20002;
fprintf(1,'Figure %.0f: TEST case: only spaces in cell array\n', figNum);
result = fcn_DebugTools_extractNumberFromStringCell({'   '});
assert(isempty(result));

%% TEST case: negative value in cell array
figNum = 20003;
fprintf(1,'Figure %.0f: TEST case: negative value in cell array\n', figNum);
result = fcn_DebugTools_extractNumberFromStringCell({'-1 turtles'});
assert(isequal(result,{'-1'}));

%% TEST case: two numbers in a cell array
figNum = 20004;
fprintf(1,'Figure %.0f: TEST case: two numbers, the first is kept\n', figNum);
inputCell = {'1 if by land and 2 if by sea'};
result = fcn_DebugTools_extractNumberFromStringCell(inputCell);
assert(isequal(result,{'1'}));

%% TEST case: no number in cell array - should be empty
figNum = 20005;
fprintf(1,'Figure %.0f: TEST case: no number gives empty\n', figNum);
result = fcn_DebugTools_extractNumberFromStringCell({'turtles'});
assert(isempty(result));

%% TEST case: many numbers, and the one we seek repeats. Should grab first one only.
figNum = 20006;
fprintf(1,'Figure %.0f: TEST case: many numbers, the first is kept\n', figNum);
inputCell = {'4 score and 7 years ago, 4 and 20 blackbirds'};
result = fcn_DebugTools_extractNumberFromStringCell(inputCell);
assert(isequal(result,{'4'}));

%% TEST case: ID number embedded in text
figNum = 20007;
fprintf(1,'Figure %.0f: TEST case: a number inside an e-mail-like text\n', figNum);
inputCell = {'abc123@psu.edu'};
result = fcn_DebugTools_extractNumberFromStringCell(inputCell);
assert(isequal(result,{'123'}));

%% TEST case: number with a leading zero, need to remove this
figNum = 20008;
fprintf(1,'Figure %.0f: TEST case: a leading zero is removed\n', figNum);
inputCell = {'016'};
result = fcn_DebugTools_extractNumberFromStringCell(inputCell);
assert(isequal(result,{'16'}));

%% TEST case: number with lots of leading zeros, need to remove this
figNum = 20009;
fprintf(1,'Figure %.0f: TEST case: many leading zeros are removed\n', figNum);
inputCell = {'0000016'};
result = fcn_DebugTools_extractNumberFromStringCell(inputCell);
assert(isequal(result,{'16'}));

%% TEST case: number with lots of leading zeros, but only zero, need to simplify
figNum = 20010;
fprintf(1,'Figure %.0f: TEST case: only zeros give 0\n', figNum);
inputCell = {'00000'};
result = fcn_DebugTools_extractNumberFromStringCell(inputCell);
assert(isequal(result,{'0'}));

%% TEST case: decimal number in cell array with leading zeros
figNum = 20011;
fprintf(1,'Figure %.0f: TEST case: decimal number with leading zeros\n', figNum);
result = fcn_DebugTools_extractNumberFromStringCell({'0000.4'});
assert(isequal(result,{'0.4'}));

%% TEST case: decimal number in cell array with no zeros
figNum = 20012;
fprintf(1,'Figure %.0f: TEST case: decimal number with no zero before the point\n', figNum);
result = fcn_DebugTools_extractNumberFromStringCell({'.4'});
assert(isequal(result,{'0.4'}));

%% TEST case: negative decimal number in cell array, with leading zero
figNum = 20013;
fprintf(1,'Figure %.0f: TEST case: negative decimal number with a leading zero\n', figNum);
result = fcn_DebugTools_extractNumberFromStringCell({'-0.4'});
assert(isequal(result,{'-0.4'}));

%% TEST case: negative decimal number in cell array, no leading zero
figNum = 20014;
fprintf(1,'Figure %.0f: TEST case: negative decimal number with no leading zero\n', figNum);
result = fcn_DebugTools_extractNumberFromStringCell({'-.4'});
assert(isequal(result,{'-0.4'}));

%% TEST case: decimal number, negative, in cell array with leading zeros
figNum = 20015;
fprintf(1,'Figure %.0f: TEST case: negative decimal number with leading zeros\n', figNum);
result = fcn_DebugTools_extractNumberFromStringCell({'-0000.4'});
assert(isequal(result,{'-0.4'}));

%% TEST case: decimal number, negative, in cell array with leading zeros and text
figNum = 20016;
fprintf(1,'Figure %.0f: TEST case: negative decimal number with leading zeros, after text\n', figNum);
result = fcn_DebugTools_extractNumberFromStringCell({'My number is -0000.4'});
assert(isequal(result,{'-0.4'}));

%% TEST case: cannot catch a leading negative if separated from the number!
figNum = 20017;
fprintf(1,'Figure %.0f: TEST case: a minus sign apart from the number is not caught\n', figNum);
result = fcn_DebugTools_extractNumberFromStringCell({'My number is - 0000.4'});
assert(isequal(result,{'0.4'}));

%% TEST case: number with leading zeros and trailing zeros
figNum = 20018;
fprintf(1,'Figure %.0f: TEST case: leading zeros removed, trailing zeros kept\n', figNum);
inputCell = {'001600'};
result = fcn_DebugTools_extractNumberFromStringCell(inputCell);
assert(isequal(result,{'1600'}));

%% TEST case: negative number with lots of leading zeros, need to remove this
figNum = 20019;
fprintf(1,'Figure %.0f: TEST case: negative number with many leading zeros\n', figNum);
inputCell = {'-0000016'};
result = fcn_DebugTools_extractNumberFromStringCell(inputCell);
assert(isequal(result,{'-16'}));

%% TEST case: every form of FigNum gives the same result (W026, L016)
figNum = 20020;
fprintf(1,'Figure %.0f: TEST case: every form of FigNum gives the same result\n', figNum);
inputStringCell = {'1 turtle'};
expected = {'1'};
assert(isequal(fcn_DebugTools_extractNumberFromStringCell(inputStringCell), expected));                 % no FigNum
assert(isequal(fcn_DebugTools_extractNumberFromStringCell(inputStringCell, []), expected));             % old positional form, empty
assert(isequal(fcn_DebugTools_extractNumberFromStringCell(inputStringCell, 5), expected));              % old positional form
assert(isequal(fcn_DebugTools_extractNumberFromStringCell(inputStringCell, FigNum=5), expected));       % Name=Value
assert(isequal(fcn_DebugTools_extractNumberFromStringCell(inputStringCell, FigNum=[]), expected));      % Name=Value, empty
assert(isequal(fcn_DebugTools_extractNumberFromStringCell(inputStringCell, 'FigNum', 5), expected));    % 'Name',value pair
assert(isequal(fcn_DebugTools_extractNumberFromStringCell(inputStringCell, "FigNum", 5), expected));    % "Name",value pair
assert(isequal(fcn_DebugTools_extractNumberFromStringCell(inputStringCell, 'fignum', 5), expected));    % any case
assert(isequal(fcn_DebugTools_extractNumberFromStringCell(inputStringCell, Fig=5), expected));          % a short start of the name

%% TEST case: wrong calls stop with an error (W026, L016)
figNum = 20021;
fprintf(1,'Figure %.0f: TEST case: wrong calls stop with an error\n', figNum);
% FigNum given both ways
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_extractNumberFromStringCell({'1'}, 5, FigNum=6)), ...
    'DebugTools:extractNumberFromStringCell:bothForms'));
% An option name with no value
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_extractNumberFromStringCell({'1'}, 'FigNum'))));
% An unknown option name
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_extractNumberFromStringCell({'1'}, Color=5))));
% Too many inputs
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_extractNumberFromStringCell({'1'}, 5, 6))));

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
inputStringCell = {'1 turtle'};
expected = {'1'};
assert(isequal(fcn_DebugTools_extractNumberFromStringCell(inputStringCell, -1), expected));             % old positional form
assert(isequal(fcn_DebugTools_extractNumberFromStringCell(inputStringCell, FigNum=-1), expected));      % Name=Value
assert(isequal(fcn_DebugTools_extractNumberFromStringCell(inputStringCell, 'FigNum', -1), expected));   % 'Name',value pair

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
    fcn_DebugTools_extractNumberFromStringCell();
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
