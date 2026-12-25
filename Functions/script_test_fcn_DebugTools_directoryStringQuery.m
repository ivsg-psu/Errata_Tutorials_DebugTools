%% script_test_fcn_DebugTools_directoryStringQuery
% Tests fcn_DebugTools_directoryStringQuery, which has moved to RepoCensus:
% every call must stop with an error that says what to use
%
% IVSG template: test script v1.0 (2026-11-29)

% REVISION HISTORY:
%
% 2025_11_04 - S. Brennan
% - first write of the code
%    % * Using script_test_fcn_DebugTools_breakArrayByNans as starter
%
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Formatted revision lists to Markdown format
% - cleaned up variable naming:
%   % * fig_+num to figNum
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - The second DEMO case is figure 10002 (both were 10001; W027 b)
%
% 2026_12_09 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - TEST 20001 checks three small files with known answers (W043)
%
% 2026_12_23 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_directoryStringQuery (W055, D099)
%   % * The function moved to RepoCensus, and its tests with it. The cases
%   %   % here check the error, and the MATLAB replacement it gives

% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Every section now sets the variables it uses, so it also passes when the
%   % release check runs it on its own (W077). No check changed

% TO-DO:
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - (none open)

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
% DEMO figures start with 1

fprintf(1,'Figure: 1XXXX: DEMO cases\n');

%% DEMO case: what to type instead, with MATLAB's own functions
figNum = 10001;
fprintf(1,'Figure %.0f: DEMO case: what to type instead, with MATLAB''s own functions\n', figNum);

% For automatic testing only: three small files in a new folder; the text
% is in the first, not in the second, and in the last line of the third
folder = tempname;
mkdir(folder);
writelines(["first line"; "has the needle here"], fullfile(folder,'a_file.txt'));
writelines(["no match"; "anywhere"],              fullfile(folder,'b_file.txt'));
writelines(["% a comment"; "needle"],             fullfile(folder,'c_file.m'));

% The files to search, and the text to look for
fileList = dir(fullfile(folder,'*_file.*'));
queryString = 'needle';

% One true or false per file: does the file hold the text?
flagsFound = arrayfun(@(f) contains(fileread(fullfile(f.folder,f.name)), queryString), fileList);

rmdir(folder,'s'); % For automatic testing only

assert(isequal(flagsFound, contains({fileList.name}', {'a_file','c_file'})));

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
% TEST figures start with 2

fprintf(1,'Figure: 2XXXXXX: TEST mode cases\n');

%% TEST case: every form of the old call stops, and says what to use
figNum = 20001;
fprintf(1,'Figure %.0f: TEST case: every form of the old call stops, and says what to use\n', figNum);

fileList = dir(fullfile(pwd,'Functions','*.m'));
callsToTry = {
    @() fcn_DebugTools_directoryStringQuery(fileList, 'needle')
    @() fcn_DebugTools_directoryStringQuery(fileList, 'needle', 1)
    @() fcn_DebugTools_directoryStringQuery()
    };
for ith_call = 1:numel(callsToTry)
    thisError = [];
    try
        flagsFound = callsToTry{ith_call}();
    catch thisError
    end
    assert(~isempty(thisError), 'The call should stop with an error');
    assert(strcmp(thisError.identifier, 'DebugTools:directoryStringQuery:movedToRepoCensus'));
    assert(contains(thisError.message, 'fcn_RepoCensus_directoryStringQuery'));
    assert(contains(thisError.message, 'contains(fileread(fullfile(f.folder,f.name)), queryString)'));
end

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
% FAST Mode figures start with 8

fprintf(1,'Figure: 8XXXXXX: FAST mode cases\n');

%% FAST case: figNum = -1 stops too
figNum = 80001;
fprintf(1,'Figure %.0f: FAST mode, figNum = -1 stops too\n', figNum);

fileList = dir(fullfile(pwd,'Functions','*.m'));
thisError = [];
try
    flagsFound = fcn_DebugTools_directoryStringQuery(fileList, 'needle', -1);
catch thisError
end
assert(~isempty(thisError) && strcmp(thisError.identifier, 'DebugTools:directoryStringQuery:movedToRepoCensus'));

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
    %% ERROR for every call: the function has moved
    fcn_DebugTools_directoryStringQuery(fileList, 'needle');
end
