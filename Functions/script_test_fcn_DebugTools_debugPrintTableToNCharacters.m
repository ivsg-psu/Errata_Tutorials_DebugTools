% script_test_fcn_DebugTools_debugPrintTableToNCharacters.m
% This is a script to exercise the function: fcn_DebugTools_debugPrintTableToNCharacters
% This function was written on 2021_12_12 by S. Brennan
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: test script v1.0 (2026-11-29)


% REVISION HISTORY:
% 
% 2021_12_12 - S. Brennan
% - first write of the function
% 
% 2023_01_17 - S. Brennan
% - first write of the test script
%
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Formatted revision lists to Markdown format
%
% 2025_12_17 by Sean Brennan, sbrennan@psu.edu
% - Changed figNum input to FID, to allow prints to files
% - Created many more test cases to demo new features
%
% 2026_12_07 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - TEST 20001 (B008): '%' and '\' in a colored cell print as typed,
%   % checked through a stand-in cprintf the same way in the desktop and
%   % under matlab -batch; and in a table printed to a file
% - The header's first lines now name this script and its function (they
%   % named fcn_DebugTools_debugPrintStringToNCharacters)
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_debugPrintTableToNCharacters
%   % * TESTs 20002-20003 (W026, L016): FID in every form prints the same
%   %   % table, to the console and to a file; wrong calls
%   % * DEMO figure numbers are unique: 10010 to 10014 moved up by one
%   %   % (two DEMOs were 10009; W027 b)
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_debugPrintTableToNCharacters (W027 e)
%   % * Added the "IVSG template: test script v1.0" line, as in the
%   %   % template's example files. No change to the code
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_debugPrintTableToNCharacters (B020)
%   % * TEST 20001 reads the colored cells back with evalc when there is
%   %   % no desktop: fcn_DebugTools_cprintf now prints plainly there, so
%   %   % the stand-in cprintf is reached only in the desktop
%
% 2026_12_23 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_debugPrintTableToNCharacters (W074, B017)
%   % * FAST 80001: FID=-1 prints nothing (TEST 20002 expected a printout)

% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Every section now sets the variables it uses, so it also passes when the
%   % release check runs it on its own (W077). No check changed

% TO-DO:
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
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

%% DEMO case: basic call with all columns of same fixed character width
figNum = 10001;
titleString = sprintf('DEMO case: basic call with all columns of same fixed character width');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% Fill in test data
Npoints = 10;
point_IDs = (1:Npoints)';
intersection_points = rand(Npoints,2);
s_coordinates_in_traversal_1 = rand(Npoints,1);
s_coordinates_in_traversal_2 = 1000*rand(Npoints,1);
table_data = [point_IDs, intersection_points, s_coordinates_in_traversal_1, s_coordinates_in_traversal_2];


header_strings = [{'Data ID'}, {'Location X'},{'Location Y'},{'s-coord 1'},{'s-coord 2'}];
formatter_strings = [{'%.0d'},{'%.12f'},{'%.12f'},{'%.12f'},{'%.12f'}];
numChars = 15; % All columns have same number of characters
fcn_DebugTools_debugPrintTableToNCharacters(table_data, header_strings, formatter_strings,numChars);


%% DEMO case: each column has different widths
figNum = 10002;
titleString = sprintf('DEMO case: each column has different widths');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% Fill in test data
Npoints = 10;
point_IDs = (1:Npoints)';
intersection_points = rand(Npoints,2);
s_coordinates_in_traversal_1 = rand(Npoints,1);
s_coordinates_in_traversal_2 = 1000*rand(Npoints,1);
table_data = [point_IDs, intersection_points, s_coordinates_in_traversal_1, s_coordinates_in_traversal_2];


header_strings = [{'Data ID'}, {'Location X'},{'Location Y'},{'s-coord 1'},{'s-coord 2'}]; % Headers for each column
formatter_strings = [{'%.0d'},{'%.12f'},{'%.12f'},{'%.12f'},{'%.12f'}]; % How should each column be printed?
numChars = [4, 15, 15, 5, 5]; % Specify spaces for each column
fcn_DebugTools_debugPrintTableToNCharacters(table_data, header_strings, formatter_strings,numChars);

