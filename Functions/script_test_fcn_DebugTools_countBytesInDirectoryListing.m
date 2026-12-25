% script_test_fcn_DebugTools_countBytesInDirectoryListing.m
% tests fcn_DebugTools_countBytesInDirectoryListing.m
%
% IVSG template: test script v1.0 (2026-11-29)

% REVISION HISTORY:
% 
% 2024_10_24 - sbrennan@psu.edu
% - wrote the code originally, 
%   % * using the DataClean library's loadRawDataFromDirectories as starter
%
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Formatted revision lists to Markdown format
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_countBytesInDirectoryListing
%   % * TESTs 20001-20002 (W026, L016): Indices and FID in every form give
%   %   % the same counts on a made-up listing; FID=1 prints in both forms;
%   %   % wrong calls
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_countBytesInDirectoryListing (W027 c)
%   % * The template's layout: Tests 1-2 are DEMOs 10001-10002; each case
%   %   % has a figure number and title; FAST 80001 (-1 gives the same
%   %   % counts, prints nothing); BUG section shown, empty
%   % * The fail condition calls this function (it called a DataClean
%   %   % function left from the starter code)
%   % * The "IVSG template: test script v1.0" line added (W027 e); no change to the code
%
% 2026_12_23 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_countBytesInDirectoryListing (W055)
%   % * Listings come from MATLAB's dir (listDirectoryContents moved)

% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Every section now sets the variables it uses, so it also passes when the
%   % release check runs it on its own (W077). No check changed

% TO-DO:
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - (none)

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

%% DEMO case: count the bytes of all files in the current folder and below
figNum = 10001;
fprintf(1,'Figure %.0f: DEMO case: count the bytes of all files in the current folder and below\n', figNum);

directory_filelist = dir(fullfile(cd,'**','*.*'));

indicies = [];
fid = 1;
[totalBytes, Nfolders, Nfiles] = fcn_DebugTools_countBytesInDirectoryListing(directory_filelist,(indicies),(fid));

assert(totalBytes>=0);
assert(Nfolders>=0);
assert(Nfiles>=0);

%% DEMO case: count the bytes of the first 10 files and folders
figNum = 10002;
fprintf(1,'Figure %.0f: DEMO case: count the bytes of the first 10 files and folders\n', figNum);

directory_filelist = dir(fullfile(cd,'**','*.*'));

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

%% TEST case: every form of the options gives the same result (W026, L016)
figNum = 20001;
fprintf(1,'Figure %.0f: TEST case: every form of the options gives the same result\n', figNum);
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
figNum = 20002;
fprintf(1,'Figure %.0f: TEST case: wrong calls stop with an error\n', figNum);
madeUpListing = struct( ...
    'name',   {'a.txt', 'b.txt', 'c.txt', '.'}, ...
    'folder', {'C:\made\up', 'C:\made\up', 'C:\made\up', 'C:\made\up'}, ...
    'bytes',  {100, 200, 700, 0}, ...
    'isdir',  {false, false, false, true});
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

%% FAST case: -1 gives the same counts and prints nothing
figNum = 80001;
fprintf(1,'Figure %.0f: FAST case: -1 gives the same counts and prints nothing\n', figNum);
madeUpListing = struct( ...
    'name',   {'a.txt', 'b.txt', 'c.txt', '.'}, ...
    'folder', {'C:\made\up', 'C:\made\up', 'C:\made\up', 'C:\made\up'}, ...
    'bytes',  {100, 200, 700, 0}, ...
    'isdir',  {false, false, false, true});
printedFast = evalc('[totalBytes, Nfolders, Nfiles] = fcn_DebugTools_countBytesInDirectoryListing(madeUpListing, [1 3], -1);');
assert(totalBytes==800 && Nfolders==0 && Nfiles==2);
assert(isempty(printedFast));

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
    %% ERROR for no inputs
    fcn_DebugTools_countBytesInDirectoryListing();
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
