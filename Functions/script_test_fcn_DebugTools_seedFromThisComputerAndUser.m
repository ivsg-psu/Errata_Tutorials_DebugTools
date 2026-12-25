% script_test_fcn_DebugTools_seedFromThisComputerAndUser
% Tests fcn_DebugTools_seedFromThisComputerAndUser
% Written in 2026_10_07 by S.Brennan
%
% IVSG template: test script v1.0 (2026-11-29)


% REVISION HISTORY:
% 
% 2026_10_07 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_DebugTools_seedFromThisComputerAndUser
%   * Wrote the code originally
%   * Used script_test_fcn_VD_derivativesKinematicBicycleModel as starter
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_seedFromThisComputerAndUser
%   % * TESTs 20001-20003: FigNum in every form (positional, Name=Value,
%   %   % 'Name',value, any case, short name), fast mode, and wrong calls
%   %   % (both forms, a name with no value, an unknown name, too many)
%   %   % (W026, L016)
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_seedFromThisComputerAndUser (W027 e)
%   % * Added the "IVSG template: test script v1.0" line, as in the
%   %   % template's example files. No change to the code

% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Every section now sets the variables it uses, so it also passes when the
%   % release check runs it on its own (W077). No check changed

% TO-DO:
% 2026_10_07 by Sean Brennan, sbrennan@psu.edu
% - Add to-do items here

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
figure(figNum); close(figNum);

% Set the input arguments

% Call the function
seed = fcn_DebugTools_seedFromThisComputerAndUser(1);

sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(isnumeric(seed));

% Check variable sizes
assert(size(seed,1)==1); 
assert(size(seed,2)==1); 

% Check variable values
assert(round(seed)==seed);  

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

%% TEST case: every form of FigNum gives the same result (W026, L016)
fprintf(1,'Figure 20001: TEST case: every form of FigNum gives the same result\n');
% (the seed depends only on this computer and user, so every call agrees)
expected = fcn_DebugTools_seedFromThisComputerAndUser;                             % no FigNum
assert(isequal(fcn_DebugTools_seedFromThisComputerAndUser([]), expected));          % old positional form, empty
assert(isequal(fcn_DebugTools_seedFromThisComputerAndUser(20001), expected));       % old positional form
assert(isequal(fcn_DebugTools_seedFromThisComputerAndUser(FigNum=20001), expected));% Name=Value
assert(isequal(fcn_DebugTools_seedFromThisComputerAndUser(FigNum=[]), expected));   % Name=Value, empty
assert(isequal(fcn_DebugTools_seedFromThisComputerAndUser('FigNum', 20001), expected)); % 'Name',value pair
assert(isequal(fcn_DebugTools_seedFromThisComputerAndUser("FigNum", 20001), expected)); % "Name",value pair
assert(isequal(fcn_DebugTools_seedFromThisComputerAndUser('fignum', 20001), expected)); % any case
assert(isequal(fcn_DebugTools_seedFromThisComputerAndUser(Fig=20001), expected));   % a short start of the name

%% TEST case: fast mode in every form, FigNum=-1 (W026, L016)
fprintf(1,'Figure 20002: TEST case: fast mode in every form\n');
expected = fcn_DebugTools_seedFromThisComputerAndUser;                                % no FigNum
assert(isequal(fcn_DebugTools_seedFromThisComputerAndUser(-1), expected));            % old positional form
assert(isequal(fcn_DebugTools_seedFromThisComputerAndUser(FigNum=-1), expected));     % Name=Value
assert(isequal(fcn_DebugTools_seedFromThisComputerAndUser('FigNum', -1), expected));  % 'Name',value pair

%% TEST case: wrong calls stop with an error (W026, L016)
fprintf(1,'Figure 20003: TEST case: wrong calls stop with an error\n');
% FigNum given both ways
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_seedFromThisComputerAndUser(5, FigNum=6)), ...
    'DebugTools:seedFromThisComputerAndUser:bothForms'));
% An option name with no value
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_seedFromThisComputerAndUser('FigNum'))));
% An unknown option name
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_seedFromThisComputerAndUser(Color=5))));
% Too many inputs
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_seedFromThisComputerAndUser(5, 6))));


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

% Set the input arguments

% Call the function
seed = fcn_DebugTools_seedFromThisComputerAndUser([]);

sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(isnumeric(seed));

% Check variable sizes
assert(size(seed,1)==1); 
assert(size(seed,2)==1); 

% Check variable values
assert(round(seed)==seed);  

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% Basic fast mode - NO FIGURE, FAST MODE
figNum = 80002;
titleString = 'FAST mode, figNum=-1';
fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
figure(figNum); close(figNum);

% Set the input arguments

% Call the function
seed = fcn_DebugTools_seedFromThisComputerAndUser(-1);

sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(isnumeric(seed));

% Check variable sizes
assert(size(seed,1)==1); 
assert(size(seed,2)==1); 

% Check variable values
assert(round(seed)==seed);  

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% Compare speeds of pre-calculation versus post-calculation versus a fast variant
figNum = 80003;
fprintf(1,'Figure: %.0f: FAST mode comparisons\n',figNum);
figure(figNum);
close(figNum);

% Set the input arguments

Niterations = 500;

% Do calculation without pre-calculation
tic;
for ith_test = 1:Niterations
	% Call the function
	seed = fcn_DebugTools_seedFromThisComputerAndUser([]);
end
slow_method = toc;

% Do calculation with pre-calculation, FAST_MODE on
tic;
for ith_test = 1:Niterations
	% Call the function
	seed = fcn_DebugTools_seedFromThisComputerAndUser(-1);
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
