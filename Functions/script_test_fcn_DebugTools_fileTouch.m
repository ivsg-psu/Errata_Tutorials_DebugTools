% script_test_fcn_DebugTools_fileTouch.m
% This is a script to exercise the function: fcn_DebugTools_fileTouch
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
% 2026_12_07 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - New TESTs 20001-20002 (B011): touching a new and an existing file in a
%   % folder whose path has spaces, two spaces in a row, '&' and an
%   % apostrophe; checks the result and that the file's date moved forward.
%   % They work in a folder of their own under tempdir and remove it after
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_fileTouch
%   % * TESTs 20003-20004 (W026, L016): FID in every form touches the file;
%   %   % FID=1 prints and no FID prints nothing; wrong calls
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_fileTouch (W027 e)
%   % * Added the "IVSG template: test script v1.0" line, as in the
%   %   % template's example files. No change to the code

% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Every section now sets the variables it uses, so it also passes when the
%   % release check runs it on its own (W077). TEST 20004 also checks that
%   % no wrong call makes the file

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

%% DEMO case: basic call with default inputs to touch non-existant file
figNum = 10001;
titleString = sprintf('DEMO case: basic call with default inputs to touch non-existant file');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% Fill in inputs
fileNameString = fullfile(pwd,'Data','testfile_fileTouch.txt');
fid = [];

% Delete the file, if it exists
if exist(fileNameString,'file')
    delete(fileNameString);
end

% Call function
[flagSuccessful,cmdout] = fcn_DebugTools_fileTouch(fileNameString, (fid));

% sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(islogical(flagSuccessful));
assert(ischar(cmdout));

% Check variable sizes
assert(size(flagSuccessful,1)==1);
assert(size(flagSuccessful,1)==1);
assert(size(cmdout,1)>=0);
assert(size(cmdout,2)>=0);

% Check variable values
assert(flagSuccessful);
assert(isempty(cmdout));
assert(exist(fileNameString,'file'))

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

% Delete the file, if it exists
if exist(fileNameString,'file')
    delete(fileNameString);
end

%% DEMO case: basic call with default inputs to touch existing file
figNum = 10002;
titleString = sprintf('DEMO case: basic call with default inputs to touch existing file');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% Fill in inputs
fileNameString = fullfile(pwd,'Data','testfile_fileTouch.txt');
fid = [];

% Create the file, if it does not exist
if ~exist(fileNameString,'file')
    fcn_DebugTools_fileTouch(fileNameString, (-1));
end
assert(exist(fileNameString,'file'))

fileInfoBefore = dir(fileNameString);
fileDateBefore = fileInfoBefore.datenum;

pause(2); % Wait 2 seconds for the date to change

% Call function
[flagSuccessful,cmdout] = fcn_DebugTools_fileTouch(fileNameString, (fid));

% sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(islogical(flagSuccessful));
assert(ischar(cmdout));

% Check variable sizes
assert(size(flagSuccessful,1)==1);
assert(size(flagSuccessful,1)==1);
assert(size(cmdout,1)>=0);
assert(size(cmdout,2)>=0);

% Check variable values
assert(flagSuccessful);
assert(exist(fileNameString,'file'))
fileInfoAfter = dir(fileNameString);
fileDateAfter = fileInfoAfter.datenum;
assert(~isequal(fileDateBefore,fileDateAfter));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

% Delete the file, if it exists
if exist(fileNameString,'file')
    delete(fileNameString);
end

%% DEMO case: basic call being verbose
figNum = 10003;
titleString = sprintf('DEMO case: basic call being verbose');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% Fill in inputs
fileNameString = fullfile(pwd,'Data','testfile_fileTouch.txt');
fid = 1;

% Delete the file, if it exists
if exist(fileNameString,'file')
    delete(fileNameString);
end

% Call function
[flagSuccessful,cmdout] = fcn_DebugTools_fileTouch(fileNameString, (fid));

% sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(islogical(flagSuccessful));
assert(ischar(cmdout));

% Check variable sizes
assert(size(flagSuccessful,1)==1);
assert(size(flagSuccessful,1)==1);
assert(size(cmdout,1)>=0);
assert(size(cmdout,2)>=0);

% Check variable values
assert(flagSuccessful);
assert(isempty(cmdout));
assert(exist(fileNameString,'file'))

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

% Delete the file, if it exists
if exist(fileNameString,'file')
    delete(fileNameString);
end

%% DEMO case: basic call being verbose, with failure
figNum = 10004;
titleString = sprintf('DEMO case: basic call being verbose, with failure');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% Fill in inputs
fileNameString = fullfile(pwd,'FolderThatDoesNotExist','testfile_fileTouch.txt');
fid = 1;

