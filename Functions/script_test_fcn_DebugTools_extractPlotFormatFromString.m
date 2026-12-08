%% script_test_fcn_DebugTools_extractPlotFormatFromString.m
% This is a script to exercise the function: fcn_DebugTools_extractPlotFormatFromString
% This function was written on 2023_08_12 by S. Brennan, sbrennan@psu.edu
%
% IVSG template: test script v1.0 (2026-11-29)

% REVISION HISTORY:
% 
% 2023_08_12
% - first write of the code
% 
% 2025_07_15 by Sean Brennan
% - pulled code out of PlotRoad and into DebugTools, due to extensive use
%   % in other libraries 
% 
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Formatted revision lists to Markdown format
% - cleaned up variable naming:
%   % * fig_+num to figNum
%
% 2026_12_07 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - TESTs 20001-20002 (B006): every marker, alone and after 'r--'; every
%   % line style, and '-' followed by a marker
% - The speed comparison is printed, no longer asserted: the two modes
%   % differ by microseconds and the assert failed by chance
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - TEST 20003 (B012): unknown characters ('r--q', 'q', 'r--oz', 'g-5')
%   % stop with the unknownCharacters error naming them, with checks on and
%   % in fast mode
% - TEST 20004: an empty format string gives []
% - TESTs 20005-20006 (W026, L016): FigNum in every form gives the same
%   % format; wrong calls
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_extractPlotFormatFromString (W027 b, c)
%   % * The template's layout: the two BASIC examples are DEMOs 10001 and
%   %   % 10002 (both used figure 1 before); TESTs 20001-20006 each have a
%   %   % figure number; the speed comparison is FAST 80001; BUG and Fail
%   %   % sections shown
%   % * The "IVSG template: test script v1.0" line added (W027 e); no change to the code

% TO-DO:
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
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

%% DEMO case: color, marker and line style
figNum = 10001;
fprintf(1,'Figure %.0f: DEMO case: color, marker and line style\n', figNum);
figure(figNum);
clf;

% Test the function
formatString = 'r.-';
plotFormat = fcn_DebugTools_extractPlotFormatFromString(formatString, (figNum));

% Check results
assert(isstruct(plotFormat));
assert(strcmp(plotFormat.LineStyle,'-'));
assert(isequal(plotFormat.Color,[1 0 0]));
assert(strcmp(plotFormat.Marker,'.'));

%% DEMO case: color only
figNum = 10002;
fprintf(1,'Figure %.0f: DEMO case: color only\n', figNum);
figure(figNum);
clf;

% Test the function
formatString = 'g';
plotFormat = fcn_DebugTools_extractPlotFormatFromString(formatString, (figNum));

% Check results
assert(isstruct(plotFormat));
assert(isequal(plotFormat.Color,[0 1 0]));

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

%% TEST case: every marker, alone and with a color and line style (B006)
figNum = 20001;
fprintf(1,'Figure %.0f: TEST case: every marker, alone and after ''r--''\n', figNum);
markerTypes = {'.','o','x','+','*','s','d','v','^','<','>','p','h'};
for ith_marker = 1:numel(markerTypes)
    thisMarker = markerTypes{ith_marker};
    plotFormat = fcn_DebugTools_extractPlotFormatFromString(thisMarker, []);
    assert(strcmp(plotFormat.Marker, thisMarker), 'Marker ''%s'' alone came back as ''%s''', thisMarker, plotFormat.Marker);
    assert(~isfield(plotFormat, 'LineStyle') && ~isfield(plotFormat, 'Color'), 'Marker ''%s'' alone: no line style or color expected', thisMarker);
    plotFormat = fcn_DebugTools_extractPlotFormatFromString(['r--' thisMarker], []);
    assert(strcmp(plotFormat.Marker, thisMarker), 'In ''r--%s'' the marker came back as ''%s''', thisMarker, plotFormat.Marker);
    assert(strcmp(plotFormat.LineStyle, '--') && isequal(plotFormat.Color, [1 0 0]), 'In ''r--%s'' the line style or color is wrong', thisMarker);