%% DEMO case: no header will be printed, only the table
figNum = 10003;
titleString = sprintf('DEMO case: no header will be printed, only the table');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% Fill in test data
Npoints = 10;
point_IDs = (1:Npoints)';
intersection_points = rand(Npoints,2);
s_coordinates_in_traversal_1 = rand(Npoints,1);
s_coordinates_in_traversal_2 = 1000*rand(Npoints,1);
table_data = [point_IDs, intersection_points, s_coordinates_in_traversal_1, s_coordinates_in_traversal_2];


header_strings = []; % [{'Data ID'}, {'Location X'},{'Location Y'},{'s-coord 1'},{'s-coord 2'}]; % Headers for each column
formatter_strings = [{'%.0d'},{'%.12f'},{'%.12f'},{'%.12f'},{'%.12f'}]; % How should each column be printed?
numChars = [4, 15, 15, 5, 5]; % Specify spaces for each column
fcn_DebugTools_debugPrintTableToNCharacters(table_data, header_strings, formatter_strings,numChars);

%% DEMO case: no table will be printed, only the header
figNum = 10004;
titleString = sprintf('DEMO case: no table will be printed, only the header');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% Fill in test data
% Npoints = 10;
% point_IDs = (1:Npoints)';
% intersection_points = rand(Npoints,2);
% s_coordinates_in_traversal_1 = rand(Npoints,1);
% s_coordinates_in_traversal_2 = 1000*rand(Npoints,1);
table_data = []; % [point_IDs, intersection_points, s_coordinates_in_traversal_1, s_coordinates_in_traversal_2];


header_strings = [{'Data ID'}, {'Location X'},{'Location Y'},{'s-coord 1'},{'s-coord 2'}]; % Headers for each column
formatter_strings = [{'%.0d'},{'%.12f'},{'%.12f'},{'%.12f'},{'%.12f'}]; % How should each column be printed?
numChars = [4, 15, 15, 5, 5]; % Specify spaces for each column
fcn_DebugTools_debugPrintTableToNCharacters(table_data, header_strings, formatter_strings,numChars);

%% DEMO case: dumb case where neither table data nor header are printed
figNum = 10005;
titleString = sprintf('DEMO case: dumb case where neither table data nor header are printed');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% Fill in test data
% Npoints = 10;
% point_IDs = (1:Npoints)';
% intersection_points = rand(Npoints,2);
% s_coordinates_in_traversal_1 = rand(Npoints,1);
% s_coordinates_in_traversal_2 = 1000*rand(Npoints,1);
table_data = []; % [point_IDs, intersection_points, s_coordinates_in_traversal_1, s_coordinates_in_traversal_2];


header_strings = []; % [{'Data ID'}, {'Location X'},{'Location Y'},{'s-coord 1'},{'s-coord 2'}]; % Headers for each column
formatter_strings = [{'%.0d'},{'%.12f'},{'%.12f'},{'%.12f'},{'%.12f'}]; % How should each column be printed?
numChars = [4, 15, 15, 5, 5]; % Specify spaces for each column
fcn_DebugTools_debugPrintTableToNCharacters(table_data, header_strings, formatter_strings,numChars);

%% DEMO case: 2nd column is red, 3rd is bold blue
figNum = 10006;
titleString = sprintf('DEMO case: 2nd column is red, 3rd is bold blue');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% Fill in test data
Npoints = 10;
point_IDs = (1:Npoints)';
intersection_points = rand(Npoints,2);
s_coordinates_in_traversal_1 = rand(Npoints,1);
s_coordinates_in_traversal_2 = 1000*rand(Npoints,1);
table_data = [point_IDs, intersection_points, s_coordinates_in_traversal_1, s_coordinates_in_traversal_2];


header_strings = [{'Data ID'}, {'Location X'},{'Location Y'},{'s-coord 1'},{'s-coord 2'}]; % Headers for each column
formatter_strings = [{'%.0d'},{'red %.12f'},{'*blue %.12f'},{'%.12f'},{'%.12f'}]; % How should each column be printed?
numChars = [4, 15, 15, 5, 5]; % Specify spaces for each column
fcn_DebugTools_debugPrintTableToNCharacters(table_data, header_strings, formatter_strings,numChars);


