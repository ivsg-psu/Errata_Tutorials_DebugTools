% script_test_fcn_DebugTools_imagesAddLabelsInteractive.m
% tests fcn_DebugTools_imagesAddLabelsInteractive.m
%
% IVSG template: test script v1.0 (2026-11-29)

% REVISION HISTORY:
%
% 2026_01_26 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_DebugTools_imagesAddLabelsInteractive
%   % Wrote the code originally, using breakDataIntoLaps as starter
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_imagesAddLabelsInteractive
%   % * DEMO, TEST and FAST cases now make small images in a temporary
%   %   % folder and give the descriptions from
%   %   % MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES (W025), so they run with no
%   %   % person and no image data (also under matlab -batch)
%   % * The two labeling sessions on real image folders are kept as
%   %   % MANUAL cases; each runs only when its folder is on this computer
%   %   % and a person is at the keyboard (not under -batch)
%   % * TESTs 20006-20007 (W026, L016): FigNum in every form gives the
%   %   % same labels; wrong calls
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_imagesAddLabelsInteractive (W027 e)
%   % * Added the "IVSG template: test script v1.0" line, as in the
%   %   % template's example files. No change to the code


% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Every section now sets the variables it uses, so it also passes when the
%   % release check runs it on its own (W077). No check changed

% TO-DO:
%
% 2026_01_26 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)


% The folder used by most sections. This is above the first section title on
% purpose: when the release check runs each section on its own, MATLAB runs
% this part before every one of them (W077).
testFolder = fullfile(tempdir,'DebugTools_imagesAddLabelsInteractive_test');

%% Set up the workspace
close all

% Each case gives its descriptions here, then clears the list at the end
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');

% A folder of small made-up images, removed at the end of this script:
%    a_car.png         a colour image of a "vehicle"
%    b_carNoSlip.png   'NoSlip' in the name, so isVehicle is false
%    c_gray.png        a grayscale image
fcn_INTERNAL_makeImages(testFolder);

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

%% DEMO case: label three images, descriptions given as scripted answers
figNum = 10001;
titleString = sprintf('DEMO case: label three images, descriptions given as scripted answers');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
fcn_INTERNAL_closeIfOpen(figNum);

% One description per image, in file order
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','a red car|a dry road|a gray square');

% Call the function
labels = fcn_DebugTools_imagesAddLabelsInteractive(testFolder, [], (figNum));

% Check variable types
assert(iscell(labels));

% Check variable sizes
assert(isequal(size(labels),[3 4]));

