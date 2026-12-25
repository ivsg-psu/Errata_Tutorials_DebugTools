% script_test_fcn_DebugTools_hashStrings.m
% This is a script to exercise the function: fcn_DebugTools_hashStrings
% This test script was written on 2026_08_25 by S. Brennan
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: test script v1.0 (2026-11-29)


% REVISION HISTORY:
% 
% 2026_08_25 by Sean Brennan, sbrennan@psu.edu
% - first write of the script using
%   % script_test_fcn_DebugTools_debug+PrintStringToNCharacters as a starter
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_hashStrings
%   % * TESTs 20002-20003 (W026, L016): FlagOutputs in every form gives
%   %   % the same scrambled text and the same text back; wrong calls
%   % * FAST 80002 and the speed comparison 80003 now call with -1 (they
%   %   % called with [], so fast mode was never run); BUG 90001 (B018):
%   %   % -1 scrambles as 0 does, in both forms
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_hashStrings (W027 e)
%   % * Added the "IVSG template: test script v1.0" line, as in the
%   %   % template's example files. No change to the code

% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Every section now sets the variables it uses, so it also passes when the
%   % release check runs it on its own (W077). No check changed

% TO-DO:
% 2026_08_25 by Sean Brennan, sbrennan@psu.edu
% - fill in to-do items here.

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

%% DEMO case: basic call with default inputs
figNum = 10001;
titleString = sprintf('DEMO case: basic call with default inputs');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% Fill in inputs
seedString = "Quiz01";
inStrings = 'Example';
flagOutputs = [];


% Call function
outHashes = fcn_DebugTools_hashStrings(seedString, inStrings, (flagOutputs));

% Reverse it to check
reversed = fcn_DebugTools_hashStrings(seedString, outHashes, (1));

% sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(ischar(outHashes));

% Check variable sizes
assert(size(outHashes,1)==1);
assert(size(outHashes,2)==2*size(inStrings,2));

% Check variable values
assert(strcmp(inStrings,reversed));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

%% DEMO case: basic call with long string inputs
figNum = 10002;
titleString = sprintf('DEMO case: basic call with long string inputs');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% Fill in inputs
seedString = "Quiz01";
inStrings = 'This is a very long Example';
flagOutputs = [];


% Call function
outHashes = fcn_DebugTools_hashStrings(seedString, inStrings, (flagOutputs));

% Reverse it to check
reversed = fcn_DebugTools_hashStrings(seedString, outHashes, (1));

% sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(ischar(outHashes));

% Check variable sizes
assert(size(outHashes,1)==1);
assert(size(outHashes,2)==2*size(inStrings,2));

% Check variable values
assert(strcmp(inStrings,reversed));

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

%% TEST case: This one returns nothing since there is no portion of the path in criteria
% figNum = 20001;
% titleString = sprintf('TEST case: This one returns nothing since there is no portion of the path in criteria');
% fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
% figure(figNum); clf;


%% TEST case: every form of FlagOutputs gives the same result (W026, L016)
figNum = 20002;
titleString = sprintf('TEST case: every form of FlagOutputs gives the same result');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
seedString = "Quiz01";
inStrings = 'Example';
expectedHash = fcn_DebugTools_hashStrings(seedString, inStrings);
assert(ischar(expectedHash) && numel(expectedHash)==2*numel(inStrings));

% Scrambling (FlagOutputs 0, the default)
callsToTry = {
    @() fcn_DebugTools_hashStrings(seedString, inStrings, [])                  % old positional form, empty
    @() fcn_DebugTools_hashStrings(seedString, inStrings, 0)                   % old positional form
    @() fcn_DebugTools_hashStrings(seedString, inStrings, FlagOutputs=0)       % Name=Value
    @() fcn_DebugTools_hashStrings(seedString, inStrings, FlagOutputs=[])      % Name=Value, empty
    @() fcn_DebugTools_hashStrings(seedString, inStrings, 'FlagOutputs', 0)    % 'Name',value pair
    @() fcn_DebugTools_hashStrings(seedString, inStrings, "FlagOutputs", 0)    % "Name",value pair
    @() fcn_DebugTools_hashStrings(seedString, inStrings, flagoutputs=0)       % any case
    @() fcn_DebugTools_hashStrings(seedString, inStrings, Flag=0)              % a short prefix of the name
    };
for ith_call = 1:numel(callsToTry)
    assert(strcmp(callsToTry{ith_call}(), expectedHash), 'Call %d scrambled differently', ith_call);
end

