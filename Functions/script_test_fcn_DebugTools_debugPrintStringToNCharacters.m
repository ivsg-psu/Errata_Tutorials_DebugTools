% script_test_fcn_DebugTools_debugPrintStringToNCharacters.m
% This is a script to exercise the function: fcn_DebugTools_debugPrintStringToNCharacters
% This function was written on 2021_12_12 by S. Brennan
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: test script v1.0 (2026-11-29)

% REVISION HISTORY:
%
% 2021_12_12 - S. Brennan
% - first write of the function
% - first write of the test script
%
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Formatted revision lists to Markdown format
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Put into the template's layout (W027 c; the TO-DO item "Need to put
%   % into standard form"): the two basic examples and the table example
%   % are DEMOs 10001-10003, now with checks of the result; new TESTs
%   % 20001-20004 (exact length, a string type is refused, empty text, the fail
%   % conditions stop with an error), FAST 80001-80003. The table
%   % example's random data has a fixed seed, so it prints the same
%   % numbers every run.
%   % * The "IVSG template: test script v1.0" line added (W027 e); no change to the code

% TO-DO:
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - (none)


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

%% DEMO case: a string that is too long is cut
figNum = 10001;
fprintf(1,'Figure %.0f: DEMO case: a string that is too long is cut\n', figNum);

test_string = 'This is a really really really long string where I only want the first 10 characters';
fixed_length_string = fcn_DebugTools_debugPrintStringToNCharacters(test_string,10);
fprintf(1,'The string: %s\nwas converted to: %s\n',test_string,fixed_length_string);

assert(ischar(fixed_length_string));
assert(isequal(fixed_length_string, 'This is a '));

%% DEMO case: a string that is too short is padded with spaces
figNum = 10002;
fprintf(1,'Figure %.0f: DEMO case: a string that is too short is padded with spaces\n', figNum);

test_string = 'Short str that should be 40 chars';
fixed_length_string = fcn_DebugTools_debugPrintStringToNCharacters(test_string,40);
fprintf(1,'The string: %s\nwas converted to: %s|\n',test_string,fixed_length_string);

assert(length(fixed_length_string)==40);
assert(startsWith(fixed_length_string, test_string));
assert(all(fixed_length_string(length(test_string)+1:end)==' '));

%% DEMO case: a table printed in columns of the same width
figNum = 10003;
fprintf(1,'Figure %.0f: DEMO case: a table printed in columns of the same width\n', figNum);
% This example shows why the function was written: to show information in a
% delimited format length

N_chars = 15;

% Create dummy data (a fixed seed, so the numbers are the same every run)
rng(1);
Npoints = 10;
intersection_points = rand(Npoints,2);
s_coordinates_in_traversal_1 = rand(Npoints,1);
s_coordinates_in_traversal_2 = 1000*rand(Npoints,1);

% Print the header
header_1_str = sprintf('%s','Data ID');
fixed_header_1_str = fcn_DebugTools_debugPrintStringToNCharacters(header_1_str,N_chars);
header_2_str = sprintf('%s','Location X');
fixed_header_2_str = fcn_DebugTools_debugPrintStringToNCharacters(header_2_str,N_chars);
header_3_str = sprintf('%s','Location Y');
fixed_header_3_str = fcn_DebugTools_debugPrintStringToNCharacters(header_3_str,N_chars);
header_4_str = sprintf('%s','s-coord 1');
fixed_header_4_str = fcn_DebugTools_debugPrintStringToNCharacters(header_4_str,N_chars);
header_5_str = sprintf('%s','s-coord 2');
fixed_header_5_str = fcn_DebugTools_debugPrintStringToNCharacters(header_5_str,N_chars);

fprintf(1,'\n\n%s %s %s %s %s\n',...
    fixed_header_1_str,...
    fixed_header_2_str,...
    fixed_header_3_str,...
    fixed_header_4_str,...
    fixed_header_5_str);

