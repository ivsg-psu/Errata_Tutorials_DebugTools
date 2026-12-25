% script_test_fcn_DebugTools_copyStructureSelections.m
% tests fcn_DebugTools_copyStructureSelections.m
%
% IVSG template: test script v1.0 (2026-11-29)

% REVISION HISTORY:
%
% 2026_10_19 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_DebugTools_copyStructureSelections
%   % * First write of the script
%   % * Used script_test_fcn_DebugTools_timeQu+eryNTPserver as starter
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_copyStructureSelections
%   % * TESTs 20001-20002 (W026, L016): the four options in every form give
%   %   % the same copy (values checked, not only sizes); randomizing with
%   %   % the same seed picks the same entries in both forms; wrong calls
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_copyStructureSelections (W027 e)
%   % * Added the "IVSG template: test script v1.0" line, as in the
%   %   % template's example files. No change to the code

% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Every section now sets the variables it uses, so it also passes when the
%   % release check runs it on its own (W077). No check changed

% TO-DO:
% 
% 2026_10_19 by Sean Brennan, sbrennan@psu.edu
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

%% DEMO case: basic example with defaults
figNum = 10001;
titleString = sprintf('DEMO case: basic example with defaults');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% Set input arguments
toStructure = struct;
for ith_index = 1:3
    toStructure(ith_index).value = ith_index;
end

fromStructure = struct;
for ith_index = 1:5
    fromStructure(ith_index).value = ith_index;
end

rangeToPickFrom = [];
numToPick = [];
flagRandomizeSelections = [];

%%%%%%%%%%
% Call the function
toStructureAfterCopy = fcn_DebugTools_copyStructureSelections(...
    toStructure, fromStructure, ...
    (rangeToPickFrom), (numToPick), ...
    (flagRandomizeSelections), (figNum));

sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(isstruct(toStructureAfterCopy));

% Check variable sizes
assert(isequal(size(toStructureAfterCopy),[1 length(toStructure)+length(fromStructure)]));

% Check variable values
% Too many to check

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% DEMO case: basic example with range specified
figNum = 10002;
titleString = sprintf('DEMO case: basic example with range specified');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% Set input arguments
toStructure = struct;
for ith_index = 1:3
    toStructure(ith_index).value = ith_index;
end

fromStructure = struct;
for ith_index = 1:5
    fromStructure(ith_index).value = ith_index;
end

rangeToPickFrom = 3:5;
numToPick = [];
flagRandomizeSelections = [];

%%%%%%%%%%
% Call the function
toStructureAfterCopy = fcn_DebugTools_copyStructureSelections(...
    toStructure, fromStructure, ...
    (rangeToPickFrom), (numToPick), ...
    (flagRandomizeSelections), (figNum));

sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(isstruct(toStructureAfterCopy));

% Check variable sizes
assert(isequal(size(toStructureAfterCopy),[1 length(toStructure)+length(rangeToPickFrom)]));

% Check variable values
% Too many to check

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

%% DEMO case: basic example with range and numpick specified
figNum = 10003;
titleString = sprintf('DEMO case: basic example with range and numpick specified');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% Set input arguments
toStructure = struct;
for ith_index = 1:3
    toStructure(ith_index).value = ith_index;
end

fromStructure = struct;
for ith_index = 1:5
    fromStructure(ith_index).value = ith_index;
end

rangeToPickFrom = 3:5;
numToPick = 2;
flagRandomizeSelections = [];

%%%%%%%%%%
% Call the function
toStructureAfterCopy = fcn_DebugTools_copyStructureSelections(...
    toStructure, fromStructure, ...
    (rangeToPickFrom), (numToPick), ...
    (flagRandomizeSelections), (figNum));

sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(isstruct(toStructureAfterCopy));

% Check variable sizes
assert(isequal(size(toStructureAfterCopy),[1 length(toStructure)+numToPick]));

% Check variable values
% Too many to check

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

%% DEMO case: basic example with range and numpick specified, randomized
figNum = 10004;
titleString = sprintf('DEMO case: basic example with range and numpick specified, randomized');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% Set input arguments
toStructure = struct;
for ith_index = 1:3
    toStructure(ith_index).value = ith_index;
end

fromStructure = struct;
for ith_index = 1:5
    fromStructure(ith_index).value = ith_index;
end

rangeToPickFrom = 3:5;
numToPick = 2;
flagRandomizeSelections = true;

%%%%%%%%%%
% Call the function
toStructureAfterCopy = fcn_DebugTools_copyStructureSelections(...
    toStructure, fromStructure, ...
    (rangeToPickFrom), (numToPick), ...
    (flagRandomizeSelections), (figNum));

sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(isstruct(toStructureAfterCopy));

% Check variable sizes
assert(isequal(size(toStructureAfterCopy),[1 length(toStructure)+numToPick]));

% Check variable values
% Too many to check

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));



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

%% TEST case: every form of the options gives the same result (W026, L016)
figNum = 20001;
titleString = sprintf('TEST case: every form of the options gives the same result');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

toStructure = struct;
for ith_index = 1:3
    toStructure(ith_index).value = ith_index;
end
fromStructure = struct;
for ith_index = 1:5
    fromStructure(ith_index).value = 10*ith_index;
end

% Range 3:5, pick 2, not randomized: copies from-entries 3 and 4 (30, 40)
expectedValues = [1 2 3 30 40];
callsToTry = {
    @() fcn_DebugTools_copyStructureSelections(toStructure, fromStructure, 3:5, 2)                                % old positional form
    @() fcn_DebugTools_copyStructureSelections(toStructure, fromStructure, 3:5, 2, false, [])                     % old positional form, all inputs
    @() fcn_DebugTools_copyStructureSelections(toStructure, fromStructure, RangeToPickFrom=3:5, NumToPick=2)      % Name=Value
    @() fcn_DebugTools_copyStructureSelections(toStructure, fromStructure, NumToPick=2, RangeToPickFrom=3:5)      % Name=Value in any order
    @() fcn_DebugTools_copyStructureSelections(toStructure, fromStructure, 'RangeToPickFrom', 3:5, 'NumToPick', 2) % 'Name',value pairs
    @() fcn_DebugTools_copyStructureSelections(toStructure, fromStructure, "RangeToPickFrom", 3:5, "NumToPick", 2) % "Name",value pairs
    @() fcn_DebugTools_copyStructureSelections(toStructure, fromStructure, rangetopickfrom=3:5, numtopick=2)      % any case
    @() fcn_DebugTools_copyStructureSelections(toStructure, fromStructure, Range=3:5, Num=2)                      % a short prefix of the name
    @() fcn_DebugTools_copyStructureSelections(toStructure, fromStructure, 3:5, NumToPick=2, FlagRandomizeSelections=false) % mixed forms
    @() fcn_DebugTools_copyStructureSelections(toStructure, fromStructure, 3:5, 2, [], -1)                        % fast mode, old positional form
    @() fcn_DebugTools_copyStructureSelections(toStructure, fromStructure, RangeToPickFrom=3:5, NumToPick=2, FigNum=-1) % fast mode, Name=Value
    };
for ith_call = 1:numel(callsToTry)
    toStructureAfterCopy = callsToTry{ith_call}();
    assert(isequal([toStructureAfterCopy.value], expectedValues));
end

% With no options, everything is copied, in every form
expectedAll = [1 2 3 10 20 30 40 50];
assert(isequal([fcn_DebugTools_copyStructureSelections(toStructure, fromStructure).value], expectedAll));
assert(isequal([fcn_DebugTools_copyStructureSelections(toStructure, fromStructure, [], [], [], []).value], expectedAll));
assert(isequal([fcn_DebugTools_copyStructureSelections(toStructure, fromStructure, RangeToPickFrom=[], NumToPick=[], FlagRandomizeSelections=[], FigNum=[]).value], expectedAll));

% FlagRandomizeSelections reaches the code in both forms: with the same
% random seed, both forms pick the same entries, and all 3 of 3:5 are used
oldRandomState = rng;
rng(1);
randomOld = fcn_DebugTools_copyStructureSelections(toStructure, fromStructure, 3:5, 3, true);
rng(1);
randomNew = fcn_DebugTools_copyStructureSelections(toStructure, fromStructure, RangeToPickFrom=3:5, NumToPick=3, FlagRandomizeSelections=true);
rng(oldRandomState);
assert(isequal([randomOld.value], [randomNew.value]));
assert(isequal(sort([randomNew(4:6).value]), [30 40 50]));

%% TEST case: wrong calls stop with an error (W026, L016)
figNum = 20002;
titleString = sprintf('TEST case: wrong calls stop with an error');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

toStructure = struct('value', {1, 2, 3});
fromStructure = struct('value', {10, 20, 30, 40, 50});

% Each input given both ways
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_copyStructureSelections(toStructure, fromStructure, 3:5, RangeToPickFrom=3:5)), ...
    'DebugTools:copyStructureSelections:bothForms'));
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_copyStructureSelections(toStructure, fromStructure, 3:5, 2, NumToPick=2)), ...
    'DebugTools:copyStructureSelections:bothForms'));
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_copyStructureSelections(toStructure, fromStructure, 3:5, 2, true, FlagRandomizeSelections=true)), ...
    'DebugTools:copyStructureSelections:bothForms'));
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_copyStructureSelections(toStructure, fromStructure, 3:5, 2, true, -1, FigNum=-1)), ...
    'DebugTools:copyStructureSelections:bothForms'));
