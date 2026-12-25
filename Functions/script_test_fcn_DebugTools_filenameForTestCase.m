% script_test_fcn_DebugTools_filenameForTestCase.m
% This is a script to exercise the function: fcn_DebugTools_filenameForTestCase
% This function was written on 2021_12_12 by S. Brennan
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: test script v1.0 (2026-11-29)


% REVISION HISTORY:
% 
% 2025_12_18 - S. Brennan
% - first write of the function using
%   % script_test_fcn_DebugTools_debug+PrintStringToNCharacters as a starter
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_filenameForTestCase
%   % * TESTs 20001-20002 (W026, L016): NdigitsInCount,
%   %   % FileExtensionString and FID in every form give the same name;
%   %   % FID=1 prints and no FID prints nothing; wrong calls
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_filenameForTestCase (W027 e)
%   % * Added the "IVSG template: test script v1.0" line, as in the
%   %   % template's example files. No change to the code
%
% 2026_12_11 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_filenameForTestCase (W039, Q128)
%   % * Two outputs that were never used are taken as ~, clearing Code
%   %   % Analyzer messages. No change to the checks

% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Every section now sets the variables it uses, so it also passes when the
%   % release check runs it on its own (W077). No check changed

% TO-DO:
% 2025_12_18 by Sean Brennan, sbrennan@psu.edu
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
titleString = sprintf('DEMO case: basic call with default inputs');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);


% Prep a folder for testing
testFolderNameString = 'Testing_FilenameForTestCase';
if exist(testFolderNameString,'dir')
    [SUCCESS,~,~] = rmdir(testFolderNameString,'s');
    if ~SUCCESS
        error('Unable to remove Testing_FilenameForTestCase directory');
    end
end
[SUCCESS,~,~] = mkdir(fullfile(pwd,testFolderNameString));
if ~SUCCESS
    error('Unable to create Testing_FilenameForTestCase directory');
end

% Fill in inputs
directoryToCheck = fullfile(pwd,testFolderNameString);
filePrefixString = 'Example_filenameForTestCase_Case9';
NdigitsInCount = [];
fileExtensionString = [];
fid = [];


% Call function
[fileName, flagSuccessful] = fcn_DebugTools_filenameForTestCase( directoryToCheck, filePrefixString, ...
         (NdigitsInCount), (fileExtensionString), (fid));

% sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(ischar(fileName));
assert(islogical(flagSuccessful));

% Check variable sizes
assert(size(fileName,1)==1);
assert(size(fileName,2)>3);
assert(size(flagSuccessful,1)==1);
assert(size(flagSuccessful,1)==1);

% Check variable values
assert(flagSuccessful);
assert(contains(fileName,filePrefixString));
assert(contains(fileName,'.mat'));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

% Clean up folder at end
if exist(testFolderNameString,'dir')
    [SUCCESS,~,~] = rmdir(testFolderNameString,'s');
    if ~SUCCESS
        error('Unable to remove Testing_FilenameForTestCase directory');
    end
end

%% DEMO case: basic call with 1 characters, filling up options
figNum = 10002;
titleString = sprintf('DEMO case: basic call with 1 characters, filling up options');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);


% Prep a folder for testing
testFolderNameString = 'Testing_FilenameForTestCase';
if exist(testFolderNameString,'dir')
    [SUCCESS,~,~] = rmdir(testFolderNameString,'s');
    if ~SUCCESS
        error('Unable to remove Testing_FilenameForTestCase directory');
    end
end
[SUCCESS,~,~] = mkdir(fullfile(pwd,testFolderNameString));
if ~SUCCESS
    error('Unable to create Testing_FilenameForTestCase directory');
end

% Fill in inputs
directoryToCheck = fullfile(pwd,testFolderNameString);
filePrefixString = 'Example_filenameForTestCase_Case9';
NdigitsInCount = 1;
fileExtensionString = [];
fid = [];

% FIRST 9 CALLS - successful
for ith_call = 1:9
    [fileName, flagSuccessful] = fcn_DebugTools_filenameForTestCase( directoryToCheck, filePrefixString, ...
        (NdigitsInCount), (fileExtensionString), (fid));
    assert(flagSuccessful);

    [flagSuccessful,~] = fcn_DebugTools_fileTouch(fileName, (fid));
    assert(flagSuccessful);

