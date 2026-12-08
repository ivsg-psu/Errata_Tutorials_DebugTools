% script_test_fcn_DebugTools_printDirectoryListing.m
% tests fcn_DebugTools_printDirectoryListing.m

% REVISION HISTORY:
% 2024_10_13 by Sean Brennan, sbrennan@psu.edu
% - wrote the code originally, 
%   % * using fcn_DataClean_loadRawDataFromDirectories as starter
%
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Formatted revision lists to Markdown format
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_printDirectoryListing
%   % * TESTs 20001-20002 (W026, L016): TitleString, RootDirectoryString
%   %   % and FID in every form give the same printout on a made-up
%   %   % listing; FID to a file in both forms; wrong calls

% TO-DO:
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - fill in to-do items here.

%% Set up the workspace
close all

%% Test 1: File query and simple print

directory_filelist = fcn_DebugTools_listDirectoryContents({cd});

fcn_DebugTools_printDirectoryListing(directory_filelist);


%% Test 2: titleString set

directory_filelist = fcn_DebugTools_listDirectoryContents({fullfile(cd,'Functions')},'*.m',0);


titleString = 'This is a listing of Functions';
rootDirectoryString = [];
fid = 1;
fcn_DebugTools_printDirectoryListing(directory_filelist, (titleString), (rootDirectoryString), (fid))


%% Test 3: rootDirectoryString set

directory_filelist = fcn_DebugTools_listDirectoryContents({fullfile(cd,'Functions')},'*.m',0);


titleString = 'This is a listing of Functions';
rootDirectoryString = cd;
fid = 1;
fcn_DebugTools_printDirectoryListing(directory_filelist, (titleString), (rootDirectoryString), (fid))

%% TEST case: every form of the options gives the same printout (W026, L016)
fprintf(1,'Figure 20001: TEST case: every form of the options gives the same printout\n');
% A made-up listing: two files in one made-up folder
madeUpListing = struct( ...
    'name',   {'a.txt', 'b.txt'}, ...
    'folder', {'C:\made\up\sub', 'C:\made\up\sub'}, ...
    'bytes',  {100, 200}, ...
    'isdir',  {false, false});
madeUpTitle = 'Made-up files';
madeUpRoot  = 'C:\made\up';

% Title and root: markdown style, folder relative to the root
printedMarkdown = evalc('fcn_DebugTools_printDirectoryListing(madeUpListing, madeUpTitle, madeUpRoot, 1);');
assert(contains(printedMarkdown, madeUpTitle) && contains(printedMarkdown, '## sub') && contains(printedMarkdown, '* b.txt'));
callsMarkdown = {
    'fcn_DebugTools_printDirectoryListing(madeUpListing, madeUpTitle, madeUpRoot);'                                          % old positional form, default FID
    'fcn_DebugTools_printDirectoryListing(madeUpListing, TitleString=madeUpTitle, RootDirectoryString=madeUpRoot, FID=1);'   % Name=Value
    'fcn_DebugTools_printDirectoryListing(madeUpListing, FID=1, RootDirectoryString=madeUpRoot, TitleString=madeUpTitle);'   % Name=Value in any order
    'fcn_DebugTools_printDirectoryListing(madeUpListing, ''TitleString'', madeUpTitle, ''RootDirectoryString'', madeUpRoot);' % ''Name'',value pairs
    'fcn_DebugTools_printDirectoryListing(madeUpListing, "TitleString", madeUpTitle, "RootDirectoryString", madeUpRoot);'     % "Name",value pairs
    'fcn_DebugTools_printDirectoryListing(madeUpListing, titlestring=madeUpTitle, rootdirectorystring=madeUpRoot);'          % any case
    'fcn_DebugTools_printDirectoryListing(madeUpListing, Title=madeUpTitle, Root=madeUpRoot);'                                % short prefixes of the names
    'fcn_DebugTools_printDirectoryListing(madeUpListing, madeUpTitle, RootDirectoryString=madeUpRoot, FID=1);'               % mixed forms
    'fcn_DebugTools_printDirectoryListing(madeUpListing, madeUpTitle, madeUpRoot, -1);'                                      % fast mode, old positional form (prints, B017)
    'fcn_DebugTools_printDirectoryListing(madeUpListing, TitleString=madeUpTitle, RootDirectoryString=madeUpRoot, FID=-1);'  % fast mode, Name=Value
    };
for ith_call = 1:numel(callsMarkdown)
    assert(strcmp(evalc(callsMarkdown{ith_call}), printedMarkdown));
end

% No options: the default title, plain style with the full folder
printedPlain = evalc('fcn_DebugTools_printDirectoryListing(madeUpListing);');
assert(contains(printedPlain, 'CONTENTS FOUND:') && contains(printedPlain, 'Folder: C:\made\up\sub'));
assert(strcmp(evalc('fcn_DebugTools_printDirectoryListing(madeUpListing, [], [], 1);'), printedPlain));       % every outside DataPipe call
assert(strcmp(evalc('fcn_DebugTools_printDirectoryListing(madeUpListing, TitleString=[], FID=1);'), printedPlain));

% FID reaches the code in both forms: printing to a file
for thisCall = {'fcn_DebugTools_printDirectoryListing(madeUpListing, [], [], fileID);', ...
        'fcn_DebugTools_printDirectoryListing(madeUpListing, FID=fileID);'}
    tempFileName = [tempname '.txt'];
    fileID = fopen(tempFileName, 'w');
    printedToScreen = evalc(thisCall{1});
    fclose(fileID);
    printedToFile = fileread(tempFileName);
    delete(tempFileName);
    assert(isempty(printedToScreen));
    assert(strcmp(printedToFile, printedPlain));
end

%% TEST case: wrong calls stop with an error (W026, L016)
fprintf(1,'Figure 20002: TEST case: wrong calls stop with an error\n');
% Each input given both ways
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_printDirectoryListing(madeUpListing, madeUpTitle, TitleString=madeUpTitle)), ...
    'DebugTools:printDirectoryListing:bothForms'));
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_printDirectoryListing(madeUpListing, [], madeUpRoot, RootDirectoryString=madeUpRoot)), ...
    'DebugTools:printDirectoryListing:bothForms'));
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_printDirectoryListing(madeUpListing, [], [], 1, FID=1)), ...
    'DebugTools:printDirectoryListing:bothForms'));
% An option name with no value: in the title slot, and in the root slot
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_printDirectoryListing(madeUpListing, 'FID')), ...
    'DebugTools:printDirectoryListing:nameWithoutValue'));
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_printDirectoryListing(madeUpListing, madeUpTitle, 'FID')), ...
    'DebugTools:printDirectoryListing:nameWithoutValue'));
% An unknown option name with a number lands as the title and the root
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_printDirectoryListing(madeUpListing, Color=5)), ...
    'DebugTools:printDirectoryListing:badRoot'));
% ... and with text, as a root found in no listed folder: a warning
lastwarn('');
evalc('fcn_DebugTools_printDirectoryListing(madeUpListing, Color=''red'');');
[~, lastWarningID] = lastwarn;
assert(strcmp(lastWarningID, 'DebugTools:printDirectoryListing:rootNotInListing'));
% An unknown option name after the text slots
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_printDirectoryListing(madeUpListing, madeUpTitle, madeUpRoot, Color=5))));
% Too many inputs
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_printDirectoryListing(madeUpListing, [], [], [], 4))));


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
