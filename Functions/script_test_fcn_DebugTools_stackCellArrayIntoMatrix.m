%% script_test_fcn_DebugTools_stackCellArrayIntoMatrix
%
% IVSG template: test script v1.0 (2026-11-29)

% REVISION HISTORY:
%
% 2026_04_18 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_DebugTools_stackCellArrayIntoMatrix
%   % * Wrote the code originally copying out of PennDOTSHP library
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - TEST 20001 (B013): DebugTools' own debug flag turns on the debug
%   % prints (replaces an empty placeholder copied from PennDOTSHP)
% - TESTs 20002-20003 (W026, L016): FigNum in every form gives the same
%   % matrix; wrong calls
%
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_stackCellArrayIntoMatrix (W027 e)
%   % * Added the "IVSG template: test script v1.0" line, as in the
%   %   % template's example files. No change to the code

% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Every section now sets the variables it uses, so it also passes when the
%   % release check runs it on its own (W077). No check changed

% TO-DO:
% 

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

close all;
fprintf(1,'Figure: 1XXXX: DEMO cases\n');

%% DEMO case: Simple demo

figNum = 10001;
titleString = sprintf('DEMO case: Simple demo');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

clear cellArrayToStack
cellArrayToStack = cell(2,1);
cellArrayToStack{1,1} = [1 2 3; 4 5 6];
cellArrayToStack{2,1} = [7 8 9];


% Call the function
stackedMatrix = fcn_DebugTools_stackCellArrayIntoMatrix(cellArrayToStack, (figNum));

sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(isnumeric(stackedMatrix));

% Check variable sizes
Nrows = size(cellArrayToStack{1},1);
Ncols = size(cellArrayToStack{1},2);
assert(size(stackedMatrix,1)>=Nrows); 
assert(size(stackedMatrix,2)==Ncols); 

% Check variable values
expectedMatrix = [
	1     2     3
	4     5     6
	NaN   NaN   NaN
	7     8     9
	NaN   NaN   NaN];
assert(isequaln(stackedMatrix,expectedMatrix));

% Make sure plot opened up
assert(isequal(get(gcf,'Number'),figNum));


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

close all;
fprintf(1,'Figure: 2XXXXXX: TEST mode cases\n');

%% TEST case: DebugTools' own debug flag turns on the debug prints (B013)
% Before B013 the function read another repo's flags
% (MATLABFLAG_PENNDOTSHP_...), a copy-paste leftover, so DebugTools' flags
% did nothing in it. The flags are put back as they were afterwards.

figNum = 20001;
titleString = sprintf('TEST case: DebugTools'' own debug flag turns on the debug prints');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

oldCheckInputs = getenv('MATLABFLAG_DEBUGTOOLS_FLAG_CHECK_INPUTS');
oldDoDebug     = getenv('MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG');
setenv('MATLABFLAG_DEBUGTOOLS_FLAG_CHECK_INPUTS','1');
setenv('MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG','1');
cellArrayToStack = {[1 2 3]; [4 5 6]}; %#ok<NASGU> % used inside evalc below
try
    printedText = evalc('stackedMatrix = fcn_DebugTools_stackCellArrayIntoMatrix(cellArrayToStack, []);');
catch thisError
    setenv('MATLABFLAG_DEBUGTOOLS_FLAG_CHECK_INPUTS', oldCheckInputs);
    setenv('MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG', oldDoDebug);
    rethrow(thisError);
end
setenv('MATLABFLAG_DEBUGTOOLS_FLAG_CHECK_INPUTS', oldCheckInputs);
setenv('MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG', oldDoDebug);

% Check the debug prints appeared, and the result is unchanged
assert(contains(printedText, 'STARTING function: fcn_DebugTools_stackCellArrayIntoMatrix'), ...
    'With MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG = 1, the function should print its STARTING line');
assert(contains(printedText, 'ENDING function: fcn_DebugTools_stackCellArrayIntoMatrix'), ...
    'With MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG = 1, the function should print its ENDING line');
assert(isequaln(stackedMatrix, [1 2 3; NaN NaN NaN; 4 5 6; NaN NaN NaN]));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

%% TEST case: every form of FigNum gives the same result (W026, L016)
figNum = 20002;
titleString = sprintf('TEST case: every form of FigNum gives the same result');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

cellArrayToStack = {[1 2 3; 4 5 6]; [7 8 9]};
expectedMatrix = [1 2 3; 4 5 6; NaN NaN NaN; 7 8 9; NaN NaN NaN];
callsToTry = {
    @() fcn_DebugTools_stackCellArrayIntoMatrix(cellArrayToStack)                   % no option
    @() fcn_DebugTools_stackCellArrayIntoMatrix(cellArrayToStack, [])               % old positional form, empty
    @() fcn_DebugTools_stackCellArrayIntoMatrix(cellArrayToStack, FigNum=[])        % Name=Value, empty
    @() fcn_DebugTools_stackCellArrayIntoMatrix(cellArrayToStack, 'FigNum', [])     % 'Name',value pair
    @() fcn_DebugTools_stackCellArrayIntoMatrix(cellArrayToStack, "FigNum", [])     % "Name",value pair
    @() fcn_DebugTools_stackCellArrayIntoMatrix(cellArrayToStack, fignum=[])        % any case
    @() fcn_DebugTools_stackCellArrayIntoMatrix(cellArrayToStack, Fig=[])           % a short prefix of the name
    @() fcn_DebugTools_stackCellArrayIntoMatrix(cellArrayToStack, -1)               % fast mode, old positional form
    @() fcn_DebugTools_stackCellArrayIntoMatrix(cellArrayToStack, FigNum=-1)        % fast mode, Name=Value
    };