% Check variable values
assert(isequal(labels(:,1)',{'a_car.png','b_carNoSlip.png','c_gray.png'}));
assert(isequal(labels(:,3)',{'a red car','a dry road','a gray square'}));
assert(isequal([labels{:,4}],[true false true]));
assert(isequal(size(labels{1,2}),[8 10 3]));  % the image as read, colour
assert(isequal(size(labels{3,2}),[8 10]));    % the image as read, grayscale
assert(isequal(getenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES'),'<no scripted answers left>'));

% Make sure the labeling figure was closed at the end
assert(~ishandle(figNum));

setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');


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

%% TEST case: an empty answer keeps the description from oldLabels
figNum = 20001;
titleString = sprintf('TEST case: an empty answer keeps the description from oldLabels');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
fcn_INTERNAL_closeIfOpen(figNum);

% Old labels for two of the three files
oldLabels = {...
	'a_car.png',   [], 'old car text',  true; ...
	'c_gray.png',  [], 'old gray text', true};

% Enter for a_car.png (keep old), new text for b_carNoSlip.png (no old
% label), Enter for c_gray.png (keep old). The list ends with an empty
% answer, so it is written with a trailing '|'.
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','|new road text|');

% Call the function
labels = fcn_DebugTools_imagesAddLabelsInteractive(testFolder, oldLabels, (figNum));

% Check variable types
assert(iscell(labels));

% Check variable sizes
assert(isequal(size(labels),[3 4]));

% Check variable values
assert(isequal(labels(:,3)',{'old car text','new road text','old gray text'}));
assert(isequal(getenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES'),'<no scripted answers left>'));

% Make sure the labeling figure was closed at the end
assert(~ishandle(figNum));

setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');

%% TEST case: a new answer replaces the description from oldLabels
figNum = 20002;
titleString = sprintf('TEST case: a new answer replaces the description from oldLabels');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
fcn_INTERNAL_closeIfOpen(figNum);

oldLabels = {'a_car.png', [], 'old car text', true};
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','newer car text|road|square');

% Call the function
labels = fcn_DebugTools_imagesAddLabelsInteractive(testFolder, oldLabels, (figNum));

% Check variable values
assert(isequal(labels(:,3)',{'newer car text','road','square'}));

setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');

%% TEST case: an unreadable image file is skipped with a warning
figNum = 20003;
titleString = sprintf('TEST case: an unreadable image file is skipped with a warning');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
fcn_INTERNAL_closeIfOpen(figNum);

% A file named like an image, holding text
brokenFile = fullfile(testFolder,'d_broken.png');
writelines("this is not an image", brokenFile);

setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','car|road|square');
lastwarn('');
labels = fcn_DebugTools_imagesAddLabelsInteractive(testFolder, [], (figNum)); % prints one expected warning
[warningText, ~] = lastwarn;

% Check variable values
assert(isequal(size(labels),[3 4]));
assert(~any(strcmp(labels(:,1),'d_broken.png')));
assert(contains(warningText,'d_broken.png'));

delete(brokenFile);
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');

%% TEST case: a folder with no images gives an empty 0-by-4 cell
figNum = 20004;
titleString = sprintf('TEST case: a folder with no images gives an empty 0-by-4 cell');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
fcn_INTERNAL_closeIfOpen(figNum);

emptyFolder = fullfile(testFolder,'emptySubfolder');
mkdir(emptyFolder);

% No answers are needed: no image is shown
labels = fcn_DebugTools_imagesAddLabelsInteractive(emptyFolder, [], (figNum));

% Check variable values
assert(iscell(labels));
assert(isequal(size(labels),[0 4]));
assert(~ishandle(figNum));

rmdir(emptyFolder);

%% TEST case: too few scripted answers stops with outOfResponses
figNum = 20005;
titleString = sprintf('TEST case: too few scripted answers stops with outOfResponses');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
fcn_INTERNAL_closeIfOpen(figNum);

setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','only one answer');
errorID = '';
try
	fcn_DebugTools_imagesAddLabelsInteractive(testFolder, [], (figNum));
catch ME
	errorID = ME.identifier;
end
assert(strcmp(errorID,'DebugTools:imagesAddLabelsInteractive:outOfResponses'));

% The error leaves the figure open: close it here
fcn_INTERNAL_closeIfOpen(figNum);
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');

%% TEST case: every form of FigNum gives the same labels (W026, L016)
figNum = 20006;
titleString = sprintf('TEST case: every form of FigNum gives the same labels');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','car|road|square');
expectedLabels = fcn_DebugTools_imagesAddLabelsInteractive(testFolder, [], figNum);
assert(isequal(expectedLabels(:,3), {'car';'road';'square'}));
callsToTry = {
    @() fcn_DebugTools_imagesAddLabelsInteractive(testFolder, [])                     % no option (figure 1)
    @() fcn_DebugTools_imagesAddLabelsInteractive(testFolder, [], [])                 % old positional form, empty
    @() fcn_DebugTools_imagesAddLabelsInteractive(testFolder, [], FigNum=figNum)      % Name=Value
    @() fcn_DebugTools_imagesAddLabelsInteractive(testFolder, [], 'FigNum', figNum)   % 'Name',value pair
    @() fcn_DebugTools_imagesAddLabelsInteractive(testFolder, [], "FigNum", figNum)   % "Name",value pair
    @() fcn_DebugTools_imagesAddLabelsInteractive(testFolder, [], fignum=figNum)      % any case
    @() fcn_DebugTools_imagesAddLabelsInteractive(testFolder, [], Fig=figNum)         % a short prefix of the name
    @() fcn_DebugTools_imagesAddLabelsInteractive(testFolder, [], -1)                 % fast mode, old positional form
    @() fcn_DebugTools_imagesAddLabelsInteractive(testFolder, [], FigNum=-1)          % fast mode, Name=Value
    };
for ith_call = 1:numel(callsToTry)
    setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','car|road|square');
    assert(isequal(callsToTry{ith_call}(), expectedLabels));
end
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');
fcn_INTERNAL_closeIfOpen(figNum);
fcn_INTERNAL_closeIfOpen(1);

%% TEST case: wrong calls stop with an error (W026, L016)
figNum = 20007;
titleString = sprintf('TEST case: wrong calls stop with an error');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
% Each call stops before any question is asked
% FigNum given both ways
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_imagesAddLabelsInteractive(testFolder, [], 5, FigNum=5)), ...
    'DebugTools:imagesAddLabelsInteractive:bothForms'));
% An option name with no value
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_imagesAddLabelsInteractive(testFolder, [], 'FigNum'))));
% An unknown option name
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_imagesAddLabelsInteractive(testFolder, [], Color=5))));
% Too many inputs
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_imagesAddLabelsInteractive(testFolder, [], [], 4))));
% oldLabels is still required
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_imagesAddLabelsInteractive(testFolder))));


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
fcn_INTERNAL_closeIfOpen(figNum);

setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','car|road|square');
labels = fcn_DebugTools_imagesAddLabelsInteractive(testFolder, [], ([]));

% Check variable values
assert(isequal(labels(:,3)',{'car','road','square'}));

% Make sure plot did NOT open up
assert(~ishandle(figNum));
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');

%% Basic fast mode - NO FIGURE, FAST MODE
figNum = 80002;
fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
fcn_INTERNAL_closeIfOpen(figNum);

setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','car|road|square');
labels = fcn_DebugTools_imagesAddLabelsInteractive(testFolder, [], (-1));

% Check variable values
assert(isequal(labels(:,3)',{'car','road','square'}));

% Make sure plot did NOT open up
assert(~ishandle(figNum));
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');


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

%% Clean up the made-up images
rmdir(testFolder,'s');
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');

%% MANUAL cases: a person labels real images (kept from the 2026_01_26 demos)
% Each runs only when its image folder is on this computer and a person is
% at the keyboard (no scripted list, not matlab -batch). Results are saved
% to Data/slipImages.mat, as before.

%% MANUAL case: call the function to show it operating on the 9th data set
figNum = 10901;
sourceDirectory = fullfile(pwd,'Data','imagesConvertToJPG_destination');
if isfolder(sourceDirectory) && ~batchStartupOptionUsed
	titleString = sprintf('MANUAL case: call the function to show it operating on the 9th data set');
	fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
	figure(figNum); clf;

	resultsFile = fullfile(pwd,'Data','slipImages.mat');
	if exist(resultsFile,'file')
		load(resultsFile,'labels');
		oldLabels = labels;
	else
		oldLabels = [];
	end

	% Call the function
	labels = fcn_DebugTools_imagesAddLabelsInteractive(sourceDirectory, oldLabels, (figNum));
	save(resultsFile,'labels','-v7.3');
else
	fprintf(1,'Figure %.0f: MANUAL case skipped (needs a person and the folder %s)\n',figNum, sourceDirectory);
end

%% MANUAL case: labeling new Amanda's images
figNum = 10902;
sourceDirectory = fullfile(pwd,'Data','imagesConvertToJPG_destination','New');
if isfolder(sourceDirectory) && ~batchStartupOptionUsed
	titleString = sprintf('MANUAL case: labeling new Amandas images');
	fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
	figure(figNum); clf;

	resultsFile = fullfile(pwd,'Data','slipImages.mat');
	if exist(resultsFile,'file')
		load(resultsFile,'labels');
		oldLabels = labels;
	else
		oldLabels = [];
	end

	% Call the function
	labelsNew = fcn_DebugTools_imagesAddLabelsInteractive(sourceDirectory, oldLabels, (figNum));
	save(resultsFile,'labelsNew','-v7.3');
else
	fprintf(1,'Figure %.0f: MANUAL case skipped (needs a person and the folder %s)\n',figNum, sourceDirectory);
end

%% Fail conditions
if 1==0
	%% A folder that does not exist
	fcn_DebugTools_imagesAddLabelsInteractive(fullfile(tempdir,'noSuchFolder_DebugTools'), [], ([]));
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

%% fcn_INTERNAL_makeImages
function fcn_INTERNAL_makeImages(testFolder)
% Makes a fresh folder of three small images (8 rows, 10 columns)
if isfolder(testFolder)
	rmdir(testFolder,'s');
end
mkdir(testFolder);

colourImage = zeros(8,10,3,'uint8');
colourImage(:,:,1) = 200; % red
imwrite(colourImage, fullfile(testFolder,'a_car.png'));

roadImage = zeros(8,10,3,'uint8') + 90;
imwrite(roadImage, fullfile(testFolder,'b_carNoSlip.png'));

grayImage = uint8(repmat(0:25:225,8,1)); % 8-by-10, one channel
imwrite(grayImage, fullfile(testFolder,'c_gray.png'));
end % Ends fcn_INTERNAL_makeImages

%% fcn_INTERNAL_closeIfOpen
function fcn_INTERNAL_closeIfOpen(figNum)
% Closes a figure by number if it is open, without showing it first
if ishandle(figNum)
	close(figNum);
end
end % Ends fcn_INTERNAL_closeIfOpen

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