%% DEMO case: print rows 3 and 7 in red, column 3 in blue otherwise
figNum = 10007;
titleString = sprintf('DEMO case: print rows 3 and 7 in red, column 3 in blue otherwise');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% Fill in test data
Npoints = 10;
point_IDs = (1:Npoints)';
intersection_points = rand(Npoints,2);
s_coordinates_in_traversal_1 = rand(Npoints,1);
s_coordinates_in_traversal_2 = 1000*rand(Npoints,1);
table_data = [point_IDs, intersection_points, s_coordinates_in_traversal_1, s_coordinates_in_traversal_2];

rowsToFormat = [3 7];
header_strings = [{'Data ID'}, {'Location X'},{'Location Y'},{'s-coord 1'},{'s-coord 2'}]; % Headers for each column

formatter_strings = [...
    {'%.0d'},{'%.12fa'},{'*blue %.12fa'},{'%.12fa'},{'%.12fa'},{[]}; 
    {'[0.8 0.8 0.8] %.0d'},{'red %.12fa'},{'red %.12fa'},{'red %.12fa'},{'red %.12fa'},{rowsToFormat}]; 


numChars = [-1, -1, -1, -1, -1]; % Specify spaces for each column

rowToPrintInRed = 1;
fcn_DebugTools_debugPrintTableToNCharacters(table_data, header_strings, formatter_strings,numChars);


%% DEMO case: print to a file (defaults to black/white, even if print spec includes colors)
figNum = 10008;
titleString = sprintf('DEMO case: print to a file (defaults to black/white, even if print spec includes colors)');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% Fill in test data
Npoints = 10;
point_IDs = (1:Npoints)';
intersection_points = rand(Npoints,2);
s_coordinates_in_traversal_1 = rand(Npoints,1);
s_coordinates_in_traversal_2 = 1000*rand(Npoints,1);
table_data = [point_IDs, intersection_points, s_coordinates_in_traversal_1, s_coordinates_in_traversal_2];


header_strings = [{'Data ID'}, {'Location X'},{'Location Y'},{'s-coord 1'},{'s-coord 2'}]; % Headers for each column
formatter_strings = [{'%.0d'},{'red %.12f'},{'*blue %.12f'},{'%.12f'},{'%.12f'}]; % How should each column be printed?
numChars = [4, 15, 15, 5, 5]; % Specify spaces for each column
fid = fopen('test.txt','w');
fcn_DebugTools_debugPrintTableToNCharacters(table_data, header_strings, formatter_strings,numChars, fid);
fclose(fid);

fprintf(1,'Below are the contents of file text.txt, which will be deleted after showing this result:\n');
type('test.txt');

delete('test.txt');


%% DEMO case: autocalculate column width for every entry with data limiting width
figNum = 10009;
titleString = sprintf('DEMO case: autocalculate column width for every entry with data limiting width');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% Fill in test data
Npoints = 10;
point_IDs = (1:Npoints)';
intersection_points = rand(Npoints,2);
s_coordinates_in_traversal_1 = rand(Npoints,1);
s_coordinates_in_traversal_2 = 1000*rand(Npoints,1);
table_data = [point_IDs, intersection_points, s_coordinates_in_traversal_1, s_coordinates_in_traversal_2];


header_strings = [{'X'}, {'Location X'},{'Location Y'},{'s-coord 1'},{'s-coord 2'}]; % Headers for each column
formatter_strings = [{'%.0d'},{'%.12f'},{'%.12f'},{'%.12f'},{'%.12f'}]; % How should each column be printed?
numChars = [0, -1, -2, -3, -4]; % Use zero or negative numbers to specify padding as 0, 1, 2, etc spaces between columns
fcn_DebugTools_debugPrintTableToNCharacters(table_data, header_strings, formatter_strings,numChars);

%% DEMO case: autocalculate column width for every entry with headers limiting width
figNum = 10010;
titleString = sprintf('DEMO case: autocalculate column width for every entry with headers limiting width');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% Fill in test data
Npoints = 10;
point_IDs = (1:Npoints)';
intersection_points = rand(Npoints,2);
s_coordinates_in_traversal_1 = rand(Npoints,1);
s_coordinates_in_traversal_2 = 1000*rand(Npoints,1);
table_data = [point_IDs, intersection_points, s_coordinates_in_traversal_1, s_coordinates_in_traversal_2];


