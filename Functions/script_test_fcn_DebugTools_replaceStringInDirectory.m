% script_test_fcn_DebugTools_replaceStringInDirectory
% Tests fcn_DebugTools_replaceStringInDirectory, which has moved to
% RepoCensus: every call must stop with an error that says what to use, and
% change no file
%
% IVSG template: test script v1.0 (2026-11-29)

% REVISION HISTORY:
% 2025_11_20 by S. Brennan
% - Formatted revision lists to Markdown format
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Rewritten in the standard DEMO/TEST/FAST form (W025), on made-up files
%   % in tempdir
%
% 2026_12_23 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_replaceStringInDirectory (W055, D099)
%   % * The function moved to RepoCensus, and its tests with it. The cases
%   %   % here check the error, that no file changes, and the MATLAB
%   %   % replacement the error gives

% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Every section now sets the variables it uses, so it also passes when the
%   % release check runs it on its own (W077). No check changed

% TO-DO:
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - (none open)

% The made-up folder and file used by every case. This is above the first
% section title on purpose: when the release check runs each section on its
% own, MATLAB runs this part before every one of them (W077).
folder = fullfile(tempdir,'DebugTools_test_replaceStringInDirectory');
fileName = fullfile(folder,'sample.m');

%% Set up the workspace
close all
if ~isfolder(folder)
    mkdir(folder);
end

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

% For automatic testing only: a made-up file (fileName is set at the top)
writelines(["x = oldName;"; "% oldName in a comment"], fileName);

% Read the file's lines, replace oldName with newName in all of them
% (comments too), and write them back over the file
writelines(replace(readlines(fileName), 'oldName', 'newName'), fileName);

assert(isequal(readlines(fileName, 'EmptyLineRule','skip'), ["x = newName;"; "% newName in a comment"]));

%% Test cases start here. These are very simple, usually trivial
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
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
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% TEST figures start with 2

fprintf(1,'Figure: 2XXXXXX: TEST mode cases\n');

%% TEST case: every form of the old call stops, says what to use, and changes no file
figNum = 20001;
fprintf(1,'Figure %.0f: TEST case: every form of the old call stops, and changes no file\n', figNum);

writelines("x = oldName;", fileName);
callsToTry = {
    @() fcn_DebugTools_replaceStringInDirectory(folder, 'oldName', 'newName')
    @() fcn_DebugTools_replaceStringInDirectory(folder, 'oldName', 'newName', 'sample')
    @() fcn_DebugTools_replaceStringInDirectory(folder, 'oldName', 'newName', 'sample', 1)
    @() fcn_DebugTools_replaceStringInDirectory()
    };
for ith_call = 1:numel(callsToTry)
    thisError = [];
    try
        callsToTry{ith_call}();
    catch thisError
    end
    assert(~isempty(thisError), 'The call should stop with an error');
    assert(strcmp(thisError.identifier, 'DebugTools:replaceStringInDirectory:movedToRepoCensus'));
    assert(contains(thisError.message, 'fcn_RepoCensus_replaceStringInDirectory'));
    assert(contains(thisError.message, 'DoReplace=true'));
    assert(contains(thisError.message, 'writelines(replace(readlines(fileName), oldString, newString), fileName)'));
end
assert(strcmp(readlines(fileName, 'EmptyLineRule','skip'), "x = oldName;"), 'No file may change');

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

%% FAST case: figNum = -1 stops too, and changes no file
figNum = 80001;
fprintf(1,'Figure %.0f: FAST mode, figNum = -1 stops too\n', figNum);

writelines("x = oldName;", fileName);
thisError = [];
try
    fcn_DebugTools_replaceStringInDirectory(folder, 'oldName', 'newName', 'sample', 0, -1);
catch thisError
end
assert(~isempty(thisError) && strcmp(thisError.identifier, 'DebugTools:replaceStringInDirectory:movedToRepoCensus'));
assert(strcmp(readlines(fileName, 'EmptyLineRule','skip'), "x = oldName;"), 'No file may change');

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
    fcn_DebugTools_replaceStringInDirectory(folder, 'oldName', 'newName');
end

%% Clean up: the made-up folder
rmdir(folder,'s');
