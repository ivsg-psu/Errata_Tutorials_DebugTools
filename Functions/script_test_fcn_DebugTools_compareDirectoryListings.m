% script_test_fcn_DebugTools_compareDirectoryListings.m
% tests fcn_DebugTools_compareDirectoryListings.m

% REVISION HISTORY:
% 
% 2024_10_24 by Sean Brennan, sbrennan@psu.edu
% - wrote the code originally
%   % * using fcn_DataClean_loadRawDataFromDirectories as starter
%
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Formatted revision lists to Markdown format
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_compareDirectoryListings
%   % * TESTs 20001-20002 (W026, L016): FlagMatchingType, TypeExtension and
%   %   % FID in every form give the same flags; TypeExtension reaches the
%   %   % code in both forms; wrong calls

% TO-DO:
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Need to put into standard form

%% Set up the workspace
close all

%% Test 1: Simple example, matching "same", file to file

rng(1);

sourceRootString      = fullfile(cd,'Data','Example_compareDirectoryListings','SourceDirectory');
destinationRootString = fullfile(cd,'Data','Example_compareDirectoryListings','DestinationDirectory');


% Create a directory filelist by querying the "Functions" folder for all .m
% files
file_or_folder = 0; % Returns only files
directoryListing_source = fcn_DebugTools_listDirectoryContents({sourceRootString},'TestFolder*.m',file_or_folder);

% Call the function
flag_matchingType = 1; % Same to same
typeExtension = [];
fid = [];
flags_wasMatched = fcn_DebugTools_compareDirectoryListings(...
    directoryListing_source, sourceRootString, destinationRootString, ...
    (flag_matchingType), (typeExtension), (fid));

