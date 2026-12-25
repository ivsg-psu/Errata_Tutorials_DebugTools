function varargout = fcn_DebugTools_testRepoForRelease(repoShortName, varargin)
%% FCN_DEBUGTOOLS_TESTREPOFORRELEASE - repo verification tool
%
% fcn_DebugTools_testRepoForRelease automatically checks repos to determine
% if they are ready for release. This includes a number of tests including:
%
% * Makes sure there is only one .m file in main folder
% * Checks that "script_demo_(reponame).m" exists
% * Checks that "README.md" exists
% * Checks existence of key folders 
%   % {'Functions', 'Data', 'Documents', 'Installer', 'Images'}
% * Checks that main file contains required strings 
%   % {'REVISION HISTORY', 'TO-DO','FLAG_CHECK_INPUTS','FLAG_DO_DEBUG'}
% * Checks that function folder does not contain forbiddenStrings: 
%   % 'cl'+'c') and 'clear'+' all'
% * Warns if poorly named variables or comments used in funtions
%   % fig_+num
%   % %-+- type comments
% * Makes sure all functions are matched to test scripts
% * Checks that all functions contain required strings 
%   % {'REVISION HISTORY', 'TO-DO','FLAG_CHECK_INPUTS','FLAG_DO_DEBUG'}
% * Checks that all functions do not contain forbiddenStrings: 
%   % 'cl'+'c') and 'clear'+' all'
% * Loops through all the test scripts to make sure they run, then prints
%   % how many test sections passed and did not pass, and names those that
%   % did not. A failed section does not stop the check with an error
%
%
% FORMAT:
%
%      [(dependencyWarnings), (historyWarnings), (testResults)] = fcn_DebugTools_testRepoForRelease(repoShortName, (figNum))
%
% INPUTS:
%
%      repoShortName: a character array denoting the repos root name,
%      including the leading and trailing underscores. For example, in
%      DebugTools, the short name is '_DebugTools_'
%
%      (OPTIONAL INPUTS)
%
%      figNum: a figure number to plot results. If set to -1, skips any
%      input checking or debugging, no figures will be generated, and sets
%      up code to maximize speed. As well, if given, this forces the
%      variable types to be displayed as output and as well makes the input
%      check process verbose
%
% OUTPUTS:
%
%      (none needed: the results are printed)
%
%      (OPTIONAL OUTPUTS)
%
%      dependencyWarnings: a cell array, one text per problem found with
%      the repo's dependencies.json; empty when there are none
%
%      historyWarnings: the same for the main demo's revision history:
%      past releases still written out in full, or a README with no
%      release notes
%
%      testResults: MATLAB's test results (matlab.unittest.TestResult), one
%      per test section of every test script; empty when no test ran. To
%      stop an automatic run on a failure:
%      assert(~isempty(testResults) && all([testResults.Passed]))
%
% DEPENDENCIES:
%
%      This code will automatically get dependent files from the internet,
%      but of course this requires an internet connection. If the
%      DebugTools are being installed, it does not require any other
%      functions. But for other packages, it uses the following from the
%      DebugTools library: fcn_DebugTools_addSubdirectoriesToPath
%
% EXAMPLES:
%      See: script_test_fcn_DebugTools_testRepoForRelease
% 
% This function was written on 2026_01_22 by S. Brennan
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: function v1.0 (2026-11-29)

