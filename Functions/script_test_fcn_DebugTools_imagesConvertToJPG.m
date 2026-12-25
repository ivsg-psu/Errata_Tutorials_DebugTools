% script_test_fcn_DebugTools_imagesConvertToJPG.m
% tests fcn_DebugTools_imagesConvertToJPG.m
%
% IVSG template: test script v1.0 (2026-11-29)

% REVISION HISTORY:
%
% 2026_01_26 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_DebugTools_imagesConvertToJPG
%   % Wrote the code originally, using breakDataIntoLaps as starter
%
% 2026_12_04 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_imagesConvertToJPG
%   % * The test failed on any computer without the image folders in
%   %   Data (not in the repo). The two DEMO cases now run only when
%   %   their folder exists, and say so when skipped (W015)
%   % * New TEST and FAST cases make their own small images (color,
%   %   gray, indexed, transparent, plus a text file that is not an
%   %   image) in a temporary folder, check the JPG files made, then
%   %   remove the temporary folder
%   % * TEST 20003 guards B005 (a destination folder that does not exist
%   %   yet is created, with input checks on)
%   % * Removed commented-out asserts left from the breakDataIntoLaps
%   %   starter
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_imagesConvertToJPG
%   % * TESTs 20004-20005 (W026, L016): FigNum in every form gives the
%   %   % same JPGs; wrong calls write nothing
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_imagesConvertToJPG (W027 e)
%   % * Added the "IVSG template: test script v1.0" line, as in the
%   %   % template's example files. No change to the code

% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Every section now sets the variables it uses, so it also passes when the
%   % release check runs it on its own (W077). No check changed

% TO-DO:
%
% 2026_01_26 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)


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

%% DEMO case: convert the images in Data\imagesConvertToJPG_source
% The image folder is not part of the repo: this demo runs only on a
% computer that has it
figNum = 10001;
titleString = sprintf('DEMO case: convert the images in Data\\imagesConvertToJPG_source');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

sourceDirectory = fullfile(pwd,'Data','imagesConvertToJPG_source');
destinationDirectory = fullfile(pwd,'Data','imagesConvertToJPG_destination');
imageSize = [256 256];

if isfolder(sourceDirectory)
	figure(figNum); clf;

	% Call the function
	fcn_DebugTools_imagesConvertToJPG(sourceDirectory, destinationDirectory, imageSize, (figNum))

	sgtitle(titleString, 'Interpreter','none');

	% Make sure plot opened up
	assert(isequal(get(gcf,'Number'),figNum));
else
	fprintf(1,'\tSkipped: no folder %s on this computer\n', sourceDirectory);
end

%% DEMO case: converting all of Amandas additions
% The image folder is not part of the repo: this demo runs only on a
% computer that has it
figNum = 10002;
titleString = sprintf('DEMO case: converting all of Amandas additions');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

sourceDirectory = fullfile(pwd,'Data','imagesConvertToJPG_source','New');
destinationDirectory = fullfile(pwd,'Data','imagesConvertToJPG_destination','New');
imageSize = [256 256];

if isfolder(sourceDirectory)
	figure(figNum); clf;

	% Call the function
	fcn_DebugTools_imagesConvertToJPG(sourceDirectory, destinationDirectory, imageSize, (figNum))

	sgtitle(titleString, 'Interpreter','none');

	% Make sure plot opened up
	assert(isequal(get(gcf,'Number'),figNum));
else
	fprintf(1,'\tSkipped: no folder %s on this computer\n', sourceDirectory);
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

%% TEST case: every kind of image becomes a JPG of the size asked for
figNum = 20001;
titleString = sprintf('TEST case: every kind of image becomes a JPG of the size asked for');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

[sourceDirectory, imageNames] = fcn_INTERNAL_makeTestImages;
destinationDirectory = fullfile(fileparts(sourceDirectory),'destination');
mkdir(destinationDirectory);
imageSize = 32; % a scalar means 32 x 32