assert(isequal(flags_wasMatched,[1 1 0]'));

%% Test 2: Simple example, matching "same", directory to directory

rng(1);

sourceRootString      = fullfile(cd,'Data','Example_compareDirectoryListings','SourceDirectory');
destinationRootString = fullfile(cd,'Data','Example_compareDirectoryListings','DestinationDirectory');


% Create a directory filelist by querying the "Functions" folder for all .m
% files
file_or_folder = 1; % Returns only folders
directoryListing_source = fcn_DebugTools_listDirectoryContents({sourceRootString},'TestFolder*',file_or_folder);

% Call the function
flag_matchingType = 1; % Same to same
typeExtension = [];
fid = [];

flags_wasMatched = fcn_DebugTools_compareDirectoryListings( ...
    directoryListing_source, sourceRootString, destinationRootString, ...
    (flag_matchingType), (typeExtension),  (fid));

assert(isequal(flags_wasMatched,[1 0 1]'));

%% Test 3: Simple example, matching "fileToFolder"

rng(1);

sourceRootString      = fullfile(cd,'Data','Example_compareDirectoryListings','SourceDirectory');
destinationRootString = fullfile(cd,'Data','Example_compareDirectoryListings','DestinationDirectory');


% Create a directory filelist by querying the "Functions" folder for all .m
% files
file_or_folder = 0; % Returns only files
directoryListing_source = fcn_DebugTools_listDirectoryContents({sourceRootString},'TestFolder*',file_or_folder);

% Call the function
flag_matchingType = 2; % fileToFolder
typeExtension = [];
fid = [];

flags_wasMatched = fcn_DebugTools_compareDirectoryListings( ...
    directoryListing_source, sourceRootString, destinationRootString, ...
    (flag_matchingType), (typeExtension),  (fid));

assert(isequal(flags_wasMatched,[1 0 1]'));

%% Test 4: Simple example, matching "folderToFile"

rng(1);

sourceRootString      = fullfile(cd,'Data','Example_compareDirectoryListings','SourceDirectory');
destinationRootString = fullfile(cd,'Data','Example_compareDirectoryListings','DestinationDirectory');


% Create a directory filelist by querying the "Functions" folder for all .m
% files
file_or_folder = 1; % Returns only folders
directoryListing_source = fcn_DebugTools_listDirectoryContents({sourceRootString},'TestFolder*',file_or_folder);

% Call the function
flag_matchingType = 3; % fileToFolder
typeExtension = [];
fid = [];

flags_wasMatched = fcn_DebugTools_compareDirectoryListings( ...
    directoryListing_source, sourceRootString, destinationRootString, ...
    (flag_matchingType), (typeExtension),  (fid));

assert(isequal(flags_wasMatched,[1 1 0]'));

%% TEST case: every form of the options gives the same result (W026, L016)
fprintf(1,'Figure 20001: TEST case: every form of the options gives the same result\n');
% The folders of Test 4: folderToFile (3) with '.m' gives [1 1 0]
sourceRootString      = fullfile(cd,'Data','Example_compareDirectoryListings','SourceDirectory');
destinationRootString = fullfile(cd,'Data','Example_compareDirectoryListings','DestinationDirectory');
directoryListing_source = fcn_DebugTools_listDirectoryContents({sourceRootString},'TestFolder*',1);
callsToTry = {
    @() fcn_DebugTools_compareDirectoryListings(directoryListing_source, sourceRootString, destinationRootString, 3, '.m', [])          % old positional form
    @() fcn_DebugTools_compareDirectoryListings(directoryListing_source, sourceRootString, destinationRootString, 3)                    % old positional form, defaults after
    @() fcn_DebugTools_compareDirectoryListings(directoryListing_source, sourceRootString, destinationRootString, FlagMatchingType=3, TypeExtension='.m') % Name=Value
    @() fcn_DebugTools_compareDirectoryListings(directoryListing_source, sourceRootString, destinationRootString, TypeExtension='.m', FlagMatchingType=3) % Name=Value in any order
    @() fcn_DebugTools_compareDirectoryListings(directoryListing_source, sourceRootString, destinationRootString, 'FlagMatchingType', 3) % 'Name',value pair
    @() fcn_DebugTools_compareDirectoryListings(directoryListing_source, sourceRootString, destinationRootString, "FlagMatchingType", 3) % "Name",value pair
    @() fcn_DebugTools_compareDirectoryListings(directoryListing_source, sourceRootString, destinationRootString, flagmatchingtype=3)   % any case
    @() fcn_DebugTools_compareDirectoryListings(directoryListing_source, sourceRootString, destinationRootString, Flag=3)               % a short prefix of the name
    @() fcn_DebugTools_compareDirectoryListings(directoryListing_source, sourceRootString, destinationRootString, 3, TypeExtension='.m') % mixed forms
    @() fcn_DebugTools_compareDirectoryListings(directoryListing_source, sourceRootString, destinationRootString, 3, '.m', -1)          % fast mode, old positional form
    @() fcn_DebugTools_compareDirectoryListings(directoryListing_source, sourceRootString, destinationRootString, FlagMatchingType=3, FID=-1) % fast mode, Name=Value
    };
for ith_call = 1:numel(callsToTry)
    flags_wasMatched = callsToTry{ith_call}();
    assert(isequal(flags_wasMatched,[1 1 0]'));
end
% TypeExtension reaches the code: with '.txt', none of the '.m' files match
assert(isequal(fcn_DebugTools_compareDirectoryListings(directoryListing_source, sourceRootString, destinationRootString, 3, '.txt'), [0 0 0]'));
assert(isequal(fcn_DebugTools_compareDirectoryListings(directoryListing_source, sourceRootString, destinationRootString, FlagMatchingType=3, TypeExtension='.txt'), [0 0 0]'));

%% TEST case: wrong calls stop with an error (W026, L016)
fprintf(1,'Figure 20002: TEST case: wrong calls stop with an error\n');
% Each input given both ways
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_compareDirectoryListings(directoryListing_source, sourceRootString, destinationRootString, 3, FlagMatchingType=3)), ...
    'DebugTools:compareDirectoryListings:bothForms'));
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_compareDirectoryListings(directoryListing_source, sourceRootString, destinationRootString, 3, '.m', TypeExtension='.m')), ...
    'DebugTools:compareDirectoryListings:bothForms'));
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_compareDirectoryListings(directoryListing_source, sourceRootString, destinationRootString, 3, '.m', 1, FID=1)), ...
    'DebugTools:compareDirectoryListings:bothForms'));
% An option name with no value (lands in the numeric matching-type slot)
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_compareDirectoryListings(directoryListing_source, sourceRootString, destinationRootString, 'FID'))));
% An unknown option name
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_compareDirectoryListings(directoryListing_source, sourceRootString, destinationRootString, Color=5))));
% Too many inputs
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_compareDirectoryListings(directoryListing_source, sourceRootString, destinationRootString, 3, '.m', [], 7))));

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