end

%% TEST case: every line style, and '-' followed by a marker
figNum = 20002;
fprintf(1,'Figure %.0f: TEST case: line styles; ''r-o'' is a solid line with circles, not ''-.''\n', figNum);
lineCases = { ...
    'b-',   '-',  '';
    'b--',  '--', '';
    'b-.',  '-.', '';
    'b:',   ':',  '';
    'r-o',  '-',  'o';
    'r-.o', '-.', 'o';
    'k:.',  ':',  '.'};
for ith_case = 1:size(lineCases, 1)
    plotFormat = fcn_DebugTools_extractPlotFormatFromString(lineCases{ith_case, 1}, []);
    assert(strcmp(plotFormat.LineStyle, lineCases{ith_case, 2}), '''%s'': line style came back as ''%s''', lineCases{ith_case, 1}, plotFormat.LineStyle);
    if isempty(lineCases{ith_case, 3})
        assert(~isfield(plotFormat, 'Marker'), '''%s'': no marker expected', lineCases{ith_case, 1});
    else
        assert(strcmp(plotFormat.Marker, lineCases{ith_case, 3}), '''%s'': marker came back as ''%s''', lineCases{ith_case, 1}, plotFormat.Marker);
    end
end

%% TEST case: unknown characters stop with an error that names them (B012)
% Before the fix, the leftover check looked at the result of the LAST
% marker search, so 'r--q' passed silently. Each case is run with checks on
% ([]) and in fast mode (-1): the leftover check is part of the main code.
figNum = 20003;
fprintf(1,'Figure %.0f: TEST case: unknown characters stop with an error that names them\n', figNum);
badCases = { ...
    'r--q',  'q';
    'q',     'q';
    'r--oz', 'z';
    'g-5',   '5'};
for ith_case = 1:size(badCases, 1)
    for figNumToUse = {[], -1}
        errorID = '';
        errorText = '';
        try
            fcn_DebugTools_extractPlotFormatFromString(badCases{ith_case, 1}, figNumToUse{1});
        catch thisError
            errorID = thisError.identifier;
            errorText = thisError.message;
        end
        assert(strcmp(errorID, 'DebugTools:extractPlotFormatFromString:unknownCharacters'), ...
            '''%s'': expected the unknownCharacters error, got ''%s''', badCases{ith_case, 1}, errorID);
        assert(contains(errorText, ['''' badCases{ith_case, 2} '''']), ...
            '''%s'': the error should name ''%s'', but says: %s', badCases{ith_case, 1}, badCases{ith_case, 2}, errorText);
    end
end

%% TEST case: an empty format string gives [] and no error
figNum = 20004;
fprintf(1,'Figure %.0f: TEST case: an empty format string gives []\n', figNum);
plotFormat = fcn_DebugTools_extractPlotFormatFromString('', []);
assert(isempty(plotFormat), 'An empty format string should give []');

%% TEST case: every form of FigNum gives the same result (W026, L016)
figNum = 20005;
fprintf(1,'Figure %.0f: TEST case: every form of FigNum gives the same result\n', figNum);
expectedFormat = fcn_DebugTools_extractPlotFormatFromString('r--o');
assert(isequal(expectedFormat.Color, [1 0 0]) && strcmp(expectedFormat.LineStyle,'--') && strcmp(expectedFormat.Marker,'o'));
callsToTry = {
    @() fcn_DebugTools_extractPlotFormatFromString('r--o', [])            % old positional form, empty
    @() fcn_DebugTools_extractPlotFormatFromString('r--o', FigNum=[])     % Name=Value, empty
    @() fcn_DebugTools_extractPlotFormatFromString('r--o', 'FigNum', [])  % 'Name',value pair
    @() fcn_DebugTools_extractPlotFormatFromString('r--o', "FigNum", [])  % "Name",value pair
    @() fcn_DebugTools_extractPlotFormatFromString('r--o', fignum=[])     % any case
    @() fcn_DebugTools_extractPlotFormatFromString('r--o', Fig=[])        % a short prefix of the name
    @() fcn_DebugTools_extractPlotFormatFromString('r--o', -1)            % fast mode, old positional form (every outside caller)
    @() fcn_DebugTools_extractPlotFormatFromString('r--o', FigNum=-1)     % fast mode, Name=Value
    };
for ith_call = 1:numel(callsToTry)
    assert(isequal(callsToTry{ith_call}(), expectedFormat));
end

%% TEST case: wrong calls stop with an error (W026, L016)
figNum = 20006;
fprintf(1,'Figure %.0f: TEST case: wrong calls stop with an error\n', figNum);
% FigNum given both ways
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_extractPlotFormatFromString('r--o', 5, FigNum=5)), ...
    'DebugTools:extractPlotFormatFromString:bothForms'));
