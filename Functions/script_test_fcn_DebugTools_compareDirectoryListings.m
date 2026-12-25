% script_test_fcn_DebugTools_compareDirectoryListings.m
% tests fcn_DebugTools_compareDirectoryListings.m
%
% IVSG template: test script v1.0 (2026-11-29)

% REVISION HISTORY:
%
% 2024_10_24 by Sean Brennan, sbrennan@psu.edu
% - wrote the code originally
%   % * using the DataClean library's loadRawDataFromDirectories as starter
%
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Formatted revision lists to Markdown format
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_compareDirectoryListings
%   % * TESTs 20001-20002 (W026, L016): FlagMatchingType, TypeExtension and
%   %   % FID in every form give the same flags; TypeExtension reaches the
%   %   % code in both forms; wrong calls
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_compareDirectoryListings (W027 c)
%   % * The template's layout: Tests 1-4 are DEMOs 10001-10004, each with
%   %   % a figure number and title; FAST 80001 (-1 gives the same flags);
%   %   % BUG section shown, empty
%   % * The fail condition calls this function (it called a DataClean
%   %   % function left from the starter code)
%   % * The "IVSG template: test script v1.0" line added (W027 e); no change to the code
%
% 2026_12_23 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_compareDirectoryListings (W055)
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

%% DEMO case: matching "same", file to file
figNum = 10001;
fprintf(1,'Figure %.0f: DEMO case: matching "same", file to file\n', figNum);

rng(1);

sourceRootString      = fullfile(cd,'Data','Example_compareDirectoryListings','SourceDirectory');
destinationRootString = fullfile(cd,'Data','Example_compareDirectoryListings','DestinationDirectory');


% Create a directory filelist by querying the "Functions" folder for all .m
% files
directoryListing_source = dir(fullfile(sourceRootString,'**','TestFolder*.m'));

% Call the function
flag_matchingType = 1; % Same to same
typeExtension = [];
fid = [];
flags_wasMatched = fcn_DebugTools_compareDirectoryListings(...
    directoryListing_source, sourceRootString, destinationRootString, ...
    (flag_matchingType), (typeExtension), (fid));

assert(isequal(flags_wasMatched,[1 1 0]'));

%% DEMO case: matching "same", directory to directory
figNum = 10002;
fprintf(1,'Figure %.0f: DEMO case: matching "same", directory to directory\n', figNum);

rng(1);

sourceRootString      = fullfile(cd,'Data','Example_compareDirectoryListings','SourceDirectory');
destinationRootString = fullfile(cd,'Data','Example_compareDirectoryListings','DestinationDirectory');


% Create a directory filelist by querying the "Functions" folder for all .m
% files
directoryListing_source = dir(fullfile(sourceRootString,'**','TestFolder*'));
directoryListing_source = directoryListing_source([directoryListing_source.isdir]); % Only folders

% Call the function
flag_matchingType = 1; % Same to same
typeExtension = [];
fid = [];

flags_wasMatched = fcn_DebugTools_compareDirectoryListings( ...
    directoryListing_source, sourceRootString, destinationRootString, ...
    (flag_matchingType), (typeExtension),  (fid));

assert(isequal(flags_wasMatched,[1 0 1]'));

%% DEMO case: matching "fileToFolder"
figNum = 10003;
fprintf(1,'Figure %.0f: DEMO case: matching "fileToFolder"\n', figNum);

rng(1);

sourceRootString      = fullfile(cd,'Data','Example_compareDirectoryListings','SourceDirectory');
destinationRootString = fullfile(cd,'Data','Example_compareDirectoryListings','DestinationDirectory');


% Create a directory filelist by querying the "Functions" folder for all .m
% files
directoryListing_source = dir(fullfile(sourceRootString,'**','TestFolder*'));
directoryListing_source = directoryListing_source(~[directoryListing_source.isdir]); % Only files

% Call the function
flag_matchingType = 2; % fileToFolder
typeExtension = [];
fid = [];

flags_wasMatched = fcn_DebugTools_compareDirectoryListings( ...
    directoryListing_source, sourceRootString, destinationRootString, ...
    (flag_matchingType), (typeExtension),  (fid));

assert(isequal(flags_wasMatched,[1 0 1]'));

%% DEMO case: matching "folderToFile"
figNum = 10004;
fprintf(1,'Figure %.0f: DEMO case: matching "folderToFile"\n', figNum);

rng(1);

sourceRootString      = fullfile(cd,'Data','Example_compareDirectoryListings','SourceDirectory');
destinationRootString = fullfile(cd,'Data','Example_compareDirectoryListings','DestinationDirectory');


% Create a directory filelist by querying the "Functions" folder for all .m
% files
directoryListing_source = dir(fullfile(sourceRootString,'**','TestFolder*'));
directoryListing_source = directoryListing_source([directoryListing_source.isdir]); % Only folders

% Call the function
flag_matchingType = 3; % folderToFile
typeExtension = [];
fid = [];

flags_wasMatched = fcn_DebugTools_compareDirectoryListings( ...
    directoryListing_source, sourceRootString, destinationRootString, ...
    (flag_matchingType), (typeExtension),  (fid));

assert(isequal(flags_wasMatched,[1 1 0]'));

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
% The folders of DEMO 10004: folderToFile (3) with '.m' gives [1 1 0]
sourceRootString      = fullfile(cd,'Data','Example_compareDirectoryListings','SourceDirectory');
destinationRootString = fullfile(cd,'Data','Example_compareDirectoryListings','DestinationDirectory');
directoryListing_source = dir(fullfile(sourceRootString,'**','TestFolder*'));
directoryListing_source = directoryListing_source([directoryListing_source.isdir]); % Only folders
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
figNum = 20002;
fprintf(1,'Figure %.0f: TEST case: wrong calls stop with an error\n', figNum);
sourceRootString      = fullfile(cd,'Data','Example_compareDirectoryListings','SourceDirectory');
destinationRootString = fullfile(cd,'Data','Example_compareDirectoryListings','DestinationDirectory');
directoryListing_source = dir(fullfile(sourceRootString,'**','TestFolder*'));
directoryListing_source = directoryListing_source([directoryListing_source.isdir]); % Only folders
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

%% FAST case: -1 gives the same flags as DEMO 10001
figNum = 80001;
fprintf(1,'Figure %.0f: FAST case: -1 gives the same flags as DEMO 10001\n', figNum);

sourceRootString      = fullfile(cd,'Data','Example_compareDirectoryListings','SourceDirectory');
destinationRootString = fullfile(cd,'Data','Example_compareDirectoryListings','DestinationDirectory');
directoryListing_source = dir(fullfile(sourceRootString,'**','TestFolder*.m'));

flags_wasMatched = fcn_DebugTools_compareDirectoryListings(...
    directoryListing_source, sourceRootString, destinationRootString, ...
    1, [], -1);

assert(isequal(flags_wasMatched,[1 1 0]'));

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
    %% ERROR for too few inputs (no destination folder)
    fcn_DebugTools_compareDirectoryListings(directoryListing_source, sourceRootString);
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
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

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