header_strings = [{'Xdata'}, {'Location X'},{'Location Y'},{'s-coord 1'},{'s-coord 2'}]; % Headers for each column
formatter_strings = [{'%.0d'},{'%.2f'},{'%.2f'},{'%.2f'},{'%.2f'}]; % How should each column be printed?
numChars = [0, -1, -2, -3, -4]; % Use zero or negative numbers to specify padding as 0, 1, 2, etc spaces between columns
fcn_DebugTools_debugPrintTableToNCharacters(table_data, header_strings, formatter_strings,numChars);


%% DEMO case: fixed column width for some columns, autocalculated for others
figNum = 10011;
titleString = sprintf('DEMO case: fixed column width for some columns, autocalculated for others');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% Fill in test data
Npoints = 10;
point_IDs = (1:Npoints)';
intersection_points = rand(Npoints,2);
s_coordinates_in_traversal_1 = rand(Npoints,1);
s_coordinates_in_traversal_2 = 1000*rand(Npoints,1);
table_data = [point_IDs, intersection_points, s_coordinates_in_traversal_1, s_coordinates_in_traversal_2];


header_strings = [{'Xdata'}, {'Location X'},{'Location Y'},{'s-coord 1'},{'s-coord 2'}]; % Headers for each column
formatter_strings = [{'%.0d'},{'%.12f'},{'%.12f'},{'%.12f'},{'%.12f'}]; % How should each column be printed?
numChars = [0, 5, -1, 8, -4]; % Use zero or negative numbers to specify padding as 0, 1, 2, etc spaces between columns
fcn_DebugTools_debugPrintTableToNCharacters(table_data, header_strings, formatter_strings,numChars);


%% DEMO case: data overflow case, attempting prints of numbers bigger than formatting results in WRONG numbers
figNum = 10012;
titleString = sprintf('DEMO case: data overflow case, attempting prints of numbers bigger than formatting results in WRONG numbers');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% Fill in test data
Npoints = 10;
point_IDs = (1:Npoints)';
intersection_points = rand(Npoints,2);
s_coordinates_in_traversal_1 = 100000*rand(Npoints,1);
s_coordinates_in_traversal_2 = 100000*rand(Npoints,1);
table_data = [point_IDs, intersection_points, s_coordinates_in_traversal_1, s_coordinates_in_traversal_2];

header_strings = [{'X'}, {'Y'},{'Z'},{'Aa'},{'Bb'}]; % Headers for each column
formatter_strings = [{'%.0d'},{'%.2f'},{'%.2f'},{'%.2f'},{'%.2f'}]; % How should each column be printed?
numChars = [4, 4, 4, 4, 4]; % Use zero or negative numbers to specify padding as 0, 1, 2, etc spaces between columns
fcn_DebugTools_debugPrintTableToNCharacters(table_data, header_strings, formatter_strings,numChars);

%% DEMO case: autoalign at decimal place
figNum = 10013;
titleString = sprintf('DEMO case: autoalign at decimal place');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% Fill in test data
Npoints = 10;
point_IDs = (1:Npoints)';
intersection_points = rand(Npoints,2);
s_coordinates_in_traversal_1 = (10.^(randi([-2 6], 10, 1))).*rand(Npoints,1);
s_coordinates_in_traversal_2 = (10.^(randi([-2 6], 10, 1))).*rand(Npoints,1);
table_data = [point_IDs, intersection_points, s_coordinates_in_traversal_1, s_coordinates_in_traversal_2];

% Show UNALIGNED data
fprintf(1,'\nNOT aligned:\n')
header_strings = [{'X'}, {'Y'},{'Z'},{'Aa'},{'Bb'}]; % Headers for each column
formatter_strings = [{'%.0d'},{'%.2f'},{'%.2f'},{'%.2f'},{'%.2f'}]; % How should each column be printed?
numChars = [4, 4, 4, 4, 4]; % Use zero or negative numbers to specify padding as 0, 1, 2, etc spaces between columns
fcn_DebugTools_debugPrintTableToNCharacters(table_data, header_strings, formatter_strings,numChars);

