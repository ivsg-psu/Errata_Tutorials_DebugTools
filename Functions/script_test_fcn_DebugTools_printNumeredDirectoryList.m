% script_test_fcn_DebugTools_printNumeredDirectoryList.m
% tests fcn_DebugTools_printNumeredDirectoryList.m

% REVISION HISTORY:
% 2024_10_24 by Sean Brennan, sbrennan@psu.edu
% - wrote the code originally, 
%   % * using fcn_DataClean_loadRawDataFromDirectories as starter
%
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Formatted revision lists to Markdown format
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_printNumeredDirectoryList
%   % * TESTs 20001-20002 (W026, L016): DirectoryRoot and FID in every
%   %   % form give the same printout on a made-up listing; wrong calls

% TO-DO:
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - fill in to-do items here.

%% Set up the workspace
close all

%% Test 1: Simple example

rng(1);

% Create a directory filelist by querying the "Functions" folder for all .m
% files
directory_filelist = fcn_DebugTools_listDirectoryContents({fullfile(cd,'Functions')},'*.m',0);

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

%% Test 2: Simple example with root specified

rng(1);

% Create a directory filelist by querying the "Functions" folder for all .m
% files
directory_filelist = fcn_DebugTools_listDirectoryContents({fullfile(cd,'Functions')},'*.m',0);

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

%% TEST case: every form of the options gives the same printout (W026, L016)
fprintf(1,'Figure 20001: TEST case: every form of the options gives the same printout\n');
% A made-up listing: two files in one made-up folder
madeUpListing = struct( ...
    'name',   {'a.txt', 'b.txt'}, ...
    'folder', {'C:\made\up\sub', 'C:\made\up\sub'}, ...
    'bytes',  {100, 200}, ...
    'isdir',  {false, false});
madeUpHeaders = {'file name   ', 'big?   ', 'bytes   '};
madeUpValues  = {'a.txt', 'yes', 100; 'b.txt', 'yes', 200};
madeUpRoot    = 'C:\made\up';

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
    'fcn_DebugTools_printNumeredDirectoryList(madeUpListing, madeUpHeaders, madeUpValues, madeUpRoot, -1);'                    % fast mode, old positional form
    'fcn_DebugTools_printNumeredDirectoryList(madeUpListing, madeUpHeaders, madeUpValues, DirectoryRoot=madeUpRoot, FID=-1);'  % fast mode, Name=Value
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
fprintf(1,'Figure 20002: TEST case: wrong calls stop with an error\n');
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


%% Fail conditions
if 1==0
    %% ERROR for bad data folder
    bagName = "badData";
    rawdata = fcn_DataClean_loadMappingVanDataFromFile(bagName, bagName);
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
