% script_test_fcn_DebugTools_listDirectoryContents.m
% tests fcn_DebugTools_listDirectoryContents.m, which has moved to
% RepoCensus: every call must stop with an error that says what to use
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
% - Put into the template's layout (W027 c)
%
% 2026_12_23 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_listDirectoryContents (W055, D099)
%   % * The function moved to RepoCensus, and its tests with it. The cases
%   %   % here check the error, and the MATLAB replacement it gives

% TO-DO:
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - (none open)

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

fprintf(1,'Figure: 1XXXXXX: DEMO cases\n');

%% DEMO case: what to type instead, with MATLAB's own dir
figNum = 10001;
fprintf(1,'Figure %.0f: DEMO case: what to type instead, with MATLAB''s own dir\n', figNum);

% For automatic testing only: a small folder, made fresh, holding
% a.m, notes.txt and Sub\c.m
folder = tempname;
mkdir(fullfile(folder,'Sub'));
writelines("x = 1;", fullfile(folder,'a.m'));
writelines("notes",  fullfile(folder,'notes.txt'));
writelines("x = 3;", fullfile(folder,'Sub','c.m'));

% Every .m file in the folder and its subfolders ('**' means "and every
% folder below")
fileList = dir(fullfile(folder,'**','*.m'));

% Everything, then only the files, then only the folders
allList    = dir(fullfile(folder,'**','*.*'));
onlyFiles  = allList(~[allList.isdir]);
onlyFolders = allList([allList.isdir]);

rmdir(folder,'s'); % For automatic testing only

assert(isequal(sort({fileList.name}), {'a.m','c.m'}));
assert(isequal(sort({onlyFiles.name}), {'a.m','c.m','notes.txt'}));
assert(any(strcmp({onlyFolders.name}, 'Sub')));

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

fprintf(1,'Figure: 2XXXXXX: TEST mode cases\n');

%% TEST case: every form of the old call stops, and says what to use
figNum = 20001;
fprintf(1,'Figure %.0f: TEST case: every form of the old call stops, and says what to use\n', figNum);

callsToTry = {
    @() fcn_DebugTools_listDirectoryContents({cd})
    @() fcn_DebugTools_listDirectoryContents({cd}, '*.m')
    @() fcn_DebugTools_listDirectoryContents({cd}, '*.m', 0, 1)
    @() fcn_DebugTools_listDirectoryContents()
    };
for ith_call = 1:numel(callsToTry)
    thisError = [];
    try
        fileList = callsToTry{ith_call}();
    catch thisError
    end
    assert(~isempty(thisError), 'The call should stop with an error');
    assert(strcmp(thisError.identifier, 'DebugTools:listDirectoryContents:movedToRepoCensus'));
    assert(contains(thisError.message, 'fcn_RepoCensus_listDirectoryContents'));
    assert(contains(thisError.message, 'dir(fullfile(folder,''**'',''*.m''))'));
end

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

fprintf(1,'Figure: 8XXXXXX: FAST mode cases\n');

%% FAST case: fid = -1 stops too
figNum = 80001;
fprintf(1,'Figure %.0f: FAST mode, fid = -1 stops too\n', figNum);

thisError = [];
try
    fileList = fcn_DebugTools_listDirectoryContents({cd}, '*.m', 0, -1);
catch thisError
end
assert(~isempty(thisError) && strcmp(thisError.identifier, 'DebugTools:listDirectoryContents:movedToRepoCensus'));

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
    %% ERROR for every call: the function has moved
    fcn_DebugTools_listDirectoryContents({cd});
end