% Show aligned data with autoalignment at decimal place
fprintf(1,'\nAligned:\n')
formatter_strings = [{'%.0d'},{'%.2fa'},{'%10.2fa'},{'%.4fa'},{'%4.2fa'}]; % How should each column be printed?
numChars = [-1, -1, -1, -1, -1]; % Use zero or negative numbers to specify padding as 0, 1, 2, etc spaces between columns
fcn_DebugTools_debugPrintTableToNCharacters(table_data, header_strings, formatter_strings,numChars);



%% DEMO case: pass in a cell array
figNum = 10014;
titleString = sprintf('DEMO case: data is a cell array');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% Fill in test data
Npoints = 10;
point_IDs = (1:Npoints)';
integer_points = randi([-2 6], Npoints, 1);

minL = 3; maxL = 12;
alphabet = 'abcdefghijklmnopqrstuvwxyz';
randomStrings = strings(Npoints,1);
for i=1:Npoints
    L = randi([minL maxL]);
    % randomStrings(i) = string(char(alphabet(randi(numel(alphabet),1,L))));
    randomStrings(i) = char(alphabet(randi(numel(alphabet),1,L)));
end
randomStrings(6,1) = ""; % Make one string empty

randomFloats = (10.^(randi([-2 6], 10, 1))).*rand(Npoints,1);

cellArray = cell(Npoints,4);
cellArray(:, 1) = num2cell(point_IDs);
cellArray(:, 2) = num2cell(integer_points);
cellArray(:, 3) = cellstr(randomStrings);
cellArray(:, 4) = num2cell(randomFloats);

table_data = cellArray;

% Show UNALIGNED data
fprintf(1,'\nNOT aligned:\n')
header_strings = [{'X'}, {'Y'},{'Z'},{'Aa'}]; % Headers for each column
formatter_strings = [{'%.0d'},{'%d'},{'%s'},{'%.2f'}]; % How should each column be printed?
numChars = [4, 4, 4, 4]; % Use zero or negative numbers to specify padding as 0, 1, 2, etc spaces between columns
fcn_DebugTools_debugPrintTableToNCharacters(table_data, header_strings, formatter_strings,numChars);

% Show aligned data with autoalignment at decimal place, including
% negative values
fprintf(1,'\nAligned:\n')
header_strings = [{'X'}, {'  Y'},{'Z'},{'     Aa'}]; % Headers for each column
formatter_strings = [{'%.0d'},{'%.0fa'},{'%s'},{'%.2fa'}]; % How should each column be printed?
numChars = [-1, -1, -1, -1]; % Use zero or negative numbers to specify padding as 0, 1, 2, etc spaces between columns
fcn_DebugTools_debugPrintTableToNCharacters(table_data, header_strings, formatter_strings,numChars);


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

%% TEST case: '%' and '\' in a colored cell print as typed (B008)
figNum = 20001;
titleString = sprintf('TEST case: ''%%'' and ''\\'' in a colored cell print as typed (B008)');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
% Colored text printed in the MATLAB desktop cannot be read back by a
% test. So a stand-in cprintf, on the path for this case only, prints
% nothing and writes the text it would have printed to a file. The check
% is then the same in the desktop and under matlab -batch (L012). With no
% desktop (matlab -batch), fcn_DebugTools_cprintf prints plainly instead
% of calling cprintf (B020), so the stand-in is not reached: the printed
% text is then read back with evalc.
table_data = {'50% of C:\temp', 'plain 10%'; 'second row', 'C:\new'};
header_strings = {'Colored', 'Plain'};
formatter_strings = {'Red %s', '%s'};
numChars = [-1, -1];
[standInFolder, printedFile] = fcn_INTERNAL_makeStandInCprintf();
pathBeforeStandIn = addpath(standInFolder);   % first on the path: the stand-in wins
try
	consoleText = evalc('fcn_DebugTools_debugPrintTableToNCharacters(table_data, header_strings, formatter_strings, numChars);');
	if isfile(printedFile)
		coloredText = fileread(printedFile);   % the desktop: through the stand-in
	else
		assert(~usejava('desktop'), 'In the desktop the colored cells must go to cprintf');
		coloredText = consoleText;             % no desktop: printed plainly
	end
	assert(contains(coloredText, '50% of C:\temp'), 'A ''%%'' or ''\\'' in a colored cell must print as typed; got: %s', coloredText);
	assert(contains(coloredText, 'second row'), 'Every colored cell must print');
