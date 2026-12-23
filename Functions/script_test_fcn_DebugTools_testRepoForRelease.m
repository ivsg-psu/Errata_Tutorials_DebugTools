% script_test_fcn_DebugTools_testRepoForRelease.m
% Tests fcn_DebugTools_testRepoForRelease
% Written in 2026_01_22 by S.Brennan
%
% IVSG template: test script v1.0 (2026-11-29)

% REVISION HISTORY:
% 
% 2026_01_22 by Sean Brennan, sbrennan@psu.edu
% - wrote the code originally using
%   % fcn_DebugTools_autoIn+stallRepos as a starter
%
% 2026_12_06 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - TESTs 20001-20002 guard B007: the check runs to its end on a tiny
%   made-up repo whose dependencies.json is [], or lists a repo never
%   called (seconds, not the full DebugTools check)
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_testRepoForRelease (W027 e)
%   % * Added the "IVSG template: test script v1.0" line, as in the
%   %   % template's example files. No change to the code
%
% 2026_12_13 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_testRepoForRelease (W060, D100)
%   % * Took out commented-out fast-mode cases copied from another
%   %   % library's tests, which named that library's functions. No test
%   %   % that runs changed
%
% 2026_12_22 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_testRepoForRelease (W067, PlotRoad's
%   request W030)
%   % * TESTs 20003-20005: the dependency check skips names in comments,
%   %   % still finds real calls, and counts a library used through its class
%   % * The tiny made-up repo takes lines of code and extra files

% TO-DO:
% 
% 2026_01_22 by Sean Brennan, sbrennan@psu.edu
% - Add items here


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

%% DEMO case: basic test case 
figNum = 10001;
titleString = sprintf('DEMO case: basic test case');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
% figure(figNum); clf;

% Set input arguments
repoShortName = '_DebugTools_';

% Call the function
fcn_DebugTools_testRepoForRelease(repoShortName, (figNum));

% sgtitle(titleString, 'Interpreter','none');

% % Check variable types
% assert(isnumeric(visibilityMatrix));
% assert(isstruct(visibilityDetailsEachFromPoint));
% 
% % Check variable sizes
% NpolyVertices = length([polytopes.xv]);
% assert(size(visibilityMatrix,1)==NpolyVertices+2);
% assert(size(visibilityMatrix,2)==NpolyVertices+2);
% assert(size(visibilityDetailsEachFromPoint,2)==NpolyVertices+2);
% 
% % Check variable values
% % Check manually
% 
% % Make sure plot opened up
% assert(isequal(get(gcf,'Number'),figNum));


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

%% TEST case: B007 guard, dependencies.json is [] (an empty list)
% A repo with no dependencies but DebugTools ships a dependencies.json of
% just []. Before the B007 fix, that stopped the whole check with "Index
% exceeds array bounds". Runs in seconds: the check is run on a tiny
% made-up repo in tempdir, not on DebugTools.
figNum = 20001;
titleString = sprintf('TEST case: B007 guard, dependencies.json is []');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% The tiny repo's code calls a function of a repo named Other, which the
% empty list does not name: the check must warn, then go on to the end
flagFinished = fcn_INTERNAL_checkTinyRepo('[]', figNum);

% Check variable values
assert(flagFinished);

%% TEST case: B007 guard, dependencies.json lists a repo never called
% The second warning loop, with a list of one repo the code never calls
figNum = 20002;
titleString = sprintf('TEST case: B007 guard, dependencies.json lists a repo never called');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

dependencyText = '[{"Name": "Unused", "URL": "https://github.com/ivsg-psu/Unused", "Subfolders": ["Functions"]}]';
flagFinished = fcn_INTERNAL_checkTinyRepo(dependencyText, figNum);

% Check variable values
assert(flagFinished);

%% TEST case: W067 dependency check, names in comments are not calls
% PlotRoad's request W030: every "call" the check reported was in a comment
figNum = 20003;
titleString = sprintf('TEST case: W067 dependency check, names in comments are not calls');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