% Call the function
fcn_DebugTools_imagesConvertToJPG(sourceDirectory, destinationDirectory, imageSize, (figNum))

% One JPG per image, of the size asked for, in color; the text file is
% skipped
for ith_image = 1:length(imageNames)
	jpgFile = fullfile(destinationDirectory, [imageNames{ith_image} '.jpg']);
	assert(isfile(jpgFile), 'Missing: %s', jpgFile);
	jpgImage = imread(jpgFile);
	assert(isequal(size(jpgImage), [32 32 3]));
end
assert(~isfile(fullfile(destinationDirectory,'notAnImage.jpg')));
assert(isequal(length(dir(fullfile(destinationDirectory,'*.jpg'))), length(imageNames)));

% A transparent area becomes white (the image's left half is see-through)
jpgImage = imread(fullfile(destinationDirectory,'transparentPNG.jpg'));
assert(all(jpgImage(16,4,:) > 240, 'all'));

% Make sure plot opened up
assert(isequal(get(gcf,'Number'),figNum));

fcn_INTERNAL_removeTestFolder(sourceDirectory);

%% TEST case: a [rows cols] size gives that shape
figNum = 20002;
titleString = sprintf('TEST case: a [rows cols] size gives that shape');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

[sourceDirectory, imageNames] = fcn_INTERNAL_makeTestImages;
destinationDirectory = fullfile(fileparts(sourceDirectory),'destination');
imageSize = [20 30];

% Call the function
fcn_DebugTools_imagesConvertToJPG(sourceDirectory, destinationDirectory, imageSize, ([]))

jpgImage = imread(fullfile(destinationDirectory, [imageNames{1} '.jpg']));
assert(isequal(size(jpgImage), [20 30 3]));

% Make sure no plot was made
assert(isempty(findobj(groot,'Type','figure','Number',figNum)));

fcn_INTERNAL_removeTestFolder(sourceDirectory);

%% TEST case: a destination folder that does not exist yet is created (B005)
figNum = 20003;
titleString = sprintf('TEST case: a destination folder that does not exist yet is created (B005)');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% Input checks on, as by default (B005 happened only with checks on)
previousCheckFlag = getenv('MATLABFLAG_DEBUGTOOLS_FLAG_CHECK_INPUTS');
previousDebugFlag = getenv('MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG');
setenv('MATLABFLAG_DEBUGTOOLS_FLAG_CHECK_INPUTS','1');
setenv('MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG','0');

[sourceDirectory, imageNames] = fcn_INTERNAL_makeTestImages;
destinationDirectory = fullfile(fileparts(sourceDirectory),'not','made','yet');
assert(~isfolder(destinationDirectory));

% Call the function
fcn_DebugTools_imagesConvertToJPG(sourceDirectory, destinationDirectory, 16, ([]))

assert(isfolder(destinationDirectory));
assert(isfile(fullfile(destinationDirectory, [imageNames{1} '.jpg'])));

setenv('MATLABFLAG_DEBUGTOOLS_FLAG_CHECK_INPUTS',previousCheckFlag);
setenv('MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG',previousDebugFlag);
fcn_INTERNAL_removeTestFolder(sourceDirectory);

%% TEST case: every form of FigNum gives the same JPGs (W026, L016)
figNum = 20004;
titleString = sprintf('TEST case: every form of FigNum gives the same JPGs');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% Only forms with no figure ([] or -1), so no window opens; each call
% writes to its own destination folder
[sourceDirectory, imageNames] = fcn_INTERNAL_makeTestImages;
testRoot = fileparts(sourceDirectory);
callsToTry = {
    @(destinationDirectory) fcn_DebugTools_imagesConvertToJPG(sourceDirectory, destinationDirectory, 16)               % no option
    @(destinationDirectory) fcn_DebugTools_imagesConvertToJPG(sourceDirectory, destinationDirectory, 16, [])           % old positional form, empty
    @(destinationDirectory) fcn_DebugTools_imagesConvertToJPG(sourceDirectory, destinationDirectory, 16, FigNum=[])    % Name=Value, empty
    @(destinationDirectory) fcn_DebugTools_imagesConvertToJPG(sourceDirectory, destinationDirectory, 16, 'FigNum', []) % 'Name',value pair
    @(destinationDirectory) fcn_DebugTools_imagesConvertToJPG(sourceDirectory, destinationDirectory, 16, "FigNum", []) % "Name",value pair
    @(destinationDirectory) fcn_DebugTools_imagesConvertToJPG(sourceDirectory, destinationDirectory, 16, fignum=[])    % any case
    @(destinationDirectory) fcn_DebugTools_imagesConvertToJPG(sourceDirectory, destinationDirectory, 16, Fig=[])       % a short prefix of the name
    @(destinationDirectory) fcn_DebugTools_imagesConvertToJPG(sourceDirectory, destinationDirectory, 16, -1)           % fast mode, old positional form
    @(destinationDirectory) fcn_DebugTools_imagesConvertToJPG(sourceDirectory, destinationDirectory, 16, FigNum=-1)    % fast mode, Name=Value
    };
for ith_call = 1:numel(callsToTry)
    destinationDirectory = fullfile(testRoot, sprintf('forms_%02d', ith_call));
    callsToTry{ith_call}(destinationDirectory);
    for ith_image = 1:numel(imageNames)
        thisJPG = fullfile(destinationDirectory, [imageNames{ith_image} '.jpg']);
        assert(isfile(thisJPG));
        thisInfo = imfinfo(thisJPG);
        assert(thisInfo.Width==16 && thisInfo.Height==16);
    end
end
fcn_INTERNAL_removeTestFolder(sourceDirectory);

%% TEST case: wrong calls stop with an error (W026, L016)
figNum = 20005;
titleString = sprintf('TEST case: wrong calls stop with an error');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
sourceDirectory = fcn_INTERNAL_makeTestImages;
destinationDirectory = fullfile(fileparts(sourceDirectory), 'wrongCalls');
% FigNum given both ways
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_imagesConvertToJPG(sourceDirectory, destinationDirectory, 16, 5, FigNum=5)), ...
    'DebugTools:imagesConvertToJPG:bothForms'));