catch ME
	% Put the real cprintf back before stopping
	fcn_INTERNAL_removeStandInCprintf(pathBeforeStandIn, standInFolder);
	rethrow(ME);
end
fcn_INTERNAL_removeStandInCprintf(pathBeforeStandIn, standInFolder);

% The same table printed to a file (no colors): it was always right there
testFile = [tempname '.txt'];
fid = fopen(testFile, 'w');
fcn_DebugTools_debugPrintTableToNCharacters(table_data, header_strings, formatter_strings, numChars, fid);
fclose(fid);
fileText = fileread(testFile);
delete(testFile);
assert(contains(fileText, '50% of C:\temp') && contains(fileText, 'plain 10%') && contains(fileText, 'C:\new'));

%% TEST case: every form of FID prints the same table (W026, L016)
figNum = 20002;
titleString = sprintf('TEST case: every form of FID prints the same table');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
% No colors here, so the console print can be read back with evalc
table_data = [1 2.5; 3 4.25];
header_strings = {'ID', 'Value'};
formatter_strings = {'%.0f', '%.2f'};
numChars = 8;

% To the console: every form prints the same text. (FID=-1, fast mode,
% prints nothing: FAST 80001.)
expectedText = evalc('fcn_DebugTools_debugPrintTableToNCharacters(table_data, header_strings, formatter_strings, numChars)');
assert(contains(expectedText, 'Value') && contains(expectedText, '4.25'));
callsToTry = {
    @() fcn_DebugTools_debugPrintTableToNCharacters(table_data, header_strings, formatter_strings, numChars, [])          % old positional form, empty
    @() fcn_DebugTools_debugPrintTableToNCharacters(table_data, header_strings, formatter_strings, numChars, 1)           % old positional form, console
    @() fcn_DebugTools_debugPrintTableToNCharacters(table_data, header_strings, formatter_strings, numChars, FID=1)       % Name=Value
    @() fcn_DebugTools_debugPrintTableToNCharacters(table_data, header_strings, formatter_strings, numChars, 'FID', 1)    % 'Name',value pair
    @() fcn_DebugTools_debugPrintTableToNCharacters(table_data, header_strings, formatter_strings, numChars, "FID", 1)    % "Name",value pair
    @() fcn_DebugTools_debugPrintTableToNCharacters(table_data, header_strings, formatter_strings, numChars, fid=1)       % any case
    @() fcn_DebugTools_debugPrintTableToNCharacters(table_data, header_strings, formatter_strings, numChars, FID=[])      % Name=Value, empty
    };
for ith_call = 1:numel(callsToTry)
    callToTry = callsToTry{ith_call};
    printedText = evalc('callToTry()');
    assert(strcmp(printedText, expectedText), 'Call %d printed a different table', ith_call);
end

% To a file: both forms write the same text as the console print
fileForms = {'positional', 'Name=Value'};
for ith_form = 1:numel(fileForms)
    testFile = [tempname '.txt'];
    fid = fopen(testFile, 'w');
    if ith_form == 1
        fcn_DebugTools_debugPrintTableToNCharacters(table_data, header_strings, formatter_strings, numChars, fid);
    else
        fcn_DebugTools_debugPrintTableToNCharacters(table_data, header_strings, formatter_strings, numChars, FID=fid);
    end
    fclose(fid);
    fileText = fileread(testFile);
    delete(testFile);
    assert(strcmp(fileText, expectedText), 'The %s form wrote a different table to the file', fileForms{ith_form});
end

