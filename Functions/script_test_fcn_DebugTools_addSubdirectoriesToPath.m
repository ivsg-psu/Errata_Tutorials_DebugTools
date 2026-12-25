% script_test_fcn_DebugTools_addSubdirectoriesToPath
% Tests: fcn_DebugTools_addSubdirectoriesToPath.m
%
% IVSG template: test script v1.0 (2026-11-29)

% REVISION HISTORY:
%
% 2022_03_27 by Sean Brennan, sbrennan@psu.edu
% - first write of the code
%
%
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Formatted revision lists to Markdown format
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Rewritten in the template's layout (W027 c): every case was inside
%   % "if 1==0", so nothing ran. The cases now build their own folders in
%   % tempdir (nothing in the repo is touched) and put the path back
%   % after each case. DEMOs 10001-10002, TESTs 20001-20003, FAST
%   % 80001-80003, fail conditions.
%   % * The "IVSG template: test script v1.0" line added (W027 e); no change to the code

% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Every section now sets the variables it uses, so it also passes when the
%   % release check runs it on its own (W077). No check changed

% TO-DO:
%
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - fill in to-do items here.


% Used by most sections. This is above the first section title on purpose:
% when the release check runs each section on its own, MATLAB runs this
% part before every one of them (W077).
testRoot = fullfile(tempdir, 'DebugTools_test_addSubdirectoriesToPath');
originalPath = path;

%% Set up the workspace
close all

% The cases below make a small made-up repo in tempdir:
%   <root>\Functions\fcn_testAddSubdirs_inFunctions.m
%   <root>\Data\Inner\fcn_testAddSubdirs_inData.m   (one folder deeper)
% and remove it at the end.
fcn_INTERNAL_makeTestFolders(testRoot);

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

%% DEMO case: add two folders, and the folders inside them
figNum = 10001;
titleString = sprintf('DEMO case: add two folders, and the folders inside them');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% Before: neither test function can be found
assert(~exist('fcn_testAddSubdirs_inFunctions','file'));
assert(~exist('fcn_testAddSubdirs_inData','file'));

fcn_DebugTools_addSubdirectoriesToPath(testRoot, {'Functions','Data'});

% After: both are found, the second one in a folder inside Data
assert(isequal(which('fcn_testAddSubdirs_inFunctions'), fullfile(testRoot,'Functions','fcn_testAddSubdirs_inFunctions.m')));
assert(isequal(which('fcn_testAddSubdirs_inData'), fullfile(testRoot,'Data','Inner','fcn_testAddSubdirs_inData.m')));

path(originalPath);   % put the path back

%% DEMO case: an empty list adds the root folder itself
figNum = 10002;
titleString = sprintf('DEMO case: an empty list adds the root folder itself');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

fcn_DebugTools_addSubdirectoriesToPath(fullfile(testRoot,'Functions'), {});

% The root folder is on the path; the folders under testRoot\Data are not
assert(isequal(which('fcn_testAddSubdirs_inFunctions'), fullfile(testRoot,'Functions','fcn_testAddSubdirs_inFunctions.m')));
assert(~exist('fcn_testAddSubdirs_inData','file'));

path(originalPath);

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

%% TEST case: a folder that does not exist stops with an error that names it
figNum = 20001;
titleString = sprintf('TEST case: a folder that does not exist stops with an error that names it');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

errorMessage = fcn_INTERNAL_errorMessage(@() fcn_DebugTools_addSubdirectoriesToPath(testRoot, {'BadName'}));
assert(contains(errorMessage, 'BadName'));

path(originalPath);

%% TEST case: an empty list with a root folder that does not exist stops with an error
figNum = 20002;
titleString = sprintf('TEST case: an empty list with a root folder that does not exist stops with an error');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

missingRoot = fullfile(testRoot, 'NoSuchFolder');
errorMessage = fcn_INTERNAL_errorMessage(@() fcn_DebugTools_addSubdirectoriesToPath(missingRoot, {}));
assert(contains(errorMessage, 'NoSuchFolder'));

path(originalPath);

