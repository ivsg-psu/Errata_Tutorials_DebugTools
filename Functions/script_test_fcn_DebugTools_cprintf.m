% script_test_fcn_DebugTools_cprintf.m
% This is a script to exercise the function: fcn_DebugTools_cprintf.m
% This function was written on 2023_01_29 by S. Brennan
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: test script v1.0 (2026-11-29)

% REVISION HISTORY:
% 
% 2023_01_29:
% - first write of the code (this is just a wrapper for cprint)
%
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Formatted revision lists to Markdown format
%
% 2026_01_19 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_DebugTools_cprintf
%   % * Made bold and underlined formats more clear in the examples
%
% 2026_12_04 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_cprintf
%   % * Added TEST cases 20001-20004 with asserts, guarding B004 (values
%   %   after the format were dropped) and the count output
%
% 2026_12_07 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_cprintf (W024, after L012)
%   % * TESTs 20001-20003 no longer skip their checks in the desktop: a
%   %   % stand-in cprintf, on the path for those cases only, records the
%   %   % style and text the wrapper passes on, so the checks are the same
%   %   % in the desktop and under matlab -batch
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_cprintf (W027 c)
%   % * The template's layout: the three printing sections are DEMOs
%   %   % 10001-10003; TESTs 20001-20004 each have a figure number and
%   %   % title; FAST section shown, empty (cprintf has no fast mode);
%   %   % BUG section shown, empty
%   % * The fail condition calls this function (it called a function
%   %   % left from an older script)
%   % * The "IVSG template: test script v1.0" line added (W027 e); no change to the code
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_cprintf (W041, B020)
%   % * New BUG case 90001: with no desktop the wrapper prints plainly
%   %   % (cprintf sent red pieces to stderr, out of order in saved logs)
%   % * TESTs 20001-20003 check the printed text on either path: through
%   %   % the stand-in cprintf in the desktop, through evalc with no desktop
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_cprintf (W042)
%   % * New TEST 20005 and a fail condition: a style that is not text or
%   %   % a number stops with DebugTools:cprintf:badStyle

% TO-DO:
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - (none)

%% Set up the workspace
close all;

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

%% DEMO case: built-in examples
figNum = 10001;
fprintf(1,'Figure %.0f: DEMO case: built-in examples\n', figNum);
fcn_DebugTools_cprintf('text',    'regular black text ');
fcn_DebugTools_cprintf('hyper',   'followed %s','by ');
fcn_DebugTools_cprintf('key',     '%d colored ',5);
fcn_DebugTools_cprintf('-comment','& underlined ');
fcn_DebugTools_cprintf('err',     'elements:\n');
fcn_DebugTools_cprintf('cyan',    'cyan ');
fcn_DebugTools_cprintf('_green',  'underlined green ');
fcn_DebugTools_cprintf(-[1,0,1],  'underlined magenta ');
fcn_DebugTools_cprintf([1,0.5,0], 'and multi-\nline orange\n');
fcn_DebugTools_cprintf('*blue',   'and *bold* (R2011b+ only)\n');

