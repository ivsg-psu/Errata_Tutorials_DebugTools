% script_demo_DebugTools.m
% This is a script to exercise the functions within the DebugTools code
% library. The repo is typically located at:
%   https://github.com/ivsg-psu/Errata_Tutorials_DebugTools
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: main demo v1.2 (2026-11-29)
%
% DebugTools is the source of the IVSG BOOTSTRAP block and of
% fcn_DebugTools_autoInstallRepos, which every other IVSG repo copies. It
% is not a user of them: this demo has no bootstrap block and installs
% nothing into a Utilities folder. It puts its own folders on the path
% directly (the only such exception; see
% Documents/Claude/style_exceptions.md).
%
% HOW TO USE THIS DEMO: run it. A menu lists every demonstration; type a
% demo's number and press Enter to run it, then any key to come back to
% the menu. To run demos with no menu and no typing (for example, from
% matlab -batch), set demosToRun in "Settings for this repo" below, or set
% the variable demosToRun before calling this script (that value is used
% for one run only).


% REVISION HISTORY:
%
% Releases before the one in progress are one line each; their full notes
% are in README.md, "Major release versions". The release in progress is
% written in full below. At release time, CUT its entry (not copy) into
% README.md, "Major release versions", and leave one line here in its place.
%
% 2021_12_12 by Sean Brennan: first write of the code by Steve Harnett
% 2022_03_27 by Sean Brennan: demo script of core debug utilities
% 2023_01_16 by Sean Brennan: vastly improved README file
% 2023_01_25 by Sean Brennan: install from URL (installDependencies)
% 2025_11_11 by Sean Brennan: directory tools, more input-check types,
%   breakArrayByNans, directoryStringQuery, autoInstallRepos
% 2025_11_12 by Sean Brennan: global flag checks and headers
%   (findLatestGitHubRelease, installDependencies)
% 2025_11_13 by Sean Brennan: demo starts in its root folder; one script
%   runs nearly all tests
% 2025_11_13 by Sean Brennan: replaceStringInDirectory takes separate
%   search and replacement strings
% 2025_11_13 by Sean Brennan: script_test_all_functions path fix
% 2025_11_14 by Sean Brennan: autoInstallRepos error output and path fixes
% 2025_11_16 by Sean Brennan: autoInstallRepos error output
% 2025_11_20 by Sean Brennan: replaceStringInDirectory string checks;
%   revision lists in Markdown
% 2025_11_23 by Sean Brennan: findLatestGitHubRelease errors;
%   replaceStringInDirectory skip option
% 2025_12_17 by Sean Brennan: debugPrintTableToNCharacters prints to files
% 2025_12_18 by Sean Brennan: filenameForTestCase, fileTouch; new
%   checkInputsToFunctions types
% 2026_01_09 by Sean Brennan: time2String
% 2026_01_11 by Sean Brennan: menuManageSelections; cprintf for R2025b;
%   table printing options
% 2026_01_18 by Sean Brennan: wrapLongText; menuManageSelections fixes
% 2026_01_19 by Sean Brennan: timeQueryNTPserver; test fixes; Releases
%   folder deleted
% 2026_01_19 by Sean Brennan: menuManageSelections saves answers and log
% 2026_01_21 by Aneesh Batcu and Sean Brennan: autoInstallRepos on Mac;
%   testRepoForRelease
% 2026_01_25 by Sean Brennan: autoInstallRepos variable fix, input checks
% 2026_01_27 by Sean Brennan: menuManageSelections answers file naming
% 2026_02_01 by Sean Brennan: function name capitalization fixes
% 2026_02_02 by Sean Brennan: imagesAddLabelsInteractive, imagesConvertToJPG
% 2026_02_02 by Sean Brennan: menuManageSelections capitalization fix
% 2026_03_24 by Sean Brennan: autoInstallRepos installs current DebugTools
% 2026_04_11 by Sean Brennan: printTimeStringFromSeconds
% 2026_04_18 by Sean Brennan: stackCellArrayIntoMatrix
% 2026_08_25 by Sean Brennan: hashStrings, md5ForStrings, gradeAnswers
% 2026_08_28 by Sean Brennan: menuManageSelections grading via help
% 2026_09_04 by Sean Brennan: gradeAnswers range option, problem scores
% 2026_09_24 by Sean Brennan: currentSectionName; menu pre-menu options
% 2026_09_24b by Sean Brennan: menuManageSelections minor fixes
% 2026_09_24c by Sean Brennan: menuManageSelections checks working folder
% 2026_09_25 by Sean Brennan: menuManageSelections empty command fix
% 2026_10_01 by Sean Brennan: installers work on Linux/Unix
% 2026_10_02 by Sean Brennan: menuManageSelections prints its caller
% 2026_10_07 by Sean Brennan: seedFromThisComputerAndUser,
%   isThisComputerOnline
% 2026_10_09 by Sean Brennan: menuManageSelections error messages
% 2026_10_09b by Sean Brennan: menuManageSelections answer start check
% 2026_10_09c by Sean Brennan: menuManageSelections returns answers, log
% 2026_10_12 by Sean Brennan: timeQueryNTPserver works offline
% 2026_10_13 by Sean Brennan: gradeAnswers clearer grading
% 2026_10_19 by Sean Brennan: copyStructureSelections; menu path fix
% 2026_10_19b by Sean Brennan: menuManageSelections editor path fix
% 2026_11_03 by Sean Brennan: menuManageSelections default answers fix
% 2026_11_14 by Sean Brennan: autoInstallRepos rewrite: works offline,
%   skips installs that are up to date
% 2026_11_14b by Sean Brennan: autoInstallRepos dependency name fix
% 2026_11_14c by Sean Brennan: autoInstallRepos internal copies of calls
% 2026_11_16 by Sean Brennan: autoInstallRepos internal copies of calls
% 2026_11_16 by Sean Brennan: online check uses Google's DNS
% 2026_11_17 by Sean Brennan: multi-tier online check
% 2026_12_03 by Claude (Anthropic's AI assistant), with Sean Brennan:
%   monitorInternetConnection, isOnlineByPing; online check right on
%   macOS and quick offline; installer hand-off and fixes; template v1.2
% 2026_12_04 by Claude (Anthropic's AI assistant), with Sean Brennan:
%   newest release found with no GitHub API request; installer guard
%   near GitHub's rate limit; installedFrom.txt markers; offline fix
% 2026_12_04b by Claude (Anthropic's AI assistant), with Sean Brennan:
%   cleanPath (from VDCore); path split with pathsep on Mac and Linux
% 2026_12_05 by Claude (Anthropic's AI assistant), with Sean Brennan:
%   dependencies.json: the installer installs what libraries need (W012);
%   cprintf prints its values (B004); tests that run without a person
%   (currentSectionName, imagesConvertToJPG; B005)
% 2026_12_06 by Claude (Anthropic's AI assistant), with Sean Brennan:
%   demo as a menu with a demo for every function; README section for
%   every function; menu IsSubmit and scripted answers for tests;
%   dependencies.json rules; release check accepts []; cleanPath in demo
% 2026_12_07 by Claude (Anthropic's AI assistant), with Sean Brennan:
%   menu header lines, question breaks and a screens output; '%' prints
%   in menus; demo menu grouped under headings
% 2026_12_07b by Claude (Anthropic's AI assistant), with Sean Brennan:
%   release zips leave out Claude's files; table printer prints '%';
%   plot-format markers; time2String with no inputs; tests and headers
% 2026_12_08 by Claude (Anthropic's AI assistant), with Sean Brennan:
%   getTypedInput (scripted typed answers; four functions' tests run with
%   no person); checkPrivateFolder; fileTouch paths with spaces;
%   plot-format strings checked; queryNumberRange and
%   stackCellArrayIntoMatrix fixes; DEMO cases show plain calls;
%   Name=Value options (number2string, addStringToEnd, getTypedInput
%   take both forms; 'Name',value tests); monitor's ShowCtrlCHint
%
% (release in progress)
% 2026_12_08 (next release) by Claude (Anthropic's AI assistant), with
% Sean Brennan:
% - Both-form inputs (W026 group A, D072): ten functions take their
%   % optional inputs as Name=Value options as well as in the old
%   % positional form, so no existing call breaks; giving one input both
%   % ways stops with a ...:bothForms error
%   % * FigNum only: convertVariableToCellString, currentSectionName,
%   %   % doStringsMatch, extractNumberFromStringCell,
%   %   % seedFromThisComputerAndUser
%   % * More options: time2String (TimeInput, FigNum), md5ForStrings
%   %   % (FlagOutputs), timeQueryNTPserver (Port, TimeoutSecs, FigNum),
%   %   % filenameForTestCase (NdigitsInCount, FileExtensionString, FID),
%   %   % copyStructureSelections (RangeToPickFrom, NumToPick,
%   %   % FlagRandomizeSelections, FigNum)
%   % * Each test script gains sections for every form, fast mode, and
%   %   % wrong calls
% - Both-form inputs, group B (W026, D080): 21 more functions, the same
%   % way as group A
%   % * FID only: convertBinaryToYesNoStrings, debugPrintTableToNCharacters,
%   %   % fileTouch, makeDirectory, menuManageSelections,
%   %   % printTimeStringFromSeconds, sortDirectoryListingByTime,
%   %   % wrapLongText
%   % * FigNum only: breakArrayByNans, extractPlotFormatFromString,
%   %   % imagesAddLabelsInteractive, imagesConvertToJPG,
%   %   % parseStringIntoCells, stackCellArrayIntoMatrix
%   % * More options: compareDirectoryListings (FlagMatchingType,
%   %   % TypeExtension, FID), confirmTimeToProcessDirectory (IndexRange,
%   %   % FID), countBytesInDirectoryListing (Indices, FID), hashStrings
%   %   % (FlagOutputs), printDirectoryListing (TitleString,
%   %   % RootDirectoryString, FID), printNumeredDirectoryList
%   %   % (DirectoryRoot, FID), queryNumberRange (QueryEndString,
%   %   % FlagConfirmOverwrite, DirectoryFilelist, FID)
%   % * Where the first optional input is text, a misspelled option name
%   %   % is caught: a lone name stops with ...:nameWithoutValue, and a
%   %   % root folder found in none of the listed folders warns
%   %   % (...:rootNotInListing)
%   % * Headers now say what fid does where they were wrong (makeDirectory
%   %   % prints nothing by default; menuManageSelections does not use fid)
%   % * Open, not changed here (D081): B017 (fid=-1 still prints in
%   %   % printDirectoryListing and debugPrintTableToNCharacters;
%   %   % printNumeredDirectoryList prints to whatever fid is)
% - hashStrings: -1 (fast mode) scrambles as 0 does; it stopped at a
%   % leftover debugging assert (B018, D082)
% - sortDirectoryListingByTime: any FID above 0 no longer stops with an
%   % error (B016)
% - gradeAnswers' test script runs with no person (W025, last of five):
%   % no input() or pause; the quiz menu gets scripted answers; new cases
%   % for each grading type, the printout and fast mode
% - filenameForTestCase: a double-quoted extension or prefix works (B015)
% - This demo's filenameForTestCase and copyStructureSelections cases use
%   % Name=Value
% - menuManageSelections: code strings see the answers as responses too,
%   % the same value as answers, which keeps working (W031, D078). The
%   % examples' tag field is ProblemTagString (was Name) and the grade
%   % line's variable is submissionCodeString (was studentNumberString):
%   % neither function reads these, so each caller picks its own names
%   % (tags for problems and answers, not personal data). This demo's
%   % quiz grades through responses.

% TO-DO:
%
% (none open; see Documents/Claude/work_queue.md for planned work)


%% Make sure we are running out of root directory
st = dbstack;
thisFile = which(st(1).file);
[filepath,name,ext] = fileparts(thisFile);
cd(filepath);


%% Settings for this repo (EDIT HERE)
% Everything this repo changes is in this section. DebugTools has no IVSG
% BOOTSTRAP block (it is the source of that block), so the short setup
% below reads these settings instead.

% Short name of this repo, as used in function names (fcn_DebugTools_...)
% and in its environment flags (MATLABFLAG_DEBUGTOOLS_...)
repoSettings.RepoShortName = 'DebugTools';

% The MATLAB release this code is tested on
repoSettings.ExpectedRelease = '2025b';

% Folders of this repo to add to the MATLAB path
repoSettings.ProjectFolders = {'Functions','Data'};

% Class repos only (not used by DebugTools)
repoSettings.FlagClassRepo = false;

% Dependencies: none. DebugTools installs nothing into a Utilities folder.
repoSettings.DependencyURLs = {};
repoSettings.DependencySubfolders = {};
repoSettings.DependencyInstallRootNames = {};
repoSettings.DependencySubdependencyRootNames = {};

% Which demos to run:
%   []    opens the menu (type a demo's number to run it)
%   'all' runs every demo that needs no typing and is not slow, with no
%         prompts, then prints how many passed and failed
%   a list of keys, e.g. {'time2String','cprintf'}, runs just those
% The keys are in fcn_INTERNAL_demoList, at the end of this file. A value
% of demosToRun set before this script is called is used for this run only.
% To drive the menu with no person (a test), list its answers first, e.g.
%   setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','52|q')
% and clear the list afterwards (see fcn_DebugTools_menuManageSelections).
if ~exist('demosToRun','var')
    demosToRun = [];
end


%% Settings for installed libraries (EDIT HERE)
% None: DebugTools uses no other library.


%% START OF STANDARD INSTALLER CODE %%%%%%%%%
% DebugTools only (style exception): in place of the IVSG BOOTSTRAP
% block, put this repo's own folders on the path with its own
% fcn_DebugTools_addSubdirectoriesToPath, clean the path with
% fcn_DebugTools_cleanPath, and set its environment flags.

%%% Clear the setup flag, so that the setup always runs
if 1==1
    clear flag_DebugTools_Folders_Initialized
end

% Do we need to set up the work space?
if ~exist('flag_DebugTools_Folders_Initialized','var') || 0==flag_DebugTools_Folders_Initialized
    % fcn_DebugTools_addSubdirectoriesToPath is itself in Functions, so
    % that folder goes on the path first
    addpath(fullfile(pwd,'Functions'));
    fcn_DebugTools_addSubdirectoriesToPath(pwd, repoSettings.ProjectFolders);

    % Take off the path any folder that could hide one of this repo's
    % functions (other repos' copies of DebugTools, for example), so this
    % demo always runs this repo's own code. Each folder removed is printed.
    fcn_DebugTools_cleanPath();

    % Environment flags for input checking and debugging in this library
    setenv('MATLABFLAG_DEBUGTOOLS_FLAG_CHECK_INPUTS','1');
    setenv('MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG','0');

    flag_DebugTools_Folders_Initialized = 1;
else
    fprintf(1,'Skipping setup as it appears this was completed previously in this session.\n');
end

%%%% END OF STANDARD INSTALLER CODE %%%%%%%%%


%% Run the demos: the menu, or the demos named in demosToRun
demoList = fcn_INTERNAL_demoList();

% A value set before this script was called is used for one run only, so
% it is cleared now (before any demo can stop the script with an error)
demosToRunThisTime = demosToRun;
clear demosToRun

if isempty(demosToRunThisTime)
    % The menu. Each numbered line runs one demo; its FunctionSubmission
    % calls the demo through the function handle stored with it, marks it
    % "shown", and waits for a key so its output can be read before the
    % menu redraws.
    demoMenu = repmat(struct('MenuChar','', 'Text','', 'DemoFunction',[], 'FunctionSubmission','', 'BreakBefore',[]), 1, numel(demoList));
    previousGroup = '';
    for ith_demo = 1:numel(demoList)
        demoMenu(ith_demo).MenuChar = sprintf('%.0f', ith_demo);
        demoMenu(ith_demo).Text = fcn_INTERNAL_menuText(demoList(ith_demo));
        demoMenu(ith_demo).DemoFunction = demoList(ith_demo).DemoFunction;
        demoMenu(ith_demo).FunctionSubmission = sprintf(['selections(%.0f).DemoFunction(); ' ...
            'answers{%.0f} = ''shown''; disp('' ''); disp(''Press any key to return to the menu.''); pause;'], ...
            ith_demo, ith_demo);
        % A heading over each group of demos (a question break, W023)
        thisGroup = fcn_INTERNAL_menuGroup(demoList(ith_demo).Title);
        if ~strcmp(thisGroup, previousGroup)
            demoMenu(ith_demo).BreakBefore = thisGroup;
        end
        previousGroup = thisGroup;
    end
    % "a" and "q" both leave the menu; "a" leaves the word 'run all' in its
    % own answer, which "q" clears, so the code after the menu can tell
    % which one was chosen
    indexRunAll = numel(demoList) + 1;
    demoMenu(indexRunAll).MenuChar = 'a';
    demoMenu(indexRunAll).Text = 'Run all demos that need no typing and are not slow (the same as demosToRun = ''all'')';
    demoMenu(indexRunAll).FunctionSubmission = sprintf('answers{%.0f} = ''run all''; flag_exitMain = 1;', indexRunAll);
    demoMenu(indexRunAll).BreakBefore = 'Choices';
    demoMenu(end+1).MenuChar = 's';
    demoMenu(end).Text = 'Start over: clear the "shown" marks';
    demoMenu(end).FunctionSubmission = 'answers = cell(size(answers));';
    demoMenu(end+1).MenuChar = 'q';
    demoMenu(end).Text = 'Quit the menu';
    demoMenu(end).FunctionSubmission = sprintf('answers{%.0f} = []; flag_exitMain = 1;', indexRunAll);
    [demoMenu.AnswerDefault] = deal(' ');
    [demoMenu.FunctionMore] = deal('');
    [demoMenu.isAllowableMenuOption] = deal(true);
    [demoMenu.AssignmentString] = deal('DebugTools_demo');
    % No line submits, so "s" (start over) never asks "really submit?";
    % once every demo has been shown, Enter picks "q" (W022)
    [demoMenu.IsSubmit] = deal(false);
    [demoMenu.IsDefaultWhenDone] = deal(false);
    demoMenu(end).IsDefaultWhenDone = true;

    % (the menu saves the "shown" marks in Data\answersSoFar_DebugTools_demo.mat)
    menuAnswers = fcn_DebugTools_menuManageSelections(demoMenu);

    % Was "a" the choice that left the menu?
    if numel(menuAnswers) >= indexRunAll && isequal(menuAnswers{indexRunAll}, 'run all')
        demosToRunThisTime = 'all';
    end
end

if ~isempty(demosToRunThisTime)
    fcn_INTERNAL_runDemos(demoList, demosToRunThisTime);
end


%% Functions follow
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   ______                _   _
%  |  ____|              | | (_)
%  | |__ _   _ _ __   ___| |_ _  ___  _ __  ___
%  |  __| | | | '_ \ / __| __| |/ _ \| '_ \/ __|
%  | |  | |_| | | | | (__| |_| | (_) | | | \__ \
%  |_|   \__,_|_| |_|\___|\__|_|\___/|_| |_|___/
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Functions
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% fcn_INTERNAL_demoList
function demoList = fcn_INTERNAL_demoList()
% The one list of demos (EDIT HERE to add one). Each row:
%   Key           a short name, used in demosToRun
%   Title         the text shown in the menu
%   DemoFunction  the local function below that runs the demo
%   NeedsPerson   true if it waits for typing or a key press; such demos
%                 are left out of 'all' (they would stop an unattended run)
%   IsSlow        true if it takes minutes; left out of 'all' too
% Every fcn_DebugTools_ function has a demo here (W020); the groups follow
% the README's.
rows = {
    'clearPackageInstalls',          'Workspace: clear package installs and their path folders',               @fcn_INTERNAL_demoClearPackageInstalls,          false, false
    'installDependencies',           'Workspace: install a package from a GitHub URL (internet; waits for a key)', @fcn_INTERNAL_demoInstallDependencies,      true,  false
    'autoInstallRepos',              'Workspace: install the newest DebugTools release into a temporary folder (internet)', @fcn_INTERNAL_demoAutoInstallRepos, false, true
    'readDependencyList',            'Workspace: read a dependencies.json list',                              @fcn_INTERNAL_demoReadDependencyList,            false, false
    'addSubdirectoriesToPath',       'Workspace: add folders and their subfolders to the path',               @fcn_INTERNAL_demoAddSubdirectoriesToPath,       false, false
    'cleanPath',                     'Workspace: list path folders that could hide this repo''s functions',   @fcn_INTERNAL_demoCleanPath,                     false, false
    'listDirectoryContents',         'Workspace: list a folder''s contents, with subfolders',                  @fcn_INTERNAL_demoListDirectoryContents,         false, false
    'printDirectoryListing',         'Workspace: print a directory listing',                                  @fcn_INTERNAL_demoPrintDirectoryListing,         false, false
    'countBytesInDirectoryListing',  'Workspace: count bytes, folders and files in a listing',                @fcn_INTERNAL_demoCountBytesInDirectoryListing,  false, false
    'makeDirectory',                 'Workspace: make a folder, several levels deep',                        @fcn_INTERNAL_demoMakeDirectory,                 false, false
    'fileTouch',                     'Workspace: make an empty file, or update a file''s date',              @fcn_INTERNAL_demoFileTouch,                     false, false
    'filenameForTestCase',           'Workspace: the next free file name for a test case',                    @fcn_INTERNAL_demoFilenameForTestCase,           false, false
    'sortDirectoryListingByTime',    'Workspace: sort a listing by the dates in the file names',             @fcn_INTERNAL_demoSortDirectoryListingByTime,    false, false
    'confirmTimeToProcessDirectory', 'Workspace: estimate processing time and confirm it (asks a question)', @fcn_INTERNAL_demoConfirmTimeToProcessDirectory, true,  false
    'compareDirectoryListings',      'Workspace: compare two folders',                                        @fcn_INTERNAL_demoCompareDirectoryListings,      false, false
    'directoryStringQuery',          'Workspace: search files for a string',                                  @fcn_INTERNAL_demoDirectoryStringQuery,          false, false
    'replaceStringInDirectory',      'Workspace: replace a string in the files of a folder',                  @fcn_INTERNAL_demoReplaceStringInDirectory,      false, false
    'checkInputsToFunctions',        'Input checking: check a function''s inputs',                           @fcn_INTERNAL_demoCheckInputsToFunctions,        false, false
    'doStringsMatch',                'Input checking: do two strings partly match?',                          @fcn_INTERNAL_demoDoStringsMatch,                false, false
    'extractNumberFromStringCell',   'Input checking: pull a number out of text',                            @fcn_INTERNAL_demoExtractNumberFromStringCell,   false, false
    'parseStringIntoCells',          'Input checking: split comma-separated text into cells',                 @fcn_INTERNAL_demoParseStringIntoCells,          false, false
    'convertVariableToCellString',   'Input checking: join mixed values into one string',                    @fcn_INTERNAL_demoConvertVariableToCellString,   false, false
    'queryNumberRange',              'Input checking: ask the user for a number range (asks questions)',      @fcn_INTERNAL_demoQueryNumberRange,              true,  false
    'breakArrayByNans',              'Input checking: break a column of data at its NaN rows',                @fcn_INTERNAL_demoBreakArrayByNans,              false, false
    'stackCellArrayIntoMatrix',      'Input checking: stack a column of cells into one matrix',               @fcn_INTERNAL_demoStackCellArrayIntoMatrix,      false, false
    'copyStructureSelections',       'Input checking: copy chosen items from one structure array to another', @fcn_INTERNAL_demoCopyStructureSelections,       false, false
    'isOnlineByPing',                'Internet: is this computer online? (one ping)',                         @fcn_INTERNAL_demoIsOnlineByPing,                false, false
    'isThisComputerOnline',          'Internet: is this computer online? (several checks)',                   @fcn_INTERNAL_demoIsThisComputerOnline,          false, false
    'monitorInternetConnection',     'Internet: watch the connection (3 checks, 1 s apart)',                  @fcn_INTERNAL_demoMonitorInternetConnection,     false, false
    'timeQueryNTPserver',            'Internet: the time from an internet time server',                       @fcn_INTERNAL_demoTimeQueryNTPserver,            false, false
    'findLatestGitHubRelease',       'Internet: the newest release of a GitHub repo',                         @fcn_INTERNAL_demoFindLatestGitHubRelease,       false, false
    'queryGitHubRateLimit',          'Internet: GitHub requests left this hour (uses none)',                  @fcn_INTERNAL_demoQueryGitHubRateLimit,          false, false
    'menuManageSelections',          'Menus: a two-question quiz menu (waits for typing)',                    @fcn_INTERNAL_demoMenuManageSelections,          true,  false
    'getTypedInput',                 'Menus: ask for typed text, answered here from a scripted list',         @fcn_INTERNAL_demoGetTypedInput,                 false, false
    'gradeAnswers',                  'Grading: grade a set of answers',                                       @fcn_INTERNAL_demoGradeAnswers,                  false, false
    'md5ForStrings',                 'Hashing: the MD5 hash of a string',                                     @fcn_INTERNAL_demoMd5ForStrings,                 false, false
    'hashStrings',                   'Hashing: scramble a string with a seed, and back',                      @fcn_INTERNAL_demoHashStrings,                   false, false
    'seedFromThisComputerAndUser',   'Hashing: a random-number seed from this computer and user',             @fcn_INTERNAL_demoSeedFromThisComputerAndUser,   false, false
    'imagesConvertToJPG',            'Images: convert a folder of images to JPG',                             @fcn_INTERNAL_demoImagesConvertToJPG,            false, false
    'imagesAddLabelsInteractive',    'Images: label images by hand (waits for typing)',                       @fcn_INTERNAL_demoImagesAddLabelsInteractive,    true,  false
    'time2String',                   'Output: a time as YYYYMMDD_HHmmSS',                                     @fcn_INTERNAL_demoTime2String,                   false, false
    'printTimeStringFromSeconds',    'Output: seconds as seconds, minutes, hours or days',                    @fcn_INTERNAL_demoPrintTimeStringFromSeconds,    false, false
    'number2string',                 'Output: a number as a tidy string',                                     @fcn_INTERNAL_demoNumber2string,                 false, false
    'addStringToEnd',                'Output: add a value to the end of a string',                            @fcn_INTERNAL_demoAddStringToEnd,                false, false
    'convertBinaryToYesNoStrings',   'Output: 1s and 0s as yes and no',                                       @fcn_INTERNAL_demoConvertBinaryToYesNoStrings,   false, false
    'debugPrintStringToNCharacters', 'Output: print a string at a fixed length',                              @fcn_INTERNAL_demoDebugPrintStringToNCharacters, false, false
    'debugPrintTableToNCharacters',  'Output: print a table in fixed-width columns',                          @fcn_INTERNAL_demoDebugPrintTableToNCharacters,  false, false
    'printNumeredDirectoryList',     'Output: a numbered listing with columns of flags and data',             @fcn_INTERNAL_demoPrintNumeredDirectoryList,     false, false
    'wrapLongText',                  'Output: wrap long text to a width',                                     @fcn_INTERNAL_demoWrapLongText,                  false, false
    'extractPlotFormatFromString',   'Output: plot settings from a format string such as ''r--''',            @fcn_INTERNAL_demoExtractPlotFormatFromString,   false, false
    'cprintf',                       'Output: every color and style of fcn_DebugTools_cprintf',               @fcn_INTERNAL_demoCprintf,                       false, false
    'currentSectionName',            'Testing: the name of the code section being run',                       @fcn_INTERNAL_demoCurrentSectionName,            false, false
    'checkPrivateFolder',            'Testing: is a folder safe for private output? (asks git)',              @fcn_INTERNAL_demoCheckPrivateFolder,            false, false
    'testRepoForRelease',            'Release: the release check, run on a tiny made-up repo (seconds)',      @fcn_INTERNAL_demoTestRepoForRelease,            false, false
    };
demoList = cell2struct(rows, {'Key','Title','DemoFunction','NeedsPerson','IsSlow'}, 2);
end % Ends fcn_INTERNAL_demoList


%% fcn_INTERNAL_menuText
function menuText = fcn_INTERNAL_menuText(thisDemo)
% The menu line for one demo: its title, and a note if it is slow
menuText = thisDemo.Title;
if thisDemo.IsSlow
    menuText = cat(2, menuText, ' [not in "all"]');
end
end % Ends fcn_INTERNAL_menuText


%% fcn_INTERNAL_menuGroup
function groupHeading = fcn_INTERNAL_menuGroup(demoTitle)
% The heading over a demo's group in the menu, from the word(s) before the
% ':' in its title (W023). The groups follow the README's.
titlePrefix = extractBefore(demoTitle, ':');
switch titlePrefix
    case 'Workspace'
        groupHeading = 'Workspace and files';
    case 'Input checking'
        groupHeading = 'Input checking';
    case 'Internet'
        groupHeading = 'Internet and GitHub';
    case {'Menus', 'Grading', 'Hashing'}
        groupHeading = 'Menus, grading and hashing';
    case 'Images'
        groupHeading = 'Images';
    case 'Output'
        groupHeading = 'Output formatting';
    case {'Testing', 'Release'}
        groupHeading = 'Testing and releases';
    otherwise
        % A new group: its own prefix is the heading
        groupHeading = char(titlePrefix);
end
end % Ends fcn_INTERNAL_menuGroup


%% fcn_INTERNAL_runDemos
function fcn_INTERNAL_runDemos(demoList, demosToRun)
% Runs demos with no menu: 'all' (every demo that needs no person and is
% not slow), or a cell array of keys. Each demo runs inside try/catch, so
% one failure does not stop the others; a count is printed at the end, and
% an error is thrown if any failed (so an unattended run reports failure).
allKeys = {demoList.Key};
if ischar(demosToRun) && strcmpi(demosToRun, 'all')
    flagsToRun = ~[demoList.NeedsPerson] & ~[demoList.IsSlow];
else
    if ischar(demosToRun) || isstring(demosToRun)
        demosToRun = cellstr(demosToRun);
    end
    unknownKeys = setdiff(demosToRun, allKeys);
    if ~isempty(unknownKeys)
        error('Unknown demo key(s): %s. The keys are listed in fcn_INTERNAL_demoList.', strjoin(unknownKeys, ', '));
    end
    flagsToRun = ismember(allKeys, demosToRun);
end

indicesToRun = find(flagsToRun);
namesFailed = {};
timeStart = tic;
for ith = 1:numel(indicesToRun)
    thisDemo = demoList(indicesToRun(ith));
    fprintf(1, '\n========== Demo %.0f of %.0f: %s (%s)\n', ith, numel(indicesToRun), thisDemo.Title, thisDemo.Key);
    try
        thisDemo.DemoFunction();
    catch ME
        namesFailed{end+1} = thisDemo.Key; %#ok<AGROW>
        fcn_DebugTools_cprintf('*Red', 'FAILED: %s\n', ME.message);
    end
end
fprintf(1, '\n========== %.0f demos run in %.1f s: %.0f passed, %.0f failed\n', ...
    numel(indicesToRun), toc(timeStart), numel(indicesToRun)-numel(namesFailed), numel(namesFailed));
if ~isempty(namesFailed)
    error('These demos failed: %s', strjoin(namesFailed, ', '));
end
end % Ends fcn_INTERNAL_runDemos


%% Workspace Management
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  __          __        _                                __  __                                                   _
%  \ \        / /       | |                              |  \/  |                                                 | |
%   \ \  /\  / /__  _ __| | _____ _ __   __ _  ___ ___   | \  / | __ _ _ __   __ _  __ _  ___ _ __ ___   ___ _ __ | |_
%    \ \/  \/ / _ \| '__| |/ / __| '_ \ / _` |/ __/ _ \  | |\/| |/ _` | '_ \ / _` |/ _` |/ _ \ '_ ` _ \ / _ \ '_ \| __|
%     \  /\  / (_) | |  |   <\__ \ |_) | (_| | (_|  __/  | |  | | (_| | | | | (_| | (_| |  __/ | | | | |  __/ | | | |_
%      \/  \/ \___/|_|  |_|\_\___/ .__/ \__,_|\___\___|  |_|  |_|\__,_|_| |_|\__,_|\__, |\___|_| |_| |_|\___|_| |_|\__|
%                                | |                                                __/ |
%                                |_|                                               |___/
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% Demonstrate: Clearing package installs and path linkages to packages
function fcn_INTERNAL_demoClearPackageInstalls()
% Clear out the variables
clear global flag* FLAG*

% Clear out any path directories under Utilities (pathsep: ';' on
% Windows, ':' on Mac and Linux)
path_dirs = regexp(path,pathsep,'split');
utilities_dir = fullfile(pwd,filesep,'Utilities');
for ith_dir = 1:length(path_dirs)
    utility_flag = strfind(path_dirs{ith_dir},utilities_dir);
    if ~isempty(utility_flag)
        rmpath(path_dirs{ith_dir});
    end
end

% Delete the Utilities folder, to be extra clean!
if  exist(utilities_dir,'dir')
    [success_flag,message,message_ID] = rmdir(utilities_dir,'s');
    if 0==success_flag
        error('Unable remove directory: %s \nReason message: %s \nand message_ID: %s\n',utilities_dir, message,message_ID);
    end
end
end % Ends fcn_INTERNAL_demoClearPackageInstalls


%% Demonstrate: Package installs from GitHub URLs
function fcn_INTERNAL_demoInstallDependencies()
% see script_test_fcn_DebugTools_installDependencies
flag_show_warnings = 0;

% NOTE: this installs under the Utilities directory
% Ask GitHub for the newest release, so the demo never names a release
% that might later be removed (the same approach as autoInstallRepos)
owner    = 'ivsg-psu';
repoName = 'Errata_Tutorials_DebugTools';
latestReleaseStruct = fcn_DebugTools_findLatestGitHubRelease(owner, repoName, (-1));

dependency_name       = latestReleaseStruct.tag_name;
dependency_subfolders = {'Functions','Data'};
dependency_url        = cat(2,'https://github.com/',owner,'/',repoName, ...
    '/archive/refs/tags/',dependency_name,'.zip');
fcn_DebugTools_installDependencies(dependency_name, dependency_subfolders, dependency_url);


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
end % Ends fcn_INTERNAL_demoInstallDependencies


%% Demonstrate how to add subdirectories to the path
function fcn_INTERNAL_demoAddSubdirectoriesToPath()
% Adds each listed folder of the root folder, and all of its subfolders,
% to the MATLAB path. (The setup above already did this for this repo;
% running it again is harmless.)
fcn_DebugTools_addSubdirectoriesToPath(pwd,{'Functions','Data'});
end % Ends fcn_INTERNAL_demoAddSubdirectoriesToPath


%% fcn_DebugTools_listDirectoryContents
function fcn_INTERNAL_demoListDirectoryContents()
% Creates a list of specified root directories, including all
% subdirectories, of a given query. Allows specification whether to keep
% either files, directories, or both.
%
% FORMAT:
%
%      directory_filelist = fcn_DebugTools_listDirectoryContents(rootdirs, (fileQueryString), (flag_fileOrDirectory), (fid))

% List which directory/directories need to be loaded
% rootdirs{1} = 'D:\MappingVanData\RawBags\OnRoad\PA653Normalville\2024-08-22';
rootdirs = {fullfile(cd,'Functions')};


% Specify the fileQueryString
fileQueryString = '*.m'; % The more specific, the better to avoid accidental loading of wrong information

% Specify the flag_fileOrDirectory
flag_fileOrDirectory = 0; % 0 = a file, 1 = directory, 2 = both

% Specify the fid
fid = -1; % 1 --> print to console

% Call the function
directory_filelist = fcn_DebugTools_listDirectoryContents(rootdirs, (fileQueryString), (flag_fileOrDirectory), (fid));

% Check the results
assert(isstruct(directory_filelist));
assert(length(directory_filelist)>1);
fprintf(1,'Found %.0f .m files in %s\n', length(directory_filelist), rootdirs{1});
end % Ends fcn_INTERNAL_demoListDirectoryContents


%% fcn_DebugTools_printDirectoryListing
function fcn_INTERNAL_demoPrintDirectoryListing()
% Prints a listing of a directory into either a console, a file, or a
% markdown file with markdown formatting.
%
% FORMAT:
%
%      fcn_DebugTools_printDirectoryListing(directory_filelist, (titleString), (rootDirectoryString), (fid))
%
% INPUTS:
%
%      directory_filelist: a structure array that is the output of a
%      "dir" command. A typical output can be generated using:
%      directory_filelist = fcn_DebugTools_listDirectoryContents({cd});
%
%      (OPTIONAL INPUTS)
%
%      titleString: a title put at the top of the listing. The default is:
%      "CONTENTS FOUND:"
%
%      rootDirectoryString: a string to specify the root directory of the query,
%      thus forcing a MARKDOWN print style. The default is empty, to NOT
%      print in MARKDOWN
%
%      fid: the fileID where to print. Default is 1, to print results to
%      the console. If set to -1, skips any input checking or debugging, no
%      prints will be generated, and sets up code to maximize speed.
%
% OUTPUTS:
%
%      (prints to console)


% Create a directory filelist by querying the "Functions" folder for all .m
% files
directory_filelist = fcn_DebugTools_listDirectoryContents({fullfile(cd,'Functions')},'*.m',0);

% Print the results with a titleString
titleString = 'This is a listing of all mfiles in the Functions folder';
rootDirectoryString = [];
fid = 1;
fcn_DebugTools_printDirectoryListing(directory_filelist, (titleString), (rootDirectoryString), (fid))
end % Ends fcn_INTERNAL_demoPrintDirectoryListing


%% fcn_DebugTools_countBytesInDirectoryListing
function fcn_INTERNAL_demoCountBytesInDirectoryListing()
% Counts the number of bytes in a directory listing and as well the number of folders and files in that listing, excluding degenerate folders
%
% FORMAT:
%
%      [totalBytes, Nfolders, Nfiles] = fcn_DebugTools_countBytesInDirectoryListing(directory_listing, (indicies),(fid))
%
% INPUTS:
%
%      directory_listing: a structure that is the output of MATLAB's "dir"
%      command that includes filename, bytes, etc.
%
%      (OPTIONAL INPUTS)
%
%      indicies: which indicies to include in the count. Default is to use
%      all files in the directory listing.
%
%      fid: the fileID where to print. Default is 0, to NOT print results to
%      the console. If set to -1, skips any input checking or debugging, no
%      prints will be generated, and sets up code to maximize speed.
%
% OUTPUTS:
%
%      totalBytes: the total number of bytes in the directory listing or,
%      if indicies are specified, the total of just the chosen indicies in
%      the directory listing.
%
%      Nfolders: the total number of folders in the listing, excluding
%      degenerate folders ('.' and '..').
%
%      Nfiles: the total number of files in the listing

% Implementation example:

directory_filelist = fcn_DebugTools_listDirectoryContents({cd});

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
end % Ends fcn_INTERNAL_demoCountBytesInDirectoryListing


%% fcn_DebugTools_makeDirectory
function fcn_INTERNAL_demoMakeDirectory()
% Creates a directory given a directory path, even if directory is a full
% path, directory would not exist as a direct subfolder in current folder.
% Note: the directory can only be made as a deeper folder within current
% folder.
%
% FORMAT:
%
%      fcn_DebugTools_makeDirectory(directoryPath, (fid))
%
% INPUTS:
%
%      directoryPath: a string containing the path to the directory to
%      create
%
%      (OPTIONAL INPUTS)
%
%      fid: the fileID where to print. Default is 1, to print results to
%      the console. If set to -1, skips any input checking or debugging, no
%      prints will be generated, and sets up code to maximize speed.

directoryPath = fullfile(cd,'Junk','Junk','Junk');
assert(7~=exist(directoryPath,'dir'));

fid = 1;

fcn_DebugTools_makeDirectory(directoryPath,fid);

assert(7==exist(directoryPath,'dir'));
rmdir('Junk','s');
end % Ends fcn_INTERNAL_demoMakeDirectory


%% fcn_DebugTools_sortDirectoryListingByTime
function fcn_INTERNAL_demoSortDirectoryListingByTime()
% Given a directory listing of files that have names ending in date
% formats, for example: filename_yyyy-MM-dd-HH-mm-ss,sorts the files
% by date. Useful to sort bag files whose names contain dates, for example:
%       mapping_van_2024-08-05-14-45-26_0
%
% FORMAT:
%
%      sorted_directory_filelist = fcn_DebugTools_sortDirectoryListingByTime(directory_filelist, (fid))
%
% INPUTS:
%
%      directory_filelist: a structure array that is the output of a
%      "dir" command. A typical output can be generated using:
%      directory_filelist = fcn_DebugTools_listDirectoryContents({cd});
%
%      (OPTIONAL INPUTS)
%
%      fid: the fileID where to print. Default is 1, to print results to
%      the console. If set to -1, skips any input checking or debugging, no
%      prints will be generated, and sets up code to maximize speed.
%
% OUTPUTS:
%
%      sorted_directory_filelist: a structure array similar to the output
%      of a "dir" command, but where the listings are sorted by date

directory_filelist = fcn_DebugTools_listDirectoryContents({fullfile(cd,'Data')},'ExampleDateSorting*.txt',0);

sorted_directory_filelist = fcn_DebugTools_sortDirectoryListingByTime(directory_filelist);

fcn_DebugTools_printDirectoryListing(sorted_directory_filelist);
end % Ends fcn_INTERNAL_demoSortDirectoryListingByTime


%% fcn_DebugTools_confirmTimeToProcessDirectory
function fcn_INTERNAL_demoConfirmTimeToProcessDirectory()
% Calculates the time it takes to process a directory listing and confirms
% with the user that this is acceptable.
%
% FORMAT:
%
%      [flag_keepGoing, timeEstimateInSeconds] = fcn_DebugTools_confirmTimeToProcessDirectory(directory_listing, bytesPerSecond, (indexRange),(fid))
%
% INPUTS:
%
%      directory_listing: a structure that is the output of MATLAB's "dir"
%      command that includes filename, bytes, etc.
%
%      (OPTIONAL INPUTS)
%
%      indexRange: which indicies to include in the count. Default is to use
%      all files in the directory listing.
%
%      fid: the fileID where to print. Default is 0, to NOT print results to
%      the console. If set to -1, skips any input checking or debugging, no
%      prints will be generated, and sets up code to maximize speed.
%
% OUTPUTS:
%
%      flag_keepGoing: outputs a 1 if user accepts, 0 otherwise
%
%      timeEstimateInSeconds: how many seconds the processing is estimated
%      to take

directory_listing = fcn_DebugTools_listDirectoryContents({cd});
bytesPerSecond = 10000000;
indexRange = [];
fid = 1;
[flag_keepGoing, timeEstimateInSeconds] = fcn_DebugTools_confirmTimeToProcessDirectory(directory_listing, bytesPerSecond, (indexRange),(fid));

assert((flag_keepGoing==0) || (flag_keepGoing==1));
assert(timeEstimateInSeconds>=0);
end % Ends fcn_INTERNAL_demoConfirmTimeToProcessDirectory


%% fcn_DebugTools_compareDirectoryListings
function fcn_INTERNAL_demoCompareDirectoryListings()
% compares a source and destination directory to check if files are located
% in destination directory that match the source directory.
%
% FORMAT:
%
%      flags_wasMatched = fcn_DebugTools_compareDirectoryListings(directoryListing_source, sourceRootString, destinationRootString, (flag_matchingType), (typeExtension), (fid))
%
% INPUTS:
%
%      directoryListing_source: a structure array that is the output of a
%      "dir" command. A typical output can be generated using:
%      directory_filelist = fcn_DebugTools_listDirectoryContents({cd});
%
%      sourceRootString: a string that lists the root of the
%      directoryListing_source, e.g. the bottom directory of the source
%      above which the content organization should be mirrored in the
%      destination directory
%
%      destinationRootString: a string that lists the root of the
%      directoryListing_source, e.g. the bottom directory of the source
%      above which the content organization should be mirrored in the
%      destination directory
%
%      (OPTIONAL INPUTS)
%
%      flag_matchingType: a flag that sets the type of matching. Values
%      include:
%
%           1: matches same type to same type (e.g., if the listings are
%           files in the source, matches to files in the destination. If
%           the listings are folders in the source, looks for folders in
%           the destination.
%
%           2: fileToFolder - matches files in the source to folders in the
%           destination
%
%           3: folderToFile - matches folders in the source to files in the
%           destination
%
%      typeExtension: the file type extension to add or omit, if
%      fileToFolder or folderToFile is set. Default is to use '.m'
%
%      fid: the fileID where to print. Default is 0, to NOT print results to
%      the console. If set to -1, skips any input checking or debugging, no
%      prints will be generated, and sets up code to maximize speed.
%
% OUTPUTS:
%
%      flags_wasMatched: a flag vector of Nx1 where N is the number of
%      listings in the source directory. The flag is set to 1 if the
%      listing in the source was found in the destination, and set to 0 if
%      not found.

% Set strings that list where the "root" potions of the source and
% destination directories are located
sourceRootString      = fullfile(cd,'Data','Example_compareDirectoryListings','SourceDirectory');
destinationRootString = fullfile(cd,'Data','Example_compareDirectoryListings','DestinationDirectory');


% Create a directory filelist by querying the "Functions" folder for all .m
% files
file_or_folder = 0; % Returns only files
directoryListing_source = fcn_DebugTools_listDirectoryContents({sourceRootString},'TestFolder*.m',file_or_folder);

% Call the function fcn_DebugTools_compareDirectoryListings
% (fid is passed as the 5th input, typeExtension; it printed with the
% earlier demo's fid = 1 when this was one long script)
fid = 1;
flag_matchingType = 1; % Same to same
flags_wasMatched = fcn_DebugTools_compareDirectoryListings(directoryListing_source, sourceRootString, destinationRootString, (flag_matchingType), (fid));

assert(isequal(flags_wasMatched,[1 1 0]'));
end % Ends fcn_INTERNAL_demoCompareDirectoryListings


%% fcn_DebugTools_directoryStringQuery
function fcn_INTERNAL_demoDirectoryStringQuery()
% Searches the given fileList for a queryString, returning 1 if the string
% is found in the file, 0 otherwise.
%
% FORMAT:
%
%      fcn_DebugTools_directoryStringQuery(fileList, queryString,(figNum));
%
% INPUTS:
%
%      fileList: the output of a directory command, a structure containing
%      the files to search
%
%      queryString: the string to search
%
%      (OPTIONAL INPUTS)
%
%     figNum: a figure number to plot results. If set to -1, skips any
%     input checking or debugging, no figures will be generated, and sets
%     up code to maximize speed. As well, if given, this forces the
%     variable types to be displayed as output and as well makes the input
%     check process verbose
%
%
% OUTPUTS:
%
%     flagsStringWasFoundInFiles: for each of the N entries in fileList,
%     returns logical 1 if the query string is found, 0 if not.

% Basic test case looking for ''ghglglgh (only in this file)'''

figNum = 10001;
titleString = sprintf('DEMO case: Basic test case looking for ''ghglglgh (only in this file)''');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% Get a list of all files in the directory
fileList = dir(fullfile(pwd,'Functions', '*.*')); % Adjust file extension as needed

% Filter out directories from the list
fileList = fileList(~[fileList.isdir]);

queryString = 'ghglglgh (only in this file)';

flagsStringWasFoundInFiles = fcn_DebugTools_directoryStringQuery(fileList, queryString, (figNum));

% Check variable types
assert(islogical(flagsStringWasFoundInFiles))

% Check variable sizes
assert(size(flagsStringWasFoundInFiles,1)==length(fileList));
assert(size(flagsStringWasFoundInFiles,2)==1);

% Check variable values
% This file and the ASV file
assert(sum(flagsStringWasFoundInFiles)>=1 || (flagsStringWasFoundInFiles)<=2);
end % Ends fcn_INTERNAL_demoDirectoryStringQuery


%% Input CHecking
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   _____                   _      _____ _               _    _
%  |_   _|                 | |    / ____| |             | |  (_)
%    | |  _ __  _ __  _   _| |_  | |    | |__   ___  ___| | ___ _ __   __ _
%    | | | '_ \| '_ \| | | | __| | |    | '_ \ / _ \/ __| |/ / | '_ \ / _` |
%   _| |_| | | | |_) | |_| | |_  | |____| | | |  __/ (__|   <| | | | | (_| |
%  |_____|_| |_| .__/ \__,_|\__|  \_____|_| |_|\___|\___|_|\_\_|_| |_|\__, |
%              | |                                                     __/ |
%              |_|                                                    |___/
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% Demonstrate fcn_DebugTools_checkInputsToFunctions
function fcn_INTERNAL_demoCheckInputsToFunctions()
% Check that input has 2 columns, maximum row length is 5 or less
Twocolumn_of_integers_test = [4 1; 3 9; 2 7];
fcn_DebugTools_checkInputsToFunctions(Twocolumn_of_integers_test, '2column_of_integers',[5 4]);
fprintf(1,'The input passed its check (no error was thrown).\n');
end % Ends fcn_INTERNAL_demoCheckInputsToFunctions


%% Demonstrate fcn_DebugTools_doStringsMatch
function fcn_INTERNAL_demoDoStringsMatch()
% simple string comparisons, student answer is part of correct answer so returns true, ignoring case
student_answer = 'A';
correct_answers = 'abc';
result = fcn_DebugTools_doStringsMatch(student_answer,correct_answers);
assert(result);

% simple string comparisons, student answer is part of correct answer so true, checking to produce false result if student repeats (FALSE)
student_answer = 'aa';
correct_answers = 'abc';
result = fcn_DebugTools_doStringsMatch(student_answer,correct_answers);
assert(result==false);
fprintf(1,'''A'' matches ''abc''; ''aa'' does not.\n');
end % Ends fcn_INTERNAL_demoDoStringsMatch


%% Demonstrate fcn_DebugTools_extractNumberFromStringCell
function fcn_INTERNAL_demoExtractNumberFromStringCell()
% Extracting a numeric value embedded in a string

% Choose a hard situation: Decimal number, negative, in cell array with leading zeros and text
result = fcn_DebugTools_extractNumberFromStringCell({'My number is -0000.4'});
assert(isequal(result,{'-0.4'}));
fprintf(1,'From ''My number is -0000.4'': %s\n', result{1});
end % Ends fcn_INTERNAL_demoExtractNumberFromStringCell


%% Demonstrate fcn_DebugTools_parseStringIntoCells
function fcn_INTERNAL_demoParseStringIntoCells()
% Parsing a comma separated string into cells

% Choose a very Complex input
inputString = 'This,isatest,of';
result = fcn_DebugTools_parseStringIntoCells(inputString);
assert(isequal(result,[{'This'},{'isatest'},{'of'}]));
fprintf(1,'''%s'' became: %s\n', inputString, strjoin(result, ' | '));
end % Ends fcn_INTERNAL_demoParseStringIntoCells


%% Demonstrate fcn_DebugTools_convertVariableToCellString
function fcn_INTERNAL_demoConvertVariableToCellString()
% Converting a mixed input cell array into comma separated string

% Multiple mixed character, numeric in cell array ending in string with commas
result = fcn_DebugTools_convertVariableToCellString([{'D'},{2},'abc , 123']);
assert(isequal(result,{'D, 2, abc , 123'}));
fprintf(1,'Result: %s\n', result{1});
end % Ends fcn_INTERNAL_demoConvertVariableToCellString


%% fcn_DebugTools_queryNumberRange
function fcn_INTERNAL_demoQueryNumberRange()
%  Query user to select index range
%
% queries the user to select a number based on a flag vector, and
% optionally can confirm the selection is valid if user selects a number
% range that overlaps indicies where a flag value is equal to 1
%
% FORMAT:
%
%      [flag_keepGoing, startingIndex, endingIndex] = fcn_DebugTools_queryNumberRange(flags_toCheck, (queryEndString), (flag_confirmOverwrite), (directory_filelist), (fid))
%
% INPUTS:
%
%      flags_toCheck: a list of flags, either 1 or 0, that indicate that
%      the number is either "done" (value = 1) or "not done" (value = 0).
%      The query defaults to the first "not done" value (the first 0).
%      Then, based on the user's entry, the query defaults to
%      subsequent-to-start last "not done" or 0 value in flags_toCheck. For
%      example, if flags_toCheck = [1 1 0 0 0 1 1 0 0 1], then the default start
%      index will be 3 as this is the first index in flags_toCheck where a
%      0 appears. If the user however selects a starting index of 6, then
%      the prompt will give a default ending index of 9, as this is the
%      last 0 value to appear after the 6 index.
%
%      (OPTIONAL INPUTS)
%
%      queryEndString: a string that appears at the end of the number query
%      given at each prompt, filled in as the XXX in the form:
%      "What is the starting numberXXXXX?". For example, if some enters:
%      " of the file(s) to parse", then the prompt will be:
%      "What is the starting number of the files to parse?". Default is
%      empty.
%
%      flag_confirmOverwrite: set to 1 to force the user to confirm
%      "overwrite" if the user selects a number range such that it overlaps
%      with one of the indicies where flags_toCheck is 1. Or, set to 0 to
%      skip this checking.  Default is 1
%
%      directory_filelist: a structure array that is the output of a
%      "dir" command. This is used to show which files corresponding to
%      flags_toCheck will be overwritten. A typical output can be generated
%      using: directory_filelist =
%      fcn_DebugTools_listDirectoryContents({cd});
%
%      fid: the fileID where to print. Default is 0, to NOT print results to
%      the console. If set to -1, skips any input checking or debugging, no
%      prints will be generated, and sets up code to maximize speed.
%
% OUTPUTS:
%
%      flag_keepGoing: outputs a 1 if user accepts, 0 otherwise
%
%      startingIndex: the user-selected first index
%
%      endingIndex: the user-selected first index


rng(1);

% Create a directory filelist by querying the "Functions" folder for all .m
% files
directory_filelist = fcn_DebugTools_listDirectoryContents({fullfile(cd,'Functions')},'*.m',0);

dirNames = {directory_filelist.name}';
dirScripts = contains(dirNames,'script');
celldirScripts = mat2cell(dirScripts,ones(1,length(dirNames)));
dirScriptYesNo = fcn_DebugTools_convertBinaryToYesNoStrings(dirScripts);

cellArrayHeaders = {'m-filename                                                         ', 'Script flag?   ', 'Script?   '};
cellArrayValues = [dirNames, celldirScripts, dirScriptYesNo];

% Print to screen
fid = 1;
fcn_DebugTools_printNumeredDirectoryList(directory_filelist, cellArrayHeaders, cellArrayValues, ([]), (fid))


% Set up call to function
flags_toCheck = dirScripts;
queryEndString = ' function to change to script';
flag_confirmOverwrite = 1;
fid = 1;
[flag_keepGoing, indiciesSelected] = fcn_DebugTools_queryNumberRange(flags_toCheck, (queryEndString), (flag_confirmOverwrite), (directory_filelist), (fid));

assert(flag_keepGoing==1 || flag_keepGoing==0);
if ~isempty(indiciesSelected)
    assert(min(indiciesSelected)>0 && max(indiciesSelected)<=length(flags_toCheck));
    assert(length(indiciesSelected)<=length(flags_toCheck));
end
end % Ends fcn_INTERNAL_demoQueryNumberRange


%% Break column of data by NaN values using fcn_DebugTools_breakArrayByNans
function fcn_INTERNAL_demoBreakArrayByNans()
%
% breaks data separated by nan into subdata organized into cell arrays. For
% example,
%    test_data = [2; 3; 4; nan; 6; 7];
%    indicies_cell_array = fcn_DebugTools_breakArrayByNans(test_data);
% % Returns:
%    indicies_cell_array{1} = [1; 2; 3];
%    indicies_cell_array{2} = [5; 6];
%
% FORMAT:
%
%       indicies_cell_array = fcn_DebugTools_breakArrayByNans(input_array, (figNum))
%
% INPUTS:
%
%       input_array: an Nx1 matrix where some rows contain NaN values
%
%      (OPTIONAL INPUTS)
%
%      figNum: a figure number to plot results. If set to -1, skips any
%      input checking or debugging, no figures will be generated, and sets
%      up code to maximize speed.
%
% OUTPUTS:
%
%       indicies_cell_array: a cell array of indicies, one array for each
%       section of the matrix that is separated by NaN values

% (figNum was borrowed from the directoryStringQuery demo when this was
% one long script)
figNum = 10001;
test_data = [2; 3; 4; nan; 6; 7];
indicies_cell_array = fcn_DebugTools_breakArrayByNans(test_data, (figNum));

% Check variable types
assert(iscell(indicies_cell_array))

% Check variable sizes
assert(size(indicies_cell_array,1)==1);
assert(size(indicies_cell_array,2)==2);

% Check variable values
assert(isequal(indicies_cell_array{1},[1; 2; 3]));
assert(isequal(indicies_cell_array{2},[5; 6]));
end % Ends fcn_INTERNAL_demoBreakArrayByNans


%% Querying UTC time using fcn_DebugTools_timeQueryNTPserver
function fcn_INTERNAL_demoTimeQueryNTPserver()

% Set input arguments
server = 'time.nist.gov';
port = [];
timeoutSecs = [];

%%%%%%%%%%
% Call the function
UTCdatetime = fcn_DebugTools_timeQueryNTPserver(server, (port), (timeoutSecs), (1));

% sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(isdatetime(UTCdatetime));

% Check variable sizes
assert(isequal(size(UTCdatetime),[1 1]));

% Check variable values
currentTime = datetime('now','TimeZone', 'UTC');
differenceInTime = abs(currentTime-UTCdatetime);
assert(differenceInTime<hours(24));

% % Make sure plot opened up
% assert(isequal(get(gcf,'Number'),figNum));
end % Ends fcn_INTERNAL_demoTimeQueryNTPserver


%% Performing the MD5 hash on a string
function fcn_INTERNAL_demoMd5ForStrings()

% Fill in inputs
inStrings = "Example";
flagOutputs = [];


% Call function
outHashes = fcn_DebugTools_md5ForStrings(inStrings, (flagOutputs));

% sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(isstring(outHashes));

% Check variable sizes
assert(size(outHashes,1)==size(inStrings,1));
assert(size(outHashes,2)==size(inStrings,2));

% Check variable values
assert(strcmp(outHashes,"0a52730597fb4ffa01fc117d9e71e3a9"));
fprintf(1,'MD5 of "%s": %s\n', inStrings, outHashes);
end % Ends fcn_INTERNAL_demoMd5ForStrings


%% Hashing strings
function fcn_INTERNAL_demoHashStrings()

% Fill in inputs
seedString = "Quiz01";
inStrings = 'Example';
flagOutputs = [];

% Call function
outHashes = fcn_DebugTools_hashStrings(seedString, inStrings, (flagOutputs));

% Reverse it to check
reversed = fcn_DebugTools_hashStrings(seedString, outHashes, (1));

% sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(ischar(outHashes));

% Check variable sizes
assert(size(outHashes,1)==1);
assert(size(outHashes,2)==2*size(inStrings,2));

% Check variable values
assert(strcmp(inStrings,reversed));
fprintf(1,'''%s'' scrambled with seed ''%s'': %s; and back: %s\n', inStrings, seedString, outHashes, reversed);
end % Ends fcn_INTERNAL_demoHashStrings


%% More workspace demos (W020)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Each one works in a temporary folder of its own and removes it at the end

%% Demonstration of fcn_DebugTools_autoInstallRepos
function fcn_INTERNAL_demoAutoInstallRepos()
% Installs the newest DebugTools release from GitHub, as every IVSG repo's
% demo does, but into a temporary folder that stands for a user's repo
% (internet needed; about half a minute). Finding the newest release uses
% no GitHub API request. Afterwards the install is taken off the path and
% removed, so this repo's own functions are the ones on the path again.
demoFolder = fullfile(tempdir, 'DebugTools_demoInstall');
if isfolder(demoFolder)
    rmdir(demoFolder, 's');
end
mkdir(demoFolder);
oldFolder = cd(demoFolder);
cleanupObj = onCleanup(@() fcn_INTERNAL_removeDemoFolder(oldFolder, demoFolder));

dependencyURLs = 'https://github.com/ivsg-psu/Errata_Tutorials_DebugTools';
dependencySubfolders = {'Functions','Data'};
flagForceInstalls = 0;
fcn_DebugTools_autoInstallRepos(dependencyURLs, dependencySubfolders, (flagForceInstalls), ([]));

installedFolders = dir(fullfile(demoFolder,'Utilities','DebugTools*'));
assert(~isempty(installedFolders));
fprintf(1,'Installed: %s\n', fullfile(demoFolder,'Utilities',installedFolders(1).name));
end % Ends fcn_INTERNAL_demoAutoInstallRepos


%% fcn_INTERNAL_removeDemoFolder
function fcn_INTERNAL_removeDemoFolder(oldFolder, demoFolder)
% Goes back to the folder the demo started in, takes every folder under
% demoFolder off the path, and removes demoFolder
cd(oldFolder);
pathFolders = regexp(path, pathsep, 'split');
for ith_folder = 1:numel(pathFolders)
    if startsWith(pathFolders{ith_folder}, demoFolder)
        rmpath(pathFolders{ith_folder});
    end
end
if isfolder(demoFolder)
    rmdir(demoFolder, 's');
end
end % Ends fcn_INTERNAL_removeDemoFolder


%% Demonstration of fcn_DebugTools_readDependencyList
function fcn_INTERNAL_demoReadDependencyList()
% Reads the list of repos a repo needs, from the dependencies.json in its
% root folder. This repo's own list is [] (it needs no other repo); the
% example file in Data lists two.
dependencyList = fcn_DebugTools_readDependencyList(pwd);
fprintf(1,'This repo''s dependencies.json lists %d repos.\n', numel(dependencyList));

demoFolder = fullfile(tempdir, 'DebugTools_demoDependencies');
if ~isfolder(demoFolder)
    mkdir(demoFolder);
end
cleanupObj = onCleanup(@() fcn_INTERNAL_removeDemoFolder(pwd, demoFolder));
copyfile(fullfile(pwd,'Data','dependencies_example.json'), fullfile(demoFolder,'dependencies.json'));
dependencyList = fcn_DebugTools_readDependencyList(demoFolder);
fprintf(1,'Data/dependencies_example.json lists:\n');
disp(struct2table(dependencyList, 'AsArray', true));
assert(numel(dependencyList)==2);
end % Ends fcn_INTERNAL_demoReadDependencyList


%% Demonstration of fcn_DebugTools_cleanPath
function fcn_INTERNAL_demoCleanPath()
% Lists the folders on the path that could hide one of this repo's
% functions (other repos' copies of DebugTools, for example). FlagApply =
% false only lists them: the path is not changed. The demo's setup has
% already cleaned the path, so the list is usually empty.
[removedFolders, reasonList] = fcn_DebugTools_cleanPath(FlagApply=false);
fprintf(1,'%d folders would be removed from the path.\n', numel(removedFolders));
for ith_folder = 1:numel(removedFolders)
    fprintf(1,'\t%s (%s)\n', removedFolders{ith_folder}, reasonList{ith_folder});
end
end % Ends fcn_INTERNAL_demoCleanPath


%% Demonstration of fcn_DebugTools_fileTouch
function fcn_INTERNAL_demoFileTouch()
% Makes an empty file, or, for a file that exists, sets its date to now
% (like "touch" on Mac and Linux)
fileName = fullfile(tempdir,'DebugTools_touchExample.txt');
flagSuccessful = fcn_DebugTools_fileTouch(fileName);
fprintf(1,'Exit flag: %d, file exists now: %d\n', flagSuccessful, isfile(fileName));
assert(isfile(fileName));
delete(fileName);
end % Ends fcn_INTERNAL_demoFileTouch


%% Demonstration of fcn_DebugTools_filenameForTestCase
function fcn_INTERNAL_demoFilenameForTestCase()
% Gives the first file name, prefix + a number, not yet used in a folder.
% (It returns the full path; fileparts gives the name alone.)
demoFolder = fullfile(tempdir,'DebugTools_demoTestCase');
if ~isfolder(demoFolder)
    mkdir(demoFolder);
end
cleanupObj = onCleanup(@() fcn_INTERNAL_removeDemoFolder(pwd, demoFolder));

fileName = fcn_DebugTools_filenameForTestCase(demoFolder, 'ExampleData_Case9', NdigitsInCount=4, FileExtensionString='.mat');
[~, nameOnly, extension] = fileparts(fileName);
fprintf(1,'First free name: %s%s\n', nameOnly, extension);

% Save something under that name, then ask again
save(fileName, 'demoFolder');
nextFileName = fcn_DebugTools_filenameForTestCase(demoFolder, 'ExampleData_Case9', NdigitsInCount=4, FileExtensionString='.mat');
[~, nameOnly, extension] = fileparts(nextFileName);
fprintf(1,'Next free name:  %s%s\n', nameOnly, extension);
assert(~strcmp(fileName, nextFileName));
end % Ends fcn_INTERNAL_demoFilenameForTestCase


%% Demonstration of fcn_DebugTools_replaceStringInDirectory
function fcn_INTERNAL_demoReplaceStringInDirectory()
% Replaces a string in every file of a folder whose name contains a given
% text; with the 5th input = 1, commented lines are left alone
demoFolder = fullfile(tempdir,'DebugTools_demoReplace');
if ~isfolder(demoFolder)
    mkdir(demoFolder);
end
cleanupObj = onCleanup(@() fcn_INTERNAL_removeDemoFolder(pwd, demoFolder));
exampleFile = fullfile(demoFolder,'script_test_fcn_newName.m');
writelines(["x = fcn_oldName(3);"; "% fcn_oldName in a comment"], exampleFile);

fcn_DebugTools_replaceStringInDirectory(demoFolder, 'fcn_oldName', 'fcn_newName', 'newName', 1);
fileLines = readlines(exampleFile);
fprintf(1,'%s\n', fileLines);
assert(contains(fileLines(1), 'fcn_newName'));
end % Ends fcn_INTERNAL_demoReplaceStringInDirectory


%% More input-checking demos (W020)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% Demonstration of fcn_DebugTools_stackCellArrayIntoMatrix
function fcn_INTERNAL_demoStackCellArrayIntoMatrix()
% Stacks a column of cells, each a matrix with the same number of
% columns, into one matrix, with a row of NaN after each cell's rows (so
% plotting the result draws each piece as a separate line)
cellArrayToStack = {[1 2; 3 4]; [5 6]};
stackedMatrix = fcn_DebugTools_stackCellArrayIntoMatrix(cellArrayToStack);
disp(stackedMatrix);
assert(isequaln(stackedMatrix, [1 2; 3 4; NaN NaN; 5 6; NaN NaN]));
end % Ends fcn_INTERNAL_demoStackCellArrayIntoMatrix


%% Demonstration of fcn_DebugTools_copyStructureSelections
function fcn_INTERNAL_demoCopyStructureSelections()
% Appends chosen items of one structure array to another: a range, a
% number picked from it, in order or at random
fromStructure = struct('Name', {'a','b','c','d'});
toStructure = struct('Name', {'start'});

% Copy items 2 to 4, in order
toStructureAfterCopy = fcn_DebugTools_copyStructureSelections(toStructure, fromStructure, RangeToPickFrom=2:4);
fprintf(1,'In order:   %s\n', strjoin({toStructureAfterCopy.Name}, ' '));
assert(isequal({toStructureAfterCopy.Name}, {'start','b','c','d'}));

% Copy 2 of items 2 to 4, picked at random
rng(1);
toStructureAfterCopy = fcn_DebugTools_copyStructureSelections(toStructure, fromStructure, RangeToPickFrom=2:4, NumToPick=2, FlagRandomizeSelections=true);
fprintf(1,'Random two: %s\n', strjoin({toStructureAfterCopy.Name}, ' '));
assert(numel(toStructureAfterCopy)==3);
end % Ends fcn_INTERNAL_demoCopyStructureSelections


%% Internet demos (W020)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Each says "offline" without error when there is no internet

%% Demonstration of fcn_DebugTools_isOnlineByPing
function fcn_INTERNAL_demoIsOnlineByPing()
% One ping, to Google's name server by default
[isOnline, pingCommand] = fcn_DebugTools_isOnlineByPing();
fprintf(1,'Online: %d   (command used: %s)\n', isOnline, pingCommand);

% Any address, and a shorter wait:
isOnline = fcn_DebugTools_isOnlineByPing(Address='1.1.1.1', TimeoutMs=500);
fprintf(1,'1.1.1.1 answers: %d\n', isOnline);
end % Ends fcn_INTERNAL_demoIsOnlineByPing


%% Demonstration of fcn_DebugTools_isThisComputerOnline
function fcn_INTERNAL_demoIsThisComputerOnline()
% Several checks (name lookup, web pages, ping); says which one decided
[isOnline, probeResults] = fcn_DebugTools_isThisComputerOnline();
fprintf(1,'Online: %d, decided by: %s\n', isOnline, probeResults.DecidedBy);
end % Ends fcn_INTERNAL_demoIsThisComputerOnline


%% Demonstration of fcn_DebugTools_monitorInternetConnection
function fcn_INTERNAL_demoMonitorInternetConnection()
% Three checks, one second apart, then it stops by itself
results = fcn_DebugTools_monitorInternetConnection(MaxChecks=3, PauseSeconds=1);
assert(~isempty(results));
end % Ends fcn_INTERNAL_demoMonitorInternetConnection


%% Demonstration of fcn_DebugTools_findLatestGitHubRelease
function fcn_INTERNAL_demoFindLatestGitHubRelease()
% The newest release of a repo. It reads the releases page, so it uses no
% GitHub API request (W005)
latestRelease = fcn_DebugTools_findLatestGitHubRelease('ivsg-psu', 'Errata_Tutorials_DebugTools');
fprintf(1,'Newest DebugTools release: %s (found by: %s)\n', latestRelease.tag_name, latestRelease.Source);
end % Ends fcn_INTERNAL_demoFindLatestGitHubRelease


%% Demonstration of fcn_DebugTools_queryGitHubRateLimit
function fcn_INTERNAL_demoQueryGitHubRateLimit()
% How many GitHub API requests this network address has left this hour
% (asking does not use one up). NaN when offline.
[remaining, resetTime, limit] = fcn_DebugTools_queryGitHubRateLimit();
fprintf(1,'%d of %d GitHub API requests left; the count starts again at %s\n', ...
    remaining, limit, string(resetTime));
end % Ends fcn_INTERNAL_demoQueryGitHubRateLimit


%% Menus, grading and hashing demos (W020)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% Demonstration of fcn_DebugTools_menuManageSelections
function fcn_INTERNAL_demoMenuManageSelections()
% A two-question quiz. Type 1 or 2, then the answer, to answer a question;
% g grades the answers; q leaves the quiz. The answers are kept in
% Data\answersSoFar_DebugTools_demoQuiz.mat (git-ignored), so they are
% still there next time. (This demo menu itself is built the same way.)
% A question's FunctionSubmission calls fcn_INTERNAL_enterData, which is
% inside fcn_DebugTools_menuManageSelections: the menu runs each
% FunctionSubmission in its own workspace. There, the answers so far are
% named both answers and responses (the same value); the grade line below
% uses responses.
enterDataCommand = '[answers, numBadOptionInputs, flag_exitMain] = fcn_INTERNAL_enterData(answers, selections, selectedOptionCharacters, numBadOptionInputs)';
gradeCommand = { ...
    'overallScore = fcn_DebugTools_gradeAnswers(selections,responses);';
    'fprintf(1,''Your score: %%.2f (1 means all correct)\\n'',overallScore);';
    'fprintf(1,''Press any key to return to the quiz.\\n'');';
    'pause;'};
%           MenuChar  Text                               AnswerType          TypeOptions  Conversion    PrintFormat  Submission         Correct  Points  GradingType
quizRows = {
            '1',      ') What is 1+1?',                  '1column_of_integers', [1 1],    'str2double', '%.0f',      enterDataCommand,  '2',     1,      'exact match'
            '2',      ') What is the letter after "A"?', '_of_char_strings',    [],       '',           '%s',        enterDataCommand,  'B',     1,      'exact match'
            'g',      '(G)rade the answers',             '_of_char_strings',    [],       '',           '%s',        {gradeCommand},    nan,     0,      'not empty'
            'q',      '(Q)uit the quiz',                 '_of_char_strings',    [],       '',           '%s',        'flag_exitMain = 1;', nan,  0,      'not empty'
            };
selections = struct([]);
for ith_row = 1:size(quizRows,1)
    selections(ith_row).MenuChar = quizRows{ith_row,1};
    selections(ith_row).ProblemTagString = quizRows{ith_row,1};  % a tag of our own: the menu does not read it
    selections(ith_row).Text = quizRows{ith_row,2};
    selections(ith_row).AnswerDefault = '-missing-';
    selections(ith_row).AnswerType = quizRows{ith_row,3};
    selections(ith_row).AnswerTypeOptions = quizRows{ith_row,4};
    selections(ith_row).AnswerConversionFunction = quizRows{ith_row,5};
    selections(ith_row).AnswerPrintFormat = quizRows{ith_row,6};
    selections(ith_row).FunctionMore = '';
    selections(ith_row).FunctionMoreInputs = [];
    submission = quizRows{ith_row,7};
    if iscell(submission)
        submission = submission{1};
    end
    selections(ith_row).FunctionSubmission = submission;
    selections(ith_row).FunctionSubmissionOptions = {'.'};
    selections(ith_row).isAllowableMenuOption = true;
    selections(ith_row).AnswerGradingCorrect = quizRows{ith_row,8};
    selections(ith_row).AnswerGradingPoints = quizRows{ith_row,9};
    selections(ith_row).AnswerGradingType = quizRows{ith_row,10};
    selections(ith_row).AnswerGradingOptions = {[]};
end
selections(3).AnswerDefault = ' ';
selections(4).AnswerDefault = ' ';
selections(1).AssignmentString = 'DebugTools_demoQuiz';
% Once both questions have answers, Enter grades them (W022)
[selections.IsDefaultWhenDone] = deal(false);
selections(3).IsDefaultWhenDone = true;
% Lines above the table, and breaks between groups of lines (W023). They
% are not menu lines, so answers{k} still belongs to selections(k).
selections(1).MenuHeader = {'DebugTools demo quiz', ...
    'Answer both questions, then pick g to grade them.'};
selections(2).BreakBefore = {'The question above is about numbers.', '', ...
    'The question below is about letters:'};   % wrapped in the question column
selections(3).BreakBefore = 'Done? g grades your answers, and q leaves the quiz. Answers are kept for next time.';
selections(3).BreakWrap = 'full';             % wrapped across the whole table

answers = fcn_DebugTools_menuManageSelections(selections);
fprintf(1,'Answers given: %s\n', strjoin(cellfun(@(x) char(string(x)), answers(1:2), 'UniformOutput', false), ', '));
end % Ends fcn_INTERNAL_demoMenuManageSelections


%% Demonstration of fcn_DebugTools_getTypedInput
function fcn_INTERNAL_demoGetTypedInput()
% Asks two questions, the way a DebugTools function asks a person.

% For automatic testing only: the answers 'blue', then Enter, are used as
% if typed. To type them yourself, skip these two lines.
oldResponses = getenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES');  % any list a test already set
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','blue|');

favoriteColor = fcn_DebugTools_getTypedInput('Favorite color? ', CallerName='demo');
keepGoing     = fcn_DebugTools_getTypedInput('Keep going? Y/N [N]: ', CallerName='demo');

setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES', oldResponses);   % back as it was

fprintf(1,'Answers: "%s" and "%s" (Enter gives an empty answer)\n', favoriteColor, keepGoing);
assert(strcmp(favoriteColor,'blue') && isempty(keepGoing));
end % Ends fcn_INTERNAL_demoGetTypedInput


%% Demonstration of fcn_DebugTools_gradeAnswers
function fcn_INTERNAL_demoGradeAnswers()
% One row per question: its menu number, the correct answer, its points,
% and how to grade it. Only the rows numbered '1', '2', ... are graded.
selections = struct([]);
selections(1).MenuChar = '1';
selections(1).AnswerGradingCorrect = nan;     % the submission code: must be given, no points
selections(1).AnswerGradingPoints  = 0;
selections(1).AnswerGradingType    = 'not empty';
selections(1).AnswerGradingOptions = {[]};
selections(2).MenuChar = '2';
selections(2).AnswerGradingCorrect = '2';
selections(2).AnswerGradingPoints  = 1;
selections(2).AnswerGradingType    = 'exact match';
selections(2).AnswerGradingOptions = {[]};
selections(3).MenuChar = '3';
selections(3).AnswerGradingCorrect = 'grail';
selections(3).AnswerGradingPoints  = 1;
selections(3).AnswerGradingType    = 'contains word';
selections(3).AnswerGradingOptions = {'IgnoreCase'};
selections(4).MenuChar = '4';
selections(4).AnswerGradingCorrect = nan;
selections(4).AnswerGradingPoints  = 1;
selections(4).AnswerGradingType    = 'within range';
selections(4).AnswerGradingOptions = {[2 5]};

answers = {'900000000'; '2'; 'The Holy Grail'; '7'};

[overallScore, actualScores, possibleScores] = fcn_DebugTools_gradeAnswers(selections, answers);
fprintf(1,'Score: %.2f   points earned: %s   possible: %s\n', ...
    overallScore, mat2str(actualScores(:)'), mat2str(possibleScores(:)'));
end % Ends fcn_INTERNAL_demoGradeAnswers


%% Demonstration of fcn_DebugTools_seedFromThisComputerAndUser
function fcn_INTERNAL_demoSeedFromThisComputerAndUser()
% A random-number seed made from the computer's and the user's names, so
% each student gets different numbers, the same ones every time
seed = fcn_DebugTools_seedFromThisComputerAndUser();
sameSeed = fcn_DebugTools_seedFromThisComputerAndUser();
fprintf(1,'Seed: %.0f; the same seed twice: %d\n', seed, isequal(seed, sameSeed));
assert(isequal(seed, sameSeed));
end % Ends fcn_INTERNAL_demoSeedFromThisComputerAndUser


%% Image demos (W020)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% Demonstration of fcn_DebugTools_imagesConvertToJPG
function fcn_INTERNAL_demoImagesConvertToJPG()
% Converts every image in a folder to a JPG of a given size
sourceDirectory      = fullfile(tempdir,'DebugTools_demoImagesSource');
destinationDirectory = fullfile(tempdir,'DebugTools_demoImagesJPG');
if ~isfolder(sourceDirectory)
    mkdir(sourceDirectory);
end
cleanupSource = onCleanup(@() fcn_INTERNAL_removeDemoFolder(pwd, sourceDirectory));
cleanupDestination = onCleanup(@() fcn_INTERNAL_removeDemoFolder(pwd, destinationDirectory));
imwrite(uint8(255*rand(100,150,3)), fullfile(sourceDirectory,'example.png'));

fcn_DebugTools_imagesConvertToJPG(sourceDirectory, destinationDirectory, [64 64]);

convertedFiles = dir(fullfile(destinationDirectory,'*.jpg'));
info = imfinfo(fullfile(destinationDirectory, convertedFiles(1).name));
fprintf(1,'%s is %d by %d pixels\n', convertedFiles(1).name, info.Height, info.Width);
assert(info.Height==64 && info.Width==64);
end % Ends fcn_INTERNAL_demoImagesConvertToJPG


%% Demonstration of fcn_DebugTools_imagesAddLabelsInteractive
function fcn_INTERNAL_demoImagesAddLabelsInteractive()
% Shows each image of a folder in a figure and asks for a description of
% it. Two made-up images: a file whose name has "NoSlip" in it is marked
% "not a vehicle".
sourceDirectory = fullfile(tempdir,'DebugTools_demoLabels');
if ~isfolder(sourceDirectory)
    mkdir(sourceDirectory);
end
cleanupObj = onCleanup(@() fcn_INTERNAL_removeDemoFolder(pwd, sourceDirectory));
redSquare = zeros(80,80,3,'uint8');
redSquare(:,:,1) = 255;
imwrite(redSquare, fullfile(sourceDirectory,'example_red.png'));
imwrite(uint8(255*rand(80,80)), fullfile(sourceDirectory,'example_NoSlip.png'));

figNum = 4001;
labels = fcn_DebugTools_imagesAddLabelsInteractive(sourceDirectory, [], (figNum));
for ith_image = 1:size(labels,1)
    fprintf(1,'%s: "%s" (vehicle: %d)\n', labels{ith_image,1}, labels{ith_image,3}, labels{ith_image,4});
end
end % Ends fcn_INTERNAL_demoImagesAddLabelsInteractive


%% Output formatting
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    ____        _               _     ______                         _   _   _
%   / __ \      | |             | |   |  ____|                       | | | | (_)
%  | |  | |_   _| |_ _ __  _   _| |_  | |__ ___  _ __ _ __ ___   __ _| |_| |_ _ _ __   __ _
%  | |  | | | | | __| '_ \| | | | __| |  __/ _ \| '__| '_ ` _ \ / _` | __| __| | '_ \ / _` |
%  | |__| | |_| | |_| |_) | |_| | |_  | | | (_) | |  | | | | | | (_| | |_| |_| | | | | (_| |
%   \____/ \__,_|\__| .__/ \__,_|\__| |_|  \___/|_|  |_| |_| |_|\__,_|\__|\__|_|_| |_|\__, |
%                   | |                                                                __/ |
%                   |_|                                                               |___/
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% fcn_DebugTools_time2String
function fcn_INTERNAL_demoTime2String()
% Converts a time input into a string of the format YYYYMMDD_HHmmSS. Uses
% the YYYYMMDD function to create the first part. Second part is created
% from [H,M,S] = hms.

% Call the function
timeString = fcn_DebugTools_time2String(([]), (-1));

% sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(ischar(timeString));

% Check variable sizes
assert(size(timeString,1)==1);
assert(size(timeString,2)==15);
fprintf(1,'Now, as a string: %s\n', timeString);
end % Ends fcn_INTERNAL_demoTime2String


%% fcn_DebugTools_printTimeStringFromSeconds
function fcn_INTERNAL_demoPrintTimeStringFromSeconds()
% Prints a seconds value into a format of either seconds, minutes, hours,
% or days as appropriate

%%% Seconds
result = fcn_DebugTools_printTimeStringFromSeconds(45, -1);
assert(strcmp(result,'45.0 seconds'));
fprintf(1,'45 seconds: %s\n', result);

%%% Minutes
result = fcn_DebugTools_printTimeStringFromSeconds(90, -1);
assert(strcmp(result,'1.5 minutes'));
fprintf(1,'90 seconds: %s\n', result);

%%% Hours
result = fcn_DebugTools_printTimeStringFromSeconds(4000, -1);
assert(strcmp(result,'1.1 hours'));
fprintf(1,'4000 seconds: %s\n', result);

%%% Days
result = fcn_DebugTools_printTimeStringFromSeconds(500000, -1);
assert(strcmp(result,'5.8 days'));
fprintf(1,'500000 seconds: %s\n', result);
end % Ends fcn_INTERNAL_demoPrintTimeStringFromSeconds


%% fcn_DebugTools_number2string.m
function fcn_INTERNAL_demoNumber2string()
% % prints a "pretty" version of a string, e.g avoiding weirdly odd numbers
% of decimal places or strangely formatted printing.

% Basic case - example
stringNumber = fcn_DebugTools_number2string(2.333333333); % Empty result
assert(isequal(stringNumber,'2.33'));
fprintf(1,'2.333333333 as a string: %s\n', stringNumber);
end % Ends fcn_INTERNAL_demoNumber2string


%% fcn_DebugTools_addStringToEnd.m
function fcn_INTERNAL_demoAddStringToEnd()
% The function: fcn_DebugTools_addStringToEnd.m appends a number, cell
% string, or string to the end of a string, producing a string.

input_string = 'test';
value_to_add = 2;
output_string = fcn_DebugTools_addStringToEnd(input_string,value_to_add);
assert(isequal(output_string,'test 2'));
fprintf(1,'Result: %s\n', output_string);
end % Ends fcn_INTERNAL_demoAddStringToEnd


%% fcn_DebugTools_convertBinaryToYesNoStrings
function fcn_INTERNAL_demoConvertBinaryToYesNoStrings()
% Converts Nx1 of scalar 1 or 0 vectors into Nx1 cell arrays containing
% 'yes' or 'no' corresponding to the 1's or 0's respectively
%
% FORMAT:
%
%      cellArrrayYesNo = fcn_DebugTools_convertBinaryToYesNoStrings(flags_binary, (fid))
%
% INPUTS:
%
%      flags_binary: a column array, [N x 1], of 1's or 0's
%
%      (OPTIONAL INPUTS)
%
%      fid: the fileID where to print. Default is 0, to NOT print results to
%      the console. If set to -1, skips any input checking or debugging, no
%      prints will be generated, and sets up code to maximize speed.
%
% OUTPUTS:
%
%      cellArrrayYesNo: a cell array of N rows, 1 column, of 'yes' or 'no'
%      strings

flags_binary = [0; 1; 0];
cellArrrayYesNo = fcn_DebugTools_convertBinaryToYesNoStrings(flags_binary);

assert(isequal(cellArrrayYesNo,{'no';'yes';'no'}))
fprintf(1,'[0; 1; 0] became: %s\n', strjoin(cellArrrayYesNo', ', '));
end % Ends fcn_INTERNAL_demoConvertBinaryToYesNoStrings


%% Demonstration of codes related to fcn_DebugTools_debugPrintStringToNCharacters
function fcn_INTERNAL_demoDebugPrintStringToNCharacters()
% The function: fcn_DebugTools_debugPrintStringToNCharacters converts
% strings into fixed-length forms, so that they print cleanly. For example, the following 2 basic examples:

% BASIC example 1 - string is too long
test_string = 'This is a really, really, really long string but we only want the first 10 characters';
fixed_length_string = fcn_DebugTools_debugPrintStringToNCharacters(test_string,10);
fprintf(1,'The string: %s\nwas converted to: "%s"\n',test_string,fixed_length_string);

% BASIC example 2 - string is too short
test_string = 'Tiny string but should be 40 chars';
fixed_length_string = fcn_DebugTools_debugPrintStringToNCharacters(test_string,40);
fprintf(1,'The string: %s\nwas converted to: "%s"\n',test_string,fixed_length_string);
end % Ends fcn_INTERNAL_demoDebugPrintStringToNCharacters


%% Demonstration of fixed-formatting table printing
function fcn_INTERNAL_demoDebugPrintTableToNCharacters()
% The function: fcn_DebugTools_debugPrintTableToNCharacters, given a matrix
% of data, prints the data in user-specified width to the workspace.

% Fill in test data
Npoints = 10;
point_IDs = (1:Npoints)';
intersection_points = rand(Npoints,2);
s_coordinates_in_traversal_1 = rand(Npoints,1);
s_coordinates_in_traversal_2 = 1000*rand(Npoints,1);
table_data = [point_IDs, intersection_points, s_coordinates_in_traversal_1, s_coordinates_in_traversal_2];

% Basic test case

header_strings = [{'Data ID'}, {'Location X'},{'Location Y'},{'s-coord 1'},{'s-coord 2'}];
formatter_strings = [{'%.0d'},{'%.12f'},{'%.12f'},{'%.12f'},{'%.12f'}];
N_chars = 15; % All columns have same number of characters
fcn_DebugTools_debugPrintTableToNCharacters(table_data, header_strings, formatter_strings,N_chars);


% Advanced test case

header_strings = [{'Data ID'}, {'Location X'},{'Location Y'},{'s-coord 1'},{'s-coord 2'}]; % Headers for each column
formatter_strings = [{'%.0d'},{'%.12f'},{'%.12f'},{'%.12f'},{'%.12f'}]; % How should each column be printed?
N_chars = [4, 15, 15, 5, 5]; % Specify spaces for each column
fcn_DebugTools_debugPrintTableToNCharacters(table_data, header_strings, formatter_strings,N_chars);
end % Ends fcn_INTERNAL_demoDebugPrintTableToNCharacters


%% fcn_DebugTools_printNumeredDirectoryList
function fcn_INTERNAL_demoPrintNumeredDirectoryList()
% prints a directory file list alongside lists of flags and details.
%
% FORMAT:
%
%      fcn_DebugTools_printNumeredDirectoryList(directory_filelist, cellArrayHeaders, cellArrayValues, (directoryRoot), (fid))
%
% INPUTS:
%
%      directory_filelist: a structure array that is the output of a
%      "dir" command. A typical output can be generated using:
%      directory_filelist = fcn_DebugTools_listDirectoryContents({cd});
%
%      cellArrayHeaders: a [Nx1] cell array of strings representing the
%      headers. Note: the printing width of each column is inhereted by the
%      length of each string.
%
%      cellArrayValues: a cell array of the contents to be printed
%
%      (OPTIONAL INPUTS)
%
%      directoryRoot: a string representing the root of the directory
%      listing. By default, this is empty. However, in some folder
%      printings, the listing is intended for relative and not absolute
%      folder locations. By entering a string for the "root" of the
%      directory listing, the folders are printed in "relative to root"
%      format which makes printing more simple.
%
%      fid: the fileID where to print. Default is 0, to NOT print results to
%      the console. If set to -1, skips any input checking or debugging, no
%      prints will be generated, and sets up code to maximize speed.
%
% OUTPUTS:
%
%      (printing to console)
%

rng(1);

% Create a directory filelist by querying the "Functions" folder for all .m
% files
directory_filelist = fcn_DebugTools_listDirectoryContents({fullfile(cd,'Functions')},'*.m',0);

dirNames = {directory_filelist.name}';
dirBytes = [directory_filelist.bytes]';
celldirBytes = mat2cell(dirBytes,ones(1,length(dirNames)));
dirBigFile = dirBytes>1000;
celldirBigFile = mat2cell(dirBigFile,ones(1,length(dirNames)));
dirBigFileYesNo = fcn_DebugTools_convertBinaryToYesNoStrings(dirBigFile);
dirFloat = rand(length(directory_filelist),1).*10.^(10*randn(length(directory_filelist),1));
celldirFloat = mat2cell(dirFloat,ones(1,length(dirNames)));

cellArrayHeaders = {'m-filename                                                         ', 'bytes    ', 'big file?   ', 'Some yes or no  ', 'Some float   '};
cellArrayValues = [dirNames, celldirBytes, celldirBigFile, dirBigFileYesNo, celldirFloat];

% Call the function
fid = 1;
fcn_DebugTools_printNumeredDirectoryList(directory_filelist, cellArrayHeaders, cellArrayValues, ([]), (fid))
end % Ends fcn_INTERNAL_demoPrintNumeredDirectoryList


%% Demonstration of fcn_DebugTools_cprintf - color-formatted printing
function fcn_INTERNAL_demoCprintf()
% Comprehensive list
fprintf(1,'\n');
fprintf(1,'Comprehensive list of fcn_DebugTools_cprintf options:\n');
fprintf(1,'\n');
fprintf(1,'Possible pre-defined STYLE names. NOTE: the STYLE entries are not case sensitive:\n');
fcn_DebugTools_cprintf('Text',                   '\t ''Text'' - default: black \n');
fcn_DebugTools_cprintf('Keywords',               '\t ''Keywords'' - default: blue \n');
fcn_DebugTools_cprintf('Comments',               '\t ''Comments'' - default: green \n');
fcn_DebugTools_cprintf('Strings',                '\t ''Strings'' - default: purple \n');
fcn_DebugTools_cprintf('UnterminatedStrings',    '\t ''UnterminatedStrings'' - default: dark red \n');
fcn_DebugTools_cprintf('SystemCommands',         '\t ''SystemCommands'' - default: orange \n');
fcn_DebugTools_cprintf('Errors',                 '\t ''Errors'' - default: light red \n');
fcn_DebugTools_cprintf('Hyperlinks',             '\t ''Hyperlinks'' - default: underlined blue \n');
fprintf(1,'\n');
fprintf(1,'Possible pre-defined COLOR names. NOTE: the COLOR entries are not case sensitive:\n')
fcn_DebugTools_cprintf('Black',                  '\t ''Black'' - default: black \n');
fcn_DebugTools_cprintf('Cyan',                   '\t ''Cyan'' - default: cyan \n');
fcn_DebugTools_cprintf('Magenta',                '\t ''Magenta'' - default: magenta \n');
fcn_DebugTools_cprintf('Blue',                   '\t ''Blue'' - default: blue \n');
fcn_DebugTools_cprintf('Green',                  '\t ''Green'' - default: green \n');
fcn_DebugTools_cprintf('Red',                    '\t ''Red'' - default: red \n');
fcn_DebugTools_cprintf('Yellow',                 '\t ''Yellow'' - default: yellow \n');
fcn_DebugTools_cprintf('White',                  '\t ''White'''); fcn_DebugTools_cprintf('Black',' - default: white \n');
fprintf(1,'\n');
fprintf(1,'Possible UNDERLINED (-) or (_) names. NOTE: not case sensitive:\n')
fcn_DebugTools_cprintf('-Text',                   '\t ''-Text'' - default: black \n');
fcn_DebugTools_cprintf('-Keywords',               '\t ''-Keywords'' - default: blue \n');
fcn_DebugTools_cprintf('-Comments',               '\t ''-Comments'' - default: green \n');
fcn_DebugTools_cprintf('-Strings',                '\t ''-Strings'' - default: purple \n');
fcn_DebugTools_cprintf('-UnterminatedStrings',    '\t ''-UnterminatedStrings'' - default: dark red \n');
fcn_DebugTools_cprintf('-SystemCommands',         '\t ''-SystemCommands'' - default: orange \n');
fcn_DebugTools_cprintf('-Errors',                 '\t ''-Errors'' - default: light red \n');
fcn_DebugTools_cprintf('-Hyperlinks',             '\t ''-Hyperlinks'' - default: underlined blue \n');
fcn_DebugTools_cprintf('-Black',                  '\t ''-Black'' - default: black \n');
fcn_DebugTools_cprintf('-Cyan',                   '\t ''-Cyan'' - default: cyan \n');
fcn_DebugTools_cprintf('-Magenta',                '\t ''-Magenta'' - default: magenta \n');
fcn_DebugTools_cprintf('-Blue',                   '\t ''-Blue'' - default: blue \n');
fcn_DebugTools_cprintf('-Green',                  '\t ''-Green'' - default: green \n');
fcn_DebugTools_cprintf('-Red',                    '\t ''-Red'' - default: red \n');
fcn_DebugTools_cprintf('-Yellow',                 '\t ''-Yellow'' - default: yellow \n');
fcn_DebugTools_cprintf('-White',                  '\t ''-White'''); fcn_DebugTools_cprintf('Black',' - default: white \n');
fprintf(1,'\n');
fprintf(1,'Possible BOLD (*) names. NOTE: not case sensitive:\n')
fcn_DebugTools_cprintf('*Text',                   '\t ''*Text'' - default: black \n');
fcn_DebugTools_cprintf('*Keywords',               '\t ''*Keywords'' - default: blue \n');
fcn_DebugTools_cprintf('*Comments',               '\t ''*Comments'' - default: green \n');
fcn_DebugTools_cprintf('*Strings',                '\t ''*Strings'' - default: purple \n');
fcn_DebugTools_cprintf('*UnterminatedStrings',    '\t ''*UnterminatedStrings'' - default: dark red \n');
fcn_DebugTools_cprintf('*SystemCommands',         '\t ''*SystemCommands'' - default: orange \n');
fcn_DebugTools_cprintf('*Errors',                 '\t ''*Errors'' - default: light red \n');
fcn_DebugTools_cprintf('Hyperlinks',              '\t ''*Hyperlinks'' - DOES NOT WORK!\n')
fcn_DebugTools_cprintf('*Black',                  '\t ''*Black'' - default: black \n');
fcn_DebugTools_cprintf('*Cyan',                   '\t ''*Cyan'' - default: cyan \n');
fcn_DebugTools_cprintf('*Magenta',                '\t ''*Magenta'' - default: magenta \n');
fcn_DebugTools_cprintf('*Blue',                   '\t ''*Blue'' - default: blue \n');
fcn_DebugTools_cprintf('*Green',                  '\t ''*Green'' - default: green \n');
fcn_DebugTools_cprintf('*Red',                    '\t ''*Red'' - default: red \n');
fcn_DebugTools_cprintf('*Yellow',                 '\t ''*Yellow'' - default: yellow \n');
fcn_DebugTools_cprintf('*White',                  '\t ''*White'''); fcn_DebugTools_cprintf('Black',' - default: white \n');
fprintf(1,'\n');
fprintf(1,'Color range listing examples: G are rows, B are columns\n')
for ith_R = 0:0.25:1
    fcn_DebugTools_cprintf([ith_R,0,0],'RGB setting: [%.1f G B]\n',ith_R);
    for ith_G = 0:0.25:1
        for ith_B = 0:0.25:1
            fcn_DebugTools_cprintf([ith_R,ith_G,ith_B],'[%.1f %.1f]',ith_G, ith_B);
        end
        fprintf(1,'\n');
    end
    fprintf(1,'\n');
end
end % Ends fcn_INTERNAL_demoCprintf


%% Demonstration of fcn_DebugTools_wrapLongText
function fcn_INTERNAL_demoWrapLongText()
% Breaks long text into lines no wider than a given number of characters
originalText = 'This sentence is far too long to fit in a narrow column, so it gets wrapped.';
wrappedText = fcn_DebugTools_wrapLongText(originalText, 20);
fprintf(1, wrappedText);
fprintf(1, '\n');
end % Ends fcn_INTERNAL_demoWrapLongText


%% Demonstration of fcn_DebugTools_extractPlotFormatFromString
function fcn_INTERNAL_demoExtractPlotFormatFromString()
% Turns a MATLAB plot format string, such as 'r--', into a structure of
% plot settings (Color, LineStyle, Marker). Known problem (B006): every
% marker is read as '.', so this demo uses a format with no marker.
plotFormat = fcn_DebugTools_extractPlotFormatFromString('r--');
disp(plotFormat);
assert(isequal(plotFormat.LineStyle,'--'));
end % Ends fcn_INTERNAL_demoExtractPlotFormatFromString


%% Testing and releases
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Demos for the functions used while writing tests and before a release

%% Demonstration of fcn_DebugTools_currentSectionName
function fcn_INTERNAL_demoCurrentSectionName()
% Gives the title of the code section (%% ...) the Editor's cursor is in.
% Run from this menu, or with no Editor open (matlab -batch), it gives ''.
sectionName = fcn_DebugTools_currentSectionName();
assert(ischar(sectionName) || isstring(sectionName));
fprintf(1,'Section name: "%s" (empty unless run section by section in the Editor)\n', sectionName);
end % Ends fcn_INTERNAL_demoCurrentSectionName


%% Demonstration of fcn_DebugTools_checkPrivateFolder
function fcn_INTERNAL_demoCheckPrivateFolder()
% Asks git whether a folder is safe for private output (git ignores it,
% nothing in it is tracked, CLAUDE.md lists it under "## Never open").
% Here: this repo's Utilities folder, which git ignores but CLAUDE.md does
% not list, so it is reported as not safe, with one problem. (Run from a
% copy of the repo that is not a git repository, it is safe: git cannot
% commit it.) Only read-only git commands are run.
[isSafe, problems] = fcn_DebugTools_checkPrivateFolder(fullfile(pwd,'Utilities'), FigNum=1);
assert(islogical(isSafe) && iscell(problems));
end % Ends fcn_INTERNAL_demoCheckPrivateFolder


%% Check if repo is ready for release
function fcn_INTERNAL_demoTestRepoForRelease()
% Runs the release check on a tiny made-up repo in a temporary folder (one
% function, its test script, a demo, a README and a dependencies.json of
% []), so it takes seconds. The tiny repo has no Data, Documents,
% Installer or Images folder, so those lines say FAILED: that is expected.
% The full check of DebugTools runs every test script and takes much
% longer; from the repo's root folder:
%      fcn_DebugTools_testRepoForRelease('_DebugTools_')
%
% The check turns the diary off and closes all figures; a diary that was
% on is turned back on afterwards.
diaryWasOn = strcmp(get(0,'Diary'),'on');
diaryFile  = get(0,'DiaryFile');

tinyRoot = fullfile(tempdir, 'DebugTools_demoTinyRepo');
if isfolder(tinyRoot)
    rmdir(tinyRoot, 's');
end
mkdir(fullfile(tinyRoot,'Functions'));
fcn_INTERNAL_writeText(fullfile(tinyRoot,'dependencies.json'), '[]');
fcn_INTERNAL_writeText(fullfile(tinyRoot,'README.md'), '# Tiny');
fcn_INTERNAL_writeText(fullfile(tinyRoot,'script_demo_Tiny.m'), ...
    sprintf('%% script_demo_Tiny\n%% REVISION HISTORY:\n%% TO-DO:\n%% MATLABFLAG_TINY_FLAG_CHECK_INPUTS MATLABFLAG_TINY_FLAG_DO_DEBUG\n'));
fcn_INTERNAL_writeText(fullfile(tinyRoot,'Functions','fcn_Tiny_one.m'), ...
    sprintf(['function y = fcn_Tiny_one(x)\n%% fcn_Tiny_one\n%% REVISION HISTORY:\n%% TO-DO:\n' ...
    '%% MATLABFLAG_TINY_FLAG_CHECK_INPUTS MATLABFLAG_TINY_FLAG_DO_DEBUG\ny = x;\nend\n']));
fcn_INTERNAL_writeText(fullfile(tinyRoot,'Functions','script_test_fcn_Tiny_one.m'), ...
    sprintf('%% script_test_fcn_Tiny_one\n%%%% Test 1\nassert(fcn_Tiny_one(2)==2);\n'));

oldFolder = cd(tinyRoot);
addpath(fullfile(tinyRoot,'Functions'));
cleanupObj = onCleanup(@() fcn_INTERNAL_removeTinyRepo(oldFolder, tinyRoot, diaryWasOn, diaryFile));

fcn_DebugTools_testRepoForRelease('_Tiny_', []);
end % Ends fcn_INTERNAL_demoTestRepoForRelease


%% fcn_INTERNAL_removeTinyRepo
function fcn_INTERNAL_removeTinyRepo(oldFolder, tinyRoot, diaryWasOn, diaryFile)
% Puts back the folder, the path and the diary after the release-check demo
cd(oldFolder);
rmpath(fullfile(tinyRoot,'Functions'));
if isfolder(tinyRoot)
    rmdir(tinyRoot, 's');
end
if diaryWasOn
    diary(diaryFile);
end
end % Ends fcn_INTERNAL_removeTinyRepo


%% fcn_INTERNAL_writeText
function fcn_INTERNAL_writeText(fileName, textToWrite)
% Writes text to a file (used to make example files)
fid = fopen(fileName, 'w');
fprintf(fid, '%s', textToWrite);
fclose(fid);
end % Ends fcn_INTERNAL_writeText
