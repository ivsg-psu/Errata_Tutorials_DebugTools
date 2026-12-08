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

% %% Basic example - NO FIGURE
% figNum = 80001;
% fprintf(1,'Figure: %.0f: FAST mode, empty figNum\n',figNum);
% figure(figNum); close(figNum);
% 
% % convex polytope
% convex_polytope(1).vertices = [0 0; 1 1; -1 2; -2 1; -1 0; 0 0];
% convex_polytope(2).vertices = [1.5 1.5; 2 0.5; 3 3; 1.5 2; 1.5 1.5];
% polytopes = fcn_MapGen_polytopesFillFieldsFromVertices(convex_polytope);
% 
% % generate pointsWithData table
% startXY = [-2.5, 1];
% finishXY = [4 1];
% 
% pointsWithData = fcn_VGraph_polytopesGenerateAllPtsTable(polytopes, startXY, finishXY,-1);
% 
% % Calculate visibility graph
% isConcave = [];
% [visibilityMatrix, visibilityDetailsEachFromPoint] = ...
%     fcn_VGraph_clearAndBlockedPointsGlobal(polytopes, pointsWithData, pointsWithData, (isConcave),([]));
% 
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
% % Check this manually
% 
% % Make sure plot did NOT open up
% figHandles = get(groot, 'Children');
% assert(~any(figHandles==figNum));
% 
% 
% %% Basic fast mode - NO FIGURE, FAST MODE
% figNum = 80002;
% fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
% figure(figNum); close(figNum);
% 
% % convex polytope
% convex_polytope(1).vertices = [0 0; 1 1; -1 2; -2 1; -1 0; 0 0];
% convex_polytope(2).vertices = [1.5 1.5; 2 0.5; 3 3; 1.5 2; 1.5 1.5];
% polytopes = fcn_MapGen_polytopesFillFieldsFromVertices(convex_polytope);
% 
% % generate pointsWithData table
% startXY = [-2.5, 1];
% finishXY = [4 1];
% 
% pointsWithData = fcn_VGraph_polytopesGenerateAllPtsTable(polytopes, startXY, finishXY,-1);
% 
% % Calculate visibility graph
% isConcave = [];
% [visibilityMatrix, visibilityDetailsEachFromPoint] = ...
%     fcn_VGraph_clearAndBlockedPointsGlobal(polytopes, pointsWithData, pointsWithData, (isConcave),(-1));
% 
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
% % Check this manually
% 
% % Make sure plot did NOT open up
% figHandles = get(groot, 'Children');
% assert(~any(figHandles==figNum));
% 
% 
% %% Compare speeds of pre-calculation versus post-calculation versus a fast variant
% figNum = 80003;
% fprintf(1,'Figure: %.0f: FAST mode comparisons\n',figNum);
% figure(figNum);
% close(figNum);
% 
% % convex polytope
% convex_polytope(1).vertices = [0 0; 1 1; -1 2; -2 1; -1 0; 0 0];
% convex_polytope(2).vertices = [1.5 1.5; 2 0.5; 3 3; 1.5 2; 1.5 1.5];
% polytopes = fcn_MapGen_polytopesFillFieldsFromVertices(convex_polytope);
% 
% % generate pointsWithData table
% startXY = [-2.5, 1];
% finishXY = [4 1];
% isConcave = [];
% 
% pointsWithData = fcn_VGraph_polytopesGenerateAllPtsTable(polytopes, startXY, finishXY,-1);
% 
% Niterations = 10;
% 
% % Do calculation without pre-calculation
% tic;
% for ith_test = 1:Niterations
%     % Call the function
%     [visibilityMatrix, visibilityDetailsEachFromPoint] = ...
%         fcn_VGraph_clearAndBlockedPointsGlobal(polytopes, pointsWithData, pointsWithData, (isConcave),([]));
% end
% slow_method = toc;
% 
% % Do calculation with pre-calculation, FAST_MODE on
% tic;
% for ith_test = 1:Niterations
%     % Call the function
%     [visibilityMatrix, visibilityDetailsEachFromPoint] = ...
%         fcn_VGraph_clearAndBlockedPointsGlobal(polytopes, pointsWithData, pointsWithData, (isConcave),(-1));
% end
% fast_method = toc;
% 
% % Make sure plot did NOT open up
% figHandles = get(groot, 'Children');
% assert(~any(figHandles==figNum));
% 
% % Plot results as bar chart
% figure(373737);
% clf;
% hold on;
% 
% X = categorical({'Normal mode','Fast mode'});
% X = reordercats(X,{'Normal mode','Fast mode'}); % Forces bars to appear in this exact order, not alphabetized
% Y = [slow_method fast_method ]*1000/Niterations;
% bar(X,Y)
% ylabel('Execution time (Milliseconds)')
% 
% 
% % Make sure plot did NOT open up
% figHandles = get(groot, 'Children');
% assert(~any(figHandles==figNum));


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
function flagFinished = fcn_INTERNAL_checkTinyRepo(dependencyText, figNum)
% Makes a tiny made-up repo, Tiny, in tempdir (a demo, a README, one
% function that mentions fcn_Other_go, its test script, and a
% dependencies.json holding dependencyText), runs the release check on it,
% and removes it. Returns true when the check ran to its end. The current
% folder and the path are put back even if the check errors.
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
    sprintf(['function y = fcn_Tiny_one(x)\n%% fcn_Tiny_one\n%% REVISION HISTORY:\n%% TO-DO:\n' ...
    '%% MATLABFLAG_TINY_FLAG_CHECK_INPUTS MATLABFLAG_TINY_FLAG_DO_DEBUG\n' ...
    '%% (a real repo would call fcn_Other_go here)\ny = x;\nend\n']));
fcn_INTERNAL_writeText(fullfile(tinyRoot,'Functions','script_test_fcn_Tiny_one.m'), ...
    sprintf('%% script_test_fcn_Tiny_one\n%%%% Test 1\nassert(fcn_Tiny_one(2)==2);\n'));

oldFolder = cd(tinyRoot);
addpath(fullfile(tinyRoot,'Functions'));
cleanupObj = onCleanup(@() fcn_INTERNAL_removeTinyRepo(oldFolder, tinyRoot));

% An error in the check stops here, before flagFinished is set
fcn_DebugTools_testRepoForRelease('_Tiny_', []);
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

