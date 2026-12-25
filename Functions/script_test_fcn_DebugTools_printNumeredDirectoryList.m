% script_test_fcn_DebugTools_printNumeredDirectoryList.m
% tests fcn_DebugTools_printNumeredDirectoryList.m
%
% IVSG template: test script v1.0 (2026-11-29)

% REVISION HISTORY:
% 2024_10_24 by Sean Brennan, sbrennan@psu.edu
% - wrote the code originally, 
%   % * using the DataClean library's loadRawDataFromDirectories as starter
%
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Formatted revision lists to Markdown format
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_printNumeredDirectoryList
%   % * TESTs 20001-20002 (W026, L016): DirectoryRoot and FID in every
%   %   % form give the same printout on a made-up listing; wrong calls
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_printNumeredDirectoryList (W027 c)
%   % * The template's layout: Tests 1-2 are DEMOs 10001-10002; each case
%   %   % has a figure number and title; FAST and BUG sections shown, empty
%   % * The fail condition calls this function (it called a DataClean
%   %   % function left from the starter code)
%   % * The "IVSG template: test script v1.0" line added (W027 e); no change to the code
%
% 2026_12_23 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_printNumeredDirectoryList (W074, B017)
%   % * FAST 80001: FID=-1 prints nothing (TEST 20001 expected a printout)
%
% 2026_12_23 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_printNumeredDirectoryList (W055)
%   % * Listings come from MATLAB's dir (listDirectoryContents moved)

% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Every section now sets the variables it uses, so it also passes when the
%   % release check runs it on its own (W077). No check changed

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

%% DEMO case: a numbered list of files with columns of values
figNum = 10001;
fprintf(1,'Figure %.0f: DEMO case: a numbered list of files with columns of values\n', figNum);

rng(1);

% Create a directory filelist by querying the "Functions" folder for all .m
% files
directory_filelist = dir(fullfile(cd,'Functions','**','*.m'));

dirNames = {directory_filelist.name}';
dirBytes = [directory_filelist.bytes]';
celldirBytes = mat2cell(dirBytes,ones(1,length(dirNames)));
dirBigFile = dirBytes>1000;
celldirBigFile = mat2cell(dirBigFile,ones(1,length(dirNames)));
dirBigFileYesNo = fcn_DebugTools_convertBinaryToYesNoStrings(dirBigFile);
dirFloat = rand(length(directory_filelist),1).*10.^(10*randn(length(directory_filelist),1));
celldirFloat = mat2cell(dirFloat,ones(1,length(dirNames)));

cellArrayHeaders = {'m-filename                                                         ', 'bytes    ', 'big file?   ', 'Some yes or no  ', 'Some float   '};
cellArrayValues = [dirNames, celldirBytes, celldirBigFile, dirBigFileYesNo, celldirFloat];

% Call the function
fid = 1;
fcn_DebugTools_printNumeredDirectoryList(directory_filelist, cellArrayHeaders, cellArrayValues, ([]), (fid))

%% DEMO case: the same, with the root folder given
figNum = 10002;
fprintf(1,'Figure %.0f: DEMO case: the same, with the root folder given\n', figNum);

rng(1);

% Create a directory filelist by querying the "Functions" folder for all .m
% files
directory_filelist = dir(fullfile(cd,'Functions','**','*.m'));

dirNames = {directory_filelist.name}';
dirBytes = [directory_filelist.bytes]';
celldirBytes = mat2cell(dirBytes,ones(1,length(dirNames)));
dirBigFile = dirBytes>1000;
celldirBigFile = mat2cell(dirBigFile,ones(1,length(dirNames)));
dirBigFileYesNo = fcn_DebugTools_convertBinaryToYesNoStrings(dirBigFile);
dirFloat = rand(length(directory_filelist),1).*10.^(10*randn(length(directory_filelist),1));
celldirFloat = mat2cell(dirFloat,ones(1,length(dirNames)));