% Delete the file, if it exists
if exist(fileNameString,'file')
    error('File should not exist');
end

% Call function
[flagSuccessful,cmdout] = fcn_DebugTools_fileTouch(fileNameString, (fid));

% sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(islogical(flagSuccessful));
assert(ischar(cmdout));

% Check variable sizes
assert(size(flagSuccessful,1)==1);
assert(size(flagSuccessful,1)==1);
assert(size(cmdout,1)>=0);
assert(size(cmdout,2)>=0);

% Check variable values
assert(~flagSuccessful);
assert(~isempty(cmdout));
assert(~exist(fileNameString,'file'))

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

%% TEST case: a new file in a folder whose path has spaces, '&' and an apostrophe
figNum = 20001;
titleString = sprintf('TEST case: a new file in a folder whose path has spaces, ''&'' and an apostrophe');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% A folder of this test's own, with the characters that need quoting on a
% command line: a space, two spaces in a row, '&' and an apostrophe (all
% allowed in Windows, Mac and Linux file names)
testFolder = fullfile(tempdir, 'DebugTools fileTouch  test & it''s');
if ~isfolder(testFolder)
    mkdir(testFolder);
end
fileNameString = fullfile(testFolder, 'touch me & it''s.txt');
if exist(fileNameString,'file')
    delete(fileNameString);
end

% Call function
[flagSuccessful,cmdout] = fcn_DebugTools_fileTouch(fileNameString, ([]));

% Check variable types
assert(islogical(flagSuccessful));
assert(ischar(cmdout));

% Check variable values
assert(flagSuccessful);
assert(isempty(cmdout));
assert(isfile(fileNameString));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

% (The file is kept for TEST 20002, which touches it again)

%% TEST case: an existing file in a folder whose path has spaces, '&' and an apostrophe
figNum = 20002;
titleString = sprintf('TEST case: an existing file in a folder whose path has spaces, ''&'' and an apostrophe');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% The same folder and file as TEST 20001 (made again if this section is
% run on its own)
testFolder = fullfile(tempdir, 'DebugTools fileTouch  test & it''s');
if ~isfolder(testFolder)
    mkdir(testFolder);
end
fileNameString = fullfile(testFolder, 'touch me & it''s.txt');
if ~isfile(fileNameString)
    fcn_DebugTools_fileTouch(fileNameString, (-1));
end
assert(isfile(fileNameString));

fileInfoBefore = dir(fileNameString);
fileDateBefore = fileInfoBefore.datenum;

pause(2); % Wait 2 seconds for the date to change

% Call function. Before B011, this returned false on Windows with "The
% system cannot find the file specified", and the date stayed the same
[flagSuccessful,cmdout] = fcn_DebugTools_fileTouch(fileNameString, ([]));

% Check variable types
assert(islogical(flagSuccessful));
assert(ischar(cmdout));

% Check variable values
assert(flagSuccessful, 'Touch failed; the system said: %s', cmdout);
assert(isfile(fileNameString));
fileInfoAfter = dir(fileNameString);
fileDateAfter = fileInfoAfter.datenum;
assert(fileDateAfter > fileDateBefore, 'The file''s date did not move forward');

% Only the one file is in the folder (the command made no stray files from
% pieces of the path)
folderContents = dir(testFolder);
folderContents = folderContents(~[folderContents.isdir]);
assert(isequal({folderContents.name}, {'touch me & it''s.txt'}));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

% Remove this test's file and folder
delete(fileNameString);
rmdir(testFolder);

%% TEST case: every form of FID gives the same result (W026, L016)
figNum = 20003;
titleString = sprintf('TEST case: every form of FID gives the same result');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

testFolder = fullfile(tempdir, 'DebugTools_fileTouch_W026');
if ~isfolder(testFolder)
    mkdir(testFolder);
end
fileNameString = fullfile(testFolder, 'touched.txt');
callsToTry = {
    @() fcn_DebugTools_fileTouch(fileNameString)                % no option
    @() fcn_DebugTools_fileTouch(fileNameString, [])            % old positional form, empty
    @() fcn_DebugTools_fileTouch(fileNameString, FID=[])        % Name=Value, empty
    @() fcn_DebugTools_fileTouch(fileNameString, -1)            % fast mode, old positional form
    @() fcn_DebugTools_fileTouch(fileNameString, FID=-1)        % fast mode, Name=Value
    @() fcn_DebugTools_fileTouch(fileNameString, 'FID', -1)     % 'Name',value pair
    @() fcn_DebugTools_fileTouch(fileNameString, "FID", -1)     % "Name",value pair
    @() fcn_DebugTools_fileTouch(fileNameString, fid=-1)        % any case
    @() fcn_DebugTools_fileTouch(fileNameString, F=-1)          % a short prefix of the name
    };