%% DEMO case: comprehensive list of styles and colors
figNum = 10002;
fprintf(1,'Figure %.0f: DEMO case: comprehensive list of styles and colors\n', figNum);
fprintf(1,'\n');
fprintf(1,'Comprehensive list of fcn_DebugTools_cprintf options:\n');
fprintf(1,'\n');
fprintf(1,'Possible pre-defined STYLE names. NOTE: the STYLE entries are not case sensitive:\n');
fcn_DebugTools_cprintf('Text',                   '\t ''Text'' - default: black \n');
fcn_DebugTools_cprintf('Keywords',               '\t ''Keywords'' - default: blue \n');
fcn_DebugTools_cprintf('Comments',               '\t ''Comments'' - default: green \n');
fcn_DebugTools_cprintf('Strings',                '\t ''Strings'' - default: purple \n');
fcn_DebugTools_cprintf('UnterminatedStrings',    '\t ''UnterminatedStrings'' - default: dark red \n');
fcn_DebugTools_cprintf('SystemCommands',         '\t ''SystemCommands'' - default: orange \n');
fcn_DebugTools_cprintf('Errors',                 '\t ''Errors'' - default: light red \n');
fcn_DebugTools_cprintf('Hyperlinks',             '\t ''Hyperlinks'' - default: underlined blue \n');
fprintf(1,'\n');
fprintf(1,'Possible pre-defined COLOR names. NOTE: the COLOR entries are not case sensitive:\n')
fcn_DebugTools_cprintf('Black',                  '\t ''Black'' - default: black \n');
fcn_DebugTools_cprintf('Cyan',                   '\t ''Cyan'' - default: cyan \n');
fcn_DebugTools_cprintf('Magenta',                '\t ''Magenta'' - default: magenta \n');
fcn_DebugTools_cprintf('Blue',                   '\t ''Blue'' - default: blue \n');
fcn_DebugTools_cprintf('Green',                  '\t ''Green'' - default: green \n');
fcn_DebugTools_cprintf('Red',                    '\t ''Red'' - default: red \n');
fcn_DebugTools_cprintf('Yellow',                 '\t ''Yellow'' - default: yellow \n');
fcn_DebugTools_cprintf('White',                  '\t ''White'''); fcn_DebugTools_cprintf('Black',' - default: white \n');
fprintf(1,'\n');
fprintf(1,'Possible UNDERLINED (-) or (_) names. NOTE: not case sensitive:\n')
fcn_DebugTools_cprintf('-Text',                   '\t ''Text'' - underlined: black \n');
fcn_DebugTools_cprintf('-Keywords',               '\t ''Keywords'' - underlined: blue \n');
fcn_DebugTools_cprintf('-Comments',               '\t ''Comments'' - underlined: green \n');
fcn_DebugTools_cprintf('-Strings',                '\t ''Strings'' - underlined: purple \n');
fcn_DebugTools_cprintf('-UnterminatedStrings',    '\t ''UnterminatedStrings'' - underlined: dark red \n');
fcn_DebugTools_cprintf('-SystemCommands',         '\t ''SystemCommands'' - underlined: orange \n');
fcn_DebugTools_cprintf('-Errors',                 '\t ''Errors'' - underlined: light red \n');
fcn_DebugTools_cprintf('-Hyperlinks',             '\t ''Hyperlinks'' - underlined: underlined blue \n');
fcn_DebugTools_cprintf('-Black',                  '\t ''Black'' - underlined: black \n');
fcn_DebugTools_cprintf('-Cyan',                   '\t ''Cyan'' - underlined: cyan \n');
fcn_DebugTools_cprintf('-Magenta',                '\t ''Magenta'' - underlined: magenta \n');
fcn_DebugTools_cprintf('-Blue',                   '\t ''Blue'' - underlined: blue \n');
fcn_DebugTools_cprintf('-Green',                  '\t ''Green'' - underlined: green \n');
fcn_DebugTools_cprintf('-Red',                    '\t ''Red'' - underlined: red \n');
fcn_DebugTools_cprintf('-Yellow',                 '\t ''Yellow'' - underlined: yellow \n');
fcn_DebugTools_cprintf('-White',                  '\t ''White'''); fcn_DebugTools_cprintf('Black',' - underlined: white \n');
fprintf(1,'\n');
fprintf(1,'Possible BOLD (*) names. NOTE: not case sensitive:\n')
fcn_DebugTools_cprintf('*Text',                   '\t ''Text'' - bold: black \n');
fcn_DebugTools_cprintf('*Keywords',               '\t ''Keywords'' - bold: blue \n');
fcn_DebugTools_cprintf('*Comments',               '\t ''Comments'' - bold: green \n');
fcn_DebugTools_cprintf('*Strings',                '\t ''Strings'' - bold: purple \n');
fcn_DebugTools_cprintf('*UnterminatedStrings',    '\t ''UnterminatedStrings'' - bold: dark red \n');
fcn_DebugTools_cprintf('*SystemCommands',         '\t ''SystemCommands'' - bold: orange \n');
fcn_DebugTools_cprintf('*Errors',                 '\t ''Errors'' - bold: light red \n');
fcn_DebugTools_cprintf('Hyperlinks',              '\t ''Hyperlinks'' - DOES NOT WORK!\n')
fcn_DebugTools_cprintf('*Black',                  '\t ''Black'' - bold: black \n');
fcn_DebugTools_cprintf('*Cyan',                   '\t ''Cyan'' - bold: cyan \n');
fcn_DebugTools_cprintf('*Magenta',                '\t ''Magenta'' - bold: magenta \n');
fcn_DebugTools_cprintf('*Blue',                   '\t ''Blue'' - bold: blue \n');
fcn_DebugTools_cprintf('*Green',                  '\t ''Green'' - bold: green \n');
fcn_DebugTools_cprintf('*Red',                    '\t ''Red'' - bold: red \n');
fcn_DebugTools_cprintf('*Yellow',                 '\t ''Yellow'' - bold: yellow \n');
fcn_DebugTools_cprintf('*White',                  '\t ''White'''); fcn_DebugTools_cprintf('Black',' - bold: white \n');
fprintf(1,'\n');

%% DEMO case: range of RGB colors
figNum = 10003;
fprintf(1,'Figure %.0f: DEMO case: range of RGB colors\n', figNum);
fprintf(1,'Color range listing examples: G are rows, B are columns\n')
for ith_R = 0:0.25:1
    fcn_DebugTools_cprintf([ith_R,0,0],sprintf('RGB setting: [%.1f G B]\n',ith_R));
    for ith_G = 0:0.25:1
        for ith_B = 0:0.25:1
            fcn_DebugTools_cprintf([ith_R,ith_G,ith_B],sprintf('[%.1f %.1f %.1f]',ith_R, ith_G, ith_B));
        end
        fprintf(1,'\n');
    end
    fprintf(1,'\n');