% An option name with no value
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_imagesConvertToJPG(sourceDirectory, destinationDirectory, 16, 'FigNum'))));
% An unknown option name
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_imagesConvertToJPG(sourceDirectory, destinationDirectory, 16, Color=5))));
% Too many inputs
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_imagesConvertToJPG(sourceDirectory, destinationDirectory, 16, [], 4))));
% None of them wrote anything
assert(~isfolder(destinationDirectory));
fcn_INTERNAL_removeTestFolder(sourceDirectory);


%% Fast Mode Tests
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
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
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Figures start with 8

close all;
fprintf(1,'Figure: 8XXXXXX: FAST mode cases\n');

%% Basic example - NO FIGURE
figNum = 80001;
fprintf(1,'Figure: %.0f: FAST mode, empty figNum\n',figNum);
figure(figNum); close(figNum);

[sourceDirectory, imageNames] = fcn_INTERNAL_makeTestImages;
destinationDirectory = fullfile(fileparts(sourceDirectory),'destination');

fcn_DebugTools_imagesConvertToJPG(sourceDirectory, destinationDirectory, 16, ([]));

assert(isequal(length(dir(fullfile(destinationDirectory,'*.jpg'))), length(imageNames)));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

fcn_INTERNAL_removeTestFolder(sourceDirectory);

%% Basic fast mode - NO FIGURE, FAST MODE
figNum = 80002;
fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
figure(figNum); close(figNum);

[sourceDirectory, imageNames] = fcn_INTERNAL_makeTestImages;
destinationDirectory = fullfile(fileparts(sourceDirectory),'destination');
mkdir(destinationDirectory); % fast mode skips input checks

