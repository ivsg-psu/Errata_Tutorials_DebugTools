% script_test_fcn_DebugTools_listDirectoryContents.m
% tests fcn_DebugTools_listDirectoryContents.m
%
% IVSG template: test script v1.0 (2026-11-29)

% REVISION HISTORY:
%
% 2024_10_02 by Sean Brennan, sbrennan@psu.edu
% - wrote the code originally,
%   % * using the DataClean library's loadRawDataFromDirectories as starter
%
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Formatted revision lists to Markdown format
% - cleaned up variable naming:
%   % * fig_+num to figNum
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Put into the template's layout (W027 c): the old Tests 0-4 are
%   % DEMOs 10001-10005 (the old fourth case also listed the folders
%   % Images and Documents, which this repo does not always have; it now
%   % lists Functions and Data). New TESTs 20001-20004 count the files
%   % in a small made-up folder in tempdir (subfolders included, files
%   % only, folders only, a missing folder stops with an error); FAST
%   % 80001-80003. The unused helper fcn_INTERNAL_findTimeFromName and a
%   % fail condition for another repo's function are gone.
%   % * The "IVSG template: test script v1.0" line added (W027 e); no change to the code

% TO-DO:
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - fill in to-do items here.

%% Set up the workspace
close all

% The DEMO cases list this repo's own folders (run from the repo root);
% the TEST cases use a small made-up folder in tempdir:
%   <testRoot>\a.m, b.m, notes.txt, Sub\c.m, Sub\d.txt
repoRoot = cd;
testRoot = fullfile(tempdir, 'DebugTools_test_listDirectoryContents');
fcn_INTERNAL_makeTestFolder(testRoot);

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

%% DEMO case: most basic usage, everything under one folder
figNum = 10001;
fprintf(1,'Figure %.0f: DEMO case: most basic usage, everything under one folder\n', figNum);

directory_filelist = fcn_DebugTools_listDirectoryContents({repoRoot});

% Check the results
assert(isstruct(directory_filelist));
assert(length(directory_filelist)>1);

%% DEMO case: every .m file under Functions, printed to the console
figNum = 10002;
fprintf(1,'Figure %.0f: DEMO case: every .m file under Functions, printed to the console\n', figNum);

clear rootdirs
rootdirs{1} = fullfile(repoRoot,'Functions');

% Specify the fileQueryString
fileQueryString = '*.m'; % The more specific, the better to avoid accidental loading of wrong information

% Specify the flag_fileOrDirectory
flag_fileOrDirectory = 0; % 0 = a file, 1 = directory, 2 = both

% Specify the fid
fid = 1; % 1 --> print to console

% Call the function
directory_filelist = fcn_DebugTools_listDirectoryContents(rootdirs, (fileQueryString), (flag_fileOrDirectory), (fid));

% Check the results
assert(isstruct(directory_filelist));
assert(length(directory_filelist)>1);

%% DEMO case: files whose names start a certain way
figNum = 10003;
fprintf(1,'Figure %.0f: DEMO case: files whose names start a certain way\n', figNum);

clear rootdirs
rootdirs{1} = fullfile(repoRoot,'Functions');

% Specify the fileQueryString
fileQueryString = 'script_test_fcn_DebugTools*.m'; % The more specific, the better to avoid accidental loading of wrong information

% Specify the flag_fileOrDirectory
flag_fileOrDirectory = 0; % 0 = a file, 1 = directory, 2 = both

% Specify the fid
fid = 1; % 1 --> print to console

% Call the function
directory_filelist = fcn_DebugTools_listDirectoryContents(rootdirs, (fileQueryString), (flag_fileOrDirectory), (fid));

% Check the results
assert(isstruct(directory_filelist));
assert(length(directory_filelist)>1);
assert(all(startsWith({directory_filelist.name}, 'script_test_fcn_DebugTools')));

%% DEMO case: a folder query
figNum = 10004;
fprintf(1,'Figure %.0f: DEMO case: a folder query\n', figNum);

clear rootdirs
rootdirs{1} = fullfile(repoRoot);

% Specify the fileQueryString
fileQueryString = 'Functions'; % The more specific, the better to avoid accidental loading of wrong information

% Specify the flag_fileOrDirectory
flag_fileOrDirectory = 1; % A directory

% Specify the fid
fid = 1; % 1 --> print to console

% Call the function
directory_filelist = fcn_DebugTools_listDirectoryContents(rootdirs, (fileQueryString), (flag_fileOrDirectory), (fid));

% Check the results
assert(isstruct(directory_filelist));
assert(length(directory_filelist)>=1);
assert(all([directory_filelist.isdir]));

%% DEMO case: several folders at once
figNum = 10005;
fprintf(1,'Figure %.0f: DEMO case: several folders at once\n', figNum);

% List which directory/directories need to be loaded
clear rootdirs
rootdirs{1} = fullfile(repoRoot,'Functions');
rootdirs{2} = fullfile(repoRoot,'Data');

% Specify the fileQueryString
fileQueryString = '*.m'; % The more specific, the better to avoid accidental loading of wrong information