cellArrayHeaders = {'m-filename                                                        ', 'bytes    ', 'big file?   ', 'Some yes or no  ', 'Some float   '};
cellArrayValues = [dirNames, celldirBytes, celldirBigFile, dirBigFileYesNo, celldirFloat];

% Call the function
fid = 1;
fcn_DebugTools_printNumeredDirectoryList( ...
    directory_filelist, cellArrayHeaders, cellArrayValues, (fullfile(cd,'Functions')), (fid))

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

%% TEST case: every form of the options gives the same printout (W026, L016)
figNum = 20001;
fprintf(1,'Figure %.0f: TEST case: every form of the options gives the same printout\n', figNum);
% A made-up listing: two files in one made-up folder
% (used inside evalc text below, which the Code Analyzer does not see)
madeUpListing = struct( ...
    'name',   {'a.txt', 'b.txt'}, ...
    'folder', {'C:\made\up\sub', 'C:\made\up\sub'}, ...
    'bytes',  {100, 200}, ...
    'isdir',  {false, false}); %#ok<NASGU>
madeUpHeaders = {'file name   ', 'big?   ', 'bytes   '};        %#ok<NASGU>
madeUpValues  = {'a.txt', 'yes', 100; 'b.txt', 'yes', 200};     %#ok<NASGU>
madeUpRoot    = 'C:\made\up';                                   %#ok<NASGU>

% With the root: the folder is printed relative to it
printedWithRoot = evalc('fcn_DebugTools_printNumeredDirectoryList(madeUpListing, madeUpHeaders, madeUpValues, madeUpRoot, 1);');
assert(contains(printedWithRoot, 'Folder: \sub:') && contains(printedWithRoot, 'b.txt'));
callsWithRoot = {
    'fcn_DebugTools_printNumeredDirectoryList(madeUpListing, madeUpHeaders, madeUpValues, madeUpRoot);'                        % old positional form, default FID
    'fcn_DebugTools_printNumeredDirectoryList(madeUpListing, madeUpHeaders, madeUpValues, DirectoryRoot=madeUpRoot, FID=1);'   % Name=Value
    'fcn_DebugTools_printNumeredDirectoryList(madeUpListing, madeUpHeaders, madeUpValues, FID=1, DirectoryRoot=madeUpRoot);'   % Name=Value in any order
    'fcn_DebugTools_printNumeredDirectoryList(madeUpListing, madeUpHeaders, madeUpValues, ''DirectoryRoot'', madeUpRoot);'     % ''Name'',value pair
    'fcn_DebugTools_printNumeredDirectoryList(madeUpListing, madeUpHeaders, madeUpValues, "DirectoryRoot", madeUpRoot);'       % "Name",value pair
    'fcn_DebugTools_printNumeredDirectoryList(madeUpListing, madeUpHeaders, madeUpValues, directoryroot=madeUpRoot);'          % any case
    'fcn_DebugTools_printNumeredDirectoryList(madeUpListing, madeUpHeaders, madeUpValues, Dir=madeUpRoot);'                    % a short prefix of the name
    'fcn_DebugTools_printNumeredDirectoryList(madeUpListing, madeUpHeaders, madeUpValues, madeUpRoot, FID=1);'                 % mixed forms
    };
for ith_call = 1:numel(callsWithRoot)
    assert(strcmp(evalc(callsWithRoot{ith_call}), printedWithRoot));
end

% Without the root: the full folder is printed
printedNoRoot = evalc('fcn_DebugTools_printNumeredDirectoryList(madeUpListing, madeUpHeaders, madeUpValues);');
assert(contains(printedNoRoot, 'Folder: C:\made\up\sub:'));
assert(strcmp(evalc('fcn_DebugTools_printNumeredDirectoryList(madeUpListing, madeUpHeaders, madeUpValues, [], []);'), printedNoRoot));
assert(strcmp(evalc('fcn_DebugTools_printNumeredDirectoryList(madeUpListing, madeUpHeaders, madeUpValues, DirectoryRoot=[], FID=[]);'), printedNoRoot));

