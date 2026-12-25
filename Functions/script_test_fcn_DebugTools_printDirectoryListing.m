% script_test_fcn_DebugTools_printDirectoryListing.m
% tests fcn_DebugTools_printDirectoryListing.m
%
% IVSG template: test script v1.0 (2026-11-29)

% REVISION HISTORY:
% 2024_10_13 by Sean Brennan, sbrennan@psu.edu
% - wrote the code originally, 
%   % * using the DataClean library's loadRawDataFromDirectories as starter
%
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Formatted revision lists to Markdown format
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_printDirectoryListing
%   % * TESTs 20001-20002 (W026, L016): TitleString, RootDirectoryString
%   %   % and FID in every form give the same printout on a made-up
%   %   % listing; FID to a file in both forms; wrong calls
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_printDirectoryListing (W027 c)
%   % * The template's layout: Tests 1-3 are DEMOs 10001-10003; each case
%   %   % has a figure number and title; FAST and BUG sections shown, empty
%   % * The fail condition calls this function (it called a DataClean
%   %   % function left from the starter code)
%   % * The "IVSG template: test script v1.0" line added (W027 e); no change to the code
%
% 2026_12_23 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_printDirectoryListing (W074, B017)
%   % * FAST 80001: FID=-1 prints nothing (TEST 20001 expected a printout)
%
% 2026_12_23 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_printDirectoryListing (W055)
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

%% DEMO case: list the current folder and print the listing
figNum = 10001;
fprintf(1,'Figure %.0f: DEMO case: list the current folder and print the listing\n', figNum);

directory_filelist = dir(fullfile(cd,'**','*.*'));

fcn_DebugTools_printDirectoryListing(directory_filelist);


%% DEMO case: a title given
figNum = 10002;
fprintf(1,'Figure %.0f: DEMO case: a title given\n', figNum);

directory_filelist = dir(fullfile(cd,'Functions','**','*.m'));


titleString = 'This is a listing of Functions';
rootDirectoryString = [];
fid = 1;
fcn_DebugTools_printDirectoryListing(directory_filelist, (titleString), (rootDirectoryString), (fid))


%% DEMO case: a title and a root folder given (Markdown-style listing)
figNum = 10003;
fprintf(1,'Figure %.0f: DEMO case: a title and a root folder given\n', figNum);

directory_filelist = dir(fullfile(cd,'Functions','**','*.m'));


titleString = 'This is a listing of Functions';
rootDirectoryString = cd;
fid = 1;
fcn_DebugTools_printDirectoryListing(directory_filelist, (titleString), (rootDirectoryString), (fid))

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
madeUpTitle = 'Made-up files';
madeUpRoot  = 'C:\made\up'; %#ok<NASGU>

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
figNum = 20002;
fprintf(1,'Figure %.0f: TEST case: wrong calls stop with an error\n', figNum);
madeUpListing = struct( ...
    'name',   {'a.txt', 'b.txt'}, ...
    'folder', {'C:\made\up\sub', 'C:\made\up\sub'}, ...
    'bytes',  {100, 200}, ...
    'isdir',  {false, false});
madeUpTitle = 'Made-up files';
madeUpRoot  = 'C:\made\up';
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
assert(isempty(evalc('fcn_DebugTools_printDirectoryListing(fastListing, ''A title'', ''C:\made\up'', -1);')));
assert(isempty(evalc('fcn_DebugTools_printDirectoryListing(fastListing, FID=-1);')));
% FID=1, and no FID, still print
assert(contains(evalc('fcn_DebugTools_printDirectoryListing(fastListing, FID=1);'), 'a.txt'));
assert(contains(evalc('fcn_DebugTools_printDirectoryListing(fastListing);'), 'a.txt'));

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
    %% ERROR for no listing given
    fcn_DebugTools_printDirectoryListing();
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
