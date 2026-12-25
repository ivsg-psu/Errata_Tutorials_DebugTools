% script_test_fcn_DebugTools_installDependencies.m
% Tests fcn_DebugTools_installDependencies
% Written in 2023_01_25 by S.Brennan
%
% IVSG template: test script v1.0 (2026-11-29)

% REVISION HISTORY:
%
% 2023_01_25 by Sean Brennan, sbrennan@psu.edu
% - wrote the code originally,
%
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Formatted revision lists to Markdown format
%
% 2026_10_01 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_DebugTools_installDependencies
%   % * Updated URLs to match recent versions. Old versions no longer exist
%   % * Updated global flag settings to more clearly enter/exit test cases
%
% 2026_12_03 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_installDependencies
%   % * Asks GitHub for the newest release once, at the top, instead of
%   %   naming DebugTools_2026_09_25 (W004). A named release breaks the
%   %   test when that release is removed.
%   % * Sets the install flag by a name built from the release name
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_installDependencies (W027 c)
%   % * The template's layout: the three cases are DEMOs 10001-10003;
%   %   % new TEST 20001 (too few inputs stop with an error, no download);
%   %   % FAST and BUG sections shown, empty (each call downloads a release).
%   % * Each "Verify this now ... Paused" step is now a check in code
%   %   % (the folder is there, or not), so the test runs with no person.
%   % * The installs go into a folder in tempdir, not the folder MATLAB
%   %   % was in; the path and folder are put back at the end.
%   % * The "IVSG template: test script v1.0" line added (W027 e); no change to the code

% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Every section now sets the variables it uses, so it also passes when the
%   % release check runs it on its own (W077). No check changed
% - New fcn_INTERNAL_newestRelease asks GitHub once and keeps the answer

% TO-DO:
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - fill in to-do items here.

% Used by most sections. This is above the first section title on purpose:
% when the release check runs each section on its own, MATLAB runs this
% part before every one of them (W077).
originalPath = path;
workFolder = fullfile(tempdir, 'DebugTools_test_installDependencies');

%% Set up the workspace
close all

% Clear prior global variable flags
clear global FLAG_*

% The function installs under the current folder, so the cases run in a
% folder of their own in tempdir. The folder and path are put back at the
% end; the starting folder is kept where the last section can read it.
setappdata(groot, 'DebugTools_test_installDependencies_startFolder', cd);
if isfolder(workFolder)
    rmdir(workFolder, 's');
end
mkdir(workFolder);
cd(workFolder);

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

%% DEMO case: install the newest release into Utilities
figNum = 10001;
fprintf(1,'Figure %.0f: DEMO case: install the newest release into Utilities\n', figNum);
[latestTag, latestURL] = fcn_INTERNAL_newestRelease;   % name and zip address

% NOTE: this installs under the current directory!
% Define the name of subfolder to be created in "Utilities" subfolder
dependency_name = latestTag;

% Clear prior global variable flags so that this function works in
% situations where the install was done previously
clear global FLAG_*

% Define sub-subfolders that are in the code package that also need to be
% added to the MATLAB path after install. Leave empty ({}) to only add
% the subfolder path without any sub-subfolder path additions.
dependency_subfolders = {'Functions','Data'};

% Define a universal resource locator (URL) pointing to the zip file to
% install. For example, here is the zip file location to the Debugtools
% package on GitHub:
dependency_url = latestURL;

% Call the function to do the install
fcn_DebugTools_installDependencies(dependency_name, dependency_subfolders, dependency_url)

% Check: the library and its subfolders are there, and on the path
installedFunctions = fullfile(workFolder,'Utilities',dependency_name,'Functions');
assert(isfolder(installedFunctions));
assert(isfolder(fullfile(workFolder,'Utilities',dependency_name,'Data')));
assert(contains(path, installedFunctions));

% Put the path back, and remove the example Utilities folder
path(originalPath);
rmdir(fullfile(workFolder,'Utilities'),'s');

%% DEMO case: called again, the global flag stops a second install
figNum = 10002;
fprintf(1,'Figure %.0f: DEMO case: called again, the global flag stops a second install\n', figNum);
[latestTag, latestURL] = fcn_INTERNAL_newestRelease;   % name and zip address

% Define the name of subfolder to be created in "Utilities" subfolder
dependency_name = latestTag;

% Clear prior global variable flags so that this function works in
% situations where the install was done previously
clear global FLAG_*