% Print the results
for ith_intersection =1:length(intersection_points(:,1))
    results_1_str = sprintf('%.0d',ith_intersection);
    fixed_results_1_str = fcn_DebugTools_debugPrintStringToNCharacters(results_1_str,N_chars);
    results_2_str = sprintf('%.12f',intersection_points(ith_intersection,1));
    fixed_results_2_str = fcn_DebugTools_debugPrintStringToNCharacters(results_2_str,N_chars);
    results_3_str = sprintf('%.12f',intersection_points(ith_intersection,2));
    fixed_results_3_str = fcn_DebugTools_debugPrintStringToNCharacters(results_3_str,N_chars);
    results_4_str = sprintf('%.12f',s_coordinates_in_traversal_1(ith_intersection));
    fixed_results_4_str = fcn_DebugTools_debugPrintStringToNCharacters(results_4_str,N_chars);
    results_5_str = sprintf('%.12f',s_coordinates_in_traversal_2(ith_intersection));
    fixed_results_5_str = fcn_DebugTools_debugPrintStringToNCharacters(results_5_str,N_chars);

    rowString = sprintf('%s %s %s %s %s',...
        fixed_results_1_str,...
        fixed_results_2_str,...
        fixed_results_3_str,...
        fixed_results_4_str,...
        fixed_results_5_str);
    fprintf(1,'%s\n', rowString);

    % Every row is 5 columns of N_chars, with a space between them
    assert(length(rowString)==5*N_chars+4);
end % Ends for loop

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

%% TEST case: a string of exactly N characters comes back unchanged
figNum = 20001;
fprintf(1,'Figure %.0f: TEST case: a string of exactly N characters comes back unchanged\n', figNum);

fixed_length_string = fcn_DebugTools_debugPrintStringToNCharacters('abcde',5);
assert(isequal(fixed_length_string,'abcde'));

%% TEST case: a string type ("abc") is refused; the input must be a char ('abc')
figNum = 20002;
fprintf(1,'Figure %.0f: TEST case: a string type ("abc") is refused; the input must be a char (''abc'')\n', figNum);

errorMessage = fcn_INTERNAL_errorMessage(@() fcn_DebugTools_debugPrintStringToNCharacters("abc",5));
assert(contains(errorMessage,'character'));

%% TEST case: empty text becomes N spaces
figNum = 20003;
fprintf(1,'Figure %.0f: TEST case: empty text becomes N spaces\n', figNum);

fixed_length_string = fcn_DebugTools_debugPrintStringToNCharacters('',4);
assert(isequal(fixed_length_string,'    '));

%% TEST case: the fail conditions stop with an error
figNum = 20004;
fprintf(1,'Figure %.0f: TEST case: the fail conditions stop with an error\n', figNum);

wrongCalls = {
    @() fcn_DebugTools_debugPrintStringToNCharacters(2,10)        % not text
    @() fcn_DebugTools_debugPrintStringToNCharacters('abc','a')   % N is not a number
    @() fcn_DebugTools_debugPrintStringToNCharacters('abc',2.3)   % N is not a whole number
    };
for ith_call = 1:numel(wrongCalls)
    errorMessage = fcn_INTERNAL_errorMessage(wrongCalls{ith_call});
    assert(~isempty(errorMessage), 'Wrong call %d should have stopped with an error', ith_call);
end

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

fixed_length_string = fcn_DebugTools_debugPrintStringToNCharacters('abcdefg',3,[]);
assert(isequal(fixed_length_string,'abc'));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

%% Basic fast mode - NO FIGURE, FAST MODE
figNum = 80002;
fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);

fixed_length_string = fcn_DebugTools_debugPrintStringToNCharacters('abcdefg',3,-1);
assert(isequal(fixed_length_string,'abc'));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

%% Compare speeds of normal mode and fast mode
figNum = 80003;
fprintf(1,'Figure: %.0f: FAST mode comparisons\n',figNum);

Niterations = 100;
tic;
for ith_test = 1:Niterations
    fixed_length_string = fcn_DebugTools_debugPrintStringToNCharacters('abcdefg',3,[]);
end
slowMethod = toc;
tic;
for ith_test = 1:Niterations
    fixed_length_string = fcn_DebugTools_debugPrintStringToNCharacters('abcdefg',3,-1);
end
fastMethod = toc;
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
    %% Bad string (not a string)

    test_string = 2;
    fcn_DebugTools_debugPrintStringToNCharacters(test_string,10);

    %% Bad integer (not numeric)

    test_string = 'abc';
    test_integer = 'a';
    fcn_DebugTools_debugPrintStringToNCharacters(test_string,test_integer);

    %% Bad integer (not integer)

    test_string = 'abc';
    test_integer = 2.3;
    fcn_DebugTools_debugPrintStringToNCharacters(test_string,test_integer);
end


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

%% fcn_INTERNAL_errorMessage
function errorMessage = fcn_INTERNAL_errorMessage(callToTry)
% Runs callToTry and returns the message of the error it stops with, or ''
% when it runs without an error
errorMessage = '';
try
    callToTry();
catch thisError
    errorMessage = thisError.message;
    fprintf(1,'  stopped with: %s\n', strtok(thisError.message, newline));
end
end % Ends fcn_INTERNAL_errorMessage