%% TEST case: a figure number opens no figure (the function draws nothing)
figNum = 20003;
titleString = sprintf('TEST case: a figure number opens no figure (the function draws nothing)');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

fcn_DebugTools_addSubdirectoriesToPath(testRoot, {'Functions'}, figNum);
assert(exist('fcn_testAddSubdirs_inFunctions','file')==2);

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

path(originalPath);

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

%% Basic example - NO FIGURE
figNum = 80001;
fprintf(1,'Figure: %.0f: FAST mode, empty figNum\n',figNum);

fcn_DebugTools_addSubdirectoriesToPath(testRoot, {'Functions','Data'}, []);
assert(exist('fcn_testAddSubdirs_inData','file')==2);

path(originalPath);

%% Basic fast mode - NO FIGURE, FAST MODE
figNum = 80002;
fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);

fcn_DebugTools_addSubdirectoriesToPath(testRoot, {'Functions','Data'}, -1);
assert(exist('fcn_testAddSubdirs_inData','file')==2);

path(originalPath);

%% Compare speeds of normal mode and fast mode
figNum = 80003;
fprintf(1,'Figure: %.0f: FAST mode comparisons\n',figNum);

Niterations = 20;
tic;
for ith_test = 1:Niterations
    fcn_DebugTools_addSubdirectoriesToPath(testRoot, {'Functions'}, []);
end
slowMethod = toc;
tic;
for ith_test = 1:Niterations
    fcn_DebugTools_addSubdirectoriesToPath(testRoot, {'Functions'}, -1);
end
fastMethod = toc;
path(originalPath);
fprintf(1,'Average time per call (ms): normal %.3f, fast mode %.3f\n', ...
    slowMethod*1000/Niterations, fastMethod*1000/Niterations);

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

    %% Fails because a folder in the list does not exist
    fcn_DebugTools_addSubdirectoriesToPath(testRoot, {'BadName'});

    %% Fails because there are too many inputs
    fcn_DebugTools_addSubdirectoriesToPath(testRoot, {'Functions'}, [], 4);

end

%% Clean up: put the path back and remove the made-up repo
path(originalPath);
rmdir(testRoot, 's');


%% Functions follow
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   ______                _   _
%  |  ____|              | | (_)
%  | |__ _   _ _ __   ___| |_ _  ___  _ __  ___
%  |  __| | | | '_ \ / __| __| |/ _ \| '_ \/ __|
%  | |  | |_| | | | | (__| |_| | (_) | | | \__ \
%  |_|  |_|\__,_|_| |_|\___|\__|_|\___/|_| |_|___/
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Functions
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% fcn_INTERNAL_makeTestFolders
function fcn_INTERNAL_makeTestFolders(testRoot)
% Makes a small made-up repo: a Functions folder with one function, and a
% Data folder with one function one folder deeper. Any older copy is
% removed first.
if isfolder(testRoot)
    rmdir(testRoot, 's');
end
mkdir(fullfile(testRoot, 'Functions'));
mkdir(fullfile(testRoot, 'Data', 'Inner'));
writelines(["function out = fcn_testAddSubdirs_inFunctions()"; "out = 1;"; "end"], ...
    fullfile(testRoot, 'Functions', 'fcn_testAddSubdirs_inFunctions.m'));
writelines(["function out = fcn_testAddSubdirs_inData()"; "out = 2;"; "end"], ...
    fullfile(testRoot, 'Data', 'Inner', 'fcn_testAddSubdirs_inData.m'));
end % Ends fcn_INTERNAL_makeTestFolders

%% fcn_INTERNAL_errorMessage
function errorMessage = fcn_INTERNAL_errorMessage(callToTry)
% Runs callToTry and returns the message of the error it stops with; the
% test fails if it does not stop
errorMessage = '';
try
    callToTry();
catch thisError
    errorMessage = thisError.message;
    fprintf(1,'  stopped with: %s\n', strtok(thisError.message, newline));
end
assert(~isempty(errorMessage), 'The call should have stopped with an error');
end % Ends fcn_INTERNAL_errorMessage
