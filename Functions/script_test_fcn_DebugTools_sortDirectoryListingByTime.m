% script_test_fcn_DebugTools_sortDirectoryListingByTime.m
% tests fcn_DebugTools_sortDirectoryListingByTime.m
%
% IVSG template: test script v1.0 (2026-11-29)

% REVISION HISTORY:
% 
% 2024_10_13 - sbrennan@psu.edu
% - wrote the code originally, using the DataClean library's loadRawDataFromDirectories as starter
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
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_sortDirectoryListingByTime (W027 c)
%   % * The template's layout: Test 1 is DEMO 10001; each case has a
%   %   % figure number and title; FAST 80001 (-1 gives the same order,
%   %   % prints nothing); BUG section shown, empty
%   % * The fail condition calls this function (it called a DataClean
%   %   % function left from the starter code)
%   % * The "IVSG template: test script v1.0" line added (W027 e); no change to the code
%
% 2026_12_23 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_sortDirectoryListingByTime (W055)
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

%% DEMO case: sort example files by the date in their names, then print
figNum = 10001;
fprintf(1,'Figure %.0f: DEMO case: sort example files by the date in their names, then print\n', figNum);

directory_filelist = dir(fullfile(cd,'Data','**','ExampleDateSorting*.txt'));

sorted_directory_filelist = fcn_DebugTools_sortDirectoryListingByTime(directory_filelist);

fcn_DebugTools_printDirectoryListing(sorted_directory_filelist);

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

%% TEST case: every form of FID gives the same order (W026, L016)
figNum = 20001;
fprintf(1,'Figure %.0f: TEST case: every form of FID gives the same order\n', figNum);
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
figNum = 20002;
fprintf(1,'Figure %.0f: TEST case: FID=1 prints, in both forms (B016)\n', figNum);
% (used inside evalc text below, which the Code Analyzer does not see)
madeUpListing = struct('name', { ...
    'bag_2024-08-05-14-45-26_0.txt', ...
    'bag_2023-01-02-03-04-05_0.txt', ...
    'bag_2024-08-05-09-00-00_0.txt'}); %#ok<NASGU>
expectedOrder = {'bag_2023-01-02-03-04-05_0.txt', 'bag_2024-08-05-09-00-00_0.txt', 'bag_2024-08-05-14-45-26_0.txt'};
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
figNum = 20003;
fprintf(1,'Figure %.0f: TEST case: wrong calls stop with an error\n', figNum);
madeUpListing = struct('name', {'bag_2024-08-05-14-45-26_0.txt', 'bag_2023-01-02-03-04-05_0.txt'});
% FID given both ways
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_sortDirectoryListingByTime(madeUpListing, 1, FID=1)), ...
    'DebugTools:sortDirectoryListingByTime:bothForms'));
% An option name with no value
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_sortDirectoryListingByTime(madeUpListing, 'FID'))));
% An unknown option name
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_sortDirectoryListingByTime(madeUpListing, Color=5))));
% Too many inputs
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_sortDirectoryListingByTime(madeUpListing, [], 3))));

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

%% FAST case: -1 gives the same order and prints nothing
figNum = 80001;
fprintf(1,'Figure %.0f: FAST case: -1 gives the same order and prints nothing\n', figNum);
madeUpListing = struct('name', { ...
    'bag_2024-08-05-14-45-26_0.txt', ...
    'bag_2023-01-02-03-04-05_0.txt', ...
    'bag_2024-08-05-09-00-00_0.txt'});
expectedOrder = {'bag_2023-01-02-03-04-05_0.txt', 'bag_2024-08-05-09-00-00_0.txt', 'bag_2024-08-05-14-45-26_0.txt'};
printedFast = evalc('sortedListing = fcn_DebugTools_sortDirectoryListingByTime(madeUpListing, -1);');
assert(isequal({sortedListing.name}, expectedOrder));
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
% (none yet: B016 is guarded by TEST 20002)

%% Fail conditions
if 1==0
    %% ERROR for no listing given
    fcn_DebugTools_sortDirectoryListingByTime();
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
