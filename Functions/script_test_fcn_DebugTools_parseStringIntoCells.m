% script_test_fcn_DebugTools_parseStringIntoCells.m
% Tests fcn_DebugTools_parseStringIntoCells
%
% IVSG template: test script v1.0 (2026-11-29)


% REVISION HISTORY:
% 2022_11_15 by Sean Brennan, sbrennan@psu.edu
% - wrote the code originally,
%
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Formatted revision lists to Markdown format
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_parseStringIntoCells
%   % * TESTs 20001-20002 (W026, L016): FigNum in every form gives the
%   %   % same cells and string; wrong calls
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_parseStringIntoCells (W027 c)
%   % * The template's layout, each case with a figure number and title:
%   %   % the first five cases are DEMO 10001 and TESTs 20001-20004; the
%   %   % W026 cases follow as TESTs 20005-20006; FAST 80001 (-1 gives the
%   %   % same cells); BUG and Fail sections shown
%   % * The "IVSG template: test script v1.0" line added (W027 e); no change to the code

% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Every section now sets the variables it uses, so it also passes when the
%   % release check runs it on its own (W077). No check changed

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

%% DEMO case: a comma-separated string becomes cells
figNum = 10001;
fprintf(1,'Figure %.0f: DEMO case: a comma-separated string becomes cells\n', figNum);
inputString = 'This,isatest,of';
result = fcn_DebugTools_parseStringIntoCells(inputString);
assert(isequal(result,[{'This'},{'isatest'},{'of'}]));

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
result = fcn_DebugTools_parseStringIntoCells({'D'});
assert(isequal(result,{'D'}));

%% TEST case: empty character in cell array
figNum = 20002;
fprintf(1,'Figure %.0f: TEST case: empty character in cell array\n', figNum);
result = fcn_DebugTools_parseStringIntoCells({''});
assert(isempty(result));

%% TEST case: white space and commas that should be ignored
figNum = 20003;
fprintf(1,'Figure %.0f: TEST case: white space and extra commas are ignored\n', figNum);
inputString = 'This,   ,  ,  isatest,';
result = fcn_DebugTools_parseStringIntoCells(inputString);
assert(isequal(result,[{'This'},{'isatest'}]));

%% TEST case: the merging of strings
figNum = 20004;
fprintf(1,'Figure %.0f: TEST case: the second output merges the strings\n', figNum);
inputString = 'This,   ,  ,  isatest,';
[result,result2] = fcn_DebugTools_parseStringIntoCells(inputString);
assert(isequal(result,[{'This'},{'isatest'}]));
assert(isequal(result2,'thisisatest'));

%% TEST case: every form of FigNum gives the same result (W026, L016)
figNum = 20005;
fprintf(1,'Figure %.0f: TEST case: every form of FigNum gives the same result\n', figNum);
inputString = 'This,   ,  ,  isatest,';
callsToTry = {
    @() fcn_DebugTools_parseStringIntoCells(inputString, [])            % old positional form, empty
    @() fcn_DebugTools_parseStringIntoCells(inputString, FigNum=[])     % Name=Value, empty
    @() fcn_DebugTools_parseStringIntoCells(inputString, 'FigNum', [])  % 'Name',value pair
    @() fcn_DebugTools_parseStringIntoCells(inputString, "FigNum", [])  % "Name",value pair
    @() fcn_DebugTools_parseStringIntoCells(inputString, fignum=[])     % any case
    @() fcn_DebugTools_parseStringIntoCells(inputString, Fig=[])        % a short prefix of the name
    @() fcn_DebugTools_parseStringIntoCells(inputString, -1)            % fast mode, old positional form
    @() fcn_DebugTools_parseStringIntoCells(inputString, FigNum=-1)     % fast mode, Name=Value
    };
for ith_call = 1:numel(callsToTry)
    [result,result2] = callsToTry{ith_call}();
    assert(isequal(result,[{'This'},{'isatest'}]));
    assert(isequal(result2,'thisisatest'));
end

%% TEST case: wrong calls stop with an error (W026, L016)
figNum = 20006;
fprintf(1,'Figure %.0f: TEST case: wrong calls stop with an error\n', figNum);
inputString = 'This,   ,  ,  isatest,';
% FigNum given both ways
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_parseStringIntoCells(inputString, 5, FigNum=5)), ...
    'DebugTools:parseStringIntoCells:bothForms'));
% An option name with no value
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_parseStringIntoCells(inputString, 'FigNum'))));
% An unknown option name
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_parseStringIntoCells(inputString, Color=5))));
% Too many inputs
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_parseStringIntoCells(inputString, [], 4))));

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

%% FAST case: -1 gives the same cells as DEMO 10001
figNum = 80001;
fprintf(1,'Figure %.0f: FAST case: -1 gives the same cells as DEMO 10001\n', figNum);
result = fcn_DebugTools_parseStringIntoCells('This,isatest,of', -1);
assert(isequal(result,[{'This'},{'isatest'},{'of'}]));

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
    fcn_DebugTools_parseStringIntoCells();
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