for ith_call = 1:numel(callsToTry)
    assert(isequaln(callsToTry{ith_call}(), expectedMatrix));
end
% Make sure no plot opened up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

%% TEST case: wrong calls stop with an error (W026, L016)
figNum = 20003;
titleString = sprintf('TEST case: wrong calls stop with an error');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
cellArrayToStack = {[1 2 3; 4 5 6]; [7 8 9]};
% FigNum given both ways
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_stackCellArrayIntoMatrix(cellArrayToStack, 5, FigNum=5)), ...
    'DebugTools:stackCellArrayIntoMatrix:bothForms'));
% An option name with no value
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_stackCellArrayIntoMatrix(cellArrayToStack, 'FigNum'))));
% An unknown option name
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_stackCellArrayIntoMatrix(cellArrayToStack, Color=5))));
% Too many inputs
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_stackCellArrayIntoMatrix(cellArrayToStack, [], 4))));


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

close all;
fprintf(1,'Figure: 8XXXXXX: TEST mode cases\n');
%% Basic example - NO FIGURE

figNum = 80001;
fprintf(1,'Figure: %.0f: FAST mode, empty figNum\n',figNum);
figure(figNum); close(figNum);

clear cellArrayToStack
cellArrayToStack = cell(2,1);
cellArrayToStack{1,1} = [1 2 3; 4 5 6];
cellArrayToStack{2,1} = [7 8 9];


% Call the function
stackedMatrix = fcn_DebugTools_stackCellArrayIntoMatrix(cellArrayToStack, ([]));


% Check variable types
assert(isnumeric(stackedMatrix));

% Check variable sizes
Nrows = size(cellArrayToStack{1},1);
Ncols = size(cellArrayToStack{1},2);
assert(size(stackedMatrix,1)>=Nrows); 
assert(size(stackedMatrix,2)==Ncols); 

% Check variable values
expectedMatrix = [
	1     2     3
	4     5     6
	NaN   NaN   NaN
	7     8     9
	NaN   NaN   NaN];
assert(isequaln(stackedMatrix,expectedMatrix));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

%% Basic fast mode - NO FIGURE, FAST MODE

figNum = 80002;
fprintf(1,'Figure: %.0f: FAST mode, empty figNum\n',figNum);
figure(figNum); close(figNum);

clear cellArrayToStack
cellArrayToStack = cell(2,1);
cellArrayToStack{1,1} = [1 2 3; 4 5 6];
cellArrayToStack{2,1} = [7 8 9];


% Call the function
stackedMatrix = fcn_DebugTools_stackCellArrayIntoMatrix(cellArrayToStack, (-1));


% Check variable types
assert(isnumeric(stackedMatrix));

% Check variable sizes
Nrows = size(cellArrayToStack{1},1);
Ncols = size(cellArrayToStack{1},2);
assert(size(stackedMatrix,1)>=Nrows); 
assert(size(stackedMatrix,2)==Ncols); 

% Check variable values
expectedMatrix = [
	1     2     3
	4     5     6
	NaN   NaN   NaN
	7     8     9
	NaN   NaN   NaN];
assert(isequaln(stackedMatrix,expectedMatrix));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

%% Compare speeds of pre-calculation versus post-calculation versus a fast variant

figNum = 80003;
fprintf(1,'Figure: %.0f: FAST mode comparisons\n',figNum);
figure(figNum); close(figNum);

clear cellArrayToStack
cellArrayToStack = cell(2,1);
cellArrayToStack{1,1} = [1 2 3; 4 5 6];
cellArrayToStack{2,1} = [7 8 9];


Niterations = 5;

% Do calculation without pre-calculation
tic;
for ith_test = 1:Niterations

	% Call the function
	stackedMatrix = fcn_DebugTools_stackCellArrayIntoMatrix(cellArrayToStack, ([]));

end
slow_method = toc;

% Do calculation with pre-calculation, FAST_MODE on
tic;

for ith_test = 1:Niterations

	% Call the function
	stackedMatrix = fcn_DebugTools_stackCellArrayIntoMatrix(cellArrayToStack, (-1));

end
fast_method = toc;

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
% fprintf(1,'Figure: 9XXXXXX: TEST mode cases\n');

%% BUG

%% Fail conditions
if 1==0

    %% Should thrown an error as the shapeFileString should be a character 'shapeFileString'

    figNum = 90001;
    fprintf(1,'Figure: %.0f:Bug case\n',figNum);
    figure(figNum); close(figNum);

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