%% TEST case: wrong calls stop with an error (W026, L016)
figNum = 20002;
fprintf(1,'Figure %.0f: TEST case: wrong calls stop with an error\n', figNum);
madeUpListing = struct( ...
    'name',   {'a.txt', 'b.txt'}, ...
    'folder', {'C:\made\up\sub', 'C:\made\up\sub'}, ...
    'bytes',  {100, 200}, ...
    'isdir',  {false, false});
madeUpHeaders = {'file name   ', 'big?   ', 'bytes   '};
madeUpValues  = {'a.txt', 'yes', 100; 'b.txt', 'yes', 200};
madeUpRoot    = 'C:\made\up';
% Each input given both ways
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_printNumeredDirectoryList(madeUpListing, madeUpHeaders, madeUpValues, madeUpRoot, DirectoryRoot=madeUpRoot)), ...
    'DebugTools:printNumeredDirectoryList:bothForms'));
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_printNumeredDirectoryList(madeUpListing, madeUpHeaders, madeUpValues, [], 1, FID=1)), ...
    'DebugTools:printNumeredDirectoryList:bothForms'));
% An option name with no value (it lands in the text slot for the root;
% the function stops it there)
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_printNumeredDirectoryList(madeUpListing, madeUpHeaders, madeUpValues, 'FID')), ...
    'DebugTools:printNumeredDirectoryList:nameWithoutValue'));
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_printNumeredDirectoryList(madeUpListing, madeUpHeaders, madeUpValues, "dir")), ...
    'DebugTools:printNumeredDirectoryList:nameWithoutValue'));
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_printNumeredDirectoryList(madeUpListing, madeUpHeaders, madeUpValues, madeUpRoot, 'FID'))));
% An unknown option name with a value lands in the text slot for the root
% (MATLAB cannot tell it from a root): it gives a warning, since that root
% is in none of the listed folders
lastwarn('');
evalc('fcn_DebugTools_printNumeredDirectoryList(madeUpListing, madeUpHeaders, madeUpValues, Color=5);');
[~, lastWarningID] = lastwarn;
assert(strcmp(lastWarningID, 'DebugTools:printNumeredDirectoryList:rootNotInListing'));
% ... while a real root gives no warning
lastwarn('');
evalc('fcn_DebugTools_printNumeredDirectoryList(madeUpListing, madeUpHeaders, madeUpValues, DirectoryRoot=madeUpRoot);');
[~, lastWarningID] = lastwarn;
assert(isempty(lastWarningID));
% An unknown option name after the root slot stops with an error
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_printNumeredDirectoryList(madeUpListing, madeUpHeaders, madeUpValues, madeUpRoot, Color=5))));
% Too many inputs
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_printNumeredDirectoryList(madeUpListing, madeUpHeaders, madeUpValues, [], [], 4))));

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
fastListing = struct('name', {'a.txt','b.txt'}, 'folder', 'C:\made\up\sub');
fastHeaders = {'NAME      ', 'DONE?'};
fastValues  = {'a.txt', 'yes'; 'b.txt', 'no'};
assert(isempty(evalc('fcn_DebugTools_printNumeredDirectoryList(fastListing, fastHeaders, fastValues, ''C:\made\up'', -1);')));
assert(isempty(evalc('fcn_DebugTools_printNumeredDirectoryList(fastListing, fastHeaders, fastValues, FID=-1);')));
% FID=1, and no FID, still print
assert(contains(evalc('fcn_DebugTools_printNumeredDirectoryList(fastListing, fastHeaders, fastValues, FID=1);'), 'a.txt'));
assert(contains(evalc('fcn_DebugTools_printNumeredDirectoryList(fastListing, fastHeaders, fastValues);'), 'a.txt'));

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
    %% ERROR for too few inputs (no values)
    fcn_DebugTools_printNumeredDirectoryList(madeUpListing, madeUpHeaders);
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
