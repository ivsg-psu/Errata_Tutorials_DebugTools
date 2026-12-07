% script_test_fcn_DebugTools_time2String.m
% Tests the function: fcn_DebugTools_time2String.m

% REVISION HISTORY:
%
% 2026_01_09 by Sean Brennan, sbrennan@psu.edu
% - first write of the function
%
% 2026_12_07 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - TEST 20001 (B010): no inputs at all gives the time now
% - TEST 20002: known times give known strings; fractions of a second are
%   % dropped

% TO-DO:
% 
% 2026_01_09 by Sean Brennan, sbrennan@psu.edu
% - fill in to-do items here.

close all;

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

%% DEMO case: basic call
figNum = 10001;
titleString = sprintf('DEMO case: basic call');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
% figure(figNum); clf;

% Call the function
timeString = fcn_DebugTools_time2String(([]), (figNum));

% sgtitle(titleString, 'Interpreter','none');
 
% Check variable types
assert(ischar(timeString));

% Check variable sizes
assert(size(timeString,1)==1);
assert(size(timeString,2)==15);

% Check variable values
% % Are the laps starting at expected points?
% assert(isequal(2,min(cell_array_of_lap_indices{1})));
% assert(isequal(102,min(cell_array_of_lap_indices{2})));
% assert(isequal(215,min(cell_array_of_lap_indices{3})));
% 
% % Make sure plot opened up
% assert(isequal(get(gcf,'Number'),figNum));

%% DEMO case: basic call with input time
figNum = 10002;
titleString = sprintf('DEMO case: basic call with input time');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
% figure(figNum); clf;

timeInput = datetime(2014,1,1);

% Call the function
timeString = fcn_DebugTools_time2String((timeInput),(figNum));

% sgtitle(titleString, 'Interpreter','none');
 
% Check variable types
assert(ischar(timeString));

% Check variable sizes
assert(size(timeString,1)==1);
assert(size(timeString,2)==15);

% Check variable values
% % Are the laps starting at expected points?
% assert(isequal(2,min(cell_array_of_lap_indices{1})));
% assert(isequal(102,min(cell_array_of_lap_indices{2})));
% assert(isequal(215,min(cell_array_of_lap_indices{3})));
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

%% TEST case: no inputs at all (B010)
figNum = 20001;
titleString = sprintf('TEST case: no inputs at all (B010)');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% Both inputs are optional, so this must give the time now. Before the
% B010 fix it gave the error 'Output argument "timeString" ... not
% assigned', because a missing end skipped the main code.
timeString = fcn_DebugTools_time2String();

% Check variable types and sizes
assert(ischar(timeString));
assert(isequal(size(timeString),[1 15]));

% Check variable values: today's date, then '_', then six digits
assert(strcmp(timeString(1:9), [char(datetime('now','Format','yyyyMMdd')) '_']));
assert(all(isstrprop(timeString(10:15),'digit')));

%% TEST case: a known time gives a known string
figNum = 20002;
titleString = sprintf('TEST case: a known time gives a known string');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% Fractions of a second are dropped, not rounded
timeString = fcn_DebugTools_time2String(datetime(2026,12,7,15,49,0.9), []);
assert(strcmp(timeString, '20261207_154900'));

% One input only
timeString = fcn_DebugTools_time2String(datetime(2014,1,1));
assert(strcmp(timeString, '20140101_000000'));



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

% Call the function
timeString = fcn_DebugTools_time2String([],([]));

% sgtitle(titleString, 'Interpreter','none');
 
% Check variable types
assert(ischar(timeString));

% Check variable sizes
assert(size(timeString,1)==1);
assert(size(timeString,2)==15);

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% Basic fast mode - NO FIGURE, FAST MODE
figNum = 80002;
fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
figure(figNum); close(figNum);

% Call the function
timeString = fcn_DebugTools_time2String([],(-1));

% sgtitle(titleString, 'Interpreter','none');
 
% Check variable types
assert(ischar(timeString));

% Check variable sizes
assert(size(timeString,1)==1);
assert(size(timeString,2)==15);

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% Compare speeds of pre-calculation versus post-calculation versus a fast variant
figNum = 80003;
fprintf(1,'Figure: %.0f: FAST mode comparisons\n',figNum);
figure(figNum);
close(figNum);

% Load some test data

Niterations = 10;

% Do calculation without pre-calculation
tic;
for ith_test = 1:Niterations
    % Call the function
    timeString = fcn_DebugTools_time2String([],([]));
end
slow_method = toc;

% Do calculation with pre-calculation, FAST_MODE on
tic;
for ith_test = 1:Niterations
    % Call the function
    timeString = fcn_DebugTools_time2String([],(-1));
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
% 
% %% fcn_INTERNAL_loadExampleData
% function rosterTable = fcn_INTERNAL_loadExampleData_createSubmissionFolders
% 
% % Use the last data
% CSVPath = fullfile(cd,'Data','roster_2026_01_06.csv');
% rosterTable = fcn_LoadRoster_rosterTableFromCSV(CSVPath, (-1));
% 
% 
% end % Ends fcn_INTERNAL_loadExampleData