% Unscrambling (FlagOutputs 1) gives the text back in every form
callsToTry = {
    @() fcn_DebugTools_hashStrings(seedString, expectedHash, 1)                % old positional form
    @() fcn_DebugTools_hashStrings(seedString, expectedHash, FlagOutputs=1)    % Name=Value
    @() fcn_DebugTools_hashStrings(seedString, expectedHash, 'FlagOutputs', 1) % 'Name',value pair
    @() fcn_DebugTools_hashStrings(seedString, expectedHash, flag=1)           % any case, short prefix
    };
for ith_call = 1:numel(callsToTry)
    assert(strcmp(callsToTry{ith_call}(), inStrings), 'Call %d did not give the text back', ith_call);
end

%% TEST case: wrong calls stop with an error (W026, L016)
figNum = 20003;
titleString = sprintf('TEST case: wrong calls stop with an error');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
seedString = "Quiz01";
inStrings = 'Example';
% FlagOutputs given both ways
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_hashStrings(seedString, inStrings, 0, FlagOutputs=0)), ...
    'DebugTools:hashStrings:bothForms'));
% An option name with no value
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_hashStrings(seedString, inStrings, 'FlagOutputs'))));
% An unknown option name
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_hashStrings(seedString, inStrings, Color=5))));
% Too many inputs
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_hashStrings(seedString, inStrings, 0, 4))));
% Too few inputs (inStrings is still required)
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_hashStrings(seedString))));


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
figure(figNum); close(figNum);

% Fill in inputs
seedString = "Quiz01";
inStrings = 'Example';
flagOutputs = [];


% Call function
outHashes = fcn_DebugTools_hashStrings(seedString, inStrings, (flagOutputs));

% Reverse it to check
reversed = fcn_DebugTools_hashStrings(seedString, outHashes, (1));

% sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(ischar(outHashes));

% Check variable sizes
assert(size(outHashes,1)==1);
assert(size(outHashes,2)==2*size(inStrings,2));

% Check variable values
assert(strcmp(inStrings,reversed));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% Basic fast mode - NO FIGURE, FAST MODE
figNum = 80002;
fprintf(1,'Figure: %.0f: FAST mode, flagOutputs=-1\n',figNum);
figure(figNum); close(figNum);

% Fill in inputs
seedString = "Quiz01";
inStrings = 'Example';
flagOutputs = -1;   % fast mode: no input checks; scrambles, as 0 does


% Call function
outHashes = fcn_DebugTools_hashStrings(seedString, inStrings, (flagOutputs));

% Reverse it to check
reversed = fcn_DebugTools_hashStrings(seedString, outHashes, (1));

% sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(ischar(outHashes));

% Check variable sizes
assert(size(outHashes,1)==1);
assert(size(outHashes,2)==2*size(inStrings,2));

% Check variable values
assert(strcmp(inStrings,reversed));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

%% Compare speeds of pre-calculation versus post-calculation versus a fast variant
figNum = 80003;
fprintf(1,'Figure: %.0f: FAST mode comparisons\n',figNum);
figure(figNum);
close(figNum);

% Fill in inputs
seedString = "Quiz01";
inStrings = 'Example';
flagOutputs = [];


Niterations = 10;

% Do calculation without pre-calculation
tic;
for ith_test = 1:Niterations
    % Call function
    outHashes = fcn_DebugTools_hashStrings(seedString, inStrings, (flagOutputs));
end
slow_method = toc;

% Do calculation with pre-calculation, FAST_MODE on
tic;
for ith_test = 1:Niterations
    % Call function
    outHashes = fcn_DebugTools_hashStrings(seedString, inStrings, (-1));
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

%% BUG case: fast mode (-1) scrambles as 0 does (B018)
figNum = 90001;
fprintf(1,'Figure: %.0f: BUG case: fast mode (-1) scrambles as 0 does (B018)\n',figNum);
% Before the fix, -1 stopped at a leftover assert that expected 'test'
seedString = "Quiz01";
inStrings = 'Example';
expectedHash = fcn_DebugTools_hashStrings(seedString, inStrings, 0);
assert(strcmp(fcn_DebugTools_hashStrings(seedString, inStrings, -1), expectedHash));
assert(strcmp(fcn_DebugTools_hashStrings(seedString, inStrings, FlagOutputs=-1), expectedHash));
% and the fast-mode result unscrambles to the text
assert(strcmp(fcn_DebugTools_hashStrings(seedString, expectedHash, 1), inStrings));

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

% 
% 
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
% function tempXYdata = fcn_INTERNAL_loadExampleData(dataSetNumber)
% % Call the function to fill in an array of "path" type
% laps_array = fcn_Laps_fillSampleLaps(-1);
% 
% 
% % Use the last data
% tempXYdata = laps_array{dataSetNumber};
% end % Ends fcn_INTERNAL_loadExampleData