% Specify the flag_fileOrDirectory
flag_fileOrDirectory = 0; % 0 = a file, 1 = directory, 2 = both

% Specify the fid
fid = 1; % 1 --> print to console

% Call the function
directory_filelist = fcn_DebugTools_listDirectoryContents(rootdirs, (fileQueryString), (flag_fileOrDirectory), (fid));

% Check the results
assert(isstruct(directory_filelist));
assert(length(directory_filelist)>1);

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

%% TEST case: .m files in a folder and its subfolders
figNum = 20001;
fprintf(1,'Figure %.0f: TEST case: .m files in a folder and its subfolders\n', figNum);

directory_filelist = fcn_DebugTools_listDirectoryContents({testRoot}, '*.m', 0, 0);
assert(isequal(sort({directory_filelist.name}), {'a.m','b.m','c.m'}));

%% TEST case: files only, every kind
figNum = 20002;
fprintf(1,'Figure %.0f: TEST case: files only, every kind\n', figNum);

directory_filelist = fcn_DebugTools_listDirectoryContents({testRoot}, '*.*', 0, 0);
assert(isequal(sort({directory_filelist.name}), {'a.m','b.m','c.m','d.txt','notes.txt'}));
assert(~any([directory_filelist.isdir]));

%% TEST case: folders only
figNum = 20003;
fprintf(1,'Figure %.0f: TEST case: folders only\n', figNum);

directory_filelist = fcn_DebugTools_listDirectoryContents({testRoot}, '*.*', 1, 0);
assert(~isempty(directory_filelist));
assert(all([directory_filelist.isdir]));
assert(any(strcmp({directory_filelist.name}, 'Sub')));

%% TEST case: a folder that does not exist stops with an error
figNum = 20004;
fprintf(1,'Figure %.0f: TEST case: a folder that does not exist stops with an error\n', figNum);

errorMessage = '';
warningState = warning('off','all');   % the function warns before it stops
try
    fcn_DebugTools_listDirectoryContents({fullfile(testRoot,'NoSuchFolder')}, '*.m', 0, 0);
catch thisError
    errorMessage = thisError.message;
end
warning(warningState);
fprintf(1,'  stopped with: %s\n', errorMessage);
assert(~isempty(errorMessage));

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

%% Basic example - NO PRINTS
figNum = 80001;
fprintf(1,'Figure: %.0f: FAST mode, empty fid\n',figNum);

directory_filelist = fcn_DebugTools_listDirectoryContents({testRoot}, '*.m', 0, []);
assert(length(directory_filelist)==3);

%% Basic fast mode - NO PRINTS, FAST MODE
figNum = 80002;
fprintf(1,'Figure: %.0f: FAST mode, fid=-1\n',figNum);

directory_filelist = fcn_DebugTools_listDirectoryContents({testRoot}, '*.m', 0, -1);
assert(length(directory_filelist)==3);

%% Compare speeds of normal mode and fast mode
figNum = 80003;
fprintf(1,'Figure: %.0f: FAST mode comparisons\n',figNum);

Niterations = 20;
tic;
for ith_test = 1:Niterations
    directory_filelist = fcn_DebugTools_listDirectoryContents({testRoot}, '*.m', 0, []);
end
slowMethod = toc;
tic;
for ith_test = 1:Niterations
    directory_filelist = fcn_DebugTools_listDirectoryContents({testRoot}, '*.m', 0, -1);
end
fastMethod = toc;
fprintf(1,'Average time per call (ms): normal %.3f, fast mode %.3f\n', ...
    slowMethod*1000/Niterations, fastMethod*1000/Niterations);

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
    %% ERROR for a folder that does not exist
    fcn_DebugTools_listDirectoryContents({fullfile(tempdir,'NoSuchFolder')});

    %% ERROR for too many inputs
    fcn_DebugTools_listDirectoryContents({repoRoot}, '*.m', 0, 1, 5);
end

%% Clean up: remove the made-up folder
rmdir(testRoot, 's');


%% Functions follow
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   ______                _   _
%  |  ____|              | | (_)
%  | |__ _   _ _ __   ___| |_ _  ___  _ __  ___
%  |  __| | | | '_ \ / __| __| |/ _ \| '_ \/ __|
%  | |  | |_| | | | | (__| |_| | (_) | | | \__ \
%  |_|  |_|\__,_|_| |_|\___|\__|_|\___/|_| |_|___/
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Functions
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% fcn_INTERNAL_makeTestFolder
function fcn_INTERNAL_makeTestFolder(testRoot)
% A small made-up folder: three files at the top, two in Sub. Any older
% copy is removed first.
if isfolder(testRoot)
    rmdir(testRoot, 's');
end
mkdir(fullfile(testRoot, 'Sub'));
writelines("x = 1;", fullfile(testRoot, 'a.m'));
writelines("x = 2;", fullfile(testRoot, 'b.m'));
writelines("notes",  fullfile(testRoot, 'notes.txt'));
writelines("x = 3;", fullfile(testRoot, 'Sub', 'c.m'));
writelines("data",   fullfile(testRoot, 'Sub', 'd.txt'));
end % Ends fcn_INTERNAL_makeTestFolder
