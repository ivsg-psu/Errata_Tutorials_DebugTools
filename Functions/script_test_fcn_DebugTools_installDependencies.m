% script_test_fcn_DebugTools_installDependencies.m
% Tests fcn_DebugTools_installDependencies
% Written in 2023_01_25 by S.Brennan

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

% TO-DO:
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - fill in to-do items here.
 
% Clear prior global variable flags
clear global FLAG_*

flag_show_warnings = 0; % Set to 1 to see the warnings go by. Should keep off for people who are not familiar with code.

%% Find the newest release once, for all the cases below
% Ask GitHub for the newest release, so this test never names a release
% that might later be removed (the same approach as autoInstallRepos).
% Asking once, here, uses only one of GitHub's limited hourly requests.
owner    = 'ivsg-psu';
repoName = 'Errata_Tutorials_DebugTools';
latestReleaseStruct = fcn_DebugTools_findLatestGitHubRelease(owner, repoName, (-1));
latestTag = latestReleaseStruct.tag_name;
latestURL = cat(2,'https://github.com/',owner,'/',repoName, ...
    '/archive/refs/tags/',latestTag,'.zip');

%% Basic test case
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

disp('Library installed! Verify this now, as it will be deleted to complete the demo');
disp('Paused. Hit any key to continue...');
pause;

% Remove the folders from path, to avoid deletion warnings
temp_path = fullfile(pwd,'Utilities',dependency_name,'Functions');
rmpath(temp_path);
temp_path = fullfile(pwd,'Utilities',dependency_name,'Data');
rmpath(temp_path);

% Remove the example Utilities folder and all subfolders
[success_flag,error_message,message_ID] = rmdir('Utilities','s');

% Did it work?
if ~success_flag
    error('Unable to remove the example Utilities directory. Reason: %s with message ID: %s\n',error_message,message_ID);
elseif ~isempty(error_message)
    if flag_show_warnings
        warning('The Utilities directory was removed, but with a warning: %s\n and message ID: %s\n(continuing)\n',error_message, message_ID); %#ok<UNRCH>
    end
end

%% Call the function again, to show that global flag blocks directory creation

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
disp('Library NOT installed! Verify this now, as it will be checked to complete the demo');
disp('Paused. Hit any key to continue...');
pause;

% Remove the example Utilities folder and all subfolders
[success_flag,error_message,message_ID] = rmdir('Utilities','s');

% Did it work?
if success_flag
    error('Was unexpectedly able to delete the Utilities directory. This should NOT have happened. Reason: %s with message ID: %s\n',error_message,message_ID);
elseif ~isempty(error_message)
    if flag_show_warnings
        warning('The Utilities directory was NOT removed, which is correct. We confirm this because MATLAB throws the warning: %s\n and message ID: %s\n(continuing)\n',error_message, message_ID); %#ok<UNRCH>
    end
end

%% Call the function again, with override flag

% Define the name of subfolder to be created in "Utilities" subfolder
dependency_name = latestTag;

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

disp('Library installed! Verify this now, as it will be deleted to complete the demo');
disp('Paused. Hit any key to continue...');
pause;

% Remove the folders from path, to avoid deletion warnings
temp_path = fullfile(pwd,'Utilities',dependency_name,'Functions');
rmpath(temp_path);
temp_path = fullfile(pwd,'Utilities',dependency_name,'Data');
rmpath(temp_path);

% Remove the example Utilities folder and all subfolders
[success_flag,error_message,message_ID] = rmdir('Utilities','s');

% Did it work?
if ~success_flag
    error('Unable to remove the example Utilities directory. Reason: %s with message ID: %s\n',error_message,message_ID);
elseif ~isempty(error_message)
    if flag_show_warnings
        warning('The Utilities directory was removed, but with a warning: %s\n and message ID: %s\n(continuing)\n',error_message, message_ID); %#ok<UNRCH>
    end
end


% Clear prior global variable flags so that this function works in
% future
clear global FLAG_*

%% Fail cases
if 1==0
    % Incorrect arguments
    fcn_DebugTools_installDependencies(dependency_name);
end