% An option name with no value
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_copyStructureSelections(toStructure, fromStructure, 'FigNum'))));
% An unknown option name
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_copyStructureSelections(toStructure, fromStructure, Color=5))));
% Too many inputs
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_copyStructureSelections(toStructure, fromStructure, 3:5, 2, true, [], 7))));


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
titleString = 'FAST mode, empty figNum';
fprintf(1,'Figure: %.0f: FAST mode, empty figNum\n',figNum);
figure(figNum); close(figNum);

% Set input arguments
toStructure = struct;
for ith_index = 1:3
    toStructure(ith_index).value = ith_index;
end

fromStructure = struct;
for ith_index = 1:5
    fromStructure(ith_index).value = ith_index;
end

rangeToPickFrom = [];
numToPick = [];
flagRandomizeSelections = [];

%%%%%%%%%%
% Call the function
toStructureAfterCopy = fcn_DebugTools_copyStructureSelections(...
    toStructure, fromStructure, ...
    (rangeToPickFrom), (numToPick), ...
    (flagRandomizeSelections), ([]));

sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(isstruct(toStructureAfterCopy));

% Check variable sizes
assert(isequal(size(toStructureAfterCopy),[1 length(toStructure)+length(fromStructure)]));

% Check variable values
% Too many to check

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% Basic fast mode - NO FIGURE, FAST MODE
figNum = 80002;
titleString = 'FAST mode, figNum=-1';
fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
figure(figNum); close(figNum);

% Set input arguments
toStructure = struct;
for ith_index = 1:3
    toStructure(ith_index).value = ith_index;
end

fromStructure = struct;
for ith_index = 1:5
    fromStructure(ith_index).value = ith_index;
end

rangeToPickFrom = [];
numToPick = [];
flagRandomizeSelections = [];

%%%%%%%%%%
% Call the function
toStructureAfterCopy = fcn_DebugTools_copyStructureSelections(...
    toStructure, fromStructure, ...
    (rangeToPickFrom), (numToPick), ...
    (flagRandomizeSelections), (-1));

sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(isstruct(toStructureAfterCopy));

% Check variable sizes
assert(isequal(size(toStructureAfterCopy),[1 length(toStructure)+length(fromStructure)]));

% Check variable values
% Too many to check

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% Compare speeds of pre-calculation versus post-calculation versus a fast variant
figNum = 80003;
fprintf(1,'Figure: %.0f: FAST mode comparisons\n',figNum);
figure(figNum);
close(figNum);

% Set input arguments
toStructure = struct;
for ith_index = 1:3
    toStructure(ith_index).value = ith_index;
end

fromStructure = struct;
for ith_index = 1:5
    fromStructure(ith_index).value = ith_index;
end

rangeToPickFrom = [];
numToPick = [];
flagRandomizeSelections = [];

Niterations = 50;

% Do calculation without pre-calculation
tic;
for ith_test = 1:Niterations
    %%%%%%%%%%
    % Call the function
    toStructureAfterCopy = fcn_DebugTools_copyStructureSelections(...
        toStructure, fromStructure, ...
        (rangeToPickFrom), (numToPick), ...
        (flagRandomizeSelections), ([]));
end
slow_method = toc;

% Do calculation with pre-calculation, FAST_MODE on
tic;
for ith_test = 1:Niterations
    %%%%%%%%%%
    % Call the function
    toStructureAfterCopy = fcn_DebugTools_copyStructureSelections(...
        toStructure, fromStructure, ...
        (rangeToPickFrom), (numToPick), ...
        (flagRandomizeSelections), (-1));
end
fast_method = toc;

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

% Plot results as bar chart
figure(373737);
clf;
hold on;

X = categorical({'Normal mode','Fast mode'});
X = reordercats(X,{'Normal mode','Fast mode'}); % Forces bars to appear in this exact order, not alphabetized
Y = [slow_method fast_method ]*1000/Niterations;
bar(X,Y)
ylabel('Execution time (Milliseconds)')


% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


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

% %% fcn_INTERNAL_loadExampleData
% function rosterTable = fcn_INTERNAL_loadExampleData_createSubmissionFolders
% 
% % Use the last data
% CSVPath = fullfile(cd,'Data','roster_2026_01_06.csv');
% rosterTable = fcn_LoadRoster_rosterTableFromCSV(CSVPath, (-1));
% 
% 
% end % Ends fcn_INTERNAL_loadExampleData