% Set the install flag by hand. Its name is built from the release name
% the same way fcn_DebugTools_installDependencies builds it, for example
% FLAG_DEBUGTOOLS_2026_09_25_FOLDERS_INITIALIZED
% NOTE: eval is used on purpose here (an eval pass-through): the flag's
% name is only known at run time, and the function itself sets it the
% same way. Use eval only for cases like this one.
flag_varname = upper(cat(2,'flag_',dependency_name,'_Folders_Initialized'));
eval(sprintf('global %s',flag_varname));
eval(sprintf('%s = 1;',flag_varname));

% Define sub-subfolders that are in the code package that also need to be
% added to the MATLAB path after install. Leave empty ({}) to only add
% the subfolder path without any sub-subfolder path additions.
dependency_subfolders = {'Functions','Data'};

% Define a universal resource locator (URL) pointing to the zip file to
% install. For example, here is the zip file location to the Debugtools
% package on GitHub:
dependency_url = latestURL;

% Call the function to do the install
fcn_DebugTools_installDependencies(dependency_name, dependency_subfolders, dependency_url)

% Check: nothing was installed, not even the Utilities folder
assert(~isfolder(fullfile(workFolder,'Utilities')));

%% DEMO case: the override flag installs even with the global flag set
figNum = 10003;
fprintf(1,'Figure %.0f: DEMO case: the override flag installs even with the global flag set\n', figNum);
[latestTag, latestURL] = fcn_INTERNAL_newestRelease;   % name and zip address

% Define the name of subfolder to be created in "Utilities" subfolder
dependency_name = latestTag;

% Set the install flag by hand, as in the case above
flag_varname = upper(cat(2,'flag_',dependency_name,'_Folders_Initialized'));
eval(sprintf('global %s',flag_varname));
eval(sprintf('%s = 1;',flag_varname));

% Define sub-subfolders that are in the code package that also need to be
% added to the MATLAB path after install. Leave empty ({}) to only add
% the subfolder path without any sub-subfolder path additions.
dependency_subfolders = {'Functions','Data'};

% Define a universal resource locator (URL) pointing to the zip file to
% install. For example, here is the zip file location to the Debugtools
% package on GitHub:
dependency_url = latestURL;

% Call the function to do the install, with override
override = 1;
fcn_DebugTools_installDependencies(dependency_name, dependency_subfolders, dependency_url,override)

% Check: the library is there
assert(isfolder(fullfile(workFolder,'Utilities',dependency_name,'Functions')));

% Put the path back, and remove the example Utilities folder
path(originalPath);
rmdir(fullfile(workFolder,'Utilities'),'s');

% Clear prior global variable flags so that this function works in
% future
clear global FLAG_*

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

%% TEST case: too few inputs stop with an error (nothing is downloaded)
figNum = 20001;
fprintf(1,'Figure %.0f: TEST case: too few inputs stop with an error (nothing is downloaded)\n', figNum);

errorMessage = '';
try
    fcn_DebugTools_installDependencies('DebugTools_2026_12_24');
catch thisError
    errorMessage = thisError.message;
end
fprintf(1,'  stopped with: %s\n', errorMessage);
assert(~isempty(errorMessage));
assert(~isfolder(fullfile(workFolder,'Utilities')));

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
% (none: every call downloads a release from GitHub, so the cases above
% are kept to three downloads. The fourth input is the override flag; -1
% in that place also skips the input checks.)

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
    % Incorrect arguments
    fcn_DebugTools_installDependencies('DebugTools_2026_12_24');
end

%% Clean up: back to the starting folder and path, made-up folder removed
cd(getappdata(groot, 'DebugTools_test_installDependencies_startFolder'));
rmappdata(groot, 'DebugTools_test_installDependencies_startFolder');
path(originalPath);
rmdir(workFolder, 's');
clear global FLAG_*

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

%% fcn_INTERNAL_newestRelease
function [releaseTag, zipURL] = fcn_INTERNAL_newestRelease
% The name of DebugTools' newest release, and the address of its zip file.
% Asks GitHub, so this test never names a release that might later be
% removed (the same approach as autoInstallRepos). The answer is kept, so
% GitHub is asked once, however many cases use it.
persistent keptTag
owner    = 'ivsg-psu';
repoName = 'Errata_Tutorials_DebugTools';
if isempty(keptTag)
    latestReleaseStruct = fcn_DebugTools_findLatestGitHubRelease(owner, repoName, (-1));
    keptTag = latestReleaseStruct.tag_name;
end
releaseTag = keptTag;
zipURL = cat(2,'https://github.com/',owner,'/',repoName, ...
    '/archive/refs/tags/',releaseTag,'.zip');
end % Ends fcn_INTERNAL_newestRelease
