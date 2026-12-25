% script_test_fcn_DebugTools_currentSectionName.m
% This is a script to exercise the function: fcn_DebugTools_currentSectionName.m
% This function was written on 2026_09_17 by S. Brennan
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: test script v1.0 (2026-11-29)


% REVISION HISTORY:
%
% 2026_09_17 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_DebugTools_currentSectionName
%   % * First write of the function
%   % * Used script_test_fcn_DebugTools_addStringToEnd as starter
%
% 2026_12_04 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_currentSectionName
%   % * The old asserts passed only when each section was run by hand
%   %   with the cursor inside it, so the script failed whenever it ran
%   %   as a whole (the release check, matlab -batch). Rewritten (W014):
%   %   with an Editor, the test opens a small temporary document of its
%   %   own, moves its cursor and checks the names, then closes it; with
%   %   no Editor, it checks that '' comes back without an error
%   % * Put into the standard DEMO / TEST / FAST sections
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_currentSectionName
%   % * TESTs 20003-20005: FigNum in every form (positional, Name=Value,
%   %   % 'Name',value, any case, short name), fast mode, and wrong calls
%   %   % (both forms, a name with no value, an unknown name, too many)
%   %   % (W026, L016)
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_currentSectionName (W027 e)
%   % * Added the "IVSG template: test script v1.0" line, as in the
%   %   % template's example files. No change to the code

% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Every section now sets the variables it uses, so it also passes when the
%   % release check runs it on its own (W077). No check changed

% TO-DO:
%
% 2026_09_17 by Sean Brennan, sbrennan@psu.edu
% - fill in to-do items here.


close all;

%% Code demos start here
%   _____                              ____   __    _____          _
%  |  __ \                            / __ \ / _|  / ____|        | |
%  | |  | | ___ _ __ ___   ___  ___  | |  | | |_  | |     ___   __| | ___
%  | |  | |/ _ \ '_ ` _ \ / _ \/ __| | |  | |  _| | |    / _ \ / _` |/ _ \
%  | |__| |  __/ | | | | | (_) \__ \ | |__| | |   | |___| (_) | (_| |  __/
%  |_____/ \___|_| |_| |_|\___/|___/  \____/|_|    \_____\___/ \__,_|\___|
%
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Demos%20Of%20Code
% Figures start with 1

%% DEMO case: the section name where the Editor's cursor is now
% Run this section by itself (Ctrl+Enter) with the cursor inside it, and
% it prints this section's title. Run as part of the whole script, it
% prints the title of the section where the cursor happens to be.
fprintf(1,'Figure: 1XXXXXX: DEMO cases\n');
outputString = fcn_DebugTools_currentSectionName;
fprintf(1,'\tCurrent section name: "%s"\n', outputString);
assert(ischar(outputString));

%% Test cases start here. These are very simple, usually trivial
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
% Figures start with 2

fprintf(1,'Figure: 2XXXXXX: TEST mode cases\n');

%% TEST case 20001: with no Editor, returns '' without an error
if ~usejava('desktop')
    fprintf(1,'Figure 20001: TEST case: no Editor (no desktop): returns empty\n');
    outputString = fcn_DebugTools_currentSectionName;
    assert(ischar(outputString));
    assert(isempty(outputString));
else
    fprintf(1,'Figure 20001: TEST case: skipped (a desktop is running; see 20002)\n');
end

%% TEST case 20002: with an Editor, names the section at the cursor
% Opens a small temporary document in the Editor, moves its cursor to
% known lines, checks the section names, then closes it without saving
if usejava('desktop')
    fprintf(1,'Figure 20002: TEST case: in the Editor, the section at the cursor is named\n');
    testText = sprintf([...
        'x = 1;\n' ...                         % line 1: above every section
        '%%%% First section\n' ...             % line 2
        'y = 2;\n' ...                         % line 3
        '   %%%%   Second section, indented  \n' ... % line 4
        'z = 3;\n' ...                         % line 5
        '%%%%\n' ...                           % line 6: a section with no title
        'w = 4;\n']);                          % line 7
    tempDoc = matlab.desktop.editor.newDocument(testText);
    closeTempDoc = onCleanup(@() tempDoc.closeNoPrompt);

    % Lines to put the cursor on, and the name expected there
    cursorLines   = [1, 2, 3, 4, 5, 7];
    expectedNames = {'', 'First section', 'First section', ...
        'Second section, indented', 'Second section, indented', ''};
    for ith_case = 1:length(cursorLines)
        tempDoc.Selection = [cursorLines(ith_case) 1 cursorLines(ith_case) 1];
        outputString = fcn_DebugTools_currentSectionName;
        % (an empty name is checked with isempty: '' and a 1x0 char are
        % both empty, but isequal says they differ)
        flag_matches = isequal(outputString, expectedNames{ith_case}) || ...
            (isempty(outputString) && isempty(expectedNames{ith_case}));
        assert(ischar(outputString) && flag_matches, ...
            'Line %d: expected "%s", got "%s"', cursorLines(ith_case), ...
            expectedNames{ith_case}, outputString);
    end
    clear closeTempDoc   % closes the temporary document now