end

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

%% TEST cases: every value after the format reaches cprintf (B004)
% Colored text printed in the MATLAB desktop cannot be read back by a
% test, so these cases do not read the printed text. Instead a stand-in
% cprintf, put first on the path for these cases only, prints nothing and
% records the style and the text the real cprintf would have printed. The
% checks are then the same in the desktop and under matlab -batch, with
% nothing skipped (L012). How the colors look is a person's check: the
% sections above print every style.
standInFolder = fcn_INTERNAL_makeStandInCprintf();
pathBeforeStandIn = addpath(standInFolder);   % first on the path: the stand-in wins
try
	% TEST 20001: one number fills %d
	figNum = 20001;
	fprintf(1,'Figure %.0f: TEST case: one number fills %%d\n', figNum);
	[styleUsed, textPrinted, pathUsed] = fcn_INTERNAL_callThroughStandIn('Keywords', '%d colored\n', 4);
	if strcmp(pathUsed, 'cprintf')
		% In the desktop: the style must reach cprintf. (With no desktop
		% there is no style to pass: BUG 90001 checks that path.)
		assert(strcmp(styleUsed, 'Keywords'), 'The style must reach cprintf');
	end
	assert(strcmp(textPrinted, sprintf('4 colored\n')), 'The value after the format must be printed');

	% TEST 20002: a string fills %s (as in the release scripts of other repos)
	figNum = 20002;
	fprintf(1,'Figure %.0f: TEST case: a string fills %%s\n', figNum);
	[~, textPrinted] = fcn_INTERNAL_callThroughStandIn('Keywords', 'Checking folder: %s\n', 'C:\Temp');
	assert(strcmp(textPrinted, sprintf('Checking folder: C:\\Temp\n')), 'A string value must reach cprintf as typed');

	% TEST 20003: several values, including a last value of -1 (printed,
	% not taken as a "fast mode" flag)
	figNum = 20003;
	fprintf(1,'Figure %.0f: TEST case: several values, the last one -1, all reach cprintf\n', figNum);
	[~, textPrinted] = fcn_INTERNAL_callThroughStandIn('Keywords', '%d of %d, then %d\n', 3, 7, -1);
	assert(strcmp(textPrinted, sprintf('3 of 7, then -1\n')), 'Every value, -1 included, must reach cprintf');
catch ME
	% Put the real cprintf back before stopping, so a failure here does not
	% leave the stand-in on the path
	fcn_INTERNAL_removeStandInCprintf(pathBeforeStandIn, standInFolder);
	rethrow(ME);
end
fcn_INTERNAL_removeStandInCprintf(pathBeforeStandIn, standInFolder);
assert(~contains(which('cprintf'), standInFolder), 'The stand-in should be off the path again');

%% TEST case: the count output of the real cprintf is returned when asked for
figNum = 20004;
fprintf(1,'Figure %.0f: TEST case: the count output of the real cprintf is returned when asked for\n', figNum);
countPrinted = 0;
evalc('countPrinted = fcn_DebugTools_cprintf(''Keywords'',''abc\n'');');
assert(isnumeric(countPrinted) && isscalar(countPrinted));

%% TEST case: a style that is not text or a number stops with an error
figNum = 20005;
fprintf(1,'Figure %.0f: TEST case: a style that is not text or a number stops with an error\n', figNum);
% With no desktop the style is not used, so without this input check a
% wrong one would pass silently there and fail only in the desktop (W042)
didError = false;
try
	evalc('fcn_DebugTools_cprintf({''Red''},''abc\n'');');
catch errorInfo
	didError = strcmp(errorInfo.identifier, 'DebugTools:cprintf:badStyle');
end
assert(didError, 'A cell array as the style must stop with DebugTools:cprintf:badStyle');
% A string scalar is allowed, as cprintf takes one
evalc('fcn_DebugTools_cprintf("Keywords",''abc\n'');');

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
% (none: cprintf has no fast mode. A last input of -1 is a value to
% print, as TEST 20003 checks.)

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

