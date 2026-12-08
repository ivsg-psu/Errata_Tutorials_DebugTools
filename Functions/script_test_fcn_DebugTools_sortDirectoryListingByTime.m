% script_test_fcn_DebugTools_sortDirectoryListingByTime.m
% tests fcn_DebugTools_sortDirectoryListingByTime.m

% REVISION HISTORY:
% 
% 2024_10_13 - sbrennan@psu.edu
% - wrote the code originally, using fcn_DataClean_loadRawDataFromDirectories as starter
% 
% 2025_11_20 by S. Brennan
% - Formatted revision lists to Markdown format
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_sortDirectoryListingByTime
%   % * TESTs 20001-20003 (W026, L016; B016): FID in every form gives the
%   %   % same order on a made-up listing; FID=1 prints (it stopped with
%   %   % an error before B016's fix); wrong calls. (The full DEMO/TEST/FAST
%   %   % layout is W027 c.)

% TO-DO:
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - fill in to-do items here.

%% Set up the workspace
close all

%% Test 1: File query and simple print

directory_filelist = fcn_DebugTools_listDirectoryContents({fullfile(cd,'Data')},'ExampleDateSorting*.txt',0);

sorted_directory_filelist = fcn_DebugTools_sortDirectoryListingByTime(directory_filelist);

fcn_DebugTools_printDirectoryListing(sorted_directory_filelist);

%% TEST case: every form of FID gives the same order (W026, L016)
fprintf(1,'Figure 20001: TEST case: every form of FID gives the same order\n');
% A made-up listing, out of date order
madeUpListing = struct('name', { ...
    'bag_2024-08-05-14-45-26_0.txt', ...
    'bag_2023-01-02-03-04-05_0.txt', ...
    'bag_2024-08-05-09-00-00_0.txt'});
expectedOrder = {'bag_2023-01-02-03-04-05_0.txt', 'bag_2024-08-05-09-00-00_0.txt', 'bag_2024-08-05-14-45-26_0.txt'};
callsToTry = {
    @() fcn_DebugTools_sortDirectoryListingByTime(madeUpListing)               % no option
    @() fcn_DebugTools_sortDirectoryListingByTime(madeUpListing, [])           % old positional form, empty
    @() fcn_DebugTools_sortDirectoryListingByTime(madeUpListing, FID=[])       % Name=Value, empty
    @() fcn_DebugTools_sortDirectoryListingByTime(madeUpListing, -1)           % fast mode, old positional form
    @() fcn_DebugTools_sortDirectoryListingByTime(madeUpListing, FID=-1)       % fast mode, Name=Value
    @() fcn_DebugTools_sortDirectoryListingByTime(madeUpListing, 'FID', -1)    % 'Name',value pair
    @() fcn_DebugTools_sortDirectoryListingByTime(madeUpListing, "FID", -1)    % "Name",value pair
    @() fcn_DebugTools_sortDirectoryListingByTime(madeUpListing, fid=-1)       % any case
    @() fcn_DebugTools_sortDirectoryListingByTime(madeUpListing, F=-1)         % a short prefix of the name
    };
for ith_call = 1:numel(callsToTry)
    sortedListing = callsToTry{ith_call}();
    assert(isequal({sortedListing.name}, expectedOrder));
end

%% TEST case: FID=1 prints, in both forms (B016)
fprintf(1,'Figure 20002: TEST case: FID=1 prints, in both forms (B016)\n');
% Before B016's fix, any FID above 0 stopped with "Unrecognized function or
% variable 'full_path_directory_to_create'" (a copy-paste leftover)
printedOld = evalc('sortedListing = fcn_DebugTools_sortDirectoryListingByTime(madeUpListing, 1);');
assert(isequal({sortedListing.name}, expectedOrder));
printedNew = evalc('sortedListing = fcn_DebugTools_sortDirectoryListingByTime(madeUpListing, FID=1);');
assert(isequal({sortedListing.name}, expectedOrder));
assert(contains(printedOld, 'Sorted 3 files') && strcmp(printedOld, printedNew));
% No FID prints nothing
printedNone = evalc('fcn_DebugTools_sortDirectoryListingByTime(madeUpListing);');
assert(isempty(printedNone));

%% TEST case: wrong calls stop with an error (W026, L016)
fprintf(1,'Figure 20003: TEST case: wrong calls stop with an error\n');
% FID given both ways
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_sortDirectoryListingByTime(madeUpListing, 1, FID=1)), ...
    'DebugTools:sortDirectoryListingByTime:bothForms'));
% An option name with no value
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_sortDirectoryListingByTime(madeUpListing, 'FID'))));
% An unknown option name
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_sortDirectoryListingByTime(madeUpListing, Color=5))));
% Too many inputs
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_sortDirectoryListingByTime(madeUpListing, [], 3))));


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