end


% 10th CALL - NOT successful because 10 takes up 2 digits
[~, flagSuccessful] = fcn_DebugTools_filenameForTestCase( directoryToCheck, filePrefixString, ...
         (NdigitsInCount), (fileExtensionString), (fid));
assert(~flagSuccessful);


% % sgtitle(titleString, 'Interpreter','none');
% 
% % Check variable types
% assert(ischar(fileName));
% assert(islogical(flagSuccessful));
% 
% % Check variable sizes
% assert(size(fileName,1)==1);
% assert(size(fileName,2)>3);
% assert(size(flagSuccessful,1)==1);
% assert(size(flagSuccessful,1)==1);
% 
% % Check variable values
% assert(flagSuccessful);
% assert(contains(fileName,filePrefixString));
% assert(contains(fileName,'.mat'));
% 
% % Make sure plot did NOT open up
% figHandles = get(groot, 'Children');
% assert(~any(figHandles==figNum));

% Clean up folder at end
if exist(testFolderNameString,'dir')
    [SUCCESS,~,~] = rmdir(testFolderNameString,'s');
    if ~SUCCESS
        error('Unable to remove Testing_FilenameForTestCase directory');
    end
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

%% TEST case: every form of the options gives the same name (W026, L016)
figNum = 20001;
titleString = sprintf('TEST case: every form of the options gives the same name');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% Prep a folder for testing, with one file already there (number 01)
testFolderNameString = 'Testing_FilenameForTestCase';
if exist(testFolderNameString,'dir')
    [SUCCESS,~,~] = rmdir(testFolderNameString,'s');
    if ~SUCCESS
        error('Unable to remove Testing_FilenameForTestCase directory');
    end
end
[SUCCESS,~,~] = mkdir(fullfile(pwd,testFolderNameString));
if ~SUCCESS
    error('Unable to create Testing_FilenameForTestCase directory');
end
directoryToCheck = fullfile(pwd,testFolderNameString);
filePrefixString = 'Example_Case';
fcn_DebugTools_fileTouch(fullfile(directoryToCheck,'Example_Case01.txt'), -1);

% With 2 digits and '.txt', number 01 is used, so every form must give 02
expectedName = fullfile(directoryToCheck,'Example_Case02.txt');
callsToTry = {
    @() fcn_DebugTools_filenameForTestCase(directoryToCheck, filePrefixString, 2, '.txt')                                   % old positional form
    @() fcn_DebugTools_filenameForTestCase(directoryToCheck, filePrefixString, 2, '.txt', [])                               % old positional form, empty FID
    @() fcn_DebugTools_filenameForTestCase(directoryToCheck, filePrefixString, NdigitsInCount=2, FileExtensionString='.txt') % Name=Value
    @() fcn_DebugTools_filenameForTestCase(directoryToCheck, filePrefixString, FileExtensionString='.txt', NdigitsInCount=2) % Name=Value in any order
    @() fcn_DebugTools_filenameForTestCase(directoryToCheck, filePrefixString, 'NdigitsInCount', 2, 'FileExtensionString', '.txt') % 'Name',value pairs
    @() fcn_DebugTools_filenameForTestCase(directoryToCheck, filePrefixString, "NdigitsInCount", 2, "FileExtensionString", ".txt") % "Name",value pairs
    @() fcn_DebugTools_filenameForTestCase(directoryToCheck, filePrefixString, ndigitsincount=2, fileextensionstring='.txt') % any case
    @() fcn_DebugTools_filenameForTestCase(directoryToCheck, filePrefixString, Ndig=2, FileExt='.txt')                       % a short prefix of the name
    @() fcn_DebugTools_filenameForTestCase(directoryToCheck, filePrefixString, 2, FileExtensionString='.txt')               % positional digits, Name=Value extension
    @() fcn_DebugTools_filenameForTestCase(directoryToCheck, filePrefixString, 2, '.txt', -1)                               % fast mode, old positional form
    @() fcn_DebugTools_filenameForTestCase(directoryToCheck, filePrefixString, NdigitsInCount=2, FileExtensionString='.txt', FID=-1) % fast mode, Name=Value
    };