%% TEST case: wrong calls stop with an error (W026, L016)
figNum = 20003;
titleString = sprintf('TEST case: wrong calls stop with an error');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
table_data = [1 2.5; 3 4.25];
header_strings = {'ID', 'Value'};
formatter_strings = {'%.0f', '%.2f'};
numChars = 8;
% FID given both ways
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_debugPrintTableToNCharacters(table_data, header_strings, formatter_strings, numChars, 1, FID=1)), ...
    'DebugTools:debugPrintTableToNCharacters:bothForms'));
% An option name with no value
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_debugPrintTableToNCharacters(table_data, header_strings, formatter_strings, numChars, 'FID'))));
% An unknown option name
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_debugPrintTableToNCharacters(table_data, header_strings, formatter_strings, numChars, Color=5))));
% Too many inputs
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_debugPrintTableToNCharacters(table_data, header_strings, formatter_strings, numChars, 1, 4))));
% Too few inputs (numChars is still required)
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_debugPrintTableToNCharacters(table_data, header_strings, formatter_strings))));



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

%% FAST case: FID=-1 prints nothing, in both forms (B017)
figNum = 80001;
fprintf(1,'Figure %.0f: FAST case: FID=-1 prints nothing\n', figNum);
fastTable = [1 2.5; 3 4.25];
fastHeaders = {'ID', 'Value'};
fastFormats = {'%.0f', '%.2f'};
assert(isempty(evalc('fcn_DebugTools_debugPrintTableToNCharacters(fastTable, fastHeaders, fastFormats, 8, -1);')));
assert(isempty(evalc('fcn_DebugTools_debugPrintTableToNCharacters(fastTable, fastHeaders, fastFormats, 8, FID=-1);')));
% FID=1, and no FID, still print
assert(contains(evalc('fcn_DebugTools_debugPrintTableToNCharacters(fastTable, fastHeaders, fastFormats, 8, FID=1);'), '4.25'));
assert(contains(evalc('fcn_DebugTools_debugPrintTableToNCharacters(fastTable, fastHeaders, fastFormats, 8);'), '4.25'));