else
    fprintf(1,'Figure 20002: TEST case: skipped (no desktop, so no Editor)\n');
end

%% TEST case 20003: every form of FigNum gives the same result (W026, L016)
% (the cursor does not move between these calls, so all give the same name)
fprintf(1,'Figure 20003: TEST case: every form of FigNum gives the same result\n');
expected = fcn_DebugTools_currentSectionName;                          % no FigNum
assert(isequal(fcn_DebugTools_currentSectionName([]), expected));       % old positional form, empty
assert(isequal(fcn_DebugTools_currentSectionName(5), expected));        % old positional form
assert(isequal(fcn_DebugTools_currentSectionName(FigNum=5), expected)); % Name=Value
assert(isequal(fcn_DebugTools_currentSectionName(FigNum=[]), expected));% Name=Value, empty
assert(isequal(fcn_DebugTools_currentSectionName('FigNum', 5), expected)); % 'Name',value pair
assert(isequal(fcn_DebugTools_currentSectionName("FigNum", 5), expected)); % "Name",value pair
assert(isequal(fcn_DebugTools_currentSectionName('fignum', 5), expected)); % any case
assert(isequal(fcn_DebugTools_currentSectionName(Fig=5), expected));    % a short start of the name

%% TEST case 20004: fast mode in every form, FigNum=-1 (W026, L016)
fprintf(1,'Figure 20004: TEST case: fast mode in every form\n');
expected = fcn_DebugTools_currentSectionName;   % no FigNum
assert(isequal(fcn_DebugTools_currentSectionName(-1), expected));             % old positional form
assert(isequal(fcn_DebugTools_currentSectionName(FigNum=-1), expected));      % Name=Value
assert(isequal(fcn_DebugTools_currentSectionName('FigNum', -1), expected));   % 'Name',value pair

%% TEST case 20005: wrong calls stop with an error (W026, L016)
fprintf(1,'Figure 20005: TEST case: wrong calls stop with an error\n');
% FigNum given both ways
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_currentSectionName(5, FigNum=6)), ...
    'DebugTools:currentSectionName:bothForms'));
% An option name with no value
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_currentSectionName('FigNum'))));
% An unknown option name
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_currentSectionName(Color=5))));
% Too many inputs
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_currentSectionName(5, 6))));

%% Fast Mode Tests
%  ______        _     __  __           _        _______        _
% |  ____|      | |   |  \/  |         | |      |__   __|      | |
% | |__ __ _ ___| |_  | \  / | ___   __| | ___     | | ___  ___| |_ ___
% |  __/ _` / __| __| | |\/| |/ _ \ / _` |/ _ \    | |/ _ \/ __| __/ __|
% | | | (_| \__ \ |_  | |  | | (_) | (_| |  __/    | |  __/\__ \ |_\__ \
% |_|  \__,_|___/\__| |_|  |_|\___/ \__,_|\___|    |_|\___||___/\__|___/
%
%
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=Fast%20Mode%20Tests
% Figures start with 8

fprintf(1,'Figure: 8XXXXXX: FAST mode cases\n');

%% Basic example - NO FIGURE
outputString = fcn_DebugTools_currentSectionName([]);
assert(ischar(outputString));

%% Basic fast mode - NO FIGURE, FAST MODE
outputString = fcn_DebugTools_currentSectionName(-1);
assert(ischar(outputString));

%% BUG cases
%  ____  _    _  _____
% |  _ \| |  | |/ ____|
% | |_) | |  | | |  __    ___ __ _ ___  ___  ___
% |  _ <| |  | | | |_ |  / __/ _` / __|/ _ \/ __|
% | |_) | |__| | |__| | | (_| (_| \__ \  __/\__ \
% |____/ \____/ \_____|  \___\__,_|___/\___||___/
%
% See: http://patorjk.com/software/taag/#p=display&v=0&f=Big&t=BUG%20cases
%
% All bug case figures start with the number 9

% (none)

%% Fail conditions
if 1==0
    %% Too many inputs
    outputString = fcn_DebugTools_currentSectionName([],[]);
end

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