for ith_call = 1:numel(callsToTry)
    [fileName, flagSuccessful] = callsToTry{ith_call}();
    assert(flagSuccessful);
    assert(strcmp(fileName, expectedName));
end

% With no options, the defaults (4 digits, '.mat') are used in every form
expectedDefault = fullfile(directoryToCheck,'Example_Case0001.mat');
assert(strcmp(fcn_DebugTools_filenameForTestCase(directoryToCheck, filePrefixString), expectedDefault));
assert(strcmp(fcn_DebugTools_filenameForTestCase(directoryToCheck, filePrefixString, [], [], []), expectedDefault));
assert(strcmp(fcn_DebugTools_filenameForTestCase(directoryToCheck, filePrefixString, NdigitsInCount=[], FileExtensionString=[], FID=[]), expectedDefault));

% FID=1 prints the result, in both forms
printedOld = evalc('fcn_DebugTools_filenameForTestCase(directoryToCheck, filePrefixString, [], [], 1);');
printedNew = evalc('fcn_DebugTools_filenameForTestCase(directoryToCheck, filePrefixString, FID=1);');
assert(contains(printedOld,'Example_Case0001.mat') && strcmp(printedOld, printedNew));
% No FID prints nothing
printedNone = evalc('fcn_DebugTools_filenameForTestCase(directoryToCheck, filePrefixString);');
assert(isempty(printedNone));

%% TEST case: wrong calls stop with an error (W026, L016)
figNum = 20002;
titleString = sprintf('TEST case: wrong calls stop with an error');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

testFolderNameString = 'Testing_FilenameForTestCase';
if ~isfolder(testFolderNameString)
    mkdir(testFolderNameString);
end
directoryToCheck = fullfile(pwd,testFolderNameString);
filePrefixString = 'Example_Case';

% Each input given both ways
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_filenameForTestCase(directoryToCheck, filePrefixString, 2, NdigitsInCount=2)), ...
    'DebugTools:filenameForTestCase:bothForms'));
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_filenameForTestCase(directoryToCheck, filePrefixString, 2, '.txt', FileExtensionString='.txt')), ...
    'DebugTools:filenameForTestCase:bothForms'));
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_filenameForTestCase(directoryToCheck, filePrefixString, 2, '.txt', 1, FID=1)), ...
    'DebugTools:filenameForTestCase:bothForms'));
% An option name with no value (lands in the numeric digits slot)
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_filenameForTestCase(directoryToCheck, filePrefixString, 'FID'))));
% An unknown option name
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_filenameForTestCase(directoryToCheck, filePrefixString, Color=5))));
% Too many inputs
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_filenameForTestCase(directoryToCheck, filePrefixString, 2, '.txt', [], 6))));
% A digit count that is not a positive integer (checked in either form)
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_filenameForTestCase(directoryToCheck, filePrefixString, NdigitsInCount=0))));
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_filenameForTestCase(directoryToCheck, filePrefixString, 1.5))));

% Clean up folder at end
if exist(testFolderNameString,'dir')
    [SUCCESS,~,~] = rmdir(testFolderNameString,'s');
    if ~SUCCESS
        error('Unable to remove Testing_FilenameForTestCase directory');
    end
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
figure(figNum); close(figNum);

% Prep a folder for testing
testFolderNameString = 'Testing_FilenameForTestCase';
if exist(testFolderNameString,'dir')
    [SUCCESS,~,~] = rmdir(testFolderNameString,'s');
    if ~SUCCESS
        error('Unable to remove Testing_FilenameForTestCase directory');
    end
end
[SUCCESS,~,~] = mkdir(fullfile(pwd,testFolderNameString));
if ~SUCCESS
    error('Unable to create Testing_FilenameForTestCase directory');
end

% Fill in inputs
directoryToCheck = fullfile(pwd,testFolderNameString);
filePrefixString = 'Example_filenameForTestCase_Case9';
NdigitsInCount = [];
fileExtensionString = [];


% Call function
[fileName, flagSuccessful] = fcn_DebugTools_filenameForTestCase( directoryToCheck, filePrefixString, ...
         (NdigitsInCount), (fileExtensionString), ([]));

% sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(ischar(fileName));
assert(islogical(flagSuccessful));

% Check variable sizes
assert(size(fileName,1)==1);
assert(size(fileName,2)>3);
assert(size(flagSuccessful,1)==1);
assert(size(flagSuccessful,1)==1);

% Check variable values
assert(flagSuccessful);
assert(contains(fileName,filePrefixString));
assert(contains(fileName,'.mat'));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

% Clean up folder at end
if exist(testFolderNameString,'dir')
    [SUCCESS,~,~] = rmdir(testFolderNameString,'s');
    if ~SUCCESS
        error('Unable to remove Testing_FilenameForTestCase directory');
    end
end


%% Basic fast mode - NO FIGURE, FAST MODE
figNum = 80002;
fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
figure(figNum); close(figNum);

% Prep a folder for testing
testFolderNameString = 'Testing_FilenameForTestCase';
if exist(testFolderNameString,'dir')
    [SUCCESS,~,~] = rmdir(testFolderNameString,'s');
    if ~SUCCESS
        error('Unable to remove Testing_FilenameForTestCase directory');
    end
end
[SUCCESS,~,~] = mkdir(fullfile(pwd,testFolderNameString));
if ~SUCCESS
    error('Unable to create Testing_FilenameForTestCase directory');
end

% Fill in inputs
directoryToCheck = fullfile(pwd,testFolderNameString);
filePrefixString = 'Example_filenameForTestCase_Case9';
NdigitsInCount = [];
fileExtensionString = [];


% Call function
[fileName, flagSuccessful] = fcn_DebugTools_filenameForTestCase( directoryToCheck, filePrefixString, ...
         (NdigitsInCount), (fileExtensionString), (-1));

% sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(ischar(fileName));
assert(islogical(flagSuccessful));

% Check variable sizes
assert(size(fileName,1)==1);
assert(size(fileName,2)>3);
assert(size(flagSuccessful,1)==1);
assert(size(flagSuccessful,1)==1);

% Check variable values
assert(flagSuccessful);
assert(contains(fileName,filePrefixString));
assert(contains(fileName,'.mat'));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

% Clean up folder at end
if exist(testFolderNameString,'dir')
    [SUCCESS,~,~] = rmdir(testFolderNameString,'s');
    if ~SUCCESS
        error('Unable to remove Testing_FilenameForTestCase directory');
    end
end

%% Compare speeds of pre-calculation versus post-calculation versus a fast variant
figNum = 80003;
fprintf(1,'Figure: %.0f: FAST mode comparisons\n',figNum);
figure(figNum);
close(figNum);

% Prep a folder for testing
testFolderNameString = 'Testing_FilenameForTestCase';
if exist(testFolderNameString,'dir')
    [SUCCESS,~,~] = rmdir(testFolderNameString,'s');
    if ~SUCCESS
        error('Unable to remove Testing_FilenameForTestCase directory');
    end
end
[SUCCESS,~,~] = mkdir(fullfile(pwd,testFolderNameString));
if ~SUCCESS
    error('Unable to create Testing_FilenameForTestCase directory');
end

% Fill in inputs
directoryToCheck = fullfile(pwd,testFolderNameString);
filePrefixString = 'Example_filenameForTestCase_Case9';
NdigitsInCount = [];
fileExtensionString = [];


Niterations = 10;

% Do calculation without pre-calculation
tic;
for ith_test = 1:Niterations
    % Call function
    [fileName, flagSuccessful] = fcn_DebugTools_filenameForTestCase( directoryToCheck, filePrefixString, ...
        (NdigitsInCount), (fileExtensionString), ([]));
end
slow_method = toc;

% Do calculation with pre-calculation, FAST_MODE on
tic;
for ith_test = 1:Niterations
    % Call the function
    [fileName, flagSuccessful] = fcn_DebugTools_filenameForTestCase( directoryToCheck, filePrefixString, ...
        (NdigitsInCount), (fileExtensionString), (-1));
end
fast_method = toc;


% Clean up folder at end
if exist(testFolderNameString,'dir')
    [SUCCESS,~,~] = rmdir(testFolderNameString,'s');
    if ~SUCCESS
        error('Unable to remove Testing_FilenameForTestCase directory');
    end
end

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