% %% Basic example - NO FIGURE
% figNum = 80001;
% fprintf(1,'Figure: %.0f: FAST mode, empty figNum\n',figNum);
% figure(figNum); close(figNum);
% 
% thisSourceFolderName = fullfile(pwd,'Data','processOneTimeclean','From');
% thisDestinationFolder = fullfile(pwd,'Data','processOneTimeclean','To');
% 
% if exist(thisDestinationFolder,'dir')
%     [SUCCESS,~,~] = rmdir(thisDestinationFolder,'s');
%     if ~SUCCESS
%         error('Unable to remove test directory');
%     end
% end
% 
% % Call the function
% fcn_DataPipe_processOneTimeclean(thisSourceFolderName, thisDestinationFolder, ([]));
% 
% sgtitle(titleString, 'Interpreter','none');
% 
% % Check variable types
% assert(exist(thisDestinationFolder,'dir'));
% 
% % Check variable sizes
% temp = dir(thisDestinationFolder);
% assert(length(temp)==4);
% 
% % % Check variable values
% % assert(all(~flags_folderWasPreviouslyZipped));
% 
% [SUCCESS,~,~] = rmdir(thisDestinationFolder,'s');
% if ~SUCCESS
%     error('Unable to remove test directory');
% end
% 
% % Make sure plot did NOT open up
% figHandles = get(groot, 'Children');
% assert(~any(figHandles==figNum));
% 
% 
% %% Basic fast mode - NO FIGURE, FAST MODE
% figNum = 80002;
% fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
% figure(figNum); close(figNum);
% 
% thisSourceFolderName = fullfile(pwd,'Data','processOneTimeclean','From');
% thisDestinationFolder = fullfile(pwd,'Data','processOneTimeclean','To');
% 
% if exist(thisDestinationFolder,'dir')
%     [SUCCESS,~,~] = rmdir(thisDestinationFolder,'s');
%     if ~SUCCESS
%         error('Unable to remove test directory');
%     end
% end
% 
% % Call the function
% fcn_DataPipe_processOneTimeclean(thisSourceFolderName, thisDestinationFolder, (-1));
% 
% sgtitle(titleString, 'Interpreter','none');
% 
% % Check variable types
% assert(exist(thisDestinationFolder,'dir'));
% 
% % Check variable sizes
% temp = dir(thisDestinationFolder);
% assert(length(temp)==4);
% 
% % % Check variable values
% % assert(all(~flags_folderWasPreviouslyZipped));
% 
% [SUCCESS,~,~] = rmdir(thisDestinationFolder,'s');
% if ~SUCCESS
%     error('Unable to remove test directory');
% end
% 
% % Make sure plot did NOT open up
% figHandles = get(groot, 'Children');
% assert(~any(figHandles==figNum));
% 
% 
% %% Compare speeds of pre-calculation versus post-calculation versus a fast variant
% figNum = 80003;
% fprintf(1,'Figure: %.0f: FAST mode comparisons\n',figNum);
% figure(figNum);
% close(figNum);
% 
% thisSourceFolderName = fullfile(pwd,'Data','processOneTimeclean','From');
% thisDestinationFolder = fullfile(pwd,'Data','processOneTimeclean','To');
% 
% if exist(thisDestinationFolder,'dir')
%     [SUCCESS,~,~] = rmdir(thisDestinationFolder,'s');
%     if ~SUCCESS
%         error('Unable to remove test directory');
%     end
% end
% 
% Niterations = 1;
% 
% % Do calculation without pre-calculation
% tic;
% for ith_test = 1:Niterations
%     % Call the function
%     fcn_DataPipe_processOneTimeclean(thisSourceFolderName, thisDestinationFolder, ([]));
% 
% end
% slow_method = toc;
% 
% % Do calculation with pre-calculation, FAST_MODE on
% tic;
% for ith_test = 1:Niterations
%     % Call the function
%     fcn_DataPipe_processOneTimeclean(thisSourceFolderName, thisDestinationFolder, (-1));
% 
% end
% fast_method = toc;
% 
% 
% [SUCCESS,~,~] = rmdir(thisDestinationFolder,'s');
% if ~SUCCESS
%     error('Unable to remove test directory');
% end
% 
% 
% % Make sure plot did NOT open up
% figHandles = get(groot, 'Children');
% assert(~any(figHandles==figNum));
% 
% % Plot results as bar chart
% figure(373737);
% clf;
% hold on;
% 
% X = categorical({'Normal mode','Fast mode'});
% X = reordercats(X,{'Normal mode','Fast mode'}); % Forces bars to appear in this exact order, not alphabetized
% Y = [slow_method fast_method ]*1000/Niterations;
% bar(X,Y)
% ylabel('Execution time (Milliseconds)')
% 
% 
% % Make sure plot did NOT open up
% figHandles = get(groot, 'Children');
% assert(~any(figHandles==figNum));
% 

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

%% fcn_INTERNAL_makeStandInCprintf
function [standInFolder, printedFile] = fcn_INTERNAL_makeStandInCprintf()
% Writes a stand-in cprintf.m into a new temporary folder. It prints
% nothing; it appends the text the real cprintf would print (the format
% filled with the values) to printedFile, in the same folder.
standInFolder = tempname;
mkdir(standInFolder);
printedFile = fullfile(standInFolder, 'printed.txt');
fileID = fopen(fullfile(standInFolder, 'cprintf.m'), 'w');
fprintf(fileID, '%s\n', ...
	'function count = cprintf(style, format, varargin) %#ok<INUSL>', ...
	'% Stand-in for script_test_fcn_DebugTools_debugPrintTableToNCharacters', ...
	'printedText = sprintf(format, varargin{:});', ...
	'logID = fopen(fullfile(fileparts(mfilename(''fullpath'')), ''printed.txt''), ''a'');', ...
	'fprintf(logID, ''%s'', printedText);', ...
	'fclose(logID);', ...
	'count = numel(printedText);', ...
	'end');
fclose(fileID);
end % Ends fcn_INTERNAL_makeStandInCprintf

%% fcn_INTERNAL_removeStandInCprintf
function fcn_INTERNAL_removeStandInCprintf(pathBefore, standInFolder)
% Puts the path back and removes the stand-in's temporary folder
path(pathBefore);
if isfolder(standInFolder)
	rmdir(standInFolder, 's');
end
end % Ends fcn_INTERNAL_removeStandInCprintf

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