codeLines = { ...
    '% old call: fcn_Other_go(x)'; ...
    'y = x; % was fcn_Other_go(x)'; ...
    'y = [x, ... was fcn_Other_go(x)'; ...
    '     x]; '; ...
    '%{'; ...
    'y = fcn_Other_go(x);'; ...
    '%}'; ...
    'fprintf(1, ''100%% of it''); % not fcn_Other_go'; ...
    'y = x''; % it''s not fcn_Other_go'};
[flagFinished, dependencyWarnings] = fcn_INTERNAL_checkTinyRepo('[]', figNum, codeLines);

% Check variable values
assert(flagFinished);
assert(isempty(dependencyWarnings), 'Unexpected: %s', strjoin(dependencyWarnings, ' | '));

%% TEST case: W067 dependency check, real calls are still found
% A '%' inside quotes, or a transpose, does not start a comment or a text,
% so the call after it on the same line must still be seen
figNum = 20004;
titleString = sprintf('TEST case: W067 dependency check, real calls are still found');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

linesWithACall = { ...
    'y = fcn_Other_go(x);'; ...
    'fprintf(1, ''100%% of it''); y = fcn_Other_go(x);'; ...
    'fprintf(1, "100%% of it"); y = fcn_Other_go(x);'; ...
    'fprintf(1, ''it''''s 100%%''); y = fcn_Other_go(x);'; ...
    'y = x''; y = fcn_Other_go(y''); % it''s a call'; ...
    'y = feval(''fcn_Other_go'', x);'};
for ith_line = 1:numel(linesWithACall)
    [flagFinished, dependencyWarnings] = fcn_INTERNAL_checkTinyRepo('[]', figNum, linesWithACall(ith_line));
    assert(flagFinished);
    assert(isscalar(dependencyWarnings) && contains(dependencyWarnings{1}, 'fcn_Other_'), ...
        'The call in this line was missed: %s', linesWithACall{ith_line});
end

%% TEST case: W067 dependency check, a library used through its class
% The listed library, Lib, holds a class (GadgetClass) and is never called
% through a fcn_Lib_ function
figNum = 20005;
titleString = sprintf('TEST case: W067 dependency check, a library used through its class');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

dependencyText = '[{"Name": "Lib", "URL": "https://github.com/ivsg-psu/Lib", "Subfolders": ["Functions"]}]';
classFile = {fullfile('Utilities','Lib_2026_01_01','Functions','GadgetClass.m'), ...
    sprintf('%% A made-up class\nclassdef GadgetClass < handle\nend\n')};

% Used in a function: no warning
[~, dependencyWarnings] = fcn_INTERNAL_checkTinyRepo(dependencyText, figNum, {'g = GadgetClass(x);'}, classFile);
assert(isempty(dependencyWarnings), 'Unexpected: %s', strjoin(dependencyWarnings, ' | '));

% Used only in a demo, in DemoScripts: no warning
demoFile = {fullfile('DemoScripts','script_demo_Tiny_gadget.m'), sprintf('g = GadgetClass(1);\n')};
[~, dependencyWarnings] = fcn_INTERNAL_checkTinyRepo(dependencyText, figNum, {}, [classFile; demoFile]);
assert(isempty(dependencyWarnings), 'Unexpected: %s', strjoin(dependencyWarnings, ' | '));

% Named only in a comment, in quotes, or as part of a longer name: a warning
[~, dependencyWarnings] = fcn_INTERNAL_checkTinyRepo(dependencyText, figNum, ...
    {'% g = GadgetClass(x);'; 'y = ''GadgetClass''; '; 'myGadgetClass = x;'}, classFile);
assert(isscalar(dependencyWarnings) && contains(dependencyWarnings{1}, 'lists Lib'));

% Not installed, so its classes cannot be looked up: the warning says so
[~, dependencyWarnings] = fcn_INTERNAL_checkTinyRepo(dependencyText, figNum, {'g = GadgetClass(x);'});
assert(isscalar(dependencyWarnings) && contains(dependencyWarnings{1}, 'not installed'));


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

% (No fast-mode cases yet. Commented-out cases copied from another
% library's tests were taken out, 2026_12_13, W060.)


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

% close all;

%% BUG

%% Fail conditions
if 1==0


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
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%§

%% fcn_INTERNAL_checkTinyRepo
function [flagFinished, dependencyWarnings] = fcn_INTERNAL_checkTinyRepo(dependencyText, figNum, codeLines, extraFiles)
% Makes a tiny made-up repo, Tiny, in tempdir (a demo, a README, one
% function, its test script, and a dependencies.json holding
% dependencyText), runs the release check on it, and removes it. Returns
% true when the check ran to its end, and the check's dependency warnings.
% The current folder and the path are put back even if the check errors.
%   codeLines: lines of code put into the function, where they are read by
%   the check but never run. Default: one call of fcn_Other_go.
%   extraFiles: more files to make, one per row: {path in the repo, text}
if nargin < 3
    codeLines = {'y = fcn_Other_go(x);'};
end
if nargin < 4
    extraFiles = cell(0,2);
end
tinyRoot = fullfile(tempdir, sprintf('testRepoForRelease_tinyRepo_%.0f', figNum));
if isfolder(tinyRoot)
    rmdir(tinyRoot, 's');
end
mkdir(fullfile(tinyRoot,'Functions'));
fcn_INTERNAL_writeText(fullfile(tinyRoot,'dependencies.json'), dependencyText);
fcn_INTERNAL_writeText(fullfile(tinyRoot,'README.md'), '# Tiny');
fcn_INTERNAL_writeText(fullfile(tinyRoot,'script_demo_Tiny.m'), ...
    sprintf('%% script_demo_Tiny\n%% REVISION HISTORY:\n%% TO-DO:\n%% MATLABFLAG_TINY_FLAG_CHECK_INPUTS MATLABFLAG_TINY_FLAG_DO_DEBUG\n'));
fcn_INTERNAL_writeText(fullfile(tinyRoot,'Functions','fcn_Tiny_one.m'), ...
    [sprintf(['function y = fcn_Tiny_one(x)\n%% fcn_Tiny_one\n%% REVISION HISTORY:\n%% TO-DO:\n' ...
    '%% MATLABFLAG_TINY_FLAG_CHECK_INPUTS MATLABFLAG_TINY_FLAG_DO_DEBUG\n' ...
    'y = x;\nif x < 0 %% never true in the test\n']), ...
    strjoin(reshape(codeLines, 1, []), newline), newline, 'end', newline, 'end', newline]);
fcn_INTERNAL_writeText(fullfile(tinyRoot,'Functions','script_test_fcn_Tiny_one.m'), ...
    sprintf('%% script_test_fcn_Tiny_one\n%%%% Test 1\nassert(fcn_Tiny_one(2)==2);\n'));
for ith_file = 1:size(extraFiles,1)
    thisFile = fullfile(tinyRoot, extraFiles{ith_file,1});
    if ~isfolder(fileparts(thisFile))
        mkdir(fileparts(thisFile));
    end
    fcn_INTERNAL_writeText(thisFile, extraFiles{ith_file,2});
end

oldFolder = cd(tinyRoot);
addpath(fullfile(tinyRoot,'Functions'));
cleanupObj = onCleanup(@() fcn_INTERNAL_removeTinyRepo(oldFolder, tinyRoot));

% An error in the check stops here, before flagFinished is set
dependencyWarnings = fcn_DebugTools_testRepoForRelease('_Tiny_', []);
flagFinished = true;
end % Ends fcn_INTERNAL_checkTinyRepo

%% fcn_INTERNAL_writeText
function fcn_INTERNAL_writeText(fileName, textToWrite)
fid = fopen(fileName, 'w');
fprintf(fid, '%s', textToWrite);
fclose(fid);
end % Ends fcn_INTERNAL_writeText

%% fcn_INTERNAL_removeTinyRepo
function fcn_INTERNAL_removeTinyRepo(oldFolder, tinyRoot)
cd(oldFolder);
rmpath(fullfile(tinyRoot,'Functions'));
if isfolder(tinyRoot)
    rmdir(tinyRoot, 's');
end
end % Ends fcn_INTERNAL_removeTinyRepo