for ith_call = 1:numel(callsToTry)
    % First call makes the file; the others touch the existing file
    flagSuccessful = callsToTry{ith_call}();
    assert(flagSuccessful);
    assert(isfile(fileNameString));
end

% FID=1 prints, in both forms; no FID prints nothing
printedOld = evalc('fcn_DebugTools_fileTouch(fileNameString, 1);');
printedNew = evalc('fcn_DebugTools_fileTouch(fileNameString, FID=1);');
assert(contains(printedOld,'Success in touching file') && strcmp(printedOld, printedNew));
printedNone = evalc('fcn_DebugTools_fileTouch(fileNameString);');
assert(isempty(printedNone));

% Remove this test's file and folder
delete(fileNameString);
rmdir(testFolder);

%% TEST case: wrong calls stop with an error (W026, L016)
figNum = 20004;
titleString = sprintf('TEST case: wrong calls stop with an error');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
% A file name in a folder that is there; every call must stop before it
% makes the file
fileNameString = fullfile(tempdir, 'DebugTools_fileTouch_wrongCalls.txt');
% FID given both ways
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_fileTouch(fileNameString, 1, FID=1)), ...
    'DebugTools:fileTouch:bothForms'));
% An option name with no value
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_fileTouch(fileNameString, 'FID'))));
% An unknown option name
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_fileTouch(fileNameString, Color=5))));
% Too many inputs
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_fileTouch(fileNameString, [], 3))));
assert(~isfile(fileNameString));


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

% Fill in inputs
fileNameString = fullfile(pwd,'Data','testfile_fileTouch.txt');

% Delete the file, if it exists
if exist(fileNameString,'file')
    delete(fileNameString);
end

% Call function
[flagSuccessful,cmdout] = fcn_DebugTools_fileTouch(fileNameString, ([]));

% sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(islogical(flagSuccessful));
assert(ischar(cmdout));

% Check variable sizes
assert(size(flagSuccessful,1)==1);
assert(size(flagSuccessful,1)==1);
assert(size(cmdout,1)>=0);
assert(size(cmdout,2)>=0);

% Check variable values
assert(flagSuccessful);
assert(isempty(cmdout));
assert(exist(fileNameString,'file'))

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

% Delete the file, if it exists
if exist(fileNameString,'file')
    delete(fileNameString);
end


%% Basic fast mode - NO FIGURE, FAST MODE
figNum = 80002;
fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
figure(figNum); close(figNum);

% Fill in inputs
fileNameString = fullfile(pwd,'Data','testfile_fileTouch.txt');

% Delete the file, if it exists
if exist(fileNameString,'file')
    delete(fileNameString);
end

% Call function
[flagSuccessful,cmdout] = fcn_DebugTools_fileTouch(fileNameString, (-1));

% sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(islogical(flagSuccessful));
assert(ischar(cmdout));

% Check variable sizes
assert(size(flagSuccessful,1)==1);
assert(size(flagSuccessful,1)==1);
assert(size(cmdout,1)>=0);
assert(size(cmdout,2)>=0);

% Check variable values
assert(flagSuccessful);
assert(isempty(cmdout));
assert(exist(fileNameString,'file'))

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

% Delete the file, if it exists
if exist(fileNameString,'file')
    delete(fileNameString);
end


%% Compare speeds of pre-calculation versus post-calculation versus a fast variant
figNum = 80003;
fprintf(1,'Figure: %.0f: FAST mode comparisons\n',figNum);
figure(figNum);
close(figNum);

% Fill in inputs
fileNameString = fullfile(pwd,'Data','testfile_fileTouch.txt');
fid = [];

% Delete the file, if it exists
if exist(fileNameString,'file')
    delete(fileNameString);
end

% Create the file
[flagSuccessful,cmdout] = fcn_DebugTools_fileTouch(fileNameString, (-1));
assert(flagSuccessful);

Niterations = 10;

% Do calculation without pre-calculation
tic;
for ith_test = 1:Niterations
    % Call the function
    [flagSuccessful,cmdout] = fcn_DebugTools_fileTouch(fileNameString, ([]));

end
slow_method = toc;

% Do calculation with pre-calculation, FAST_MODE on
tic;
for ith_test = 1:Niterations
    % Call the function
    [flagSuccessful,cmdout] = fcn_DebugTools_fileTouch(fileNameString, (-1));


end
fast_method = toc;

% Delete the file, if it exists
if exist(fileNameString,'file')
    delete(fileNameString);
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