fcn_DebugTools_imagesConvertToJPG(sourceDirectory, destinationDirectory, 16, (-1));

assert(isequal(length(dir(fullfile(destinationDirectory,'*.jpg'))), length(imageNames)));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

fcn_INTERNAL_removeTestFolder(sourceDirectory);


%% BUG cases
%  ____  _    _  _____
% |  _ \| |  | |/ ____|
% | |_) | |  | | |  __    ___ __ _ ___  ___  ___
% |  _ <| |  | | | |_ |  / __/ _` / __|/ _ \/ __|
% | |_) | |__| | |__| | | (_| (_| \__ \  __/\__ \
% |____/ \____/ \_____|  \___\__,_|___/\___||___/
%
% See: http://patorjk.com/software/taag/#p=display&v=0&f=Big&t=BUG%20cases
%
% All bug case figures start with the number 9

% (B005 is guarded by TEST case 20003)

%% Fail conditions
if 1==0
	%% Source folder does not exist
	fcn_DebugTools_imagesConvertToJPG(fullfile(tempdir,'noSuchFolder_12345'), tempdir, 16, ([]));

	%% Bad image size (three numbers)
	fcn_DebugTools_imagesConvertToJPG(tempdir, tempdir, [1 2 3], ([]));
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
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% fcn_INTERNAL_makeTestImages
function [sourceDirectory, imageNames] = fcn_INTERNAL_makeTestImages
% Makes a new temporary folder holding one image of each kind the
% function handles, plus a text file that is not an image. Returns the
% source folder (inside <tempdir>\<unique name>\source) and the image
% names without extension.
[~, uniqueName] = fileparts(tempname);
testRoot = fullfile(tempdir, ['DebugTools_imagesConvertToJPG_' uniqueName]);
sourceDirectory = fullfile(testRoot,'source');
mkdir(sourceDirectory);

% A color image, 40 rows by 60 columns
colorImage = zeros(40,60,3,'uint8');
colorImage(:,:,1) = repmat(uint8(linspace(0,255,60)),40,1);
colorImage(:,:,2) = 128;
imwrite(colorImage, fullfile(sourceDirectory,'colorPNG.png'));

% A gray image
grayImage = repmat(uint8(linspace(0,255,50))',1,30);
imwrite(grayImage, fullfile(sourceDirectory,'grayBMP.bmp'));

% An indexed image (a color map), saved as GIF
[indexedImage, colorMap] = rgb2ind(colorImage, 8, 'nodither');
imwrite(indexedImage, colorMap, fullfile(sourceDirectory,'indexedGIF.gif'));

% A transparent image: the left half is see-through
alphaChannel = ones(40,60);
alphaChannel(:,1:30) = 0;
imwrite(colorImage, fullfile(sourceDirectory,'transparentPNG.png'), 'Alpha', alphaChannel);

% A text file, which is not an image and must be skipped
fid = fopen(fullfile(sourceDirectory,'notAnImage.txt'),'w');
fprintf(fid,'This is not an image.\n');
fclose(fid);

imageNames = {'colorPNG','grayBMP','indexedGIF','transparentPNG'};
end % Ends fcn_INTERNAL_makeTestImages

%% fcn_INTERNAL_removeTestFolder
function fcn_INTERNAL_removeTestFolder(sourceDirectory)
% Removes the temporary folder made by fcn_INTERNAL_makeTestImages (the
% parent of the source folder). Only folders inside tempdir with the
% test's own name are removed.
testRoot = fileparts(sourceDirectory);
[~, testRootName] = fileparts(testRoot);
if startsWith(testRoot, tempdir) && startsWith(testRootName, 'DebugTools_imagesConvertToJPG_')
	rmdir(testRoot, 's');
end
end % Ends fcn_INTERNAL_removeTestFolder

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
