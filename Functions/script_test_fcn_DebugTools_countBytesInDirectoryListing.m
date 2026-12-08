% script_test_fcn_DebugTools_countBytesInDirectoryListing.m
% tests fcn_DebugTools_countBytesInDirectoryListing.m

% REVISION HISTORY:
% 
% 2024_10_24 - sbrennan@psu.edu
% - wrote the code originally, 
%   % * using fcn_DataClean_loadRawDataFromDirectories as starter
%
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Formatted revision lists to Markdown format
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_countBytesInDirectoryListing
%   % * TESTs 20001-20002 (W026, L016): Indices and FID in every form give
%   %   % the same counts on a made-up listing; FID=1 prints in both forms;
%   %   % wrong calls

% TO-DO:
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Need to put into standard form

%% Set up the workspace
close all

%% Test 1: Count the total number of bytes for files in the current directory and subdirectories

directory_filelist = fcn_DebugTools_listDirectoryContents({cd});

indicies = [];
fid = 1;
[totalBytes, Nfolders, Nfiles] = fcn_DebugTools_countBytesInDirectoryListing(directory_filelist,(indicies),(fid));

assert(totalBytes>=0);
assert(Nfolders>=0);
assert(Nfiles>=0);

%% Test 2: Count the first 10 files/folders bytes for files in the current directory and subdirectories

directory_filelist = fcn_DebugTools_listDirectoryContents({cd});

indicies = 1:10;
fid = 1;
[totalBytes, Nfolders, Nfiles] = fcn_DebugTools_countBytesInDirectoryListing(directory_filelist,(indicies),(fid));

assert(totalBytes>=0);
assert(Nfolders>=0);
assert(Nfiles>=0);
assert((Nfiles+Nfolders)<=length(indicies)); % Note: some indicies may be degenerate folders such as '.' and '..' - these are not counted

% Produced the following:
% Total number of files and folders indexed: 10, containing 1,660 bytes, 6 folders, and 2 files
% Breakdown:
% 		FOLDERS:                                                              	    BYTES (in and below):
% 		D:\GitHubRepos\IVSG\Errata\Tutorials\DebugTools\.git                  	               51,667,259
% 		D:\GitHubRepos\IVSG\Errata\Tutorials\DebugTools\Data                  	                      330
% 		D:\GitHubRepos\IVSG\Errata\Tutorials\DebugTools\Documents             	                7,106,499
% 		D:\GitHubRepos\IVSG\Errata\Tutorials\DebugTools\Example Code Snippets 	                   23,296
% 		D:\GitHubRepos\IVSG\Errata\Tutorials\DebugTools\Functions             	                  284,354
% 		D:\GitHubRepos\IVSG\Errata\Tutorials\DebugTools\Images                	                1,983,583
% 
% 		FILES:                                                                	                   BYTES:
% 		D:\GitHubRepos\IVSG\Errata\Tutorials\DebugTools\.gitignore            	                      523
% 		D:\GitHubRepos\IVSG\Errata\Tutorials\DebugTools\LICENSE               	                    1,137

%% TEST case: every form of the options gives the same result (W026, L016)
fprintf(1,'Figure 20001: TEST case: every form of the options gives the same result\n');
% A made-up listing: files of 100, 200 and 700 bytes and a '.' folder
madeUpListing = struct( ...
    'name',   {'a.txt', 'b.txt', 'c.txt', '.'}, ...
    'folder', {'C:\made\up', 'C:\made\up', 'C:\made\up', 'C:\made\up'}, ...
    'bytes',  {100, 200, 700, 0}, ...
    'isdir',  {false, false, false, true});
% Files 1 and 3: 800 bytes, no folders, 2 files
callsToTry = {
    @() fcn_DebugTools_countBytesInDirectoryListing(madeUpListing, [1 3])                 % old positional form
    @() fcn_DebugTools_countBytesInDirectoryListing(madeUpListing, [1 3], [])             % old positional form, empty FID
    @() fcn_DebugTools_countBytesInDirectoryListing(madeUpListing, Indices=[1 3])         % Name=Value
    @() fcn_DebugTools_countBytesInDirectoryListing(madeUpListing, 'Indices', [1 3])      % 'Name',value pair
    @() fcn_DebugTools_countBytesInDirectoryListing(madeUpListing, "Indices", [1 3])      % "Name",value pair
    @() fcn_DebugTools_countBytesInDirectoryListing(madeUpListing, indices=[1 3])         % any case
    @() fcn_DebugTools_countBytesInDirectoryListing(madeUpListing, Ind=[1 3])             % a short prefix of the name
    @() fcn_DebugTools_countBytesInDirectoryListing(madeUpListing, [1 3], FID=[])         % mixed forms
    @() fcn_DebugTools_countBytesInDirectoryListing(madeUpListing, [1 3], -1)             % fast mode, old positional form
    @() fcn_DebugTools_countBytesInDirectoryListing(madeUpListing, Indices=[1 3], FID=-1) % fast mode, Name=Value
    };
for ith_call = 1:numel(callsToTry)
    [totalBytes, Nfolders, Nfiles] = callsToTry{ith_call}();
    assert(totalBytes==800 && Nfolders==0 && Nfiles==2);
end
% No options: every entry counts (1000 bytes, 3 files; '.' is not a folder)
[totalBytes, Nfolders, Nfiles] = fcn_DebugTools_countBytesInDirectoryListing(madeUpListing);
assert(totalBytes==1000 && Nfolders==0 && Nfiles==3);
[totalBytes, Nfolders, Nfiles] = fcn_DebugTools_countBytesInDirectoryListing(madeUpListing, Indices=[], FID=[]);
assert(totalBytes==1000 && Nfolders==0 && Nfiles==3);

% FID=1 prints, in both forms
printedOld = evalc('fcn_DebugTools_countBytesInDirectoryListing(madeUpListing, [1 3], 1);');
printedNew = evalc('fcn_DebugTools_countBytesInDirectoryListing(madeUpListing, [1 3], FID=1);');
assert(contains(printedOld, 'containing 800 bytes') && strcmp(printedOld, printedNew));

%% TEST case: wrong calls stop with an error (W026, L016)
fprintf(1,'Figure 20002: TEST case: wrong calls stop with an error\n');
% Each input given both ways
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_countBytesInDirectoryListing(madeUpListing, [1 3], Indices=[1 3])), ...
    'DebugTools:countBytesInDirectoryListing:bothForms'));
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_countBytesInDirectoryListing(madeUpListing, [], 1, FID=1)), ...
    'DebugTools:countBytesInDirectoryListing:bothForms'));
% An option name with no value
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_countBytesInDirectoryListing(madeUpListing, 'FID'))));
% An unknown option name
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_countBytesInDirectoryListing(madeUpListing, Color=5))));
% Too many inputs
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_countBytesInDirectoryListing(madeUpListing, [], [], 4))));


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