% REVISION HISTORY:
% 
% As: script_test_all_functions
%
% 2025_11_06 by Sean Brennan, sbrennan@psu.edu
% - Started revision history 
% - Updated cl+c and cl+ear all checking to avoid checking this file
% - Added subfunction (INTERNAL) to remove specific file names from
%    % checking
% - Improved error checking for missed functions and test scripts
% 
% 2025_11_12 by Sean Brennan, sbrennan@psu.edu
% - Cleaned up variable naming for clarity
% - Functionalized fcn_INTERNAL_flagFiles
% 
% 2025_11_13 by Sean Brennan, sbrennan@psu.edu
% - Minor bug fix where filepath was not defined before first usage
% 
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Updated revision hist to markdown format
% - Added forbidden commands list
% - In fcn_DebugTools_replaceStringInDirectory
%   % * Checks for warning, forbidden, and required strings
%   % * Added commented out section to allow rapid serch for strings
%   %   % and replacement.
% 
% 2026_01_09 by Sean Brennan, sbrennan@psu.edu
% - Updated ignore flags to prevent processing of .p and .asv files
%
% As:fcn_DebugTools_testRepoForRelease
% 
% 2026_01_22 by Sean Brennan, sbrennan@psu.edu
% - wrote the code originally by functionalizing script_test_all_functions
% - updated the file logic for clarity and to avoid processing this script
%
% 2026_12_02 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_testRepoForRelease
%   % * Searches Functions and all its subfolders ('**'), not only the
%   %   top level, so repos with topical subfolders are checked and tested
%   %   (VDCore W063, Q087 B2)
%   % * Skips reference copies of old code: DEPRECATED*/OLD*/ToAddFromOld
%   %   folders, DEPRECATED_*, OLD_* and *_OLD.m files (new
%   %   fcn_INTERNAL_isReferenceCopy)
%   % * Forbidden- and warning-string checks read .m files only: binary
%   %   Simulink models (.slx) gave false alarms (11 models in VDClass)
%
% 2026_12_04 by Sean Brennan, sbrennan@psu.edu (drafted with Claude; for
% the release after DebugTools_2026_12_04b)
% - In fcn_DebugTools_testRepoForRelease
%   % * W012: checks the repo's dependencies.json (new
%   %   % fcn_INTERNAL_checkDependencyList): the file exists and can be
%   %   % read, every fcn_<Prefix>_ function the code calls from another
%   %   % repo comes from a listed repo, and every listed repo is used.
%   %   % Warnings only for now, until most repos have the file
%
% 2026_12_06 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_INTERNAL_checkDependencyList
%   % * B007: a dependencies.json of [] stopped the whole check with
%   %   % "Index exceeds array bounds" (a for loop over an empty 0x1 list
%   %   % still runs once). The two warning loops now go by position.
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_testRepoForRelease (W027 e)
%   % * Added the "IVSG template: function v1.0" line, as in the
%   %   % template's example files. No change to the code
%
% 2026_12_22 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_testRepoForRelease (W067, PlotRoad's request W030)
%   % * The dependency check skips comments (new
%   %   % fcn_INTERNAL_removeComments): a function named only in a comment
%   %   % is not a call
%   % * A listed library counts as used when the code uses one of its
%   %   % classes, found in its installed copy in Utilities (new
%   %   % fcn_INTERNAL_findLibraryClasses, fcn_INTERNAL_usesAnyName)
%   % * The dependency check also reads the demos in DemoScripts
%   % * New optional output, dependencyWarnings
%
% 2026_12_23 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_testRepoForRelease
%   % * Warns when the main demo's revision history still has the full
%   %   % notes of a past release, or the README has no release notes (new
%   %   % fcn_INTERNAL_checkDemoHistory; W056, VDClass's request W102)
%   % * The dependency check warns when the code calls DebugTools and the
%   %   % list does not name it; the main demo's bootstrap block and release
%   %   % section are left out (W069, Templates' request W047)
%   % * New optional second output, historyWarnings
%
% 2026_12_23 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_testRepoForRelease (W055)
%   % * Own text search, fcn_INTERNAL_findStringInFiles (the old one moved)
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_testRepoForRelease (W076, Templates' request W056)
%   % * Ends with a count of the test sections that passed and did not pass,
%   %   % and the names of those that did not (new
%   %   % fcn_INTERNAL_printTestSummary). Before, a failure was printed only
%   %   % where it happened, and the check ended as if all had passed
%   % * New optional third output, testResults

% TO-DO:
% - 2026_01_22 by Sean Brennan, sbrennan@psu.edu
%    % * Add items here

%% Debugging and Input checks

% Check if flag_max_speed set. This occurs if the figNum variable input
% argument (varargin) is given a number of -1, which is not a valid figure
% number.
MAX_NARGIN = 2; % The largest Number of argument inputs to the function
flag_max_speed = 0;
if (nargin==MAX_NARGIN && isequal(varargin{end},-1))
    flag_do_debug = 0; %     % Flag to plot the results for debugging
    flag_check_inputs = 0; % Flag to perform input checking
    flag_max_speed = 1;
else
    % Check to see if we are externally setting debug mode to be "on"
    flag_do_debug = 0; %     % Flag to plot the results for debugging
    flag_check_inputs = 1; % Flag to perform input checking
    MATLABFLAG_DEBUGTOOLS_FLAG_CHECK_INPUTS = getenv("MATLABFLAG_DEBUGTOOLS_FLAG_CHECK_INPUTS");
    MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG = getenv("MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG");
    if ~isempty(MATLABFLAG_DEBUGTOOLS_FLAG_CHECK_INPUTS) && ~isempty(MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG)
        flag_do_debug = str2double(MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG); 
        flag_check_inputs  = str2double(MATLABFLAG_DEBUGTOOLS_FLAG_CHECK_INPUTS);
    end
end

% flag_do_debug = 1;

if flag_do_debug
    st = dbstack; %#ok<*UNRCH>
    fprintf(1,'STARTING function: %s, in file: %s\n',st(1).name,st(1).file);
    debug_figNum = 999978; %#ok<NASGU>
else
    debug_figNum = []; %#ok<NASGU>
end
%% check input arguments
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   _____                   _
%  |_   _|                 | |
%    | |  _ __  _ __  _   _| |_ ___
%    | | | '_ \| '_ \| | | | __/ __|
%   _| |_| | | | |_) | |_| | |_\__ \
%  |_____|_| |_| .__/ \__,_|\__|___/
%              | |
%              |_|
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=Inputs
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

if 0 == flag_max_speed
    if flag_check_inputs == 1
        % Are there the right number of inputs?
        narginchk(MAX_NARGIN-1,MAX_NARGIN);

        % if nargin>=2
        %     % Check the variableTypeString input, make sure it is characters
        %     if ~ischar(variableTypeString)
        %         error('The variableTypeString input must be a character type, for example: ''Path'' ');
        %     end
        % end

    end
end

% % Does user want to specify the flagForceInstalls input?
% flagForceInstalls = false; % Default is not to force installs
% if 3 <= nargin
%     temp = varargin{1};
%     if ~isempty(temp)
%         flagForceInstalls = temp;
%     end
% end

% Check to see if user specifies figNum?
flag_do_plots = 0; % Default is to NOT show plots
if (0==flag_max_speed) && (MAX_NARGIN == nargin) 
    temp = varargin{end};
    if ~isempty(temp)
        figNum = temp;
        flag_do_plots = 1;
    end
end

%% Start of main code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   __  __       _
%  |  \/  |     (_)
%  | \  / | __ _ _ _ __
%  | |\/| |/ _` | | '_ \
%  | |  | | (_| | | | | |
%  |_|  |_|\__,_|_|_| |_|
%
%See: http://patorjk.com/software/taag/#p=display&f=Big&t=Main
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%§

%% Define the repo name and output file

% outputFile = cat(2,'script_test_fcn',repoShortName,'all_stdout.txt');
% diary(fullfile(pwd,outputFile));

%% Root folder checks start here

% st = dbstack; 
% thisFile = which(st(1).file);
% [filepath,name,ext] = fileparts(thisFile);
% rootFilePath = extractBefore(filepath,'Functions');

rootFilePath = pwd;
fcn_DebugTools_cprintf('*blue',sprintf('Checking root folder:'));
fprintf(1,'\n\t');
fprintf(1,'%s:\n', rootFilePath);


%% Make sure there is only one .m file in main folder
fcn_DebugTools_cprintf('*blue','');
fcn_DebugTools_cprintf('*blue',sprintf('\tChecking that there is 1 m-file in root folder: '));

fileListRootFolder = dir(rootFilePath);
[...
    ~,...
    flags_isMfile,...
    ~,...
    ~,...
    ~,...
    ~,...
    ~,...
    ~...
    ] = fcn_INTERNAL_flagFiles(fileListRootFolder);

sumOfmFiles = sum(flags_isMfile);
if sumOfmFiles~=1
    fcn_DebugTools_cprintf('*Red',sprintf('FAILED... %.0f were found!\n', sumOfmFiles));
else
    fcn_DebugTools_cprintf('*Green',sprintf('PASSED.\n'));
end
% script_test_fcn_DebugTools_cprintf

%% Check that "script_demo_(reponame).m" exists
repoDemoNameString = cat(2,'script_demo',repoShortName(1:end-1),'.m');
fcn_DebugTools_cprintf('*blue',sprintf('\tChecking that there is a demo file, %s: ', repoDemoNameString));

if exist(repoDemoNameString,'file')
	fcn_DebugTools_cprintf('*Green',sprintf('PASSED.'));
	fprintf(1,'\n');
else
	fcn_DebugTools_cprintf('*Red',sprintf('FAILED.'));
	fprintf(1,'\n');
end

%% Check that "README.md" exists
expectedNameString = 'README.md';
fcn_DebugTools_cprintf('*blue',sprintf('\tChecking that there is a README.md file: '));

if exist(expectedNameString,'file')
    fcn_DebugTools_cprintf('*Green',sprintf('PASSED.\n'));
else
    fcn_DebugTools_cprintf('*Red',sprintf('FAILED.\n'));
end

%% Checking existence of key folders
expectedFolders = {'Functions', 'Data', 'Documents', 'Installer', 'Images'};
for ith_expectedFolder = 1:length(expectedFolders)
    thisFolder = expectedFolders{ith_expectedFolder};
    fcn_DebugTools_cprintf('*blue',sprintf('\tChecking that there is a %s subfolder: ', thisFolder));
    expectedPath = fullfile(rootFilePath,thisFolder);
    if exist(expectedPath,'dir')
        fcn_DebugTools_cprintf('*Green',sprintf('PASSED.\n'));
    else
        fcn_DebugTools_cprintf('*Red',sprintf('FAILED.\n'));
    end
end

%% Main demo file checks start here
fcn_DebugTools_cprintf('*blue',sprintf('Checking main demo file:\n\t%s:\n', repoDemoNameString));

%% Does main file contain required strings?

temp = struct;
temp(1).name = repoDemoNameString;
temp(1).folder = rootFilePath;

requiredStrings = {...
    'REVISION HISTORY',...
    'TO-DO', ...
    cat(2,'MATLABFLAG',upper(repoShortName),'FLAG_CHECK_INPUTS'),...
    cat(2,'MATLABFLAG',upper(repoShortName),'FLAG_DO_DEBUG')...
    };
if ~contains(rootFilePath,'Debug')
    requiredStrings = [requiredStrings,'fcn_DebugTools_autoInstallRepos'];
end
for ith_string = 1:length(requiredStrings)
    thisString = requiredStrings{ith_string};
    fcn_DebugTools_cprintf('*blue',sprintf('\tChecking that it contains "%s": ', thisString));
    flagsStringWasFoundInFiles = fcn_INTERNAL_findStringInFiles(temp, thisString, 0);

    if flagsStringWasFoundInFiles
        fcn_DebugTools_cprintf('*Green',sprintf('PASSED.\n'));
    else
        fcn_DebugTools_cprintf('*Red',sprintf('FAILED.\n'));
    end
end


%% Now check the Functions folder

% Search the Functions folder AND every subfolder in it (topical
% subfolders are allowed, KIT-D025). Before 2026_12_02 only the top level
% was searched ('Functions','*.*'), so repos with subfolders were mostly
% not checked or tested.
functionsDirectoryQuery = fullfile(pwd,'Functions','**','*.*');

fileListFunctionsFolder = dir(functionsDirectoryQuery); %cat(2,'.',filesep,filesep,'script_test_fcn_*.m'));

% Filter out directories from the list
fileListFunctionsFolderNoDirectories = fileListFunctionsFolder(~[fileListFunctionsFolder.isdir]);

% Filter out reference copies of old code (KIT-D025): files inside a
% folder named DEPRECATED..., OLD... or ToAddFromOld, and files named
% DEPRECATED_..., OLD_... or ..._OLD.m. They are kept for reference only, are not
% on the path, and may hold strings the checks below forbid.
flagsIsReferenceCopy = fcn_INTERNAL_isReferenceCopy(fileListFunctionsFolderNoDirectories, fullfile(pwd,'Functions'));
fileListFunctionsFolderNoDirectories = fileListFunctionsFolderNoDirectories(~flagsIsReferenceCopy);

% Filter out key files from the list
flagsFilesToKeep = true(length(fileListFunctionsFolderNoDirectories),1);
flagsFilesToKeep = fcn_INTERNAL_removeFromList(flagsFilesToKeep, fileListFunctionsFolderNoDirectories,'script_test_all_functions');
flagsFilesToKeep = fcn_INTERNAL_removeFromList(flagsFilesToKeep, fileListFunctionsFolderNoDirectories,'fcn_DebugTools_testRepoForRelease');
flagsFilesToKeep = fcn_INTERNAL_removeFromList(flagsFilesToKeep, fileListFunctionsFolderNoDirectories,'script_test_fcn_DebugTools_testRepoForRelease');
flagsFilesToKeep = fcn_INTERNAL_removeFromList(flagsFilesToKeep, fileListFunctionsFolderNoDirectories,'.p');
flagsFilesToKeep = fcn_INTERNAL_removeFromList(flagsFilesToKeep, fileListFunctionsFolderNoDirectories,'.asv');

fileListFunctionsFolderCleaned = fileListFunctionsFolderNoDirectories(flagsFilesToKeep);

% The text checks below read MATLAB code only (.m files). Binary files
% such as Simulink models (.slx), images and data files can contain the
% same bytes by chance, which would stop the check with a false alarm.
flagsIsMFile = endsWith({fileListFunctionsFolderCleaned.name}', '.m', 'IgnoreCase', true);
fileListMFilesOnly = fileListFunctionsFolderCleaned(flagsIsMFile);

%% Make sure there's no forbidden strings
forbiddenStrings = {
    cat(2,'cl','c');
    cat(2,'clear',' all');
    };

for ith_forbidden = 1:length(forbiddenStrings)
    queryString = forbiddenStrings{ith_forbidden};
    flagsStringWasFoundInFiles = fcn_INTERNAL_findStringInFiles(fileListMFilesOnly, queryString, 0);
    if sum(flagsStringWasFoundInFiles)>0
        fcn_INTERNAL_findStringInFiles(fileListMFilesOnly, queryString, 1);
        error('A "%s" forbidden string was found in one of the functions or scripts - see listing above. This needs to be fixed before continuing the testing.',queryString);
    end
end

%% Make sure there's no warning strings
warningStrings = {
    cat(2,'fig_','num');
    cat(2,'% -','-');
    };

for ith_forbidden = 1:length(warningStrings)
    queryString = warningStrings{ith_forbidden};
    flagsStringWasFoundInFiles = fcn_INTERNAL_findStringInFiles(fileListMFilesOnly, queryString, 0);
    if sum(flagsStringWasFoundInFiles)>0
        fcn_INTERNAL_findStringInFiles(fileListMFilesOnly, queryString, 1);
        warning('A "%s" string was found in one of the functions or scripts - see listing above. This should be fixed to maintain compatibilty.',queryString);
    end
end

%% Check the dependency list, dependencies.json (W012)
% Each repo lists the repos it calls directly in dependencies.json, in its
% root folder; the installer reads it to install what libraries need in
% turn (D027, D031). These are warnings for now: they become errors once
% most repos have the file (the repo owner decides when).
fcn_DebugTools_cprintf('*blue',sprintf('\tChecking the dependency list, dependencies.json: '));
% The code is the Functions folder, the main demo, and the demos in
% DemoScripts (W067), without reference copies of old code
fileListDemoScripts = dir(fullfile(rootFilePath,'DemoScripts','**','*.m'));
fileListDemoScripts = fileListDemoScripts(~fcn_INTERNAL_isReferenceCopy(fileListDemoScripts, fullfile(rootFilePath,'DemoScripts')));
dependencyWarnings = fcn_INTERNAL_checkDependencyList(rootFilePath, ...
	[fileListMFilesOnly; dir(fullfile(rootFilePath, repoDemoNameString)); fileListDemoScripts]);
if isempty(dependencyWarnings)
	fcn_DebugTools_cprintf('*Green',sprintf('PASSED.\n'));
else
	fcn_DebugTools_cprintf('*Red',sprintf('WARNING.\n'));
	for ith_warning = 1:length(dependencyWarnings)
		fcn_DebugTools_cprintf('*Red',sprintf('\t\t%s\n', dependencyWarnings{ith_warning}));
	end
end

%% Check the main demo's revision history (W056)
% Full notes belong there only for the release in progress; at release they
% are cut into the README's release notes, and a short summary stays.
% Warnings only.
fcn_DebugTools_cprintf('*blue',sprintf('\tChecking the revision history of the main demo: '));
historyWarnings = fcn_INTERNAL_checkDemoHistory(rootFilePath, repoDemoNameString);
if isempty(historyWarnings)
	fcn_DebugTools_cprintf('*Green',sprintf('PASSED.\n'));
else
	fcn_DebugTools_cprintf('*Red',sprintf('WARNING.\n'));
	for ith_warning = 1:length(historyWarnings)
		fcn_DebugTools_cprintf('*Red',sprintf('\t\t%s\n', historyWarnings{ith_warning}));
	end
end

%% Match functions to scripts
[...
    flags_isFile,...
    flags_isMfile,...
    flags_isMfileFunction,...
    flags_isMfileRepeated,...
    flags_isMfileTestedFunction,...
    flags_isMfileTestingScript,...
    flags_isMfileTestingScriptWithMatchingFunction,...
    flags_isEitherTestScriptOrTestedFunction...
    ] = fcn_INTERNAL_flagFiles(fileListFunctionsFolderCleaned); %#ok<ASGLU>

%% Summarize results
fprintf(1,'\nSUMMARY OF FOUND FILES: \n');
indicies_filesToTest = find(1==flags_isMfileTestingScriptWithMatchingFunction);
if ~isempty(indicies_filesToTest)
    fcn_DebugTools_cprintf('*blue',sprintf('The following scripts were found that will be tested:\n'));
    fcn_DebugTools_cprintf('*blue',sprintf('\tThere are %.0f total testable functions in this repo:\n',length(indicies_filesToTest)));
    for ith_file = 1:length(indicies_filesToTest)
        currentFileIndex = indicies_filesToTest(ith_file);
        fprintf(1,'\t%s\n',fileListFunctionsFolderCleaned(currentFileIndex).name)
    end    
end

% List missed files
indicies_missedFiles_flags = flags_isFile.*(0==flags_isMfile);
indicies_missedFiles = find(indicies_missedFiles_flags);
if ~isempty(indicies_missedFiles)
    fcn_DebugTools_cprintf('*red',sprintf('The following files were found, but do not seem to be repo functions or scripts:\n'));
    for ith_file = 1:length(indicies_missedFiles)
        currentFileIndex = indicies_missedFiles(ith_file);
        fcn_DebugTools_cprintf('*red',sprintf('\t%s\n',fileListFunctionsFolderCleaned(currentFileIndex).name))
    end    
end

% List mfiles that are not testing scripts or functions
indicies_missedMfiles_flags = flags_isMfile.*(0==flags_isMfileFunction).*(0==flags_isMfileTestingScript);
indicies_missedMfiles = find(indicies_missedMfiles_flags);

if ~isempty(indicies_missedMfiles)
    fcn_DebugTools_cprintf('*red',sprintf('The following m-files were found, but do not seem to be test scripts or functions:\n'));
    for ith_file = 1:length(indicies_missedMfiles)
        currentFileIndex = indicies_missedMfiles(ith_file);
        fcn_DebugTools_cprintf('*red',sprintf('\t%s\n',fileListFunctionsFolderCleaned(currentFileIndex).name))
    end    
end

% List missed functions
indicies_missedFunctions = find(1==(flags_isMfileFunction.*(0==flags_isMfileTestedFunction)));
if ~isempty(indicies_missedFunctions)
    fcn_DebugTools_cprintf('*red',sprintf('The following functions were found, but do not have a matching test scripts:\n'));
    for ith_file = 1:length(indicies_missedFunctions)
        currentFileIndex = indicies_missedFunctions(ith_file);
        fcn_DebugTools_cprintf('*red',sprintf('\t%s\n',fileListFunctionsFolderCleaned(currentFileIndex).name))
    end    
end

% List missed scripts
indicies_missedScripts = find(1==(flags_isMfileTestingScript.*(0==flags_isMfileTestingScriptWithMatchingFunction)));
if ~isempty(indicies_missedScripts)
    fcn_DebugTools_cprintf('*red',sprintf('The following test scripts were found, but do not have a matching function:\n'));
    for ith_file = 1:length(indicies_missedScripts)
        currentFileIndex = indicies_missedScripts(ith_file);
        fcn_DebugTools_cprintf('*red',sprintf('\t%s\n',fileListFunctionsFolderCleaned(currentFileIndex).name))
    end    
end

% List repeats
indicies_repeatedFiles = find(1==flags_isMfileRepeated);
if ~isempty(indicies_repeatedFiles)
    fcn_DebugTools_cprintf('*red',sprintf('The following files seem to be repeated:\n'));
    for ith_file = 1:length(indicies_repeatedFiles)
        currentFileIndex = indicies_repeatedFiles(ith_file);
        fcn_DebugTools_cprintf('*red',sprintf('\t%s\n',fileListFunctionsFolderCleaned(currentFileIndex).name))
    end    
end

%% Make sure all functions have correct global variables
temp = fileListFunctionsFolderCleaned(indicies_filesToTest);
for ith_file = 1:length(temp)
    temp(ith_file).name = extractAfter(temp(ith_file).name,'script_test_');
end
queryString = upper(repoShortName);
flagsStringWasFoundInFiles = fcn_INTERNAL_findStringInFiles(temp, queryString, 0);
if ~all(flagsStringWasFoundInFiles)
    fcn_INTERNAL_findStringInFiles(temp, queryString, 1);
    warning('backtrace','on');
    warning('The global variable: %s is expected in every file, but was not found. See above listing.',queryString);
end


%% Test the good scripts
NtestScripts = length(indicies_filesToTest);
fprintf(1,'\nSTARTING TESTS:\n');
allResults = cell(NtestScripts,1);
testing_times = nan(NtestScripts,1);
for ith_testScript = 1:NtestScripts
    currentFileIndex = indicies_filesToTest(ith_testScript);
    file_name_extended = fileListFunctionsFolderCleaned(currentFileIndex).name;
    file_name = erase(file_name_extended,'.m');
    file_name_trunc = erase(file_name,'script_');
    fcn_DebugTools_cprintf('*blue',sprintf('%s\n','   '));
    fcn_DebugTools_cprintf('*blue',sprintf('Testing script: %.0d of %.0d, %s\n\n',ith_testScript,NtestScripts,file_name_trunc));

    % Start the test
    tstart = tic;
    suite = testsuite(file_name);
    allResults{ith_testScript,1} = run(suite);
    telapsed = toc(tstart);
    testing_times(ith_testScript) = telapsed;
    % pause;
end
diary off

close all;
figure(1)
plot(testing_times);
grid on;
xlabel('Script test number');
ylabel('Elapsed time to test (sec)');


%% Plot the results (for debugging)?
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   _____       _
%  |  __ \     | |
%  | |  | | ___| |__  _   _  __ _
%  | |  | |/ _ \ '_ \| | | |/ _` |
%  | |__| |  __/ |_) | |_| | (_| |
%  |_____/ \___|_.__/ \__,_|\__, |
%                            __/ |
%                           |___/
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

if flag_do_plots
	if ~isempty(figNum)
		fprintf(1,'Done testing the repo for release!\n\n');
	end
    % % Extract and display release information
    % disp(['Repository: ', owner, '/', repo]);
    % if isfield(latestReleaseStruct, 'tag_name')
    %     disp(['Latest release version: ', latestReleaseStruct.tag_name]);
    % else
    %     disp('Could not find tag_name in the release information.');
    % end
    % 
    % if isfield(latestReleaseStruct, 'name')
    %     disp(['Release Name: ', latestReleaseStruct.name]);
    % end
    % 
    % if isfield(latestReleaseStruct, 'published_at')
    %     disp(['Published At: ', latestReleaseStruct.published_at]);
    % end
    % 
    % if isfield(latestReleaseStruct, 'body')
    %     disp('Release Notes:');
    %     disp(latestReleaseStruct.body);
    % end
end % Ends the flag_do_plot if statement

% The count of test sections, printed last so that a failure cannot scroll
% away behind the test scripts that ran after it
testResults = [matlab.unittest.TestResult.empty(1,0), allResults{:}];
fcn_INTERNAL_printTestSummary(testResults);

% The lists of warnings and the test results, only when the caller asks
if nargout > 0
    varargout = {dependencyWarnings, historyWarnings, testResults};
end

if flag_do_debug
    fprintf(1,'ENDING function: %s, in file: %s\n\n',st(1).name,st(1).file);
end


end % Ends the function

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

%% fcn_INTERNAL_printTestSummary
function fcn_INTERNAL_printTestSummary(testResults)
% Prints how many test sections ran, passed and did not pass, then PASSED,
% or FAILED with the name of each section that did not pass. A section that
% did not run to its end counts as not passed. With no sections at all,
% nothing was tested, so it says that instead of PASSED.
flagsPassed = logical([testResults.Passed]);
fprintf(1,'\nTEST RESULTS: ');
if isempty(testResults)
    fcn_DebugTools_cprintf('*Red','%s\n','no test sections were run.');
    return
end
fprintf(1,'%.0f test sections run, %.0f passed, %.0f did not pass. ', ...
    numel(flagsPassed), sum(flagsPassed), sum(~flagsPassed));
if all(flagsPassed)
    fcn_DebugTools_cprintf('*Green','%s\n','PASSED.');
else
    fcn_DebugTools_cprintf('*Red','%s\n','FAILED. These did not pass:');
    fprintf(1,'\t%s\n', testResults(~flagsPassed).Name);
end
end % Ends fcn_INTERNAL_printTestSummary

%% fcn_INTERNAL_findStringInFiles
function flagsStringWasFoundInFiles = fcn_INTERNAL_findStringInFiles(fileList, queryString, flagPrintTable)
% One true or false per file in fileList (the output of dir): does the file
% hold queryString? With flagPrintTable = 1, the answers are also printed as
% a numbered table. (Taken from fcn_DebugTools_directoryStringQuery when
% that function moved to RepoCensus, W055.)
flagsStringWasFoundInFiles = false(length(fileList),1);
for ith_file = 1:length(fileList)
    fileText = fileread(fullfile(fileList(ith_file).folder, fileList(ith_file).name));
    flagsStringWasFoundInFiles(ith_file,1) = contains(fileText, queryString);
end
if 1==flagPrintTable
    cellArrayHeaders = {'m-filename                                                         ', 'string found?'};
    cellArrayValues = [{fileList.name}', num2cell(flagsStringWasFoundInFiles)];
    fcn_DebugTools_printNumeredDirectoryList(fileList, cellArrayHeaders, cellArrayValues, ([]), (1))
end
end % Ends fcn_INTERNAL_findStringInFiles

%% fcn_INTERNAL_removeFromList
function newFlags = fcn_INTERNAL_removeFromList(flagsToFix, fileList,fileToRemove)
% Remove this function from list
newFlags = flagsToFix;
for ith_file = 1:length(fileList)
    if contains(fileList(ith_file).name,fileToRemove)
        newFlags(ith_file) = false;
    end
end
end % Ends fcn_INTERNAL_removeFromList

%% fcn_INTERNAL_isReferenceCopy
function flagsIsReferenceCopy = fcn_INTERNAL_isReferenceCopy(fileList, functionsFolder)
% True for each file that is a reference copy of old code: inside a
% subfolder (below functionsFolder) whose name starts with DEPRECATED or
% OLD, or is ToAddFromOld; or a file named DEPRECATED_..., OLD_... or
% ..._OLD.m.
% Folder names are matched as whole path parts, so a name that only
% contains the letters "old" (for example "Threshold") is not caught.
flagsIsReferenceCopy = false(length(fileList),1);
for ith_file = 1:length(fileList)
    relativeFolder = erase(fileList(ith_file).folder, functionsFolder);
    folderParts = split(string(relativeFolder), filesep);
    folderParts = folderParts(strlength(folderParts) > 0);
    isOldFolder = any(startsWith(folderParts, ["DEPRECATED","OLD"], 'IgnoreCase', true)) ...
        || any(strcmpi(folderParts, "ToAddFromOld"));
    thisName = string(fileList(ith_file).name);
    isOldFile = startsWith(thisName, ["DEPRECATED_","OLD_"], 'IgnoreCase', true) ...
        || endsWith(thisName, "_OLD.m", 'IgnoreCase', true);
    flagsIsReferenceCopy(ith_file) = isOldFolder || isOldFile;
end
end % Ends fcn_INTERNAL_isReferenceCopy

%% fcn_INTERNAL_checkDependencyList
function warningList = fcn_INTERNAL_checkDependencyList(rootFolder, codeFiles)
% W012: compares the repo's dependencies.json with the code. Returns one
% line of text per problem ({} if none):
%  * no file, or a file that cannot be read;
%  * the code calls fcn_<Prefix>_ functions of a repo the file does not
%    list. DebugTools too, since W069: the template's bootstrap installs it
%    only when a repo lists something (Templates' rule: replace the call
%    with MATLAB's own functions where practical, otherwise list it);
%  * the file lists a repo whose functions and classes the code never uses.
% Comments are not code: a name found only in a comment does not count
% (W067). Text in quotes does count for functions, since feval and eval
% call them that way, but not for classes, whose names are often plain words.
% A prefix counts as the repo's own when a file in its Functions folder is
% named with it (VDClass's own functions are fcn_VD_..., for example).
% Two parts of the main demo are left out, since they run only when
% DebugTools is there or install it first: the IVSG BOOTSTRAP block and the
% section "Check if repo is ready for release".
warningList = {};
if ~isfile(fullfile(rootFolder,'dependencies.json'))
	warningList{end+1} = 'No dependencies.json in the root folder. A repo that needs no other repo ships one holding just: []';
	return
end
try
	dependencyList = fcn_DebugTools_readDependencyList(rootFolder);
catch ME
	warningList{end+1} = ME.message;
	return
end
listedPrefixes = {dependencyList.Prefix};

% Prefixes the code calls, and the repo's own (from its file names)
calledPrefixes = {};
ownPrefixes = {'INTERNAL'};
debugToolsCall = ''; % the first call of a DebugTools function, and its file
codeNoQuotes = cell(length(codeFiles),1);
for ith_file = 1:length(codeFiles)
	fileText = fileread(fullfile(codeFiles(ith_file).folder, codeFiles(ith_file).name));
	if strcmp(codeFiles(ith_file).folder, rootFolder) % only the main demo is there
		fileText = fcn_INTERNAL_removeStandardParts(fileText);
	end
	[codeText, codeNoQuotes{ith_file}] = fcn_INTERNAL_removeComments(fileText);
	prefixTokens = regexp(codeText, '\<fcn_([A-Za-z0-9]+)_\w', 'tokens');
	calledPrefixes = [calledPrefixes, cellfun(@(x) x{1}, prefixTokens, 'UniformOutput', false)]; %#ok<AGROW>
	if isempty(debugToolsCall)
		foundCall = regexp(codeText, '\<fcn_DebugTools_\w+', 'match', 'once');
		if ~isempty(foundCall)
			debugToolsCall = sprintf('%s in %s', foundCall, codeFiles(ith_file).name);
		end
	end
	ownToken = regexp(codeFiles(ith_file).name, '^fcn_([A-Za-z0-9]+)_', 'tokens', 'once');
	if ~isempty(ownToken)
		ownPrefixes{end+1} = ownToken{1}; %#ok<AGROW>
	end
end
calledPrefixes = setdiff(unique(calledPrefixes), ownPrefixes);

% B007: loop by position, not "for thisPrefix = list". An empty list (a
% dependencies.json of []) can come out of setdiff as a 0x1 cell, and a
% for loop over a 0x1 array still runs once, with an empty value.
unlistedPrefixes = setdiff(calledPrefixes, listedPrefixes);
for ith_prefix = 1:numel(unlistedPrefixes)
	if strcmp(unlistedPrefixes{ith_prefix}, 'DebugTools')
		warningList{end+1} = sprintf(['The code calls DebugTools (%s), but dependencies.json does not list it, so it may not be installed on a user''s computer. ' ...
			'Replace the calls with MATLAB''s own functions where that is practical, or list DebugTools: ' ...
			'{"Name": "DebugTools", "URL": "https://github.com/ivsg-psu/Errata_Tutorials_DebugTools", "Subfolders": ["Functions","Data"]}'], debugToolsCall); %#ok<AGROW>
	else
		warningList{end+1} = sprintf('The code calls fcn_%s_ functions, but dependencies.json lists no repo with that Name or Prefix.', unlistedPrefixes{ith_prefix}); %#ok<AGROW>
	end
end
unusedPrefixes = setdiff(listedPrefixes, [calledPrefixes, ownPrefixes]);
for ith_prefix = 1:numel(unusedPrefixes)
	thisPrefix = unusedPrefixes{ith_prefix};
	thisName = dependencyList(find(strcmp(listedPrefixes, thisPrefix), 1)).Name;
	% A library may be used only through its classes, e.g. GPS(...) of
	% GPSClass (W067). Its class names come from its installed copy.
	[isInstalled, classNames] = fcn_INTERNAL_findLibraryClasses(rootFolder, thisName);
	if ~isInstalled
		warningList{end+1} = sprintf(['dependencies.json lists %s, but the code never calls a fcn_%s_ function. ' ...
			'%s is not installed in Utilities, so its classes could not be looked for.'], thisPrefix, thisPrefix, thisName); %#ok<AGROW>
	elseif ~fcn_INTERNAL_usesAnyName(codeNoQuotes, classNames)
		warningList{end+1} = sprintf('dependencies.json lists %s, but the code never calls a fcn_%s_ function or one of its classes.', thisPrefix, thisPrefix); %#ok<AGROW>
	end
end
end % Ends fcn_INTERNAL_checkDependencyList

%% fcn_INTERNAL_removeStandardParts
function demoText = fcn_INTERNAL_removeStandardParts(demoText)
% Takes two parts out of the main demo's text: the IVSG BOOTSTRAP block,
% from its BEGIN line to its END line, and the section "Check if repo is
% ready for release", up to the next section
blockStart = regexp(demoText, '(?m)^%% IVSG BOOTSTRAP[^\n]*BEGIN', 'once');
[~, blockEnd] = regexp(demoText, '(?m)^%% IVSG BOOTSTRAP[^\n]*\<END\>[^\n]*', 'once');
if ~isempty(blockStart) && ~isempty(blockEnd) && blockStart < blockEnd
	demoText(blockStart:blockEnd) = [];
end
sectionStart = regexp(demoText, '(?m)^%% Check if repo is ready for release', 'once');
if ~isempty(sectionStart)
	nextSection = regexp(demoText(sectionStart+2:end), '(?m)^%% ', 'once');
	if isempty(nextSection)
		demoText = demoText(1:sectionStart-1);
	else
		demoText(sectionStart:sectionStart+nextSection) = [];
	end
end
end % Ends fcn_INTERNAL_removeStandardParts

%% fcn_INTERNAL_checkDemoHistory
function warningList = fcn_INTERNAL_checkDemoHistory(rootFolder, demoFileName)
% W056 (VDClass's request W102): returns one line of text per entry of the
% main demo's REVISION HISTORY that is already released but still longer
% than a short summary, then a line that says what to do; and a line when
% the README has no release notes to hold the full notes. {} if all is well.
%  * An entry starts at a comment line that begins with a date
%    (2026_12_22, or 2026_12_22b), or with "Next release".
%  * The last entry is never reported: it may be the release in progress.

% EDIT HERE: how many lines a past release's summary may have, below its
% date line (Q165)
maxSummaryLines = 6;

warningList = {};
demoFile = fullfile(rootFolder, demoFileName);
if ~isfile(demoFile)
	return % reported by the check for the demo file itself
end
[hasReleaseNotes, notesText] = fcn_INTERNAL_readReleaseNotes(rootFolder);

% Read the entries: each one's date text and its number of lines
entryDates = {};
entryLines = [];
isInHistory = false;
demoLines = strtrim(regexp(fileread(demoFile), '\r?\n', 'split'));
for ith_line = 1:numel(demoLines)
	thisLine = demoLines{ith_line};
	if ~isInHistory
		isInHistory = ~isempty(regexp(thisLine, '^%+\s*REVISION HISTORY', 'once'));
		continue
	end
	if ~isempty(regexp(thisLine, '^%+\s*TO-?DO', 'once')) || (~isempty(thisLine) && thisLine(1)~='%')
		break % the history ends at TO-DO, or at the first line of code
	end
	dateText = regexp(thisLine, '^%\s{0,2}(\d{4}[_-]\d{2}[_-]\d{2}[a-z]?)\>', 'tokens', 'once');
	if ~isempty(dateText)
		entryDates{end+1} = dateText{1}; %#ok<AGROW>
		entryLines(end+1) = 0; %#ok<AGROW>
	elseif ~isempty(regexpi(thisLine, '^%\s{0,2}Next release', 'once'))
		entryDates{end+1} = ''; %#ok<AGROW>
		entryLines(end+1) = 0; %#ok<AGROW>
	elseif ~isempty(entryLines) && ~isempty(regexp(thisLine, '[^%\s]', 'once'))
		entryLines(end) = entryLines(end) + 1;
	end
end

% Report the long entries dated on or before the last release
lastRelease = fcn_INTERNAL_findLastReleaseDate(rootFolder, notesText);
lastReleaseKey = fcn_INTERNAL_dateKeys(lastRelease);
if ~isempty(lastReleaseKey)
	for ith_entry = 1:numel(entryDates)-1
		entryKey = fcn_INTERNAL_dateKeys(entryDates{ith_entry});
		if ~isempty(entryKey) && entryKey <= lastReleaseKey && entryLines(ith_entry) > maxSummaryLines
			warningList{end+1} = sprintf('The entry %s has %.0f lines, but it is already released (last release: %s).', ...
				entryDates{ith_entry}, entryLines(ith_entry), lastRelease); %#ok<AGROW>
		end
	end
	if ~isempty(warningList)
		warningList{end+1} = sprintf(['Cut the full notes of each entry above into the release notes in README.md, ' ...
			'and leave a summary of at most %.0f lines in %s.'], maxSummaryLines, demoFileName);
	end
end
if ~hasReleaseNotes
	warningList{end+1} = ['README.md has no release notes to hold the full notes of past releases: ' ...
		'add a section "Release notes", or a link to a file named ..._ReleaseNotes.md.'];
end
end % Ends fcn_INTERNAL_checkDemoHistory

%% fcn_INTERNAL_readReleaseNotes
function [hasReleaseNotes, notesText] = fcn_INTERNAL_readReleaseNotes(rootFolder)
% Finds the release notes of a repo: the README's section "Release notes"
% (or "Major release versions"), up to the next heading of the same or a
% higher level, plus the text of a ..._ReleaseNotes.md file the README names
hasReleaseNotes = false;
notesText = '';
readmeFile = fullfile(rootFolder, 'README.md');
if ~isfile(readmeFile)
	return
end
readmeText = fileread(readmeFile);
readmeLines = regexp(readmeText, '\r?\n', 'split');
sectionLevel = 0; % 0: outside the release notes
for ith_line = 1:numel(readmeLines)
	headingMarks = regexp(readmeLines{ith_line}, '^#+(?=\s)', 'match', 'once');
	if ~isempty(headingMarks) && (sectionLevel==0 || length(headingMarks) <= sectionLevel)
		sectionLevel = 0;
		if ~isempty(regexpi(readmeLines{ith_line}, 'release notes|release versions', 'once'))
			sectionLevel = length(headingMarks);
			hasReleaseNotes = true;
		end
	end
	if sectionLevel > 0
		notesText = [notesText, readmeLines{ith_line}, newline]; %#ok<AGROW>
	end
end
notesFileName = regexpi(readmeText, '[\w\-\./\\]*release_?notes\.md', 'match', 'once');
if ~isempty(notesFileName)
	hasReleaseNotes = true;
	notesFile = fullfile(rootFolder, notesFileName);
	if isfile(notesFile)
		notesText = [notesText, fileread(notesFile)];
	end
end
end % Ends fcn_INTERNAL_readReleaseNotes

%% fcn_INTERNAL_findLastReleaseDate
function dateText = fcn_INTERNAL_findLastReleaseDate(rootFolder, notesText)
% The date of the repo's last release, as text such as 2026_12_22 or
% 2026_12_22b ('' if none is found): from the newest release on GitHub, whose
% address is read from the repo's git settings; otherwise (no internet, no
% GitHub address, no release) the newest date in the release notes (Q164).
dateText = '';
gitConfigFile = fullfile(rootFolder, '.git', 'config');
if isfile(gitConfigFile)
	ownerAndRepo = regexp(fileread(gitConfigFile), 'github\.com[/:]([\w\-\.]+)/([\w\-\.]+)', 'tokens', 'once');
	if ~isempty(ownerAndRepo)
		try
			latestRelease = fcn_DebugTools_findLatestGitHubRelease(ownerAndRepo{1}, regexprep(ownerAndRepo{2}, '\.git$', ''), -1);
			dateText = fcn_INTERNAL_newestDate(latestRelease.tag_name);
		catch
			dateText = ''; % not reachable, or no release yet: use the notes
		end
	end
end
if isempty(dateText)
	dateText = fcn_INTERNAL_newestDate(notesText);
end
end % Ends fcn_INTERNAL_findLastReleaseDate

%% fcn_INTERNAL_newestDate
function dateText = fcn_INTERNAL_newestDate(textToSearch)
% The newest date in a text, written as 2026_12_22 (or 2026_12_22b), '' if
% there is none. Reads 2026_12_22, 2026-12-22 and 2026.12.22.
dateText = '';
allDates = regexp(textToSearch, '(?<!\d)\d{4}[_\-\.]\d{2}[_\-\.]\d{2}(?!\d)(?:[a-z](?![a-zA-Z]))?', 'match');
if ~isempty(allDates)
	[~, newestIndex] = max(fcn_INTERNAL_dateKeys(allDates));
	dateText = regexprep(allDates{newestIndex}, '[\-\.]', '_');
end
end % Ends fcn_INTERNAL_newestDate

%% fcn_INTERNAL_dateKeys
function dateKeys = fcn_INTERNAL_dateKeys(dateTexts)
% Turns dates such as 2026_12_22b into numbers that sort by time: the
% digits, then two more for the letter (none = 00, b = 02). [] for ''.
if ischar(dateTexts)
	dateTexts = {dateTexts};
end
dateTexts = dateTexts(~cellfun(@isempty, dateTexts));
dateKeys = zeros(1, numel(dateTexts));
for ith_date = 1:numel(dateTexts)
	digitsOnly = regexprep(dateTexts{ith_date}, '\D', '');
	dateKeys(ith_date) = str2double(digitsOnly)*100;
	if isletter(dateTexts{ith_date}(end))
		dateKeys(ith_date) = dateKeys(ith_date) + double(dateTexts{ith_date}(end) - 'a') + 1;
	end
end
end % Ends fcn_INTERNAL_dateKeys

%% fcn_INTERNAL_removeComments
function [codeText, codeNoQuotes] = fcn_INTERNAL_removeComments(fileText)
% Returns the text of a .m file without its comments (codeText), and also
% without the text in quotes (codeNoQuotes). Comments are block comments
% (%{ and %} alone on their lines), % to the end of the line, and what
% follows a ... continuation. A % inside quotes is not a comment.

% Take out block comments first. They may be nested.
textLines = regexp(fileText, '\r?\n', 'split');
trimmedLines = strtrim(textLines);
keepLine = true(size(textLines));
blockDepth = 0;
for ith_line = 1:numel(textLines)
	if strcmp(trimmedLines{ith_line}, '%{')
		blockDepth = blockDepth + 1;
	end
	keepLine(ith_line) = (blockDepth == 0);
	if blockDepth > 0 && strcmp(trimmedLines{ith_line}, '%}')
		blockDepth = blockDepth - 1;
	end
end
textNoBlocks = strjoin(textLines(keepLine), newline);

% Split the rest into plain code and these pieces, whichever comes first
% from left to right:
piecesPattern = strjoin({ ...
	'(?<=[\w\)\]\}\.''"])''', ...   % a transpose: ' right after a name, number, bracket, dot or quote
	'''(?:[^''\n]|'''')*''', ...    % 'text', where '' is a quote inside it
	'"(?:[^"\n]|"")*"', ...         % "text", where "" is a quote inside it
	'\.\.\.[^\n]*', ...             % ... and the rest of its line
	'%[^\n]*'}, '|');               % a comment
[pieces, plainCode] = regexp(textNoBlocks, piecesPattern, 'match', 'split');
isComment = startsWith(pieces, {'%','...'});
isQuoted  = startsWith(pieces, {'''','"'}) & (cellfun(@length, pieces) > 1);

% Put it back together, each comment (and quoted text) as one space
pieces(isComment) = {' '};
withQuotes = [plainCode; [pieces, {''}]];
codeText = [withQuotes{:}];
pieces(isQuoted) = {' '};
noQuotes = [plainCode; [pieces, {''}]];
codeNoQuotes = [noQuotes{:}];
end % Ends fcn_INTERNAL_removeComments

%% fcn_INTERNAL_findLibraryClasses
function [isInstalled, classNames] = fcn_INTERNAL_findLibraryClasses(rootFolder, libraryName)
% Finds the classes a library defines, by reading its installed copy,
% Utilities\<libraryName>_<release>. isInstalled is false when there is no
% such folder. A class file holds "classdef", and is named as its class.
classNames = {};
installedFolders = dir(fullfile(rootFolder, 'Utilities', [libraryName '_*']));
installedFolders = installedFolders([installedFolders.isdir]);
isInstalled = ~isempty(installedFolders);
for ith_folder = 1:numel(installedFolders)
	libraryFiles = dir(fullfile(installedFolders(ith_folder).folder, installedFolders(ith_folder).name, '**', '*.m'));
	for ith_file = 1:numel(libraryFiles)
		fileText = fileread(fullfile(libraryFiles(ith_file).folder, libraryFiles(ith_file).name));
		if contains(fileText, 'classdef') && ...
				startsWith(strtrim(fcn_INTERNAL_removeComments(fileText)), 'classdef')
			classNames{end+1} = erase(libraryFiles(ith_file).name, '.m'); %#ok<AGROW>
		end
	end
end
classNames = unique(classNames);
end % Ends fcn_INTERNAL_findLibraryClasses

%% fcn_INTERNAL_usesAnyName
function isUsed = fcn_INTERNAL_usesAnyName(codeTexts, namesToFind)
% True when any of the code texts holds one of the names as a whole word,
% not as a field or method of something else (x.GPS does not count)
isUsed = false;
for ith_name = 1:numel(namesToFind)
	namePattern = ['(?<![\w\.])' namesToFind{ith_name} '(?!\w)'];
	if any(~cellfun(@isempty, regexp(codeTexts, namePattern, 'once')))
		isUsed = true;
		return
	end
end
end % Ends fcn_INTERNAL_usesAnyName

%% fcn_INTERNAL_flagFiles
function [...
    flags_isFile,...
    flags_isMfile,...
    flags_isMfileFunction,...
    flags_isMfileRepeated,...
    flags_isMfileTestedFunction,...
    flags_isMfileTestingScript,...
    flags_isMfileTestingScriptWithMatchingFunction,...
    flags_isEitherTestScriptOrTestedFunction...
    ] = fcn_INTERNAL_flagFiles(fileListFunctionsFolderNoDirectories)

N_files = length(fileListFunctionsFolderNoDirectories);


flags_isFile  = zeros(N_files,1); % All files (excludes directories)

flags_isMfile = zeros(N_files,1); % File has a .m extension
flags_isMfileFunction = zeros(N_files,1); % File starts with fcn_
flags_isMfileRepeated = zeros(N_files,1); % File is repeated between folders
flags_isMfileTestedFunction = zeros(N_files,1); % File is a fcn_XXX and there's a script_test_XXX that tests it

flags_isMfileTestingScript = zeros(N_files,1); % File starts with script_test_fcn_
flags_isMfileTestingScriptWithMatchingFunction = zeros(N_files,1); % File is a script_test_XXX that matches a function

% Check all the files to see which ones should be tested
for i_script = 1:N_files
    % Is this a file?
    if ~fileListFunctionsFolderNoDirectories(i_script).isdir
        flags_isFile(i_script,1) = 1;
    end

    file_name_extended = fileListFunctionsFolderNoDirectories(i_script).name;
    file_directory = fileListFunctionsFolderNoDirectories(i_script).folder;

    % Is this an m-file?
    if (1==flags_isFile(i_script,1) ) && length(file_name_extended)>2 && strcmp(file_name_extended(end-1:end),'.m')
        flags_isMfile(i_script,1) = 1;

        % Is this a repeated m-file?
        for jth_file = 1:N_files
            nameToTest = fileListFunctionsFolderNoDirectories(jth_file).name;
            if (i_script~=jth_file) && strcmp(file_name_extended,nameToTest)
                flags_isMfileRepeated(jth_file,1) = 1;
            end
        end
    end

    % Is this an m-file function?
    if (1==flags_isMfile(i_script,1)) && length(file_name_extended)>7 && strcmp(file_name_extended(1:4),'fcn_')
        flags_isMfileFunction(i_script,1) = 1;

        % Does this m-file function have a matching test script?
        testName = cat(2,'script_test_',file_name_extended);
        testFullPathName = fullfile(file_directory,testName);
        for jth_file = 1:N_files
            listedFullName = fullfile(fileListFunctionsFolderNoDirectories(jth_file).folder,fileListFunctionsFolderNoDirectories(jth_file).name);
            if strcmp(testFullPathName,listedFullName)
                flags_isMfileTestedFunction(i_script,1) = 1;
            end
        end

    end

    % Is this an m-file testing script?
    if (1==flags_isMfile(i_script,1) ) && length(file_name_extended)>19 && strcmp(file_name_extended(1:16),'script_test_fcn_')
        flags_isMfileTestingScript(i_script,1) = 1;

        % Does this testing script match to a function?
        testMfileName = file_name_extended(13:end);
        testFullPathName = fullfile(file_directory,testMfileName);
        for jth_file = 1:N_files
            listedFullName = fullfile(fileListFunctionsFolderNoDirectories(jth_file).folder,fileListFunctionsFolderNoDirectories(jth_file).name);
            if strcmp(testFullPathName,listedFullName)
                flags_isMfileTestingScriptWithMatchingFunction(i_script,1) = 1;
            end
        end
    end

end

flags_isEitherTestScriptOrTestedFunction = flags_isMfileTestedFunction+flags_isMfileTestingScriptWithMatchingFunction;

end % Ends fcn_INTERNAL_flagFiles