% script_test_fcn_DebugTools_autoInstallRepos.m
% Tests fcn_DebugTools_autoInstallRepos
% Written in 2025_11_10 by S.Brennan
%
% IVSG template: test script v1.0 (2026-11-29)

% REVISION HISTORY:
% 
% 2025_11_10 by Sean Brennan, sbrennan@psu.edu
% - wrote the code originally using
%   % script_test_fcn_DebugTools_installDependencies as a starter
%
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Formatted revision lists to Markdown format
% 
% 2026_10_01 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_DebugTools_autoInstallRepos
%   % * Verified that the script still works with edits to function
%
% 2026_12_03 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_autoInstallRepos
%   % * Runs in a temporary folder that stands for a user's repo, not
%   %   % in the current folder: the installer no longer makes an
%   %   % Installer folder inside DebugTools (W008), and the tests delete
%   %   % <current folder>\Utilities
%   % * New TEST cases for the 2026_12_03b fixes: newest installed
%   %   % release picked by date (20005); GitHub asked once, look-alike
%   %   % library kept, Installer copy made (20006); no Installer folder
%   %   % inside DebugTools (20007); the installer's INTERNAL copies still
%   %   % match their real functions (20008); an older installer hands
%   %   % off to a newer one exactly once, refreshing the Installer copy
%   %   % first, and a newer one never hands off to an older one (20009)
%
% 2026_12_03c by Sean Brennan (drafted with Claude)
% - W005: TEST 20008's list also checks the installer's copy of
%   tagFromReleasesPage (the redirect lookup) against the real one;
%   TEST 20006 now expects 0 API requests (1 still allowed)
%
% 2026_12_04 by Sean Brennan (drafted with Claude)
% - W010: TESTs 20010 (near the limit: installed libraries used, newest
%   by marker file, nothing downloaded), 20011 (near the limit, nothing
%   installed: the error explains and says when to come back), 20012 (a
%   forced run contacts GitHub, then the force is cleared; marker written);
%   the drift check covers the copy of queryGitHubRateLimit
%
% 2026_12_04b by Sean Brennan (drafted with Claude)
% - W011: the path is split with pathsep (';' on Windows, ':' on Mac and
%   Linux) in all 4 places, not ';' only
%
% 2026_12_04 by Sean Brennan (drafted with Claude; for the release after
% DebugTools_2026_12_04b)
% - W012: TESTs 20013 (a chain A -> B -> C), 20014 (a diamond: D used
%   once), 20015 (a cycle stops), 20016 (two libraries missing: one error
%   names both, nothing added to the path; D030), 20017 (a chain deeper
%   than 10 stops, the chain printed), 20018 (old and new releases mixed:
%   some with dependencies.json, some without); all in installed-only mode with
%   stand-in folders, so no GitHub request is used. The drift check
%   covers the copy of readDependencyList
%
% 2026_12_06 by Sean Brennan (drafted with Claude)
% - W017: TESTs 20019 (one repo listed three ways: used once), 20020 (a
%   library listing the repo being set up: not installed into itself),
%   20021 (a library outside ivsg-psu: used, with a note), 20022 (no
%   dependencies.json: named only with the debug flag on, D043), 20023
%   (the error for a repo GitHub cannot find; message only, no request)
% - The drift check (20008) now reads the files MATLAB actually runs
%   (which), not always those in Functions, so a copy being tested
%   elsewhere is the one checked
%
% 2026_12_08 by Sean Brennan (drafted with Claude)
% - W027 a: the drift check (20008) allows the installer copies' new
%   closing lines, "end % Ends fcn_INTERNAL_<name>"
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_autoInstallRepos (W027 e)
%   % * Added the "IVSG template: test script v1.0" line, as in the
%   %   % template's example files. No change to the code
%
% 2026_12_11 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_autoInstallRepos (W039)
%   % * fcn_INTERNAL_normalizeCode also drops a Code Analyzer pragma at
%   %   % the end of a line (%#ok<...>), so the internal copies are
%   %   % compared by their code alone

% TO-DO:
% 
% 2025_11_12 by Sean Brennan, sbrennan@psu.edu
% - Add input argument checking
% - Add fastmode tests



%% Set up the workspace
close all

% Run in a temporary folder that stands for a user's repo. Two reasons:
% the installer makes an Installer folder in a user's repo but NOT inside
% DebugTools itself (W008), and these tests delete <current folder>\Utilities.
% This script is run from the DebugTools root folder, after the demo's
% path setup, so the DebugTools functions are already on the path.
debugToolsRootFolder = pwd;
installerSourceFile  = fullfile(debugToolsRootFolder,'Functions','fcn_DebugTools_autoInstallRepos.m');
assert(isfile(installerSourceFile), 'Run this script from the DebugTools root folder.');
% The copy checks below read the installer that MATLAB will actually run,
% which is not always the one in Functions (a copy being tested elsewhere
% may come first on the path; W017)
installerSourceFile  = which('fcn_DebugTools_autoInstallRepos');
testRootFolder = tempname;
mkdir(testRootFolder);
cd(testRootFolder);
fprintf(1,'Installer tests run in the temporary folder: %s\n', testRootFolder);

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

%% DEMO case: basic test case installing DebugTools only, no Installer
figNum = 10001;
titleString = sprintf('DEMO case: basic test case installing DebugTools only, no Installer');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
% figure(figNum); clf;

fullPathToInstaller = fullfile(pwd,'Installer');
if exist(fullPathToInstaller,'dir')
    rmdir('Installer','s');
end

% Remove the folders from path, to avoid deletion warnings
fcn_INTERNAL_clearUtilitiesFromPathAndFolders;

% Confirm that the Utilities are NOT installed
tempPath = dir(fullfile(pwd,'Utilities','DebugTools*'));
assert(isempty(tempPath));

% Define a universal resource locator (URL) pointing to the zip file to
% install. For example, here is the zip file location to the Debugtools
% package on GitHub:
clear dependencyURLs dependencySubfolders
dependencyURLs = 'https://github.com/ivsg-psu/Errata_Tutorials_DebugTools';

% Define sub-subfolders that are in the code package that also need to be
% added to the MATLAB path after install. Leave empty ({}) to only add
% the subfolder path without any sub-subfolder path additions.
dependencySubfolders = {'Functions','Data'};

% Do we want to force the installs?
flagForceInstalls = 0;

% Call the function to do the install
fcn_DebugTools_autoInstallRepos(dependencyURLs, dependencySubfolders, (flagForceInstalls), (figNum));

% Confirm that the Utilities were installed
tempPath = dir(fullfile(pwd,'Utilities','DebugTools*'));
assert(~isempty(tempPath));

% Remove the folders from path, to avoid deletion warnings
fcn_INTERNAL_clearUtilitiesFromPathAndFolders;
tempPath = dir(fullfile(pwd,'Utilities','DebugTools*'));
assert(isempty(tempPath));

% Show that the Installer directory was created
assert(exist(fullPathToInstaller,'dir'))


% sgtitle(titleString, 'Interpreter','none');

% % Check variable types
% assert(isnumeric(visibilityMatrix));
% assert(isstruct(visibilityDetailsEachFromPoint));
% 
% % Check variable sizes
% NpolyVertices = length([polytopes.xv]);
% assert(size(visibilityMatrix,1)==NpolyVertices+2);
% assert(size(visibilityMatrix,2)==NpolyVertices+2);
% assert(size(visibilityDetailsEachFromPoint,2)==NpolyVertices+2);
% 
% % Check variable values
% % Check manually
% 
% % Make sure plot opened up
% assert(isequal(get(gcf,'Number'),figNum));

%% DEMO case: auto-installing several repos (Debug is automatic)
figNum = 10002;
titleString = sprintf('DEMO case: auto-installing several repos (Debug is automatic)');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
% figure(figNum); clf;

% currentFolder = pwd;
% 
% mkdir('TempTestFolder');
% cd('TempTestFolder');

% Remove the folders from path, to avoid deletion warnings
fcn_INTERNAL_clearUtilitiesFromPathAndFolders;

% Confirm that the Utilities are NOT installed
tempPath = dir(fullfile(pwd,'Utilities','DebugTools*'));
assert(isempty(tempPath));

% Define a universal resource locator (URL) pointing to the repos of
% dependencies to install. Note that DebugTools is always installed
% automatically, first, even if not listed:
clear dependencyURLs dependencySubfolders
ith_repo = 0;

ith_repo = ith_repo+1;
dependencyURLs{ith_repo} = 'https://github.com/ivsg-psu/PathPlanning_MapTools_MapGenClassLibrary';
dependencySubfolders{ith_repo} = {'Functions','testFixtures','GridMapGen'};

ith_repo = ith_repo+1;
dependencyURLs{ith_repo} = 'https://github.com/ivsg-psu/PathPlanning_PathTools_PathClassLibrary';
dependencySubfolders{ith_repo} = {'Functions','Data'};

ith_repo = ith_repo+1;
dependencyURLs{ith_repo} = 'https://github.com/ivsg-psu/FieldDataCollection_VisualizingFieldData_PlotRoad';
dependencySubfolders{ith_repo} = {'Functions','Data'};

ith_repo = ith_repo+1;
dependencyURLs{ith_repo} = 'https://github.com/ivsg-psu/PathPlanning_GeomTools_GeomClassLibrary';
dependencySubfolders{ith_repo} = {'Functions','Data'};



% Define sub-subfolders that are in the code package that also need to be
% added to the MATLAB path after install. Leave empty ({}) to only add
% the subfolder path without any sub-subfolder path additions.

% Do we want to force the installs?
flagForceInstalls = 0;

% Call the function to do the install
fcn_DebugTools_autoInstallRepos(dependencyURLs, dependencySubfolders, (flagForceInstalls), (figNum));

% Confirm that the Utilities were installed
tempPath = dir(fullfile(pwd,'Utilities','DebugTools*'));
assert(~isempty(tempPath));

% Remove the folders from path, to avoid deletion warnings
fcn_INTERNAL_clearUtilitiesFromPathAndFolders;
tempPath = dir(fullfile(pwd,'Utilities','DebugTools*'));
assert(isempty(tempPath));

% sgtitle(titleString, 'Interpreter','none');

% % Check variable types
% assert(isnumeric(visibilityMatrix));
% assert(isstruct(visibilityDetailsEachFromPoint));
% 
% % Check variable sizes
% NpolyVertices = length([polytopes.xv]);
% assert(size(visibilityMatrix,1)==NpolyVertices+2);
% assert(size(visibilityMatrix,2)==NpolyVertices+2);
% assert(size(visibilityDetailsEachFromPoint,2)==NpolyVertices+2);
% 
% % Check variable values
% % Check manually
% 
% % Make sure plot opened up
% assert(isequal(get(gcf,'Number'),figNum));

%% DEMO case: calling using a function handle, to avoid adding to Path
figNum = 10003;
titleString = sprintf('DEMO case: calling using a function handle, to avoid adding to Path');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
% figure(figNum); clf;

% currentFolder = pwd;
% 
% mkdir('TempTestFolder');
% cd('TempTestFolder');

% Remove the folders from path, to avoid deletion warnings
fcn_INTERNAL_clearUtilitiesFromPathAndFolders;

% Confirm that the Utilities are NOT installed
tempPath = dir(fullfile(pwd,'Utilities','DebugTools*'));
assert(isempty(tempPath));

% Define a universal resource locator (URL) pointing to the zip file to
% install. For example, here is the zip file location to the Debugtools
% package on GitHub:
clear dependencyURLs dependencySubfolders
dependencyURLs = 'https://github.com/ivsg-psu/Errata_Tutorials_DebugTools';

% Define sub-subfolders that are in the code package that also need to be
% added to the MATLAB path after install. Leave empty ({}) to only add
% the subfolder path without any sub-subfolder path additions.
dependencySubfolders = {'Functions','Data'};

% Do we want to force the installs?
flagForceInstalls = 0;

% Navigate to the Installer directory
currentFolder = pwd;
cd('Installer');
% Create a function handle
func_handle = @fcn_DebugTools_autoInstallRepos; 

% Return to the original directory
cd(currentFolder); 

% Call the function to do the install
func_handle(dependencyURLs, dependencySubfolders, (flagForceInstalls), (figNum));

% Confirm that the Utilities were installed
tempPath = dir(fullfile(pwd,'Utilities','DebugTools*'));
assert(~isempty(tempPath));

% Remove the folders from path, to avoid deletion warnings
fcn_INTERNAL_clearUtilitiesFromPathAndFolders;
tempPath = dir(fullfile(pwd,'Utilities','DebugTools*'));
assert(isempty(tempPath));

% sgtitle(titleString, 'Interpreter','none');

% % Check variable types
% assert(isnumeric(visibilityMatrix));
% assert(isstruct(visibilityDetailsEachFromPoint));
% 
% % Check variable sizes
% NpolyVertices = length([polytopes.xv]);
% assert(size(visibilityMatrix,1)==NpolyVertices+2);
% assert(size(visibilityMatrix,2)==NpolyVertices+2);
% assert(size(visibilityDetailsEachFromPoint,2)==NpolyVertices+2);
% 
% % Check variable values
% % Check manually
% 
% % Make sure plot opened up
% assert(isequal(get(gcf,'Number'),figNum));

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

%% TEST case: two Debug install requests, resulting in only one actual install
figNum = 20001;
titleString = sprintf('TEST case: two Debug install requests, resulting in only one actual install');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
% figure(figNum); clf;

% Remove the folders from path, to avoid deletion warnings
fcn_INTERNAL_clearUtilitiesFromPathAndFolders;

% Confirm that the Utilities are NOT installed
tempPath = dir(fullfile(pwd,'Utilities','DebugTools*'));
assert(isempty(tempPath));

% Define a universal resource locator (URL) pointing to the zip file to
% install. For example, here is the zip file location to the Debugtools
% package on GitHub:
clear dependencyURLs dependencySubfolders
dependencyURLs{1,1} = 'https://github.com/ivsg-psu/Errata_Tutorials_DebugTools/archive/refs/tags/DebugTools_v2025_11_06.zip';
dependencySubfolders{1,1} = {'Functions','Data'};
dependencyURLs{2,1} = 'https://github.com/ivsg-psu/Errata_Tutorials_DebugTools/archive/refs/tags/DebugTools_v2025_09_19c.zip';
dependencySubfolders{2,1} = {'Functions','Data'};


% Do we want to force the installs?
flagForceInstalls = 0;

% Call the function to do the install
fcn_DebugTools_autoInstallRepos(dependencyURLs, dependencySubfolders, (flagForceInstalls), (figNum));

% Confirm that the Utilities were installed
tempPath = dir(fullfile(pwd,'Utilities','DebugTools*'));
assert(~isempty(tempPath));

% Remove the folders from path, to avoid deletion warnings
fcn_INTERNAL_clearUtilitiesFromPathAndFolders;
tempPath = dir(fullfile(pwd,'Utilities','DebugTools*'));
assert(isempty(tempPath));

% sgtitle(titleString, 'Interpreter','none');

% % Check variable types
% assert(isnumeric(visibilityMatrix));
% assert(isstruct(visibilityDetailsEachFromPoint));
% 
% % Check variable sizes
% NpolyVertices = length([polytopes.xv]);
% assert(size(visibilityMatrix,1)==NpolyVertices+2);
% assert(size(visibilityMatrix,2)==NpolyVertices+2);
% assert(size(visibilityDetailsEachFromPoint,2)==NpolyVertices+2);
% 
% % Check variable values
% % Check manually
% 
% % Make sure plot opened up
% assert(isequal(get(gcf,'Number'),figNum));

%% TEST case: old Debug install automatically replaced by new one
figNum = 20002;
titleString = sprintf('TEST case: two old Debug installs, resulting in only one actual new install');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
% figure(figNum); clf;

% Remove the folders from path, to avoid deletion warnings
fcn_INTERNAL_clearUtilitiesFromPathAndFolders;

% Confirm that the Utilities are NOT installed
tempPath = dir(fullfile(pwd,'Utilities','DebugTools*'));
assert(isempty(tempPath));

% Install first OLD version of DebugTools. 
% Use installDependencies function to
% force the install to use old version.
% NOTE: this installs under the current directory!
% Define the name of subfolder to be created in "Utilities" subfolder
dependency_name = 'DebugTools_v2025_07_15';

% Define sub-subfolders that are in the code package that also need to be
% added to the MATLAB path after install. Leave empty ({}) to only add
% the subfolder path without any sub-subfolder path additions.
dependency_subfolders = {'Functions','Data'};

% Define a universal resource locator (URL) pointing to the zip file to
% install. For example, here is the zip file location to the Debugtools
% package on GitHub:
dependency_url = 'https://github.com/ivsg-psu/Errata_Tutorials_DebugTools/archive/refs/tags/DebugTools_v2025_07_15.zip';

% Call the function to do the install
fcn_DebugTools_installDependencies(dependency_name, dependency_subfolders, dependency_url)

% Make sure install worked
tempPath = dir(fullfile(pwd,'Utilities','DebugTools_v2025_07_15'));
assert(~isempty(tempPath));

% Install second OLD version of DebugTools. 
% Use installDependencies function to
% force the install to use old version.
% NOTE: this installs under the current directory!
% Define the name of subfolder to be created in "Utilities" subfolder
dependency_name = 'DebugTools_v2025_09_19';

% Define sub-subfolders that are in the code package that also need to be
% added to the MATLAB path after install. Leave empty ({}) to only add
% the subfolder path without any sub-subfolder path additions.
dependency_subfolders = {'Functions','Data'};

% Define a universal resource locator (URL) pointing to the zip file to
% install. For example, here is the zip file location to the Debugtools
% package on GitHub:
dependency_url = 'https://github.com/ivsg-psu/Errata_Tutorials_DebugTools/archive/refs/tags/DebugTools_v2025_09_19.zip';

% Call the function to do the install
fcn_DebugTools_installDependencies(dependency_name, dependency_subfolders, dependency_url)

% Make sure install worked
tempPath = dir(fullfile(pwd,'Utilities','DebugTools_v2025_09_19'));
assert(~isempty(tempPath));



% Now, using one of the SAME URLs as listed above, show that the install
% overwrites old versions to install the new version.

% Define a universal resource locator (URL) pointing to the zip file to
% install. For example, here is the zip file location to the Debugtools
% package on GitHub:
clear dependencyURLs dependencySubfolders
dependencyURLs = 'https://github.com/ivsg-psu/Errata_Tutorials_DebugTools/blob/main/Releases/DebugTools_v2023_01_25.zip?raw=true';
dependencySubfolders{1,1} = {'Functions','Data'};


% Do we want to force the installs?
flagForceInstalls = 0;

% Call the function to do the install
fcn_DebugTools_autoInstallRepos(dependencyURLs, dependencySubfolders, (flagForceInstalls), (figNum));

% Confirm that the Utilities were installed
tempPath = dir(fullfile(pwd,'Utilities','DebugTools*'));
assert(~isempty(tempPath));

% Confirm that this install does NOT include old version!
tempPath = dir(fullfile(pwd,'Utilities','DebugTools_v2023_01_25'));
assert(isempty(tempPath));

% Remove the folders from path, to avoid deletion warnings
fcn_INTERNAL_clearUtilitiesFromPathAndFolders;
tempPath = dir(fullfile(pwd,'Utilities','DebugTools*'));
assert(isempty(tempPath));

% sgtitle(titleString, 'Interpreter','none');

% % Check variable types
% assert(isnumeric(visibilityMatrix));
% assert(isstruct(visibilityDetailsEachFromPoint));
% 
% % Check variable sizes
% NpolyVertices = length([polytopes.xv]);
% assert(size(visibilityMatrix,1)==NpolyVertices+2);
% assert(size(visibilityMatrix,2)==NpolyVertices+2);
% assert(size(visibilityDetailsEachFromPoint,2)==NpolyVertices+2);
% 
% % Check variable values
% % Check manually
% 
% % Make sure plot opened up
% assert(isequal(get(gcf,'Number'),figNum));

%% TEST case: 2 old and 1 current Debug install. Skips install and cleans.
figNum = 20003;
titleString = sprintf('TEST case: 2 old and 1 current Debug install. Skips install and cleans.');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
% figure(figNum); clf;

% Remove the folders from path, to avoid deletion warnings
fcn_INTERNAL_clearUtilitiesFromPathAndFolders;

% Confirm that the Utilities are NOT installed
tempPath = dir(fullfile(pwd,'Utilities','DebugTools*'));
assert(isempty(tempPath));

% Install first OLD version of DebugTools. 
% Use installDependencies function to
% force the install to use old version.
% NOTE: this installs under the current directory!
% Define the name of subfolder to be created in "Utilities" subfolder
dependency_name = 'DebugTools_v2025_07_15';

% Define sub-subfolders that are in the code package that also need to be
% added to the MATLAB path after install. Leave empty ({}) to only add
% the subfolder path without any sub-subfolder path additions.
dependency_subfolders = {'Functions','Data'};

% Define a universal resource locator (URL) pointing to the zip file to
% install. For example, here is the zip file location to the Debugtools
% package on GitHub:
dependency_url = 'https://github.com/ivsg-psu/Errata_Tutorials_DebugTools/archive/refs/tags/DebugTools_v2025_07_15.zip';

% Call the function to do the install
fcn_DebugTools_installDependencies(dependency_name, dependency_subfolders, dependency_url)

% Make sure install worked
tempPath = dir(fullfile(pwd,'Utilities','DebugTools_v2025_07_15'));
assert(~isempty(tempPath));

% Install second OLD version of DebugTools. 
% Use installDependencies function to
% force the install to use old version.
% NOTE: this installs under the current directory!
% Define the name of subfolder to be created in "Utilities" subfolder
dependency_name = 'DebugTools_v2025_09_19';

% Define sub-subfolders that are in the code package that also need to be
% added to the MATLAB path after install. Leave empty ({}) to only add
% the subfolder path without any sub-subfolder path additions.
dependency_subfolders = {'Functions','Data'};

% Define a universal resource locator (URL) pointing to the zip file to
% install. For example, here is the zip file location to the Debugtools
% package on GitHub:
dependency_url = 'https://github.com/ivsg-psu/Errata_Tutorials_DebugTools/archive/refs/tags/DebugTools_v2025_09_19.zip';

% Call the function to do the install
fcn_DebugTools_installDependencies(dependency_name, dependency_subfolders, dependency_url)

% Make sure install worked
tempPath = dir(fullfile(pwd,'Utilities','DebugTools_v2025_09_19'));
assert(~isempty(tempPath));


% Install NEW version of DebugTools. 
owner = 'ivsg-psu';
repoName = 'Errata_Tutorials_DebugTools';

% Check latest release
latestReleaseStruct = fcn_DebugTools_findLatestGitHubRelease(owner, repoName, (-1));
dependency_name      = latestReleaseStruct.tag_name;
dependency_subfolders = {'Functions','Data'};
dependency_url        = cat(2,'https://github.com/',...
    owner,'/',...
    repoName,'/archive/refs/tags/',...
    dependency_name,'.zip');


% Use installDependencies function to
% force the install to use old version.
% Call the function to do the install
fcn_DebugTools_installDependencies(dependency_name, dependency_subfolders, dependency_url)

% Make sure install worked
pathName = fullfile(pwd,'Utilities',dependency_name);
tempPath = dir(pathName);
assert(~isempty(tempPath));

% Remove the folder from the path
% Clear out any path directories under Utilities
% Otherwise, test that follows will call subdirectory 
path_dirs = regexp(path,pathsep,'split');
for ith_dir = 1:length(path_dirs)
    utility_flag = strfind(path_dirs{ith_dir},pathName);
    if ~isempty(utility_flag)
        rmpath(path_dirs{ith_dir});
    end
end



% Now, using one of the SAME OLD URLs as listed above, show that the install
% overwrites old versions to install the new version.

% Define a universal resource locator (URL) pointing to the zip file to
% install. For example, here is the zip file location to the Debugtools
% package on GitHub:
clear dependencyURLs dependencySubfolders
dependencyURLs = 'https://github.com/ivsg-psu/Errata_Tutorials_DebugTools/blob/main/Releases/DebugTools_v2023_01_25.zip?raw=true';
dependencySubfolders{1,1} = {'Functions','Data'};


% Do we want to force the installs?
flagForceInstalls = 0;

% Call the function to do the install
fcn_DebugTools_autoInstallRepos(dependencyURLs, dependencySubfolders, (flagForceInstalls), (figNum));

% Confirm that the Utilities were installed
tempPath = dir(fullfile(pwd,'Utilities','DebugTools*'));
assert(~isempty(tempPath));

% Confirm that this install does NOT include old version!
tempPath = dir(fullfile(pwd,'Utilities','DebugTools_v2023_01_25'));
assert(isempty(tempPath));

% Remove the folders from path, to avoid deletion warnings
fcn_INTERNAL_clearUtilitiesFromPathAndFolders;
tempPath = dir(fullfile(pwd,'Utilities','DebugTools*'));
assert(isempty(tempPath));

% sgtitle(titleString, 'Interpreter','none');

% % Check variable types
% assert(isnumeric(visibilityMatrix));
% assert(isstruct(visibilityDetailsEachFromPoint));
% 
% % Check variable sizes
% NpolyVertices = length([polytopes.xv]);
% assert(size(visibilityMatrix,1)==NpolyVertices+2);
% assert(size(visibilityMatrix,2)==NpolyVertices+2);
% assert(size(visibilityDetailsEachFromPoint,2)==NpolyVertices+2);
% 
% % Check variable values
% % Check manually
% 
% % Make sure plot opened up
% assert(isequal(get(gcf,'Number'),figNum));


%% TEST case: 1 old and many current install. Skips installs and cleans.
figNum = 20004;
titleString = sprintf('DEMO case: auto-installing several repos (Debug is automatic), with one old');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
% figure(figNum); clf;

% Remove the folders from path, to avoid deletion warnings
fcn_INTERNAL_clearUtilitiesFromPathAndFolders;

% Confirm that the Utilities are NOT installed
tempPath = dir(fullfile(pwd,'Utilities','DebugTools*'));
assert(isempty(tempPath));

%%%%%%%%%%
% Set up situation
% Install first OLD version of MapGen. 
% Use installDependencies function to
% force the install to use old version.
% NOTE: this installs under the current directory!
% Define the name of subfolder to be created in "Utilities" subfolder
dependency_name = 'MapGenClass_v2025_10_07';

% Define sub-subfolders that are in the code package that also need to be
% added to the MATLAB path after install. Leave empty ({}) to only add
% the subfolder path without any sub-subfolder path additions.
dependency_subfolders = {'Functions','testFixtures','GridMapGen'};

% Define a universal resource locator (URL) pointing to the zip file to
% install. For example, here is the zip file location to the Debugtools
% package on GitHub:
dependency_url = 'https://github.com/ivsg-psu/PathPlanning_MapTools_MapGenClassLibrary/archive/refs/tags/MapGenClass_v2025_10_07.zip';

% Call the function to do the install
fcn_DebugTools_installDependencies(dependency_name, dependency_subfolders, dependency_url)

% Make sure install worked
tempPath = dir(fullfile(pwd,'Utilities','MapGenClass_v2025_10_07'));
assert(~isempty(tempPath));


% Install NEW version of PathClass. 
owner = 'ivsg-psu';
repoName = 'PathPlanning_PathTools_PathClassLibrary';

% Check latest release
latestReleaseStruct = fcn_DebugTools_findLatestGitHubRelease(owner, repoName, (-1));
dependency_name      = latestReleaseStruct.tag_name;
dependency_subfolders = {'Functions','Data'};
dependency_url        = cat(2,'https://github.com/',...
    owner,'/',...
    repoName,'/archive/refs/tags/',...
    dependency_name,'.zip');


% Use installDependencies function to
% force the install to use old version.
% Call the function to do the install
fcn_DebugTools_installDependencies(dependency_name, dependency_subfolders, dependency_url)

% Make sure install worked
pathName = fullfile(pwd,'Utilities',dependency_name);
tempPath = dir(pathName);
assert(~isempty(tempPath));

% Remove the folder from the path
% Clear out any path directories under Utilities
% Otherwise, test that follows will call subdirectory 
path_dirs = regexp(path,pathsep,'split');
for ith_dir = 1:length(path_dirs)
    utility_flag = strfind(path_dirs{ith_dir},pathName);
    if ~isempty(utility_flag)
        rmpath(path_dirs{ith_dir});
    end
end


%%%%%%%%%%%%
% Prep for install
% Define a universal resource locator (URL) pointing to the zip file to
% install. For example, here is the zip file location to the Debugtools
% package on GitHub:
clear dependencyURLs dependencySubfolders
ith_repo = 0;

ith_repo = ith_repo+1;
dependencyURLs{ith_repo} = 'https://github.com/ivsg-psu/PathPlanning_MapTools_MapGenClassLibrary';
dependencySubfolders{ith_repo} = {'Functions','testFixtures','GridMapGen'};

ith_repo = ith_repo+1;
dependencyURLs{ith_repo} = 'https://github.com/ivsg-psu/PathPlanning_PathTools_PathClassLibrary';
dependencySubfolders{ith_repo} = {'Functions','Data'};

ith_repo = ith_repo+1;
dependencyURLs{ith_repo} = 'https://github.com/ivsg-psu/FieldDataCollection_VisualizingFieldData_PlotRoad';
dependencySubfolders{ith_repo} = {'Functions','Data'};

ith_repo = ith_repo+1;
dependencyURLs{ith_repo} = 'https://github.com/ivsg-psu/PathPlanning_GeomTools_GeomClassLibrary';
dependencySubfolders{ith_repo} = {'Functions','Data'};



% Define sub-subfolders that are in the code package that also need to be
% added to the MATLAB path after install. Leave empty ({}) to only add
% the subfolder path without any sub-subfolder path additions.

% Do we want to force the installs?
flagForceInstalls = 0;

% Call the function to do the install
fcn_DebugTools_autoInstallRepos(dependencyURLs, dependencySubfolders, (flagForceInstalls), (figNum));

% Confirm that the Utilities were installed
tempPath = dir(fullfile(pwd,'Utilities','DebugTools*'));
assert(~isempty(tempPath));

% Remove the folders from path, to avoid deletion warnings
fcn_INTERNAL_clearUtilitiesFromPathAndFolders;
tempPath = dir(fullfile(pwd,'Utilities','DebugTools*'));
assert(isempty(tempPath));

% sgtitle(titleString, 'Interpreter','none');

% % Check variable types
% assert(isnumeric(visibilityMatrix));
% assert(isstruct(visibilityDetailsEachFromPoint));
% 
% % Check variable sizes
% NpolyVertices = length([polytopes.xv]);
% assert(size(visibilityMatrix,1)==NpolyVertices+2);
% assert(size(visibilityMatrix,2)==NpolyVertices+2);
% assert(size(visibilityDetailsEachFromPoint,2)==NpolyVertices+2);
% 
% % Check variable values
% % Check manually
% 
% % Make sure plot opened up
% assert(isequal(get(gcf,'Number'),figNum));

%% TEST case: the newest installed release is picked by date, not alphabet
figNum = 20005;
titleString = sprintf('TEST case: the newest installed release is picked by date, not alphabet');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% fcn_INTERNAL_findNewestReleaseFolder is a local function inside the
% installer, so it cannot be called from here. Its text is copied into a
% temporary function file and tested there (no internet needed).
helperFolder = fullfile(testRootFolder,'helperCopy');
mkdir(helperFolder);
fcn_INTERNAL_copyLocalFunctionToFile(installerSourceFile, ...
    'fcn_INTERNAL_findNewestReleaseFolder', 'testCopy_findNewestReleaseFolder', helperFolder);
addpath(helperFolder);

% Fake installed releases: alphabetically, DebugTools_v2023_01_18 comes
% last (because 'v' sorts after '2'), but it is the oldest
fakeUtilities = fullfile(testRootFolder,'fakeUtilities');
mkdir(fakeUtilities);
assert(isempty(testCopy_findNewestReleaseFolder(fakeUtilities,'DebugTools')));
fakeNames = {'DebugTools_v2023_01_18','DebugTools_2026_11_17','DebugTools_2026_12_03', ...
    'DebugTools_2026_12_03b','DebugTools_nodate','DebugToolsExtra_2028_01_01'};
for ith_name = 1:length(fakeNames)
    mkdir(fullfile(fakeUtilities, fakeNames{ith_name}));
end
fcn_INTERNAL_writeText(fullfile(fakeUtilities,'DebugTools_2027_01_01.txt'), 'a file, not a folder');

% The letter after the date counts as a later release that day; a file
% and a look-alike library (DebugToolsExtra_...) are not releases
newestName = testCopy_findNewestReleaseFolder(fakeUtilities,'DebugTools');
assert(strcmp(newestName,'DebugTools_2026_12_03b'));
rmdir(fullfile(fakeUtilities,'DebugTools_2026_12_03b'));
newestName = testCopy_findNewestReleaseFolder(fakeUtilities,'DebugTools');
assert(strcmp(newestName,'DebugTools_2026_12_03'));

% Clean up
rmpath(helperFolder);
rmdir(helperFolder,'s');
rmdir(fakeUtilities,'s');

%% TEST case: GitHub asked once; look-alike library kept; Installer copy made
figNum = 20006;
titleString = sprintf('TEST case: GitHub asked once; look-alike library kept; Installer copy made');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% Start clean, then add a library whose name starts like DebugTools. The
% clean-up of old DebugTools releases must not delete it.
fcn_INTERNAL_clearUtilitiesFromPathAndFolders;
fullPathToInstaller = fullfile(pwd,'Installer');
if exist(fullPathToInstaller,'dir')
    rmdir(fullPathToInstaller,'s');
end
lookAlikeFolder = fullfile(pwd,'Utilities','DebugToolsExtra_2020_01_01');
mkdir(lookAlikeFolder);

% GitHub's rate_limit reply is free: it does not use up a request. Read
% it before and after, to count the requests the install used. (Another
% program on the same network could use some in between; then rerun.)
remainingBefore = fcn_INTERNAL_remainingGitHubRequests;
assert(remainingBefore >= 5, 'Too few GitHub requests left this hour (%d) to run this test.', remainingBefore);

clear global FLAG_*
fcn_DebugTools_autoInstallRepos('https://github.com/ivsg-psu/Errata_Tutorials_DebugTools', {'Functions','Data'}, 1, -1);
remainingAfter = fcn_INTERNAL_remainingGitHubRequests;
fprintf(1,'\tGitHub API requests used by the install: %d (expected 0 since W005)\n', remainingBefore - remainingAfter);

% Since W005 the newest release is read from the releases web page, which
% uses no API request. One is still allowed here, in case another program
% on the same network used one meanwhile.
assert(remainingBefore - remainingAfter <= 1);

% Exactly one DebugTools release installed; the look-alike kept
tempPath = dir(fullfile(pwd,'Utilities','DebugTools_*'));
assert(isscalar(tempPath));
assert(exist(lookAlikeFolder,'dir')==7);

% In a user's repo, the Installer copy is made
assert(exist(fullfile(fullPathToInstaller,'fcn_DebugTools_autoInstallRepos.m'),'file')==2);

% Clean up
fcn_INTERNAL_clearUtilitiesFromPathAndFolders;
rmdir(fullPathToInstaller,'s');

%% TEST case: inside the DebugTools repo, no Installer folder is made
figNum = 20007;
titleString = sprintf('TEST case: inside the DebugTools repo, no Installer folder is made');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% A folder that looks like the DebugTools repo: it has
% Functions\fcn_DebugTools_autoInstallRepos.m (a stand-in file here)
fakeDebugToolsRepo = fullfile(testRootFolder,'fakeDebugToolsRepo');
mkdir(fullfile(fakeDebugToolsRepo,'Functions'));
fcn_INTERNAL_writeText(fullfile(fakeDebugToolsRepo,'Functions','fcn_DebugTools_autoInstallRepos.m'), ...
    '% stand-in file: marks this folder as the DebugTools repo');
cd(fakeDebugToolsRepo);

clear global FLAG_*
fcn_DebugTools_autoInstallRepos('https://github.com/ivsg-psu/Errata_Tutorials_DebugTools', {'Functions','Data'}, 1, -1);

% DebugTools was installed, but no Installer folder was made (W008)
tempPath = dir(fullfile(pwd,'Utilities','DebugTools_*'));
assert(~isempty(tempPath));
assert(exist(fullfile(pwd,'Installer'),'dir')~=7);

% Clean up
fcn_INTERNAL_clearUtilitiesFromPathAndFolders;
cd(testRootFolder);
rmdir(fakeDebugToolsRepo,'s');

%% TEST case: the installer's INTERNAL copies still match their real functions
figNum = 20008;
titleString = sprintf('TEST case: the installer''s INTERNAL copies still match their real functions');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% The installer carries INTERNAL copies of DebugTools functions, because
% it must run before DebugTools is installed. A fix made to a real
% function does not reach its copy by itself. This test compares their
% code lines (comments, blank lines and the fcn_INTERNAL_/fcn_DebugTools_
% prefixes are ignored) and fails when the COPY has a line the real
% function does not. The real functions may have more lines (input
% checks, test-only options); that is fine.
%
% The lists below are the differences that are on purpose. If this test
% fails after a change, either copy the change into the installer, or,
% if the difference is wanted, add the line to its list.
% (No internet needed.)
installerLines = splitlines(fileread(installerSourceFile));
fprintf(1,'\tInstaller read from: %s\n', installerSourceFile);

% EDIT HERE: {internal name, real function file, allowed lines only in the copy}
copyChecks = {
    'installDependencies', 'fcn_DebugTools_installDependencies.m', { ...
        'function FCN_installDependencies(dependency_name, dependency_subfolders, dependency_url, varargin)', ...
        'debug_figNum = 3443534;', 'debug_figNum = [];', 'figNum = temp;', ...
        'fig_debug = 2343432;', 'fig_debug = [];', ...  % its %#ok pragma is dropped before comparing (W039)
        'if 1==1', ...  % the copy always uses its own addSubdirectoriesToPath
        'end % Ends FCN_installDependencies'}  % W027: the template's closing comment
    'findLatestGitHubRelease', 'fcn_DebugTools_findLatestGitHubRelease.m', { ...
        'end % Ends FCN_findLatestGitHubRelease'}
    'tagFromReleasesPage', 'fcn_DebugTools_findLatestGitHubRelease.m', {}  % W005 helper, same in both
    'readDependencyList', 'fcn_DebugTools_readDependencyList.m', {}  % W012: the real file holds the same local function
    'queryGitHubRateLimit', 'fcn_DebugTools_queryGitHubRateLimit.m', { ...  % W010: main code only
        'function [remaining, resetTime, limit] = FCN_queryGitHubRateLimit()', ...
        'end % Ends FCN_queryGitHubRateLimit'}
    'addSubdirectoriesToPath', 'fcn_DebugTools_addSubdirectoriesToPath.m', { ...
        'debug_figNum = 999978;', 'debug_figNum = [];', 'figNum = temp;', ...
        'end % Ends FCN_addSubdirectoriesToPath'}
    'isThisComputerOnline', 'fcn_DebugTools_isThisComputerOnline.m', { ...
        'function [isOnline] = FCN_isThisComputerOnline(varargin)', ...  % no probeResults output
        'end % Ends FCN_isThisComputerOnline', ...  % W027: the template's closing comment
        '[isOnline_ping, pingCommand] = FCN_isOnlineByPing(''8.8.8.8'', timeout);'}
    'isOnlineByPing', 'fcn_DebugTools_isOnlineByPing.m', { ...  % positional inputs, no test-only options
        'function [isOnline, pingCommand, pingOutput] = FCN_isOnlineByPing(address, timeoutMs)', ...
        'timeoutSeconds = max(1, ceil(timeoutMs/1000));', ...
        'pingCommand = sprintf(''ping -n 1 -w %d %s'', round(timeoutMs), address);', ...
        'pingCommand = sprintf(''ping -c 1 -t %d %s'', timeoutSeconds, address);', ...
        'pingCommand = sprintf(''ping -c 1 -W %d %s'', timeoutSeconds, address);', ...
        'end % Ends FCN_isOnlineByPing (used in isThisComputerOnline)'}
    };

flagAllCopiesMatch = true;
for ith_copy = 1:size(copyChecks,1)
    internalCode = fcn_INTERNAL_codeOfLocalFunction(installerLines, ['fcn_INTERNAL_' copyChecks{ith_copy,1}]);
    realCode = fcn_INTERNAL_normalizeCode(splitlines(fileread( ...
        which(copyChecks{ith_copy,2}))));  % the file MATLAB runs (W017)
    onlyInCopy = setdiff(internalCode, realCode, 'stable');
    notAllowed = setdiff(onlyInCopy, copyChecks{ith_copy,3}, 'stable');
    if isempty(notAllowed)
        fprintf(1,'\tCopy of %s matches the real function\n', copyChecks{ith_copy,1});
    else
        flagAllCopiesMatch = false;
        fprintf(1,'\tCopy of %s has lines the real function %s does not:\n', copyChecks{ith_copy,1}, copyChecks{ith_copy,2});
        fprintf(1,'\t\t%s\n', notAllowed{:});
    end
end
assert(flagAllCopiesMatch, 'An INTERNAL copy in fcn_DebugTools_autoInstallRepos differs from its real function (lines printed above).');

%% TEST case: an older installer hands off to a newer one, once
figNum = 20009;
titleString = sprintf('TEST case: an older installer hands off to a newer one, once');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% Make an "old" installer: this installer's code, but claiming to be from
% DebugTools_2000_01_01. To it, GitHub's newest release is newer, so after
% installing that release it must hand the job to the installed copy,
% exactly once. The printed output is caught with diary (a text file).
fcn_INTERNAL_clearUtilitiesFromPathAndFolders;
fullPathToInstaller = fullfile(pwd,'Installer');
if exist(fullPathToInstaller,'dir')
    rmdir(fullPathToInstaller,'s');
end
fakeOldFolder = fullfile(testRootFolder,'fakeOldInstaller');
mkdir(fakeOldFolder);
installerText = fileread(installerSourceFile);
oldInstallerText = regexprep(installerText, ...
    'thisInstallerRelease = ''DebugTools_[^'']*'';', 'thisInstallerRelease = ''DebugTools_2000_01_01'';', 'once');
assert(~strcmp(oldInstallerText, installerText), 'thisInstallerRelease line not found in the installer');
fcn_INTERNAL_writeText(fullfile(fakeOldFolder,'fcn_DebugTools_autoInstallRepos.m'), oldInstallerText);

% A handle to the "old" copy (inside its folder, it is the one MATLAB finds)
cd(fakeOldFolder);
handleOldInstaller = @fcn_DebugTools_autoInstallRepos;
cd(testRootFolder);
handleInfo = functions(handleOldInstaller);
assert(strcmpi(handleInfo.file, fullfile(fakeOldFolder,'fcn_DebugTools_autoInstallRepos.m')));

diaryFile = fullfile(testRootFolder,'handOffOutput.txt');
clear global FLAG_*
diary(diaryFile);
handleOldInstaller('https://github.com/ivsg-psu/Errata_Tutorials_DebugTools', {'Functions','Data'}, 1, -1);
diary off;
printedText = fileread(diaryFile);

% Handed off exactly once (no loop)
assert(count(printedText, 'Handing off to the newer installer')==1);

% The newest release is installed, and the repo's Installer copy is the
% NEWER installer (refreshed before the hand-off), not the old one
installedRelease = dir(fullfile(pwd,'Utilities','DebugTools_*'));
assert(isscalar(installedRelease));
installerCopyFile = fullfile(fullPathToInstaller,'fcn_DebugTools_autoInstallRepos.m');
assert(exist(installerCopyFile,'file')==2);
assert(strcmp(fileread(installerCopyFile), ...
    fileread(fullfile(pwd,'Utilities',installedRelease.name,'Functions','fcn_DebugTools_autoInstallRepos.m'))));

% The guard flag is cleared after the hand-off
global FLAG_DEBUGTOOLS_AUTOINSTALL_HANDOFF_RUNNING %#ok<GVMIS> % read here only to check it was cleared
assert(isempty(FLAG_DEBUGTOOLS_AUTOINSTALL_HANDOFF_RUNNING));

% This installer itself (newer than GitHub's newest release) does NOT
% hand off: it never hands off to an older release
fcn_INTERNAL_clearUtilitiesFromPathAndFolders;
clear global FLAG_*
delete(diaryFile); % diary adds to an existing file, so start a new one
diary(diaryFile);
fcn_DebugTools_autoInstallRepos('https://github.com/ivsg-psu/Errata_Tutorials_DebugTools', {'Functions','Data'}, 1, -1);
diary off;
printedText = fileread(diaryFile);
assert(~contains(printedText, 'Handing off'));

% Clean up
fcn_INTERNAL_clearUtilitiesFromPathAndFolders;
if exist(fullPathToInstaller,'dir')
    rmdir(fullPathToInstaller,'s');
end
rmdir(fakeOldFolder,'s');
delete(diaryFile);

%% TEST case: near GitHub's limit, installed libraries are used and GitHub is not contacted
figNum = 20010;
titleString = sprintf('TEST case: near GitHub''s limit, installed libraries are used and GitHub is not contacted');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% W010. The count is faked (MATLABFLAG_DEBUGTOOLS_TEST_RATELIMIT_REMAINING),
% so no real requests are used, and the "installed" libraries are empty
% stand-in folders, so nothing is downloaded. The fake library has two
% releases, each with an installedFrom.txt naming its repo URL: the newer
% one must be used (B003: before, every library after DebugTools asked
% GitHub even when it should not).
fcn_INTERNAL_clearUtilitiesFromPathAndFolders;
clear global FLAG_*
debugURL = 'https://github.com/ivsg-psu/Errata_Tutorials_DebugTools';
fakeURL  = 'https://github.com/ivsg-psu/Claude_Test_FakeLibrary';
mkdir(fullfile(pwd,'Utilities','DebugTools_2026_12_03','Functions'));
mkdir(fullfile(pwd,'Utilities','DebugTools_2026_12_03','Data'));
fcn_INTERNAL_writeText(fullfile(pwd,'Utilities','DebugTools_2026_12_03','installedFrom.txt'), debugURL);
mkdir(fullfile(pwd,'Utilities','FakeLib_2025_01_01','Functions'));
fcn_INTERNAL_writeText(fullfile(pwd,'Utilities','FakeLib_2025_01_01','installedFrom.txt'), fakeURL);
mkdir(fullfile(pwd,'Utilities','FakeLib_2026_01_01','Functions'));
fcn_INTERNAL_writeText(fullfile(pwd,'Utilities','FakeLib_2026_01_01','installedFrom.txt'), [fakeURL '/']); % trailing "/" on purpose

diaryFile = fullfile(pwd,'claudeTest20010_diary.txt');
if isfile(diaryFile)
    delete(diaryFile);
end
setenv('MATLABFLAG_DEBUGTOOLS_TEST_RATELIMIT_REMAINING','5');
remainingBefore = fcn_INTERNAL_remainingGitHubRequests;
diary(diaryFile);
fcn_DebugTools_autoInstallRepos({debugURL, fakeURL}, {{'Functions','Data'}, {'Functions'}}, 1, -1);
diary off;
remainingAfter = fcn_INTERNAL_remainingGitHubRequests;
setenv('MATLABFLAG_DEBUGTOOLS_TEST_RATELIMIT_REMAINING','');
fprintf(1,'\tGitHub API requests used (all users on this network): %d (expected 0)\n', remainingBefore - remainingAfter);
printedText = fileread(diaryFile);

% Said what happened, when to come back, and that it is not the user's fault
assert(contains(printedText, 'Only 5 are left'));
assert(contains(printedText, 'not caused by your code'));
assert(contains(printedText, 'will not contact GitHub until'));
% Used the installed copies, the newest fake release, and downloaded nothing
assert(contains(printedText, 'Using previously installed library: FakeLib_2026_01_01 (GitHub not contacted)'));
assert(~contains(printedText, 'Adding library'));
assert(~contains(printedText, 'Removing deprecated library'));
assert(contains(path, fullfile(pwd,'Utilities','FakeLib_2026_01_01','Functions')));
assert(isfolder(fullfile(pwd,'Utilities','FakeLib_2025_01_01'))); % nothing removed
delete(diaryFile);

%% TEST case: near GitHub's limit with nothing installed, the error says when to come back
figNum = 20011;
titleString = sprintf('TEST case: near GitHub''s limit with nothing installed, the error says when to come back');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% W010, D024: below the threshold the installer never contacts GitHub,
% even with nothing installed; it stops with a message that explains
% itself (D025) and says how an expert can force one run.
fcn_INTERNAL_clearUtilitiesFromPathAndFolders;
clear global FLAG_*
setenv('MATLABFLAG_DEBUGTOOLS_TEST_RATELIMIT_REMAINING','5');
errorMessage = '';
try
    fcn_DebugTools_autoInstallRepos({debugURL}, {{'Functions','Data'}}, 1, -1);
catch ME
    errorMessage = ME.message;
end
setenv('MATLABFLAG_DEBUGTOOLS_TEST_RATELIMIT_REMAINING','');
assert(~isempty(errorMessage), 'The installer should have stopped.');
assert(contains(errorMessage, 'not caused by your code'));
assert(contains(errorMessage, 'run this again after'));
assert(contains(errorMessage, 'MATLABFLAG_DEBUGTOOLS_FORCE_GITHUB_UNDER_LIMIT'));
assert(~isfolder(fullfile(pwd,'Utilities')) || isempty(dir(fullfile(pwd,'Utilities','DebugTools_*'))));

%% TEST case: a forced run contacts GitHub once, then the force is cleared
figNum = 20012;
titleString = sprintf('TEST case: a forced run contacts GitHub once, then the force is cleared');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% W010, D025 (Q030: A): the force flag lasts one run. DebugTools is
% "installed" as an empty stand-in named like GitHub's newest release, so
% the forced run finds it up to date and downloads nothing; finding the
% newest release uses the web page, not the API (W005). The marker file
% is written to the installed folder even when nothing is downloaded, so
% folders installed before W010 get one at the next online run.
fcn_INTERNAL_clearUtilitiesFromPathAndFolders;
clear global FLAG_*
latestDebugRelease = fcn_DebugTools_findLatestGitHubRelease('ivsg-psu', 'Errata_Tutorials_DebugTools', (-1));
mkdir(fullfile(pwd,'Utilities',latestDebugRelease.tag_name,'Functions'));
mkdir(fullfile(pwd,'Utilities',latestDebugRelease.tag_name,'Data'));
markerFile = fullfile(pwd,'Utilities',latestDebugRelease.tag_name,'installedFrom.txt');
assert(~isfile(markerFile));

diaryFile = fullfile(pwd,'claudeTest20012_diary.txt');
if isfile(diaryFile)
    delete(diaryFile);
end
setenv('MATLABFLAG_DEBUGTOOLS_TEST_RATELIMIT_REMAINING','5');
setenv('MATLABFLAG_DEBUGTOOLS_FORCE_GITHUB_UNDER_LIMIT','1');
remainingBefore = fcn_INTERNAL_remainingGitHubRequests;
diary(diaryFile);
fcn_DebugTools_autoInstallRepos({debugURL}, {{'Functions','Data'}}, 1, -1);
diary off;
remainingAfter = fcn_INTERNAL_remainingGitHubRequests;
fprintf(1,'\tGitHub API requests used (all users on this network): %d (expected 0)\n', remainingBefore - remainingAfter);
forceAfterRun = getenv('MATLABFLAG_DEBUGTOOLS_FORCE_GITHUB_UNDER_LIMIT');
setenv('MATLABFLAG_DEBUGTOOLS_TEST_RATELIMIT_REMAINING','');
setenv('MATLABFLAG_DEBUGTOOLS_FORCE_GITHUB_UNDER_LIMIT','');
printedText = fileread(diaryFile);

assert(isempty(forceAfterRun), 'The force flag must be cleared by the run that used it.');
assert(contains(printedText, 'contacts GitHub anyway'));
assert(~contains(printedText, 'GitHub not contacted'));
assert(~contains(printedText, 'Adding library')); % already up to date
assert(isfile(markerFile));
assert(contains(fileread(markerFile), debugURL));
delete(diaryFile);

% Clean up
fcn_INTERNAL_clearUtilitiesFromPathAndFolders;
if isfolder(fullfile(pwd,'Installer'))
    rmdir(fullfile(pwd,'Installer'),'s');
end

%% TEST case: libraries needing libraries, a chain A -> B -> C
figNum = 20013;
titleString = sprintf('TEST case: libraries needing libraries, a chain A -> B -> C');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% W012. The repo asks only for FakeA; FakeA's dependencies.json lists
% FakeB, whose list names FakeC. All three must go on the path. These
% W012 cases run in installed-only mode (a faked count of GitHub requests
% left, as in TEST 20010), with empty stand-in folders carrying their
% installedFrom.txt and dependencies.json, so nothing is downloaded and
% no GitHub request is used.
fcn_INTERNAL_makeStandIn('DebugTools_2026_12_03', debugURL, '');
fcn_INTERNAL_makeStandIn('FakeA_2026_01_01', fcn_INTERNAL_fakeURL('FakeA'), fcn_INTERNAL_dependencyJSON({'FakeB'}));
fcn_INTERNAL_makeStandIn('FakeB_2026_01_01', fcn_INTERNAL_fakeURL('FakeB'), fcn_INTERNAL_dependencyJSON({'FakeC'}));
fcn_INTERNAL_makeStandIn('FakeC_2026_01_01', fcn_INTERNAL_fakeURL('FakeC'), '[]');
[printedText, errorFound] = fcn_INTERNAL_runInstalledOnly({debugURL, fcn_INTERNAL_fakeURL('FakeA')});
assert(isempty(errorFound), 'The installer should not have stopped.');
for thisName = {'FakeA','FakeB','FakeC'}
    assert(contains(path, fullfile(pwd,'Utilities',[thisName{1} '_2026_01_01'],'Functions')));
end
assert(contains(printedText, 'FakeB_2026_01_01 (GitHub not contacted) (needed by Claude_Test_FakeA)'));
assert(contains(printedText, 'FakeC_2026_01_01 (GitHub not contacted) (needed by Claude_Test_FakeB)'));
fcn_INTERNAL_clearUtilitiesFromPathAndFolders;

%% TEST case: a diamond, A -> B, A -> C, B -> D, C -> D: D is used once
figNum = 20014;
titleString = sprintf('TEST case: a diamond, A -> B, A -> C, B -> D, C -> D: D is used once');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

fcn_INTERNAL_makeStandIn('DebugTools_2026_12_03', debugURL, '');
fcn_INTERNAL_makeStandIn('FakeA_2026_01_01', fcn_INTERNAL_fakeURL('FakeA'), fcn_INTERNAL_dependencyJSON({'FakeB','FakeC'}));
fcn_INTERNAL_makeStandIn('FakeB_2026_01_01', fcn_INTERNAL_fakeURL('FakeB'), fcn_INTERNAL_dependencyJSON({'FakeD'}));
fcn_INTERNAL_makeStandIn('FakeC_2026_01_01', fcn_INTERNAL_fakeURL('FakeC'), fcn_INTERNAL_dependencyJSON({'FakeD'}));
fcn_INTERNAL_makeStandIn('FakeD_2026_01_01', fcn_INTERNAL_fakeURL('FakeD'), '[]');
[printedText, errorFound] = fcn_INTERNAL_runInstalledOnly({debugURL, fcn_INTERNAL_fakeURL('FakeA')});
assert(isempty(errorFound), 'The installer should not have stopped.');
assert(count(printedText, 'Using previously installed library: FakeD_2026_01_01')==1);
assert(contains(printedText, 'FakeD_2026_01_01 (GitHub not contacted) (needed by Claude_Test_FakeB)')); % the first to list it
assert(contains(path, fullfile(pwd,'Utilities','FakeD_2026_01_01','Functions')));
fcn_INTERNAL_clearUtilitiesFromPathAndFolders;

%% TEST case: a cycle, A -> B -> A, stops: each is used once
figNum = 20015;
titleString = sprintf('TEST case: a cycle, A -> B -> A, stops: each is used once');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

fcn_INTERNAL_makeStandIn('DebugTools_2026_12_03', debugURL, '');
fcn_INTERNAL_makeStandIn('FakeA_2026_01_01', fcn_INTERNAL_fakeURL('FakeA'), fcn_INTERNAL_dependencyJSON({'FakeB'}));
fcn_INTERNAL_makeStandIn('FakeB_2026_01_01', fcn_INTERNAL_fakeURL('FakeB'), fcn_INTERNAL_dependencyJSON({'FakeA'}));
[printedText, errorFound] = fcn_INTERNAL_runInstalledOnly({debugURL, fcn_INTERNAL_fakeURL('FakeA')});
assert(isempty(errorFound), 'The installer should not have stopped.');
assert(count(printedText, 'Using previously installed library: FakeA_2026_01_01')==1);
assert(count(printedText, 'Using previously installed library: FakeB_2026_01_01')==1);
fcn_INTERNAL_clearUtilitiesFromPathAndFolders;

%% TEST case: two needed libraries not installed: one error names both, nothing added to the path
figNum = 20016;
titleString = sprintf('TEST case: two needed libraries not installed: one error names both, nothing added to the path');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% D030 (Q044: A): the whole list is checked before anything goes on the
% path, and the error gives both ways out
fcn_INTERNAL_makeStandIn('DebugTools_2026_12_03', debugURL, '');
fcn_INTERNAL_makeStandIn('FakeA_2026_01_01', fcn_INTERNAL_fakeURL('FakeA'), fcn_INTERNAL_dependencyJSON({'FakeB','FakeC'}));
[~, errorFound] = fcn_INTERNAL_runInstalledOnly({debugURL, fcn_INTERNAL_fakeURL('FakeA')});
assert(~isempty(errorFound), 'The installer should have stopped.');
assert(strcmp(errorFound.identifier, 'fcn_DebugTools_autoInstallRepos:missingOffline'));
assert(contains(errorFound.message, '2 of the libraries'));
assert(contains(errorFound.message, [fcn_INTERNAL_fakeURL('FakeB') ' (needed by Claude_Test_FakeA)']));
assert(contains(errorFound.message, [fcn_INTERNAL_fakeURL('FakeC') ' (needed by Claude_Test_FakeA)']));
assert(contains(errorFound.message, 'Nothing was added to the path'));
assert(contains(errorFound.message, 'Copy the whole Utilities folder'));
assert(contains(errorFound.message, 'not caused by your code')); % the rate-limit form of the message
assert(~contains(path, fullfile(pwd,'Utilities','FakeA_2026_01_01')));
fcn_INTERNAL_clearUtilitiesFromPathAndFolders;

%% TEST case: a chain deeper than 10 stops, with the chain printed
figNum = 20017;
titleString = sprintf('TEST case: a chain deeper than 10 stops, with the chain printed');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% Fake01 needs Fake02, ... Fake10 needs Fake11: Fake11 would be the 11th
% level, one past maxDependencyDepth (10)
fcn_INTERNAL_makeStandIn('DebugTools_2026_12_03', debugURL, '');
for ith_level = 1:10
    fcn_INTERNAL_makeStandIn(sprintf('Fake%02d_2026_01_01',ith_level), fcn_INTERNAL_fakeURL(sprintf('Fake%02d',ith_level)), ...
        fcn_INTERNAL_dependencyJSON({sprintf('Fake%02d',ith_level+1)}));
end
[~, errorFound] = fcn_INTERNAL_runInstalledOnly({debugURL, fcn_INTERNAL_fakeURL('Fake01')});
assert(~isempty(errorFound), 'The installer should have stopped.');
assert(strcmp(errorFound.identifier, 'fcn_DebugTools_autoInstallRepos:tooDeep'));
assert(contains(errorFound.message, 'Claude_Test_Fake01 -> Claude_Test_Fake02'));
assert(contains(errorFound.message, 'Claude_Test_Fake10 -> Claude_Test_Fake11'));
fcn_INTERNAL_clearUtilitiesFromPathAndFolders;

%% TEST case: a mix of new and old releases (some with dependencies.json, some without)
figNum = 20018;
titleString = sprintf('TEST case: a mix of new and old releases (some with dependencies.json, some without)');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% Sean, 2026-12-04 20:23: libraries will move to dependencies.json one at
% a time. The repo still lists FakeA and FakeC itself (an older demo's
% EDIT HERE list); FakeA is a new release whose file lists FakeB and
% FakeC; FakeB and FakeC are old releases with no file, and DebugTools'
% stand-in has none either. Expected: each used once; FakeB added because
% FakeA needs it; FakeC not added twice and not marked "needed by", since
% the repo asked for it itself.
fcn_INTERNAL_makeStandIn('DebugTools_2026_12_03', debugURL, '');
fcn_INTERNAL_makeStandIn('FakeA_2026_01_01', fcn_INTERNAL_fakeURL('FakeA'), fcn_INTERNAL_dependencyJSON({'FakeB','FakeC'}));
fcn_INTERNAL_makeStandIn('FakeB_2026_01_01', fcn_INTERNAL_fakeURL('FakeB'), '');
fcn_INTERNAL_makeStandIn('FakeC_2026_01_01', fcn_INTERNAL_fakeURL('FakeC'), '');
[printedText, errorFound] = fcn_INTERNAL_runInstalledOnly({debugURL, fcn_INTERNAL_fakeURL('FakeA'), [fcn_INTERNAL_fakeURL('FakeC') '/']}); % "/": written another way
assert(isempty(errorFound), 'The installer should not have stopped.');
for thisName = {'FakeA','FakeB','FakeC'}
    assert(count(printedText, ['Using previously installed library: ' thisName{1} '_2026_01_01'])==1);
    assert(contains(path, fullfile(pwd,'Utilities',[thisName{1} '_2026_01_01'],'Functions')));
end
assert(contains(printedText, 'FakeB_2026_01_01 (GitHub not contacted) (needed by Claude_Test_FakeA)'));
assert(~contains(printedText, 'FakeC_2026_01_01 (GitHub not contacted) (needed by'));
fcn_INTERNAL_clearUtilitiesFromPathAndFolders;

%% TEST case: one repo listed three ways in one file is used once
figNum = 20019;
titleString = sprintf('TEST case: one repo listed three ways in one file is used once');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% W017, cases C6 and C7: http or https, "www.", a trailing "/" or ".git",
% and upper case all name the same repo
fakeB = fcn_INTERNAL_fakeURL('FakeB');
threeWays = sprintf(['[ {"Name": "FakeB", "URL": "%s", "Subfolders": ["Functions"]},' ...
    '  {"Name": "FakeB", "URL": "%s", "Subfolders": ["Functions"]},' ...
    '  {"Name": "FakeB", "URL": "%s", "Subfolders": ["Functions"]} ]'], ...
    fakeB, strrep(upper(fakeB),'HTTPS://GITHUB.COM','http://www.github.com'), [fakeB '.git/']);
fcn_INTERNAL_makeStandIn('DebugTools_2026_12_03', debugURL, '');
fcn_INTERNAL_makeStandIn('FakeA_2026_01_01', fcn_INTERNAL_fakeURL('FakeA'), threeWays);
fcn_INTERNAL_makeStandIn('FakeB_2026_01_01', fakeB, '[]');
[printedText, errorFound] = fcn_INTERNAL_runInstalledOnly({debugURL, fcn_INTERNAL_fakeURL('FakeA')});
assert(isempty(errorFound), 'The installer should not have stopped.');
assert(count(printedText, 'Using previously installed library: FakeB_2026_01_01')==1);
fcn_INTERNAL_clearUtilitiesFromPathAndFolders;

%% TEST case: a library that lists the repo being set up does not install it into itself
figNum = 20020;
titleString = sprintf('TEST case: a library that lists the repo being set up does not install it into itself');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% W017, case C9: the repo being set up is known from its .git/config. Here
% the test folder pretends to be the repo Claude_Test_FakeSelf; FakeA lists
% it. If the installer tried to use it, it would stop: it is not installed.
gitFolder = fullfile(pwd,'.git');
assert(~isfolder(gitFolder), 'The test folder should not be a git repo yet.');
mkdir(gitFolder);
fcn_INTERNAL_writeText(fullfile(gitFolder,'config'), sprintf('[remote "origin"]\n\turl = %s.git\n', fcn_INTERNAL_fakeURL('FakeSelf')));
fcn_INTERNAL_makeStandIn('DebugTools_2026_12_03', debugURL, '');
fcn_INTERNAL_makeStandIn('FakeA_2026_01_01', fcn_INTERNAL_fakeURL('FakeA'), fcn_INTERNAL_dependencyJSON({'FakeSelf'}));
[printedText, errorFound] = fcn_INTERNAL_runInstalledOnly({debugURL, fcn_INTERNAL_fakeURL('FakeA')});
rmdir(gitFolder,'s');
assert(isempty(errorFound), 'The installer should not have stopped.');
assert(~contains(printedText, 'FakeSelf'));
fcn_INTERNAL_clearUtilitiesFromPathAndFolders;

%% TEST case: a library from outside ivsg-psu is used, with a note
figNum = 20021;
titleString = sprintf('TEST case: a library from outside ivsg-psu is used, with a note');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% W017, case C11
outsideURL = 'https://github.com/someone-else/Claude_Test_FakeX';
fcn_INTERNAL_makeStandIn('DebugTools_2026_12_03', debugURL, '');
fcn_INTERNAL_makeStandIn('FakeA_2026_01_01', fcn_INTERNAL_fakeURL('FakeA'), ...
    sprintf('[ {"Name": "FakeX", "URL": "%s", "Subfolders": ["Functions"]} ]', outsideURL));
fcn_INTERNAL_makeStandIn('FakeX_2026_01_01', outsideURL, '[]');
[printedText, errorFound] = fcn_INTERNAL_runInstalledOnly({debugURL, fcn_INTERNAL_fakeURL('FakeA')});
assert(isempty(errorFound), 'The installer should not have stopped.');
assert(contains(printedText, 'Claude_Test_FakeX (needed by Claude_Test_FakeA) is not an IVSG repo'));
assert(contains(printedText, 'Use it with caution'));
assert(contains(path, fullfile(pwd,'Utilities','FakeX_2026_01_01','Functions')));
fcn_INTERNAL_clearUtilitiesFromPathAndFolders;

%% TEST case: a library with no dependencies.json is named only when debugging is on
figNum = 20022;
titleString = sprintf('TEST case: a library with no dependencies.json is named only when debugging is on');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% W017, case C13 (D043, Q060: A). FakeB has no file; FakeA and DebugTools
% are not named (FakeA has a file; DebugTools needs nothing).
oldDebugFlag = getenv('MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG');
for debugSetting = {'0','1'}
    fcn_INTERNAL_makeStandIn('DebugTools_2026_12_03', debugURL, '');
    fcn_INTERNAL_makeStandIn('FakeA_2026_01_01', fcn_INTERNAL_fakeURL('FakeA'), fcn_INTERNAL_dependencyJSON({'FakeB'}));
    fcn_INTERNAL_makeStandIn('FakeB_2026_01_01', fcn_INTERNAL_fakeURL('FakeB'), '');
    setenv('MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG', debugSetting{1});
    [printedText, errorFound] = fcn_INTERNAL_runInstalledOnly({debugURL, fcn_INTERNAL_fakeURL('FakeA')});
    setenv('MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG', oldDebugFlag);
    assert(isempty(errorFound), 'The installer should not have stopped.');
    noteShown = contains(printedText, 'Debug note: FakeB_2026_01_01 has no dependencies.json');
    assert(noteShown == strcmp(debugSetting{1},'1'), 'Debug note shown: %d, with the debug flag %s', noteShown, debugSetting{1});
    assert(~contains(printedText, 'Debug note: FakeA_2026_01_01') && ~contains(printedText, 'Debug note: DebugTools'));
    fcn_INTERNAL_clearUtilitiesFromPathAndFolders;
end

%% TEST case: the error for a repo GitHub cannot find names it, who needs it, and the public-repo rule
figNum = 20023;
titleString = sprintf('TEST case: the error for a repo GitHub cannot find names it, who needs it, and the public-repo rule');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% W017, case C12. Asking GitHub about a missing repo would use up one of
% its 60 hourly requests, so only the message is tested here: the local
% function that writes it is copied out and called (no internet needed).
helperFolder = fullfile(testRootFolder,'helperCopy');
mkdir(helperFolder);
fcn_INTERNAL_copyLocalFunctionToFile(installerSourceFile, ...
    'fcn_INTERNAL_repoNotFoundText', 'testCopy_repoNotFoundText', helperFolder);
addpath(helperFolder);
messageText = testCopy_repoNotFoundText(fcn_INTERNAL_fakeURL('FakeGone'), ' (needed by Claude_Test_FakeA)', 'The server returned the status 404 ');
rmpath(helperFolder);
rmdir(helperFolder,'s');
assert(contains(messageText, [fcn_INTERNAL_fakeURL('FakeGone') ' (needed by Claude_Test_FakeA)']));
assert(contains(messageText, 'misspelled') && contains(messageText, 'no release yet') && contains(messageText, 'private'));
assert(contains(messageText, 'must be a public repo'));
assert(contains(messageText, 'What GitHub said: The server returned the status 404'));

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

% %% Basic example - NO FIGURE
% figNum = 80001;
% fprintf(1,'Figure: %.0f: FAST mode, empty figNum\n',figNum);
% figure(figNum); close(figNum);
% 
% % convex polytope
% convex_polytope(1).vertices = [0 0; 1 1; -1 2; -2 1; -1 0; 0 0];
% convex_polytope(2).vertices = [1.5 1.5; 2 0.5; 3 3; 1.5 2; 1.5 1.5];
% polytopes = fcn_MapGen_polytopesFillFieldsFromVertices(convex_polytope);
% 
% % generate pointsWithData table
% startXY = [-2.5, 1];
% finishXY = [4 1];
% 
% pointsWithData = fcn_VGraph_polytopesGenerateAllPtsTable(polytopes, startXY, finishXY,-1);
% 
% % Calculate visibility graph
% isConcave = [];
% [visibilityMatrix, visibilityDetailsEachFromPoint] = ...
%     fcn_VGraph_clearAndBlockedPointsGlobal(polytopes, pointsWithData, pointsWithData, (isConcave),([]));
% 
% % Check variable types
% assert(isnumeric(visibilityMatrix));
% assert(isstruct(visibilityDetailsEachFromPoint));
% 
% % Check variable sizes
% NpolyVertices = length([polytopes.xv]);
% assert(size(visibilityMatrix,1)==NpolyVertices+2);
% assert(size(visibilityMatrix,2)==NpolyVertices+2);
% assert(size(visibilityDetailsEachFromPoint,2)==NpolyVertices+2);
% 
% % Check variable values
% % Check this manually
% 
% % Make sure plot did NOT open up
% figHandles = get(groot, 'Children');
% assert(~any(figHandles==figNum));
% 
% 
% %% Basic fast mode - NO FIGURE, FAST MODE
% figNum = 80002;
% fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
% figure(figNum); close(figNum);
% 
% % convex polytope
% convex_polytope(1).vertices = [0 0; 1 1; -1 2; -2 1; -1 0; 0 0];
% convex_polytope(2).vertices = [1.5 1.5; 2 0.5; 3 3; 1.5 2; 1.5 1.5];
% polytopes = fcn_MapGen_polytopesFillFieldsFromVertices(convex_polytope);
% 
% % generate pointsWithData table
% startXY = [-2.5, 1];
% finishXY = [4 1];
% 
% pointsWithData = fcn_VGraph_polytopesGenerateAllPtsTable(polytopes, startXY, finishXY,-1);
% 
% % Calculate visibility graph
% isConcave = [];
% [visibilityMatrix, visibilityDetailsEachFromPoint] = ...
%     fcn_VGraph_clearAndBlockedPointsGlobal(polytopes, pointsWithData, pointsWithData, (isConcave),(-1));
% 
% % Check variable types
% assert(isnumeric(visibilityMatrix));
% assert(isstruct(visibilityDetailsEachFromPoint));
% 
% % Check variable sizes
% NpolyVertices = length([polytopes.xv]);
% assert(size(visibilityMatrix,1)==NpolyVertices+2);
% assert(size(visibilityMatrix,2)==NpolyVertices+2);
% assert(size(visibilityDetailsEachFromPoint,2)==NpolyVertices+2);
% 
% % Check variable values
% % Check this manually
% 
% % Make sure plot did NOT open up
% figHandles = get(groot, 'Children');
% assert(~any(figHandles==figNum));
% 
% 
% %% Compare speeds of pre-calculation versus post-calculation versus a fast variant
% figNum = 80003;
% fprintf(1,'Figure: %.0f: FAST mode comparisons\n',figNum);
% figure(figNum);
% close(figNum);
% 
% % convex polytope
% convex_polytope(1).vertices = [0 0; 1 1; -1 2; -2 1; -1 0; 0 0];
% convex_polytope(2).vertices = [1.5 1.5; 2 0.5; 3 3; 1.5 2; 1.5 1.5];
% polytopes = fcn_MapGen_polytopesFillFieldsFromVertices(convex_polytope);
% 
% % generate pointsWithData table
% startXY = [-2.5, 1];
% finishXY = [4 1];
% isConcave = [];
% 
% pointsWithData = fcn_VGraph_polytopesGenerateAllPtsTable(polytopes, startXY, finishXY,-1);
% 
% Niterations = 10;
% 
% % Do calculation without pre-calculation
% tic;
% for ith_test = 1:Niterations
%     % Call the function
%     [visibilityMatrix, visibilityDetailsEachFromPoint] = ...
%         fcn_VGraph_clearAndBlockedPointsGlobal(polytopes, pointsWithData, pointsWithData, (isConcave),([]));
% end
% slow_method = toc;
% 
% % Do calculation with pre-calculation, FAST_MODE on
% tic;
% for ith_test = 1:Niterations
%     % Call the function
%     [visibilityMatrix, visibilityDetailsEachFromPoint] = ...
%         fcn_VGraph_clearAndBlockedPointsGlobal(polytopes, pointsWithData, pointsWithData, (isConcave),(-1));
% end
% fast_method = toc;
% 
% % Make sure plot did NOT open up
% figHandles = get(groot, 'Children');
% assert(~any(figHandles==figNum));
% 
% % Plot results as bar chart
% figure(373737);
% clf;
% hold on;
% 
% X = categorical({'Normal mode','Fast mode'});
% X = reordercats(X,{'Normal mode','Fast mode'}); % Forces bars to appear in this exact order, not alphabetized
% Y = [slow_method fast_method ]*1000/Niterations;
% bar(X,Y)
% ylabel('Execution time (Milliseconds)')
% 
% 
% % Make sure plot did NOT open up
% figHandles = get(groot, 'Children');
% assert(~any(figHandles==figNum));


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

% close all;

%% BUG

%% Fail conditions
if 1==0


    % broken test for 0 gap size special case that is not implemented
    % generate map
    polytopes = fcn_MapGen_generatePolysFromSeedGeneratorNames('haltonset',[low_pt,high_pt]);
    % shink the polytopes so that they are no longer tiled
    gap_size = 0; % desired average maximum radius
    if gap_size ~=0
        polytopes = fcn_MapGen_polytopesShrinkFromEdges(polytopes,gap_size);
    end

    % plot the map
    if flag_do_plot
        fig = 299; % figure to plot on
        line_spec = 'b-'; % edge line plotting
        line_width = 2; % linewidth of the edge
        axes_limits = [0 1 0 1]; % x and y axes limits
        axis_style = 'square'; % plot axes style
        fcn_MapGen_plotPolytopes(polytopes,fig,line_spec,line_width,axes_limits,axis_style);
        hold on
        box on
        xlabel('x [km]')
        ylabel('y [km]')
    end

    % generate pointsWithData table
    pointsWithData = fcn_VGraph_polytopesGenerateAllPtsTable(polytopes, startXY, finishXY,-1);

    % calculate vibility graph
    tic;
    visibilityMatrix = fcn_VGraph_clearAndBlockedPointsGlobal(polytopes,pointsWithData,pointsWithData);
    toc;
    deduped_pts = fcn_convert_polytope_struct_to_deduped_points(pointsWithData);
    % plot visibility graph edges
    if flag_do_plot && gap_size ==0
        for ith_fromIndex = 1:size(visibilityMatrix,1)
            for jth_toIndex = 1:size(visibilityMatrix,1)
                if visibilityMatrix(ith_fromIndex,jth_toIndex) == 1
                    plot([deduped_pts(ith_fromIndex).x,deduped_pts(jth_toIndex).x],[deduped_pts(ith_fromIndex).y,deduped_pts(jth_toIndex).y],'--g','LineWidth',1)
                end
            end
        end
    end
    if flag_do_plot && gap_size ~=0
        for ith_fromIndex = 1:size(visibilityMatrix,1)
            for jth_toIndex = 1:size(visibilityMatrix,1)
                if visibilityMatrix(ith_fromIndex,jth_toIndex) == 1
                    plot([pointsWithData(ith_fromIndex,1),pointsWithData(jth_toIndex,1)],[pointsWithData(ith_fromIndex,2),pointsWithData(jth_toIndex,2)],'--g','LineWidth',2)
                end
            end
        end
    end

end

%% Return to the DebugTools folder and remove the temporary folder
fcn_INTERNAL_clearUtilitiesFromPathAndFolders;
cd(debugToolsRootFolder);
rmdir(testRootFolder,'s');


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

%% function fcn_INTERNAL_clearUtilitiesFromPathAndFolders
function fcn_INTERNAL_clearUtilitiesFromPathAndFolders
% Clear out the variables
clear global flag* FLAG*
clear flag*
clear path

% Clear out any path directories under Utilities
path_dirs = regexp(path,pathsep,'split');
utilities_dir = fullfile(pwd,filesep,'Utilities');
for ith_dir = 1:length(path_dirs)
    utility_flag = strfind(path_dirs{ith_dir},utilities_dir);
    if ~isempty(utility_flag)
        rmpath(path_dirs{ith_dir});
    end
end

if 1==0
    % Clear out any path directories containing the word 'Users"
    path_dirs = regexp(path,pathsep,'split');
    for ith_dir = 1:length(path_dirs)
        utility_flag = strfind(path_dirs{ith_dir},'Users');
        if ~isempty(utility_flag)
            rmpath(path_dirs{ith_dir});
        end
    end
end

% Delete the Utilities folder, to be extra clean!
if  exist(utilities_dir,'dir')
    [status,message,message_ID] = rmdir(utilities_dir,'s');
    if 0==status
        error('Unable remove directory: %s \nReason message: %s \nand message_ID: %s\n',utilities_dir, message,message_ID);
    end
end

end % Ends fcn_INTERNAL_clearUtilitiesFromPathAndFolders

%% fcn_INTERNAL_remainingGitHubRequests
function remaining = fcn_INTERNAL_remainingGitHubRequests
% How many GitHub requests this network address has left this hour. This
% reply is free: reading it does not use up a request.
reply = webread('https://api.github.com/rate_limit');
remaining = reply.resources.core.remaining;
end % Ends fcn_INTERNAL_remainingGitHubRequests

%% fcn_INTERNAL_writeText
function fcn_INTERNAL_writeText(fileName, textToWrite)
% Writes text to a file (overwrites it)
fid = fopen(fileName,'w');
fwrite(fid, textToWrite);
fclose(fid);
end % Ends fcn_INTERNAL_writeText

%% fcn_INTERNAL_fakeURL
function repoURL = fcn_INTERNAL_fakeURL(shortName)
% A made-up repo address for the W012 tests (never contacted)
repoURL = ['https://github.com/ivsg-psu/Claude_Test_' shortName];
end % Ends fcn_INTERNAL_fakeURL

%% fcn_INTERNAL_dependencyJSON
function jsonText = fcn_INTERNAL_dependencyJSON(shortNames)
% The text of a dependencies.json listing the made-up repos shortNames
entries = cellfun(@(name) sprintf('{"Name": "%s", "URL": "%s", "Subfolders": ["Functions"]}', ...
    name, fcn_INTERNAL_fakeURL(name)), shortNames, 'UniformOutput', false);
jsonText = ['[' strjoin(entries, ', ') ']'];
end % Ends fcn_INTERNAL_dependencyJSON

%% fcn_INTERNAL_makeStandIn
function fcn_INTERNAL_makeStandIn(folderName, repoURL, dependencyText)
% An "installed" library in <pwd>\Utilities: an empty Functions folder (and
% Data, for DebugTools), its installedFrom.txt marker, and, if given, its
% dependencies.json (W012)
releaseFolder = fullfile(pwd,'Utilities',folderName);
mkdir(fullfile(releaseFolder,'Functions'));
if startsWith(folderName,'DebugTools')
    mkdir(fullfile(releaseFolder,'Data'));
end
fcn_INTERNAL_writeText(fullfile(releaseFolder,'installedFrom.txt'), repoURL);
if ~isempty(dependencyText)
    fcn_INTERNAL_writeText(fullfile(releaseFolder,'dependencies.json'), dependencyText);
end
end % Ends fcn_INTERNAL_makeStandIn

%% fcn_INTERNAL_runInstalledOnly
function [printedText, errorFound] = fcn_INTERNAL_runInstalledOnly(repoURLs)
% Runs the installer for repoURLs (each with subfolder Functions; Functions
% and Data for DebugTools) in installed-only mode, with a faked count of 5
% GitHub requests left, so GitHub is not contacted (W010, W012). Returns
% what it printed and the error it stopped with ([] if none).
clear global FLAG_*
subfolders = repmat({{'Functions'}}, size(repoURLs));
subfolders{1} = {'Functions','Data'};
diaryFile = fullfile(pwd,'claudeTestW012_diary.txt');
if isfile(diaryFile)
    delete(diaryFile);
end
errorFound = [];
setenv('MATLABFLAG_DEBUGTOOLS_TEST_RATELIMIT_REMAINING','5');
diary(diaryFile);
try
    fcn_DebugTools_autoInstallRepos(repoURLs, subfolders, 1, -1);
catch errorFound
end
diary off;
setenv('MATLABFLAG_DEBUGTOOLS_TEST_RATELIMIT_REMAINING','');
printedText = fileread(diaryFile);
delete(diaryFile);
end % Ends fcn_INTERNAL_runInstalledOnly

%% fcn_INTERNAL_copyLocalFunctionToFile
function fcn_INTERNAL_copyLocalFunctionToFile(sourceFile, localName, newName, toFolder)
% Copies one local function out of sourceFile into its own file, renamed
% newName, so a test can call it. Its text runs from its "function" line
% to its "end % Ends <localName>" line.
sourceText = fileread(sourceFile);
startIndex = regexp(sourceText, ['function [^\n]*\<' localName '\('], 'once');
endMarker  = ['end % Ends ' localName];
endIndex   = strfind(sourceText, endMarker);
assert(~isempty(startIndex) && isscalar(endIndex) && endIndex>startIndex, ...
    'Local function %s not found in %s', localName, sourceFile);
functionText = sourceText(startIndex:endIndex+length(endMarker)-1);
functionText = strrep(functionText, localName, newName);
fcn_INTERNAL_writeText(fullfile(toFolder,[newName '.m']), functionText);
end % Ends fcn_INTERNAL_copyLocalFunctionToFile

%% fcn_INTERNAL_codeOfLocalFunction
function codeLines = fcn_INTERNAL_codeOfLocalFunction(allLines, functionName)
% The code lines of one local function: from its "function" line up to
% the next line that starts with "function"
startIndex = find(~cellfun(@isempty, regexp(allLines, ['^function\s.*\<' functionName '\s*\('], 'once')), 1);
assert(~isempty(startIndex), 'Local function %s not found', functionName);
nextFunction = find(startsWith(allLines(startIndex+1:end), 'function'), 1);
if isempty(nextFunction)
    endIndex = numel(allLines);
else
    endIndex = startIndex + nextFunction - 1;
end
codeLines = fcn_INTERNAL_normalizeCode(allLines(startIndex:endIndex));
end % Ends fcn_INTERNAL_codeOfLocalFunction

%% fcn_INTERNAL_normalizeCode
function codeLines = fcn_INTERNAL_normalizeCode(rawLines)
% Keeps only code lines, so that two copies of a function can be compared:
% drops blank lines and whole-line comments, squeezes spaces, and makes the
% name prefixes fcn_INTERNAL_ and fcn_DebugTools_ the same (FCN_). A
% Code Analyzer pragma at the end of a line (%#ok<NASGU>) is dropped too:
% it is not code, and a copy inside a file with a file-wide pragma does
% not need the line's own one (W039)
codeLines = strtrim(regexprep(rawLines, '\s+', ' '));
codeLines = strtrim(regexprep(codeLines, '%#ok<[^>]*>$', ''));
codeLines = codeLines(~(cellfun(@isempty, codeLines) | startsWith(codeLines, '%')));
codeLines = regexprep(codeLines, 'fcn_(INTERNAL|DebugTools)_', 'FCN_');
codeLines = unique(codeLines, 'stable');
end % Ends fcn_INTERNAL_normalizeCode