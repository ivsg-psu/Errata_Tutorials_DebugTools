%% script_test_fcn_DebugTools_extractPlotFormatFromString.m
% This is a script to exercise the function: fcn_DebugTools_extractPlotFormatFromString
% This function was written on 2023_08_12 by S. Brennan, sbrennan@psu.edu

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

% TO-DO:
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - fill in to-do items here.


%% Basic Example
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%   ____            _        ______                           _
%  |  _ \          (_)      |  ____|                         | |
%  | |_) | __ _ ___ _  ___  | |__  __  ____ _ _ __ ___  _ __ | | ___
%  |  _ < / _` / __| |/ __| |  __| \ \/ / _` | '_ ` _ \| '_ \| |/ _ \
%  | |_) | (_| \__ \ | (__  | |____ >  < (_| | | | | | | |_) | |  __/
%  |____/ \__,_|___/_|\___| |______/_/\_\__,_|_| |_| |_| .__/|_|\___|
%                                                      | |
%                                                      |_|
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Basic%20Example
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%§
% function only plots, has no outputs

%% BASIC example 1 - simple example
figNum = 1;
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

%% BASIC example 2 - simple example
figNum = 1;
figure(figNum);
clf;

% Test the function
formatString = 'g';
plotFormat = fcn_DebugTools_extractPlotFormatFromString(formatString, (figNum));

% Check results
assert(isstruct(plotFormat));
assert(isequal(plotFormat.Color,[0 1 0]));

%% TEST case: every marker, alone and with a color and line style (B006)
fprintf(1,'TEST 20001: every marker, alone and after ''r--''\n');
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
fprintf(1,'TEST 20002: line styles; ''r-o'' is a solid line with circles, not ''-.''\n');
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
fprintf(1,'TEST 20003: unknown characters stop with an error that names them\n');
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
fprintf(1,'TEST 20004: an empty format string gives []\n');
plotFormat = fcn_DebugTools_extractPlotFormatFromString('', []);
assert(isempty(plotFormat), 'An empty format string should give []');

%% testing speed of function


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