% An option name with no value
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_extractPlotFormatFromString('r--o', 'FigNum'))));
% An unknown option name
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_extractPlotFormatFromString('r--o', Color=5))));
% Too many inputs
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_extractPlotFormatFromString('r--o', [], 4))));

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

%% FAST case: speed of the function, with and without fast mode
figNum = 80001;
fprintf(1,'Figure %.0f: FAST case: speed of the function, with and without fast mode\n', figNum);

formatString = 'r.-';


% Speed Test Calculation
figNum=[];
REPS=5; minTimeSlow=Inf;
tic;

% Slow mode calculation
for i=1:REPS
    tstart=tic;
    plotFormat = fcn_DebugTools_extractPlotFormatFromString(formatString, (figNum));
    telapsed=toc(tstart);
    minTimeSlow=min(telapsed,minTimeSlow);
end
averageTimeSlow=toc/REPS;
%slow mode END

% Fast Mode Calculation
figNum = -1;
minTimeFast = Inf;
tic;
for i=1:REPS
    tstart = tic;
    plotFormat = fcn_DebugTools_extractPlotFormatFromString(formatString, (figNum));
    telapsed = toc(tstart);
    minTimeFast = min(telapsed,minTimeFast);
end
averageTimeFast = toc/REPS;

% Display Console Comparison
if 1==1
    fprintf(1,'\n\nComparison of fcn_DebugTools_extractPlotFormatFromString without speed setting (slow) and with speed setting (fast):\n');
    fprintf(1,'N repetitions: %.0d\n',REPS);
    fprintf(1,'Slow mode average speed per call (seconds): %.5f\n',averageTimeSlow);
    fprintf(1,'Slow mode fastest speed over all calls (seconds): %.5f\n',minTimeSlow);
    fprintf(1,'Fast mode average speed per call (seconds): %.5f\n',averageTimeFast);
    fprintf(1,'Fast mode fastest speed over all calls (seconds): %.5f\n',minTimeFast);
    fprintf(1,'Average ratio of fast mode to slow mode (unitless): %.3f\n',averageTimeSlow/averageTimeFast);
    fprintf(1,'Fastest ratio of fast mode to slow mode (unitless): %.3f\n',minTimeSlow/minTimeFast);
end
% The speeds are printed, not asserted. Fast mode skips only a narginchk,
% one ischar check and two getenv calls, so the two modes take almost the
% same time and timer noise decides which is faster: the old assert
% (averageTimeFast<averageTimeSlow) failed 2 of 2 runs on 2026-12-07. The
% speed tests in breakArrayByNans and directoryStringQuery are also
% print-only (commented out).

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
% (none yet: B006 and B012 are guarded by TESTs 20001-20003)

%% Fail conditions
if 1==0
    %% ERROR for a character that is not a color, marker or line style
    fcn_DebugTools_extractPlotFormatFromString('r--q');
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