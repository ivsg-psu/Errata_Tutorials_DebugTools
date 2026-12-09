% script_test_fcn_DebugTools_md5ForStrings.m
% This is a script to exercise the function: fcn_DebugTools_md5ForStrings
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
% - In script_test_fcn_DebugTools_md5ForStrings
%   % * TESTs 20001-20003 (W026, L016), in place of an empty leftover
%   %   % section: FlagOutputs in every form (positional, Name=Value,
%   %   % 'Name',value, any case, short name), the self-check (-1) in each
%   %   % form, and wrong calls
%   % * DEMOs are figures 10001, 10002, 10003 (all three were 10001;
%   %   % W027 b)
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_md5ForStrings (W027 e)
%   % * Added the "IVSG template: test script v1.0" line, as in the
%   %   % template's example files. No change to the code
%
% 2026_12_09 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_md5ForStrings (W043)
%   % * TESTs 20001-20003 set figNum and titleString like every other
%   %   % case (they printed their numbers as fixed text). No check changed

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
titleString = sprintf('DEMO case: basic call with basic inputs');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% Fill in inputs
inStrings = "Example";
flagOutputs = [];


% Call function
outHashes = fcn_DebugTools_md5ForStrings(inStrings, (flagOutputs));

% sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(isstring(outHashes));

% Check variable sizes
assert(size(outHashes,1)==size(inStrings,1));
assert(size(outHashes,2)==size(inStrings,2)); 

% Check variable values
assert(strcmp(outHashes,"0a52730597fb4ffa01fc117d9e71e3a9"));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));



%% DEMO case: basic call with self-test inputs
figNum = 10002;
titleString = sprintf('DEMO case: basic call with self-test inputs');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% Fill in inputs
inStrings = "Example";
flagOutputs = -1;


% Call function
outHashes = fcn_DebugTools_md5ForStrings(inStrings, (flagOutputs));

% sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(isnan(outHashes));

% Check variable sizes
assert(size(outHashes,1)==size(inStrings,1));
assert(size(outHashes,2)==size(inStrings,2)); 

% Check variable values
% assert(strcmp(outHashes,"0a52730597fb4ffa01fc117d9e71e3a9"));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% DEMO case: basic call with array of string inputs
figNum = 10003;
titleString = sprintf('DEMO case: basic call with array of string inputs');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% Fill in inputs
inStrings = {"Example", 'test'};
flagOutputs = [];


% Call function
outHashes = fcn_DebugTools_md5ForStrings(inStrings, (flagOutputs));

% sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(isstring(outHashes));

% Check variable sizes
assert(size(outHashes,1)==size(inStrings,1));
assert(size(outHashes,2)==size(inStrings,2)); 

% Check variable values
assert(strcmp(outHashes{1,1},"0a52730597fb4ffa01fc117d9e71e3a9"));
assert(strcmp(outHashes{1,2},"098f6bcd4621d373cade4e832627b4f6"));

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

%% TEST case: every form of FlagOutputs gives the same result (W026, L016)
figNum = 20001;
titleString = sprintf('TEST case: every form of FlagOutputs gives the same result');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
inStrings = {"Example", 'test'};
expected = ["0a52730597fb4ffa01fc117d9e71e3a9" "098f6bcd4621d373cade4e832627b4f6"];
assert(isequal(fcn_DebugTools_md5ForStrings(inStrings), expected));                      % no FlagOutputs
assert(isequal(fcn_DebugTools_md5ForStrings(inStrings, []), expected));                  % old positional form, empty
assert(isequal(fcn_DebugTools_md5ForStrings(inStrings, 0), expected));                   % old positional form
assert(isequal(fcn_DebugTools_md5ForStrings(inStrings, FlagOutputs=0), expected));       % Name=Value
assert(isequal(fcn_DebugTools_md5ForStrings(inStrings, FlagOutputs=[]), expected));      % Name=Value, empty
assert(isequal(fcn_DebugTools_md5ForStrings(inStrings, 'FlagOutputs', 0), expected));   % 'Name',value pair
assert(isequal(fcn_DebugTools_md5ForStrings(inStrings, "FlagOutputs", 0), expected));   % "Name",value pair
assert(isequal(fcn_DebugTools_md5ForStrings(inStrings, 'flagoutputs', 0), expected));   % any case
assert(isequal(fcn_DebugTools_md5ForStrings(inStrings, Flag=0), expected));             % a short start of the name

%% TEST case: the self-check in every form, FlagOutputs=-1 (W026, L016)
figNum = 20002;
titleString = sprintf('TEST case: the self-check in every form');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
% -1 runs the internal check and returns NaN instead of hashes
assert(isnan(fcn_DebugTools_md5ForStrings("Example", -1)));               % old positional form
assert(isnan(fcn_DebugTools_md5ForStrings("Example", FlagOutputs=-1)));   % Name=Value
assert(isnan(fcn_DebugTools_md5ForStrings("Example", 'FlagOutputs', -1)));% 'Name',value pair

%% TEST case: wrong calls stop with an error (W026, L016)
figNum = 20003;
titleString = sprintf('TEST case: wrong calls stop with an error');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
% FlagOutputs given both ways
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_md5ForStrings("a", 0, FlagOutputs=0)), ...
    'DebugTools:md5ForStrings:bothForms'));
% An option name with no value
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_md5ForStrings("a", 'FlagOutputs'))));
% An unknown option name
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_md5ForStrings("a", Color=5))));
% Too many inputs
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_md5ForStrings("a", 0, 6))));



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
inStrings = "Example";
flagOutputs = [];


% Call function
outHashes = fcn_DebugTools_md5ForStrings(inStrings, (flagOutputs));

% sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(isstring(outHashes));

% Check variable sizes
assert(size(outHashes,1)==1);
assert(size(outHashes,2)==1); 

% Check variable values
assert(strcmp(outHashes,"0a52730597fb4ffa01fc117d9e71e3a9"));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% Basic fast mode - NO FIGURE, FAST MODE
figNum = 80002;
fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
figure(figNum); close(figNum);

% Fill in inputs
inStrings = "Example";
flagOutputs = [];


% Call function
outHashes = fcn_DebugTools_md5ForStrings(inStrings, (flagOutputs));

% sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(isstring(outHashes));

% Check variable sizes
assert(size(outHashes,1)==1);
assert(size(outHashes,2)==1); 

% Check variable values
assert(strcmp(outHashes,"0a52730597fb4ffa01fc117d9e71e3a9"));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

%% Compare speeds of pre-calculation versus post-calculation versus a fast variant
figNum = 80003;
fprintf(1,'Figure: %.0f: FAST mode comparisons\n',figNum);
figure(figNum);
close(figNum);

% Fill in inputs
inStrings = "Example";
flagOutputs = [];

Niterations = 10;

% Do calculation without pre-calculation
tic;
for ith_test = 1:Niterations
    % Call function
    outHashes = fcn_DebugTools_md5ForStrings(inStrings, (flagOutputs));
end
slow_method = toc;

% Do calculation with pre-calculation, FAST_MODE on
tic;
for ith_test = 1:Niterations
    % Call function
    outHashes = fcn_DebugTools_md5ForStrings(inStrings, (flagOutputs));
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

%
%
% %% fcn_INTERNAL_loadExampleData
% function tempXYdata = fcn_INTERNAL_loadExampleData(dataSetNumber)
% % Call the function to fill in an array of "path" type
% laps_array = fcn_Laps_fillSampleLaps(-1);
% 
% 
% % Use the last data
% tempXYdata = laps_array{dataSetNumber};
% end % Ends fcn_INTERNAL_loadExampleData