%% BUG case 90001: with no desktop, red pieces stayed out of order (B020)
% Under matlab -batch, cprintf sent red and error styles to stderr and the
% rest to stdout, so in a saved log a menu row's red answer moved to the
% start of the next line (W041). The wrapper now prints plainly with
% fprintf when there is no desktop. This case checks the wrapper takes the
% right path for where it runs: plain with no desktop, cprintf in the
% desktop. (Which stream text went to cannot be seen from inside MATLAB:
% evalc captures both. The stream order itself was checked by running 160
% styled rows under matlab -batch and reading the saved output: before the
% fix 18 rows were out of place, after it none.)
figNum = 90001;
fprintf(1,'Figure %.0f: BUG case: with no desktop the text prints plainly, in order (B020)\n', figNum);
standInFolder = fcn_INTERNAL_makeStandInCprintf();
pathBeforeStandIn = addpath(standInFolder);
try
	expectedPath = 'cprintf';
	if ~usejava('desktop')
		expectedPath = 'plain';
	end
	stylesToCheck = {'Red', '*Red', 'Errors', 'Green', [1 0 0]};
	for ith_style = 1:numel(stylesToCheck)
		[~, textPrinted, pathUsed] = fcn_INTERNAL_callThroughStandIn(stylesToCheck{ith_style}, '%s|', 'answer');
		assert(strcmp(pathUsed, expectedPath), 'With no desktop the wrapper must print plainly; in the desktop it must use cprintf');
		assert(strcmp(textPrinted, 'answer|'), 'The text must be printed as given');
	end
	% One input: the text itself, as fprintf('text') prints it
	[~, textPrinted] = fcn_INTERNAL_callThroughStandIn('just text\n');
	if strcmp(expectedPath, 'plain')
		assert(strcmp(textPrinted, sprintf('just text\n')), 'One input must print as fprintf prints it');
	end
catch ME
	fcn_INTERNAL_removeStandInCprintf(pathBeforeStandIn, standInFolder);
	rethrow(ME);
end
fcn_INTERNAL_removeStandInCprintf(pathBeforeStandIn, standInFolder);

% With no desktop, the count output is the number of characters printed
if ~usejava('desktop')
	countPrinted = 0;
	evalc('countPrinted = fcn_DebugTools_cprintf(''Red'',''abc\n'');');
	assert(isequal(countPrinted, 4), 'The count must be the characters printed');
end

%% Fail conditions
if 1==0
    %% A style that is not a style or a color
    fcn_DebugTools_cprintf('notAStyle','abc\n');

    %% A style that is not text or a number (TEST 20005)
    fcn_DebugTools_cprintf({'Red'},'abc\n');
end

%% Functions follow
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   ______               _   _
%  |  ____|              | | (_)
%  | |__ _   _ _ __   ___| |_ _  ___  _ __  ___
%  |  __| | | | '_ \ / __| __| |/ _ \| '_ \/ __|
%  | |  | |_| | | | | (__| |_| | (_) | | | \__ \
%  |_|   \__,_|_| |_|\___|\__|_|\___/|_| |_|___/
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Functions
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% fcn_INTERNAL_makeStandInCprintf
function standInFolder = fcn_INTERNAL_makeStandInCprintf()
% Writes a stand-in cprintf.m into a new temporary folder. It prints
% nothing; its output is the style it was given and the text the real
% cprintf would print (the format filled with the values).
standInFolder = tempname;
mkdir(standInFolder);
fileID = fopen(fullfile(standInFolder, 'cprintf.m'), 'w');
fprintf(fileID, '%s\n', ...
	'function count = cprintf(style, format, varargin)', ...
	'% Stand-in for script_test_fcn_DebugTools_cprintf: prints nothing', ...
	'count = {style, sprintf(format, varargin{:})};', ...
	'end');
fclose(fileID);
end % Ends fcn_INTERNAL_makeStandInCprintf

%% fcn_INTERNAL_callThroughStandIn
function [styleUsed, textPrinted, pathUsed] = fcn_INTERNAL_callThroughStandIn(varargin)
% Calls fcn_DebugTools_cprintf with these inputs while the stand-in is on
% the path. In the desktop the wrapper passes the inputs to cprintf (the
% stand-in), and this returns what reached it, with pathUsed 'cprintf'.
% With no desktop (matlab -batch) the wrapper prints plainly with fprintf
% (B020); then this returns the text printed, captured with evalc, no
% style, and pathUsed 'plain'.
recorded = [];
printedText = evalc('recorded = fcn_DebugTools_cprintf(varargin{:});');
if iscell(recorded)
	% (Reached: evalc sets recorded, which the Code Analyzer cannot see)
	styleUsed   = recorded{1}; %#ok<UNRCH>
	textPrinted = recorded{2};
	pathUsed    = 'cprintf';
else
	styleUsed   = '';
	textPrinted = printedText;
	pathUsed    = 'plain';
end
end % Ends fcn_INTERNAL_callThroughStandIn

%% fcn_INTERNAL_removeStandInCprintf
function fcn_INTERNAL_removeStandInCprintf(pathBefore, standInFolder)
% Puts the path back and removes the stand-in's temporary folder
path(pathBefore);
if isfolder(standInFolder)
	rmdir(standInFolder, 's');
end
end % Ends fcn_INTERNAL_removeStandInCprintf
