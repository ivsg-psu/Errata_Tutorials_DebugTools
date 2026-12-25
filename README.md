# DebugTools

<!--
The following template is based on:
Best-README-Template
Search for this, and you will find!
-->
<!-- PROJECT LOGO -->
<br />
<p align="center">

<h2 align="center"> Errata_Tutorials_DebugTools  </h2>

<img src=".\Images\Debug_Main_Image.jpg" alt="main debug splash picture" width="960" height="540">
<br />
<font size="-2">Photo by Sigmund on Unsplash</font>

<br />
  <p align="left">

This repo provides common tools used for debugging MATLAB codes within IVSG, and includes input checking, print to workspace, parsing user inputs, and similar functions.
    <br />
    <!-- a href="https://github.com/ivsg-psu/FeatureExtraction_Association_PointToPointAssociation"><strong>Explore the docs »</strong></a>
    <br />
    <br />
    <a href="https://github.com/ivsg-psu/FeatureExtraction_Association_PointToPointAssociation/tree/main/Documents">View Demo</a>
    ·
    <a href="https://github.com/ivsg-psu/FeatureExtraction_Association_PointToPointAssociation/issues">Report Bug</a>
    ·
    <a href="https://github.com/ivsg-psu/FeatureExtraction_Association_PointToPointAssociation/issues">Request Feature</a>
    -->
  </p>
</p>

<!-- TABLE OF CONTENTS -->
<details open="open">
  <summary><h2 style="display: inline-block">Table of Contents</h2></summary>
  <ul>
    <li>
      <a href="#about-the-library">About the Library</a>
    </li>
    <li>
      <a href="#getting-started">Getting Started</a>
      <ul>
        <li><a href="#installation">Installation</a></li>
        <li><a href="#starting-examples">Starting Examples</a></li>
      </ul>
    </li>
    <li><a href="#repo-structure">Repo Structure</a>
         <ul>
           <li><a href="#directories">Directories</li>
           <li><a href="#dependencies">Dependencies</li>
           <li><a href="#using-matlabs-own-functions-instead">Using MATLAB's own functions instead</li>
           <li><a href="#function-structure">Function Structure</li>
        </ul>
    </li>
    <li><a href="#functions-for-workspace-management">Functions for Workspace Management</a>
         <ul>
             <li><a href="#clearing-package-installs">Clearing package installs and path linkages to packages</li>
             <li><a href="#fcn_debugtools_autoinstallrepos">fcn_DebugTools_autoInstallRepos performs automatic installation of GitHub repos into a Utilities folder and updates the MATLAB path to point to selected folders within the install.</li>
             <li><a href="#libraries-that-need-other-libraries-dependenciesjson">Libraries that need other libraries: dependencies.json</li>
             <li><a href="#package-installs-from-github-urls">Package installs from GitHub URLs</li>
             <li><a href="#adding-subdirectories-to-the-path">Adding subdirectories to the path</li>
             <li><a href="#cleaning-the-path-of-other-repos-copies">Cleaning the path of other repos' copies</li>
             <li><a href="#querying-directory-and-subdirectory-content">Listing directory and subdirectory content</li>
             <li><a href="#printing-a-directory-listing">Printing a directory listing</li>
             <li><a href="#counting-the-bytes-folders-and-files-in-a-directory-listing">Counting the bytes, folders, and files in a directory listing</li>
             <li><a href="#making-a-directory">Making a directory</li>
             <li><a href="#sorting-a-directory-listing-by-filename-time">Sorting a directory listing by filename time</li>
             <li><a href="#estimating-directory-processing-time">Calculating and confirming directory processing time</li>
             <li><a href="#comparing-directory-listings">Comparing directory listings</li>
             <li><a href="#search-a-filelist-for-a-querystring">Search a fileList for a queryStrings</li>
             <li><a href="#touching-a-file">Touching a file</li>
             <li><a href="#replacing-a-string-in-every-file-of-a-folder">Replacing a string in every file of a folder</li>
             <li><a href="#finding-an-unused-file-name-for-a-test-case">Finding an unused file name for a test case</li>
         </ul>
    </li>
    <li><a href="#functions-for-input-checking">Functions for Input Checking</a>
         <ul>
             <li><a href="#checking-inputs-to-functions">Checking inputs to functions</li>
             <li><a href="#checking-that-matlab-is-new-enough">Checking that MATLAB is new enough</li>
             <li><a href="#checking-if-strings-partially-match">Checking if strings partially match</li>
             <li><a href="#extracting-a-numeric-value-embedded-in-a-string">Extracting a numeric value embedded in a string </li>
             <li><a href="#parsing-a-comma-separated-string-into-cells">Parsing a comma separated string into cells</li>
             <li><a href="#query-user-to-select-index-range">Query user to select index range</li>
             <li><a href="#break-column-of-data-by-nan-values-using-fcn_debugtools_breakarraybynans">Break a column of data with NaN separators into a cell array</li>
     </ul>
    </li>
    <li><a href="#functions-for-output-formatting">Functions for Output Formatting</a>
     <ul>
     <li><a href="#converting-numbers-to-human-friendly-strings">Converting numbers to human friendly strings</li>
        <li><a href="#appending-arbitrary-values-to-a-string">Appending arbitrary values to a string</li>
        <li><a href="#converting-flags-into-yes-and-no-strings">Converting flags into yes and no strings </li>
        <li><a href="#printing-results-to-fixed-length-strings">Printing results to fixed length strings</li>  
        <li><a href="#printing-matrices-to-fixed-length-columns">Printing matrices to fixed length columns</li>
        <li><a href="#printing-directory-listings-alongside-flags-and-data">Printing directory listings alongside flags and data</li>
        <li><a href="#printing-in-color">Printing in color</li>
        <li><a href="#wrapping-long-text">Wrapping long text</li>
        <li><a href="#printing-a-time-in-seconds-as-a-readable-string">Printing a time in seconds as a readable string</li>
        <li><a href="#converting-a-time-into-a-file-name-string">Converting a time into a file-name string</li>
        <li><a href="#reading-a-plot-format-string">Reading a plot format string</li>
        <li><a href="#stacking-a-cell-array-of-matrices-into-one-matrix">Stacking a cell array of matrices into one matrix</li>
     </ul>
    </li>
    <li><a href="#functions-for-internet-and-github">Functions for Internet and GitHub</a>
     <ul>
        <li><a href="#checking-for-a-ping-reply">Checking for a ping reply</li>
        <li><a href="#checking-whether-this-computer-is-online">Checking whether this computer is online</li>
        <li><a href="#watching-the-internet-connection">Watching the internet connection</li>
        <li><a href="#finding-the-newest-release-of-a-github-repo">Finding the newest release of a GitHub repo</li>
        <li><a href="#counting-the-github-requests-left-this-hour">Counting the GitHub requests left this hour</li>
        <li><a href="#asking-a-time-server-for-the-time">Asking a time server for the time</li>
     </ul>
    </li>
    <li><a href="#functions-for-menus-grading-and-hashing">Functions for Menus, Grading and Hashing</a>
     <ul>
        <li><a href="#running-a-menu-of-questions">Running a menu of questions</li>
        <li><a href="#asking-for-typed-input">Asking for typed input</li>
        <li><a href="#copying-selected-items-between-structure-arrays">Copying selected items between structure arrays</li>
        <li><a href="#grading-answers">Grading answers</li>
        <li><a href="#scrambling-strings-with-a-seed">Scrambling strings with a seed</li>
        <li><a href="#md5-hashes-of-strings">MD5 hashes of strings</li>
        <li><a href="#a-random-seed-for-this-computer-and-user">A random seed for this computer and user</li>
     </ul>
    </li>
    <li><a href="#functions-for-images">Functions for Images</a>
     <ul>
        <li><a href="#converting-images-to-jpg">Converting images to JPG</li>
        <li><a href="#labeling-images-by-hand">Labeling images by hand</li>
     </ul>
    </li>
    <li><a href="#functions-for-testing-and-releases">Functions for Testing and Releases</a>
     <ul>
        <li><a href="#checking-a-repo-before-a-release">Checking a repo before a release</li>
        <li><a href="#naming-the-current-code-section">Naming the current code section</li>
        <li><a href="#checking-a-folder-is-safe-for-private-output">Checking a folder is safe for private output</li>
     </ul>
    </li>
    <li><a href="#usage">Usage</a></li>
    <li><a href="#license">License</a></li>
    <li><a href="#contact">Contact</a></li>
  </ul>
</details>

<a href="#debugtools">Back to top</a>

<!-- ABOUT THE LIBRARY -->
## About the Library

<!--[![Product Name Screen Shot][product-screenshot]](https://example.com)-->

Often the codes used within IVSG require very common, repeated tools to be used for debugging or general error catching. To avoid repitition of code, most of these functions are embedded here.

The general areas of functionality include:

* Workspace management
  * Path checking and creation
* Input checking:
  * Testing whether inputs meet specifications required by code, such as whether or not they are integers, positive, contain 2 or 3 rows, only have 2 columns, etc.  
* Output formatting
  * Printing results to screen with a specified width.

<a href="#debugtools">Back to top</a>

<!-- GETTING STARTED -->
## Getting Started

To get a local copy up and running follow these simple steps.

### Installation

1. Make sure to run MATLAB R2021a or higher; the code is tested on R2025b. Why? Some functions, such as fcn_DebugTools_isOnlineByPing, use Name=Value optional inputs, which need R2021a. As well, the "digitspattern" command used in the DebugTools was released late 2020 and this is used heavily in the Debug routines.

2. Clone the repo

     ```sh
     git clone https://github.com/ivsg-psu/Errata_Tutorials_DebugTools
     ```

3. Confirm it works! Run script_demo_DebugTools.m from the root directory root location, and choose option a in its menu (or set demosToRun = 'all' first, see below). If the code works, every demo passes and the count at the end shows no failures. This script produces numerous example cases, many of them shown in this README file.

<a href="#debugtools">Back to top</a>

### Starting Examples

1. Run the main script to set up the workspace and demonstrate main outputs, including the figures included in this README:

   ```sh
   script_demo_DebugTools
   ```

   It opens a menu in the Command Window, with a demo for every function in the library (except three that moved to RepoCensus). Type a demo's number and press Enter to run it; press any key to come back to the menu. Option a runs every demo that needs no typing, one after another; q leaves the menu. The menu remembers which demos were shown (in Data/answersSoFar_DebugTools_demo.mat, which is not committed); option s clears those marks.

   To run demos with no menu and no typing, set demosToRun before calling the script. It is used for that one run:

   ```sh
   demosToRun = 'all';                          % every demo that needs no typing and is not slow
   script_demo_DebugTools
   demosToRun = {'time2String','cprintf'};      % just these (the keys are in fcn_INTERNAL_demoList, at the end of the script)
   script_demo_DebugTools
   ```

2. After running the main script to define the included directories for utility functions, one can then navigate to the Functions directory and run any of the functions or scripts there as well. All functions for this library are found in the Functions sub-folder, and each has an associated test script. Run any of the various test scripts, such as:

   ```sh
   script_test_fcn_DebugTools_extractNumberFromStringCell
   ```

For more examples, please refer to the [Documentation](https://github.com/ivsg-psu/Errata_Tutorials_DebugTools/tree/main/Documents)

<a href="#debugtools">Back to top</a>

<!-- REPO STRUCTURE-->

## Repo Structure

### Directories

The following are the top level directories within the repository:
<ul>
 <li>/Classes folder: A tutorial on how to use classes in MATLAB, using debugging tools as its example: the class class_DebugFlags and its test script. It is teaching material, not part of the toolbox, so it is not added to the MATLAB path.</li>
 <li>/Data folder: Contains example data used for demonstrating the debugging tools.</li>
 <li>/Documents folder: Presentations of best practices for debugging - many of which were made by prior students.</li>
     <li>/Example Code Snippets folder: Example codes demonstrating some very powerful capabilities in MATLAB including how to set up a class, how to set environmental variables, how to perform unit testing, and how to run multiple test scripts with logging.</li>
 <li>/Functions folder: The majority of the code functionalities are implemented in this directory. All functions as well as test scripts are provided.</li>
     <li>/Images folder: Location of images used in this and or other README files.</li>
 <li>/LargeData folder: Data files too large for GitHub. Not part of the repo (it is in .gitignore).</li>
 <li>/Utilities folder: Not part of the repo (it is in .gitignore). In other IVSG repos, dependencies are installed here. DebugTools has no dependencies, so it is not normally present; the demo of fcn_DebugTools_installDependencies creates it briefly and deletes it again.</li>
</ul>

<a href="#debugtools">Back to top</a>

### Dependencies

* (none)

<!--
* [Errata_Tutorials_DebugTools](https://github.com/ivsg-psu/Errata_Tutorials_DebugTools) - The DebugTools repo is used for the initial automated folder setup, and for input checking and general debugging calls within subfunctions. The repo can be found at: https://github.com/ivsg-psu/Errata_Tutorials_DebugTools

* [PathPlanning_PathTools_PathClassLibrary](https://github.com/ivsg-psu/PathPlanning_PathTools_PathClassLibrary) - the PathClassLibrary contains tools used to find intersections of the data with particular line segments, which is used to find start/end/excursion locations in the functions. The repo can be found at: https://github.com/ivsg-psu/PathPlanning_PathTools_PathClassLibrary

    Each should be installed in a folder called "Utilities" under the root folder, namely ./Utilities/DebugTools/ , ./Utilities/PathClassLibrary/ . If you wish to put these codes in different directories, the main call stack in script_demo_Laps can be easily modified with strings specifying the different location, but the user will have to make these edits directly. 
    
    For ease of getting started, the zip files of the directories used - without the .git repo information, to keep them small - are included in this repo.
-->

<a href="#debugtools">Back to top</a>

### Using MATLAB's own functions instead

Use DebugTools when needed, but no more. A repo that calls no DebugTools function has one library less to install, and its code also runs where nothing can be installed, for example when a student uploads a folder to an AI agent. The most-used DebugTools calls have a replacement in MATLAB itself. Each one below was compared with the DebugTools function on the same inputs, in R2025b (2026-12-23); "Difference" says where the two do not agree.

| Instead of | Use | Difference |
|---|---|---|
| `fcn_DebugTools_checkInputsToFunctions(x, ...)` | an `arguments` block, `mustBe...` functions or `validateattributes`: see the next table | the wording of the error messages |
| `fcn_DebugTools_addSubdirectoriesToPath(root, {'Functions','Data'})` | `addpath(genpath(fullfile(root,'Functions')), genpath(fullfile(root,'Data')))` | the same folders are added, but a missing folder does not stop with an error: check it first with `isfolder` |
| `fcn_DebugTools_cprintf('*Red', '%d items\n', n)` | `fprintf(1, '%d items\n', n)` | no color |
| `fcn_DebugTools_debugPrintStringToNCharacters(str, N)` | `sprintf('%-*.*s', N, N, str)` | none found |
| `fcn_DebugTools_debugPrintTableToNCharacters(data, {'ID','Value'}, {'%.0f','%.2f'}, 8)` | `fprintf(1,'%-8s %-8s \n','ID','Value'); fprintf(1,'%-8.0f %-8.2f \n', data')` | none for a plain table of numbers; no colors, automatic widths or decimal alignment, and a number too long for its column is not cut |
| `fcn_DebugTools_makeDirectory(folder)` | `if ~isfolder(folder), mkdir(folder); end` | none found |
| `fcn_DebugTools_time2String(t)` | `char(datetime(t,'Format','yyyyMMdd_HHmmss'))` | none found |
| `fcn_DebugTools_parseStringIntoCells(str)` | `strtrim(strsplit(str, ','))` | an empty text gives `{''}`, not `[]` |
| `fcn_DebugTools_listDirectoryContents({folder}, '*.m', 0, -1)` (moved, see below) | `dir(fullfile(folder,'**','*.m'))` | none found for files |
| `fcn_DebugTools_directoryStringQuery(fileList, str, -1)` (moved, see below) | `arrayfun(@(f) contains(fileread(fullfile(f.folder,f.name)), str), fileList)` | none found |
| `fcn_DebugTools_replaceStringInDirectory(folder, old, new)` (moved, see below) | `writelines(replace(readlines(fileName), old, new), fileName)`, for each file | you choose the files; the old function changed only files whose names held the new text, or its 4th input |

The last three moved to RepoCensus on 2026-12-23, so a call to them now stops with an error: replace those calls.

Input checks, by type text:

| Type text | MATLAB's own check | DebugTools also accepts |
|---|---|---|
| `'1column_of_numbers'` | `validateattributes(x, {'numeric'}, {'nonempty','column','nonnan'})` | (none found) |
| `'1column_of_mixed'` (NaN allowed) | `validateattributes(x, {'numeric'}, {'nonempty','column'})` | (none found) |
| `'2column_of_numbers'` | `validateattributes(x, {'numeric'}, {'nonempty','2d','ncols',2,'nonnan'})` | a 3-D array |
| `'2or3column_of_numbers'` | `validateattributes(x, {'numeric'}, {'nonempty','2d','nonnan'})`, then check that `size(x,2)` is 2 or 3 | a 3-D array |
| `'1column_of_integers'` | `validateattributes(x, {'numeric'}, {'nonempty','column','integer'})` | Inf, complex numbers |
| `'2column_of_integers'` | `validateattributes(x, {'numeric'}, {'nonempty','2d','ncols',2,'integer'})` | a 3-D array |
| `'positive_1column_of_numbers'` (0 allowed) | `validateattributes(x, {'numeric'}, {'nonempty','column','nonnan','nonnegative'})` | complex numbers |
| `'strictlypositive_1column_of_numbers'` | `validateattributes(x, {'numeric'}, {'nonempty','column','positive','nonnan'})` | complex numbers |
| `'_of_char_strings'` | `mustBeTextScalar(x)` | several texts at once: a string array, or a char array with more than one row |
| `'_of_chars'` | `mustBeA(x, 'char')` | (none found) |
| `'_of_strings'` | `mustBeA(x, 'string')` | (none found) |
| `'DoesDirectoryExist'` | `mustBeFolder(x)` | (none found) |
| `'DoesFileExist'` | `mustBeFile(x)` | a folder |
| any of them with `RequiredLength=3` | add `'nrows',3` to the last list | (none found) |

How `validateattributes` checks the size: `'column'` means exactly one column, any number of rows (N-by-1), so a row or a 3-by-2 array stops with "Expected input to be a column vector." For more columns, `'ncols',2` means exactly two. `'nonempty'` is needed because a column with no rows (0-by-1) counts as a column.

The `mustBe...` functions shown need R2020b or newer.

These have no short replacement, so a repo that needs them lists DebugTools in its dependencies.json: the installer (fcn_DebugTools_autoInstallRepos), menus (fcn_DebugTools_menuManageSelections), grading and hashing, the online checks, and the release check (which is needed only by the person making a release).

<a href="#debugtools">Back to top</a>

<!-- FUNCTION STRUCTURE -->

### Function Structure

Each of the functions described as follows has a consistent structure: each has an associated test script, using the convention

```sh
script_test_fcn_fcnname
```

where fcnname is the function name as listed above.

Also, each of the functions includes a well-documented header that explains inputs and outputs. These are supported by MATLAB's help style so that one can type:

```sh
help fcn_fcnname
```

for any function to view function details.

<a href="#debugtools">Back to top</a>

<!-- FUNCTIONS FOR WORKSPACE MANAGEMENT -->
## Functions for Workspace Management

### Clearing Package Installs

Before installing code packages from GitHub links (see below for demos of this), it is strongly recommended that old packages be removed. The code below appears at the time of most code libraries and achieves this.

NOTE: this is not functionalized because, for the function to be shared, a package must be installed - which somewhat defeats the point of clearing packages.

NOTE: it is commented out via the "if 1==0" test using an "if" statement. This is to simplify and clarify if and when the code is allowed, or not. If the code were simply commented out, a user might assume the code is not ready for execution.

```Matlab
if 1==0
    % Clear out the variables
    clear global flag* FLAG*

    % Clear out any path directories under Utilities
    path_dirs = regexp(path,'[;]','split');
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

end
```

<a href="#debugtools">Back to top</a>

***

### fcn_DebugTools_autoInstallRepos

The function,
fcn_DebugTools_autoInstallRepos
performs automatic installation of GitHub repos into a Utilities folder and
updates the MATLAB path to point to selected folders within the install.

```Matlab


fcn_DebugTools_autoInstallRepos automatically installs GitHub repos. Each
repo is specified by a URL pointing to the GitHub site. 

For each repo, GitHub is queried to determine the latest version of that
repo. The Utilities folder, if it exists, is queried to determine if the
latest version is installed. If the folder name matches the latest
release, the installation is skipped. To install a repo again from
scratch, delete its folder in Utilities first.

For all installations, by default, the DebugTools latest release is
always checked and installed if it is not the latest version. After
install, this function, fcn_DebugTools_autoInstallRepos, is copied into
the Functions folder so that this function can be called in code releases
even without DebugTools installed yet.

All installs are pulled from the latest version (as a zip file) into a
default local subfolder, "Utilities", under the root folder. The install
process also adds either the package subfoder or any specified
sub-subfolders to the MATLAB path. 

If the Utilities folder does not exist, it is created.

If the specified code package folder and all subfolders already exist,
the package is not installed. Otherwise, the folders are created as
needed, and the package is installed.

If one does not wish to put these codes in different directories, the
function can be easily modified with strings specifying the
desired install location.

For path creation, if the "DebugTools" package is being installed, the
code installs the package, then shifts temporarily into the package to
complete the path definitions for MATLAB. If the DebugTools is not
already and/or successfully installed, an error is thrown as these tools
are needed for the path creation.

The code can be called again at any time, also after another repo was
used in the same MATLAB: it looks in this repo's Utilities folder each
time, installs only what is missing or out of date, and puts the folders
on the path (about 1 second when nothing is new).

FORMAT:

     fcn_DebugTools_autoInstallRepos(...
          dependency_name, ...
          dependencySubfolders, ...
          dependencyURLs)

INPUTS:

     dependencyURLs: a cell array of the URLs pointing to the repo
     location(s).

     dependencySubfolders: in addition to the package subfoder, a list
     of any specified sub-subfolders to the MATLAB path. Leave blank to
     add only the package subfolder to the path. See the example below.

     (OPTIONAL INPUTS)

     flagForceInstalls: no longer used; any value gives the same result.
     It is kept so that existing calls still work.

     figNum: a figure number to plot results. If set to -1, skips any
     input checking or debugging, no figures will be generated, and sets
     up code to maximize speed. As well, if given, this forces the
     variable types to be displayed as output and as well makes the input
     check process verbose

OUTPUTS:

     (none into workspace - installs files into Utilities subfolder)

```

Here is an example implementation:

```Matlab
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
```

<a href="#debugtools">Back to top</a>

***

### Libraries that need other libraries: dependencies.json

A library may need other libraries in turn. Each repo lists only the repos
its own code calls, in a file named dependencies.json in its root folder.
The installer, fcn_DebugTools_autoInstallRepos, reads this file from every
repo it installs (or finds installed) and adds any repo not yet on its
list, so installing one library also installs what it needs, and what
those need. The file is part of each release, so the installer can read it
even with no internet.

The function,
fcn_DebugTools_readDependencyList
reads the file and returns one row per repo needed (Name, URL, Subfolders,
Prefix). With no file, it returns an empty list (releases made before
this existed have none).

```Matlab
[
  {"Name": "PathClass",
   "URL": "https://github.com/ivsg-psu/PathPlanning_PathTools_PathClassLibrary",
   "Subfolders": ["Functions", "Data"]},
  {"Name": "PlotRoad",
   "URL": "https://github.com/ivsg-psu/FieldDataCollection_VisualizingFieldData_PlotRoad",
   "Subfolders": ["Functions", "Data"],
   "Prefix": "plotRoad"}
]
```

* Name: the start of the repo's release names (PathClass_v2026_06_01).
* URL: the repo's GitHub address.
* Subfolders: the folders of that repo to put on the MATLAB path.
* Prefix (optional): the repo's function prefix, when it is not the Name
  (PlotRoad's functions are named fcn_plotRoad_...; VDClass's, fcn_VD_...).
* A repo that needs no other repo ships the file with just `[]` (as
  DebugTools does).
* A repo that calls DebugTools lists it like any other library (since
  2026-12-23; before, it was never listed). Newer templates install
  DebugTools only when a repo lists something. Better still, where it is
  practical, replace the calls with
  [MATLAB's own functions](#using-matlabs-own-functions-instead):

```Matlab
{"Name": "DebugTools", "URL": "https://github.com/ivsg-psu/Errata_Tutorials_DebugTools", "Subfolders": ["Functions","Data"]}
```

A file to copy and edit: Data/dependencies_example.json, in this repo.

Rules for the file (the reader checks them; a test checks each one):

* Only public repos. Students install libraries without a GitHub login, so
  a private repo looks missing to them.
* An empty file, or one of only spaces, lists nothing, the same as `[]`. A
  file saved with a byte-order mark (Windows Notepad may add one) is read
  normally.
* Name and URL are text. Subfolders are plain folder names inside the
  repo: no slashes, drive letters, "." or "..". One folder may be given as
  text instead of a list.
* One Name means one repo: the same Name with two different URLs stops,
  naming both. The same repo written two ways (http or https, "www.", a
  trailing "/" or ".git", upper or lower case) is the same repo, and is
  installed once.
* Fields the reader does not know are ignored. A field never changes its
  meaning; new fields may be added. So the file has no version number, and
  an older installer reads a newer file safely.
* A file that cannot be read, or an entry that breaks a rule, stops the
  install with the file's name and the entry's number.

What the installer does with the lists:

* Each library added from another repo's list is printed with "(needed by
  ...)", so it is clear why it was installed.
* A repo is never added twice: a library used by two others is installed
  once, and a loop (A needs B, B needs A) stops.
* The repo being set up is never installed into its own Utilities folder,
  even if a library lists it (its address is read from its git settings).
* A chain deeper than 10 libraries stops with the chain printed: it most
  likely means a mistake in one of the files.
* With no internet (or when GitHub's hourly limit is nearly used up), the
  whole list is checked against the Utilities folder first. If libraries
  are missing, one error names all of them and which repo needs each, and
  nothing is added to the path. Two ways out: connect and run again, or
  copy the whole Utilities folder from a computer that has already run the
  repo's demo.
* A library from outside github.com/ivsg-psu is installed, with a note to
  use it with caution.
* When GitHub gives no release for a listed repo, the error names the repo
  and who needs it, and gives the likely causes: a misspelled address, no
  release yet, or a private repo.
* A library with no dependencies.json adds nothing. With debugging on
  (MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG set to 1) the installer names each
  such library, for the repo's maintainer; students do not see this.

The release check, fcn_DebugTools_testRepoForRelease, warns when the file
is missing or cannot be read, when the code calls fcn_Prefix_ functions of
a repo the file does not list (DebugTools included), and when a listed repo
is never called.

```Matlab
dependencyList = fcn_DebugTools_readDependencyList(pwd);
```

<a href="#debugtools">Back to top</a>

***


### Package installs from GitHub URLs

**Not for new code.** Use fcn_DebugTools_autoInstallRepos (above), which finds the newest release by itself, installs what the libraries need in turn, and works with no internet once they are installed. fcn_DebugTools_installDependencies, described here, keeps working, unchanged, for code that already calls it.

Package installs are a key tool used in most codes. This allows large segments of code to be debugged and tested independently (packages), released carefully when major changes are ready for sharing (versioning), and then linked quickly and clearly into other codes without copy/pasting or interfering with the versioning of other codes (e.g., install as a utility).

To be clear, a "Utility" is a package or set of codes that is needed for operation of the current code, but the package itself is never edited or changed - it is simply used as-is. This distinction is important: if a bug or change is needed in a Utility, it must be changed in the SOURCE repository; otherwise, the "local" changes will not be saved or shared with others.

Often, these utilities contain subfolder features that are reused. Functions for example are usually located in a "Functions" subdirectory and/or data in a "Data" subdirectory. The installation process of packages allows one to specify which dependency subfolders, for example "Functions" and "Data", to include in the MATLAB path after the package installation.

The installation of packages from the GitHub management tool is done via the function: fcn_DebugTools_installDependencies.m

fcn_DebugTools_installDependencies: installs code packages that are specified by a URL pointing to a zip file into a default local subfolder, "Utilities", under the root folder. It also adds either the package subfoder or any specified sub-subfolders to the MATLAB path.

If the Utilities folder does not exist, it is created.

If the specified code package folder and all subfolders already exist, the package is not installed. Otherwise, the folders are created as needed, and the package is installed.

If one does not wish to put these codes in different directories, the function can be easily modified with strings specifying the desired install location.

For path creation, if the "DebugTools" package is being installed, the code installs the package, then shifts temporarily into the package to complete the path definitions for MATLAB. If the DebugTools is not already installed, an error is thrown as these tools are needed for the path creation.

Finally, the code sets a global flag to indicate that the folders are initialized so that, in this session, if the code is called again the folders will not be installed. This global flag can be overwritten by an optional flag input.

```Matlab
%% Basic test case
% NOTE: this installs under the current directory!
% Define the name of subfolder to be created in "Utilities" subfolder
dependency_name = 'DebugTools_2026_09_25';

% Define sub-subfolders that are in the code package that also need to be
% added to the MATLAB path after install. Leave empty ({}) to only add
% the subfolder path without any sub-subfolder path additions.
dependency_subfolders = {'Functions','Data'};

% Define a universal resource locator (URL) pointing to the zip file to
% install. For example, here is the zip file location to the Debugtools
% package on GitHub:
dependency_url = 'https://github.com/ivsg-psu/Errata_Tutorials_DebugTools/archive/refs/tags/DebugTools_2026_09_25.zip';

% Call the function to do the install
fcn_DebugTools_installDependencies(dependency_name, dependency_subfolders, dependency_url)
```

Note, the first time code is run, the location of this function is not going to be known. So the other IVSG repos do not call it directly: each repo's demo script ends with the IVSG BOOTSTRAP block, copied from the [Errata_MATLAB_Templates](https://github.com/ivsg-psu/Errata_MATLAB_Templates) repo, which installs DebugTools first and then the repo's other dependencies, using fcn_DebugTools_autoInstallRepos (see above). The VDCore repo is an up-to-date example of this usage.

<!--img src=".\Images\fcn_Laps_plotLapsXY.png" alt="fcn_Laps_plotLapsXY picture" width="400" height="300"
</li>
	<li>
    fcn_Laps_fillSampleLaps.m : This function allows users to create dummy data to test lap functions. The test laps are in general difficult situations, including scenarios where laps loop back onto themself and/or with separate looping structures. These challenges show that the library can work on varying and complicated data sets. NOTE: within this function, commented out typically, there is code to allow users to draw their own lap test cases.
    <br>
    <img src=".\Images\fcn_Laps_fillSampleLaps.png" alt="fcn_Laps_fillSampleLaps picture" width="400" height="300">
    </li>
    <li>
    fcn_Laps_plotZoneDefinition.m : Plots any type of zone, allowing user-defined colors. For example, the figure below shows a radial zone for the start, and a line segment for the end. For the line segment, an arrow is given that indicates which direction the segment must be crossed in order for the condition to be counted. 
    <br>
    <img src=".\Images\fcn_Laps_plotZoneDefinition.png" alt="fcn_Laps_plotZoneDefinition picture" width="400" height="300">
    </li>
    <li>
    fcn_Laps_plotPointZoneDefinition.m : Plots a point zone, allowing user-defined colors. This function is mostly used to support fcn_Laps_plotZoneDefinition.m 
    </li>
    <li>
    fcn_Laps_plotSegmentZoneDefinition.m : Plots a segment zone, allowing user-defined colors. This function is mostly used to support fcn_Laps_plotZoneDefinition.m 
    </li>
  -->  

<a href="#debugtools">Back to top</a>

***

### Adding subdirectories to the path

fcn_DebugTools_addSubdirectoriesToPath.m : This function adds given subdirectories to the root path, and causes an error to be thrown if the directory is not found. It is typically used within a flag-checking if-statement, such as below

```Matlab
%% Demonstrate how to add subdirectories
if ~exist('flag_DebugTools_Folders_Initialized','var')
    fcn_DebugTools_addSubdirectoriesToPath(pwd,{'Functions','Data'});

    % set a flag so we do not have to do this again
    flag_DebugTools_Folders_Initialized = 1;
end
```

<a href="#debugtools">Back to top</a>

***

### Cleaning the path of other repos' copies

fcn_DebugTools_cleanPath.m : This function takes off the MATLAB path any folder that could hide one of the repo's own functions, so the repo always runs its own code. MATLAB keeps every folder that any project put on the path until MATLAB is closed, and when two folders hold a function with the same name, MATLAB quietly uses whichever it finds first. The function removes:

* installed library folders (`...\Utilities\<Name>_<release>\...`) that belong to another repo, and older releases of the repo's own libraries (only the newest of each stays)
* every folder that belongs to another repo, whether it was cloned (it holds `.git`) or downloaded from GitHub as a zip (it holds a `script_demo_*.m` file next to a `Functions` folder)
* any other folder holding a function with the same name as one of the repo's

MATLAB's own folders and the repo's own folders are never removed. MATLAB add-ons and personal folders that belong to no repo are kept too, unless they hold a function with the same name as one of the repo's. The path is changed for this MATLAB session only (savepath is never called), so restarting MATLAB gives back the usual path. It is meant to be called in a demo script right after the repo's folders are added to the path:

```Matlab
%% Take off the path anything that could hide this repo's functions
fcn_DebugTools_cleanPath(Report="oneLine");   % RepoRoot defaults to pwd

% Only list what would be removed, without changing the path
[removedFolders, reasonList] = fcn_DebugTools_cleanPath(FlagApply=false, Report="everyFolder");
```

Report sets how much is printed:

* `"none"` (the default): nothing
* `"oneLine"`: how many folders came off, from which repos, and how many outside folders were kept
* `"summary"`: the same, with why, in three lines
* `"everyFolder"`: every folder that came off, grouped by its repo, with why and any function names it shares with this repo; then the folders that were kept, and why

For example, after working in two other repos, `"oneLine"` prints:

```
Path clean-up: 43 folders taken off (VDCore 31, CarMesh3D 12); 2 outside folders kept. Restarting MATLAB restores the usual path.
```

When there is nothing to take off, every report but `"none"` says so, so a clean path does not look as if the clean-up did not run. The older option FlagVerbose still works: true is `Report="summary"`, false is `Report="none"`.

<a href="#debugtools">Back to top</a>

***

### Querying directory and subdirectory content

The function fcn_DebugTools_listDirectoryContents moved to RepoCensus, a private IVSG repo (2026-12-23). A call here stops with an error that says what to use instead: fcn_RepoCensus_listDirectoryContents, with the same inputs, or MATLAB's own dir, which gives the same list:

```Matlab
fileList = dir(fullfile(cd,'Functions','**','*.m'));   % every .m file in the folder and below
allList  = dir(fullfile(cd,'Functions','**','*.*'));   % files and folders
onlyFiles   = allList(~[allList.isdir]);
onlyFolders = allList([allList.isdir]);                 % includes the entries '.' and '..'
```

<a href="#debugtools">Back to top</a>

***

### Printing a directory listing

Prints a listing of a directory into either a console, a file, or a
markdown file with markdown formatting.

FORMAT:

```Matlab
     fcn_DebugTools_printDirectoryListing(directory_filelist, (TitleString=...), (RootDirectoryString=...), (FID=...))

     The older positional form, fcn_DebugTools_printDirectoryListing(directory_filelist,
     (titleString), (rootDirectoryString), (fid)), still works. Giving one input
     both ways stops with the error DebugTools:printDirectoryListing:bothForms.

INPUTS:

     directory_filelist: a structure array that is the output of a
     "dir" command. A typical output can be generated using:
     directory_filelist = dir(fullfile(cd,'**','*.*'));

     (OPTIONAL INPUTS)

     titleString: a title put at the top of the listing. The default is:
     "CONTENTS FOUND:" 

     rootDirectoryString: a string to specify the root directory of the query,
     thus forcing a MARKDOWN print style. The default is empty, to NOT
     print in MARKDOWN

     fid: the fileID where to print. Default is 1, to print results to
     the console. If set to -1, skips any input checking or debugging, no
     prints will be generated, and sets up code to maximize speed.

OUTPUTS:

     (prints to console)

Here is an example usage:

% Create a directory filelist by querying the "Functions" folder for all .m
% files
directory_filelist = dir(fullfile(cd,'Functions','**','*.m'));

% Print the results with a titleString
titleString = 'This is a listing of all mfiles in the Functions folder';
rootDirectoryString = [];
fid = 1;
fcn_DebugTools_printDirectoryListing(directory_filelist, (titleString), (rootDirectoryString), (fid))
```

<a href="#debugtools">Back to top</a>

***

### Counting the bytes folders and files in a directory listing

The function fcn_DebugTools_countBytesInDirectoryListing counts the number of bytes in a directory listing and as well the number of folders and files in that listing, excluding degenerate folders

```Matlab

FORMAT:

     [totalBytes, Nfolders, Nfiles] = fcn_INTERNAL_countBytesInDirectoryListing(directory_listing, (indicies),(fid))

INPUTS:

     directory_listing: a structure that is the output of MATLAB's "dir"
     command that includes filename, bytes, etc.

     (OPTIONAL INPUTS)

     indicies: which indicies to include in the count. Default is to use
     all files in the directory listing.

     fid: the fileID where to print. Default is 0, to NOT print results to
     the console. If set to -1, skips any input checking or debugging, no
     prints will be generated, and sets up code to maximize speed.

OUTPUTS:

     totalBytes: the total number of bytes in the directory listing or,
     if indicies are specified, the total of just the chosen indicies in
     the directory listing.

     Nfolders: the total number of folders in the listing, excluding
     degenerate folders ('.' and '..').

     Nfiles: the total number of files in the listing
```

Here is an example usage:

```Matlab
directory_filelist = dir(fullfile(cd,'**','*.*'));

indicies = 1:10;
fid = 1;
[totalBytes, Nfolders, Nfiles] = fcn_DebugTools_countBytesInDirectoryListing(directory_filelist,(indicies),(fid));

assert(totalBytes>=0);
assert(Nfolders>=0);
assert(Nfiles>=0);
assert((Nfiles+Nfolders)<=length(indicies)); % Note: some indicies may be degenerate folders such as '.' and '..' - these are not counted
```

Produces the following:

```Matlab

Total number of files and folders indexed: 10, containing 1,660 bytes, 6 folders, and 2 files
Breakdown:
  FOLDERS:                                                                   BYTES (in and below):
  D:\GitHubRepos\IVSG\Errata\Tutorials\DebugTools\.git                                  51,667,259
  D:\GitHubRepos\IVSG\Errata\Tutorials\DebugTools\Data                                         330
  D:\GitHubRepos\IVSG\Errata\Tutorials\DebugTools\Documents                              7,106,499
  D:\GitHubRepos\IVSG\Errata\Tutorials\DebugTools\Example Code Snippets                     23,296
  D:\GitHubRepos\IVSG\Errata\Tutorials\DebugTools\Functions                                284,354
  D:\GitHubRepos\IVSG\Errata\Tutorials\DebugTools\Images                                 1,983,583

  FILES:                                                                                    BYTES:
  D:\GitHubRepos\IVSG\Errata\Tutorials\DebugTools\.gitignore                                   523
  D:\GitHubRepos\IVSG\Errata\Tutorials\DebugTools\LICENSE                                    1,137
```

<a href="#debugtools">Back to top</a>

***

### Making a directory

The function  fcn_DebugTools_makeDirectory creates a directory given a directory path, even if directory is a full path, and even if the created directory would not exist as a direct subfolder in current folder.

FORMAT:

```Matlab
     fcn_DebugTools_makeDirectory(directoryPath, (FID=...))

     The older positional form, fcn_DebugTools_makeDirectory(directoryPath, (fid)),
     still works. Giving FID both ways stops with the error
     DebugTools:makeDirectory:bothForms.

INPUTS:

     directoryPath: a string containing the path to the directory to
     create

     (OPTIONAL INPUTS)

     FID: the fileID where to print a line saying the directory was
     made. Default is [] (no print); 1 prints to the console. If set to
     -1, skips any input checking or debugging, no prints will be
     generated, and sets up code to maximize speed.

```

Here is an example implementation:

```Matlab
directoryPath = fullfile(cd,'Junk','Junk','Junk');
assert(7~=exist(directoryPath,'dir'));

fid = 1;

fcn_DebugTools_makeDirectory(directoryPath,fid);

assert(7==exist(directoryPath,'dir'));
rmdir('Junk','s');
```

<a href="#debugtools">Back to top</a>

***

### Sorting a directory listing by filename time

The function, fcn_DebugTools_sortDirectoryListingByTime, sorts directory listings by the filename time, e.g. the date/time format that is embedded within the filename.

Given a directory listing of files that have names ending in date
formats, for example: filename_yyyy-MM-dd-HH-mm-ss,sorts the files
by date. Useful to sort bag files whose names contain dates, for example:
      mapping_van_2024-08-05-14-45-26_0

```Matlab
FORMAT:

     sorted_directory_filelist = fcn_DebugTools_sortDirectoryListingByTime(directory_filelist, (FID=...))

     The older positional form, fcn_DebugTools_sortDirectoryListingByTime(directory_filelist,
     (fid)), still works. Giving FID both ways stops with the error
     DebugTools:sortDirectoryListingByTime:bothForms.

INPUTS:

     directory_filelist: a structure array that is the output of a
     "dir" command. A typical output can be generated using:
     directory_filelist = dir(fullfile(cd,'**','*.*'));

     (OPTIONAL INPUTS)

     FID: the fileID where to print (1 prints to the console). Default
     is [], which prints nothing. If set to -1, skips any input checking
     or debugging, no prints will be generated, and sets up code to
     maximize speed.

OUTPUTS:

     sorted_directory_filelist: a structure array similar to the output
     of a "dir" command, but where the listings are sorted by date     

```

Here is an example implementation:

```Matlab

directory_filelist = dir(fullfile(cd,'Data','**','ExampleDateSorting*.txt'));

sorted_directory_filelist = fcn_DebugTools_sortDirectoryListingByTime(directory_filelist);

fcn_DebugTools_printDirectoryListing(sorted_directory_filelist);
```

<a href="#debugtools">Back to top</a>

***

### Estimating directory processing time

The function, fcn_DebugTools_confirmTimeToProcessDirectory
Calculates the time it takes to process a directory listing and confirms
with the user that this is acceptable.

```Matlab
FORMAT:

     [flag_keepGoing, timeEstimateInSeconds] = fcn_DebugTools_confirmTimeToProcessDirectory(directory_listing, bytesPerSecond, (IndexRange=...), (FID=...))

     The older positional form, fcn_DebugTools_confirmTimeToProcessDirectory(directory_listing,
     bytesPerSecond, (indexRange), (fid)), still works. Giving one input both ways
     stops with the error DebugTools:confirmTimeToProcessDirectory:bothForms.

INPUTS:

     directory_listing: a structure that is the output of MATLAB's "dir"
     command that includes filename, bytes, etc.

     (OPTIONAL INPUTS)

     indexRange: which indicies to include in the count. Default is to use
     all files in the directory listing.

     fid: the fileID where to print. Default is 0, to NOT print results to
     the console. If set to -1, skips any input checking or debugging, no
     prints will be generated, and sets up code to maximize speed.

OUTPUTS:

     flag_keepGoing: outputs a 1 if user accepts, 0 otherwise

     timeEstimateInSeconds: how many seconds the processing is estimated
     to take

```

Here is an example implementation:

```Matlab
directory_listing = dir(fullfile(cd,'**','*.*'));
bytesPerSecond = 10000000;
indexRange = [];
fid = 1;
[flag_keepGoing, timeEstimateInSeconds] = fcn_DebugTools_confirmTimeToProcessDirectory(directory_listing, bytesPerSecond, (indexRange),(fid));

assert((flag_keepGoing==0) || (flag_keepGoing==1));
assert(timeEstimateInSeconds>=0);
```

Scripted answers: the Y/N question is asked with
fcn_DebugTools_getTypedInput (see "Asking for typed input" below), so a
test can answer it with, for example,
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','y') before the call.

<a href="#debugtools">Back to top</a>

***

### Comparing directory listings

The function,
fcn_DebugTools_compareDirectoryListings
compares a source and destination directory to check if files are located
in destination directory that match the source directory.

```Matlab

FORMAT:

     flags_wasMatched = fcn_DebugTools_compareDirectoryListings(directoryListing_source, sourceRootString, destinationRootString, (FlagMatchingType=...), (TypeExtension=...), (FID=...))

     The older positional form, fcn_DebugTools_compareDirectoryListings(directoryListing_source,
     sourceRootString, destinationRootString, (flag_matchingType), (typeExtension), (fid)),
     still works. Giving one input both ways stops with the error
     DebugTools:compareDirectoryListings:bothForms.

INPUTS:

     directoryListing_source: a structure array that is the output of a
     "dir" command. A typical output can be generated using:
     directory_filelist = dir(fullfile(cd,'**','*.*'));

     sourceRootString: a string that lists the root of the
     directoryListing_source, e.g. the bottom directory of the source
     above which the content organization should be mirrored in the
     destination directory

     destinationRootString: a string that lists the root of the
     directoryListing_source, e.g. the bottom directory of the source
     above which the content organization should be mirrored in the
     destination directory

     (OPTIONAL INPUTS)

     flag_matchingType: a flag that sets the type of matching. Values
     include:

          1: matches same type to same type (e.g., if the listings are
          files in the source, matches to files in the destination. If
          the listings are folders in the source, looks for folders in
          the destination.

          2: fileToFolder - matches files in the source to folders in the
          destination

          3: folderToFile - matches folders in the source to files in the
          destination

     typeExtension: the file type extension to add or omit, if
     fileToFolder or folderToFile is set. Default is to use '.m'

     fid: the fileID where to print. Default is 0, to NOT print results to
     the console. If set to -1, skips any input checking or debugging, no
     prints will be generated, and sets up code to maximize speed.

OUTPUTS:

     flags_wasMatched: a flag vector of Nx1 where N is the number of
     listings in the source directory. The flag is set to 1 if the
     listing in the source was found in the destination, and set to 0 if
     not found.

```

Here is an example implementation:

```Matlab
% Set strings that list where the "root" potions of the source and
% destination directories are located
sourceRootString      = fullfile(cd,'Data','Example_compareDirectoryListings','SourceDirectory');
destinationRootString = fullfile(cd,'Data','Example_compareDirectoryListings','DestinationDirectory');


% Create a directory filelist by querying the "Functions" folder for all .m
% files
directoryListing_source = dir(fullfile(sourceRootString,'**','TestFolder*.m'));

% Call the function fcn_DebugTools_compareDirectoryListings
flag_matchingType = 1; % Same to same
flags_wasMatched = fcn_DebugTools_compareDirectoryListings(directoryListing_source, sourceRootString, destinationRootString, (flag_matchingType), (fid));

assert(isequal(flags_wasMatched,[1 1 0]'));
```

<a href="#debugtools">Back to top</a>

***

### Search a fileList for a queryString

The function fcn_DebugTools_directoryStringQuery moved to RepoCensus, a private IVSG repo (2026-12-23). A call here stops with an error that says what to use instead: fcn_RepoCensus_directoryStringQuery, with the same inputs, or MATLAB's own functions, which give the same answer, one true or false per file:

```Matlab
fileList = dir(fullfile(cd,'Functions','*.m'));
queryString = 'REVISION HISTORY';
flagsFound = arrayfun(@(f) contains(fileread(fullfile(f.folder,f.name)), queryString), fileList);
```

<a href="#debugtools">Back to top</a>

***

### Touching a file

The function: fcn_DebugTools_fileTouch works like the "touch" command in
UNIX: if the file does not exist, it is created (empty); if it exists, its
date is set to now and its contents are left alone. The first output is
true when this worked.

```Matlab
fileName = fullfile(tempdir,'DebugTools_touchExample.txt');
flagSuccessful = fcn_DebugTools_fileTouch(fileName);
fprintf(1,'Exit flag: %d, file exists now: %d\n', flagSuccessful, isfile(fileName));
```

Produces the following result:

```Matlab
Exit flag: 1, file exists now: 1
```

<a href="#debugtools">Back to top</a>

***

### Replacing a string in every file of a folder

The function fcn_DebugTools_replaceStringInDirectory moved to RepoCensus, a private IVSG repo (2026-12-23). A call here stops with an error, changes no file, and says what to use instead: fcn_RepoCensus_replaceStringInDirectory, which only lists what it would change until DoReplace=true is added, or MATLAB's own functions, one file at a time (R2022a or newer):

```Matlab
writelines(replace(readlines(fileName), oldString, newString), fileName);
```

<a href="#debugtools">Back to top</a>

***

### Finding an unused file name for a test case

The function: fcn_DebugTools_filenameForTestCase gives the next file name,
in a folder, that does not overwrite an existing file: the prefix, a count
(4 digits by default) and an extension ('.mat' by default). Useful to save
the data of a failing case for debugging. The output is the full path.

```Matlab
FORMAT:

     [fileName, flagSuccessful] = fcn_DebugTools_filenameForTestCase(directoryToCheck, filePrefixString, (NdigitsInCount=...), (FileExtensionString=...), (FID=...))
```

The options may also be given as 'Name',value pairs, or in the older
positional form, fcn_DebugTools_filenameForTestCase(directoryToCheck,
filePrefixString, 4, '.mat', -1). Giving one both ways stops with the error
DebugTools:filenameForTestCase:bothForms. FID=1 prints the name found;
FID=-1 is fast mode (no input checks, no prints).

```Matlab
directoryToCheck = fullfile(tempdir,'DebugTools_testCaseExample');
if ~isfolder(directoryToCheck)
    mkdir(directoryToCheck);
end
fileName = fcn_DebugTools_filenameForTestCase(directoryToCheck, 'ExampleData_Case9', NdigitsInCount=4, FileExtensionString='.mat');
[~, nameOnly, extension] = fileparts(fileName);
fprintf(1,'First free name: %s%s\n', nameOnly, extension);

% Save something under that name, then ask again
save(fileName, 'directoryToCheck');
fileName = fcn_DebugTools_filenameForTestCase(directoryToCheck, 'ExampleData_Case9', NdigitsInCount=4, FileExtensionString='.mat');
[~, nameOnly, extension] = fileparts(fileName);
fprintf(1,'Next free name:  %s%s\n', nameOnly, extension);
```

Produces the following result (in an empty folder):

```Matlab
First free name: ExampleData_Case90001.mat
Next free name:  ExampleData_Case90002.mat
```

<a href="#debugtools">Back to top</a>

***

## Functions for Input Checking

### Checking inputs to functions

**Not for new code.** New functions should check their inputs with MATLAB's own tools, which are much faster: an `arguments` block, and functions such as `mustBeNumeric` or `validateattributes`. fcn_DebugTools_checkInputsToFunctions keeps working, unchanged, for the code that already calls it.

The function: fcn_DebugTools_checkInputsToFunctions checks to see if an input meets specified requirements. It is a VERY powerful tool that is commonly used at the top of most codes in the IVSG toolset. For example, the following code checks to see if the input has 2 columns, and 5 or less rows. If it does, it gives no error:

```Matlab
%% Check that an input has 2 columns, 
% Maximum length is 5 or less
Twocolumn_of_integers_test = [4 1; 3 9; 2 7];
fcn_DebugTools_checkInputsToFunctions(Twocolumn_of_integers_test, '2column_of_integers',[5 4]);
```

In releases after DebugTools_2026_12_08b, the optional inputs can also be given by name. The call above is the same as:

```Matlab
fcn_DebugTools_checkInputsToFunctions(Twocolumn_of_integers_test, '2column_of_integers', RequiredLength=[5 4]);
```

The FORMAT is:

```Matlab
fcn_DebugTools_checkInputsToFunctions(variable, variableTypeString, ...
    (RequiredLength=requiredLength), (LikeStructure=templateStructure), (FigNum=figNum))
```

* `RequiredLength`: the number of rows N, or [A B]: A rows or more if B > A, A rows or fewer if B < A, exactly A rows if B = A.
* `LikeStructure`: for the `'likestructure'` type, the template structure whose fields the variable must have.
* `FigNum`: -1 skips the checks of the function's own inputs (the check asked for still runs).

The older form, with the row count or the template as the 3rd input and figNum as the 4th, still works. Giving the same input both ways is an error.

**NaN values:** every column type (`'1column_of_numbers'`, `'2or3column_of_numbers'`, `'2orMorecolumn_of_numbers'`, ...) refuses NaN, except the `_of_mixed` form. Where NaN is expected (NaN rows that separate pieces of a path, "no value" cells in a table), use for example `'1column_of_mixed'`. The error names the first row holding a NaN and the type text to use:

```Matlab
fcn_DebugTools_checkInputsToFunctions([1; NaN; 3], '1column_of_numbers');  % error: row 2 holds a NaN; use '1column_of_mixed'
fcn_DebugTools_checkInputsToFunctions([1; NaN; 3], '1column_of_mixed');    % passes
```

**Misspelled type texts:** a part of the type text that no rule reads is ignored, so it checks less than it seems to (`'1columns_of_numbers'`, with an extra "s", checks no column count). The function warns once per such text (warning `DebugTools:checkInputsToFunctions:unknownTypePart`, not in fast mode), naming the part it could not read.

This function is quite flexible. To see all options, run the script file. An output option is also available that lists all possible inputs. To see these, run the following code (the two inputs `[], ''` are needed in releases after DebugTools_2026_12_08b; any call with an output returns the list):

```Matlab
options = fcn_DebugTools_checkInputsToFunctions([], '');
fprintf(1,'Here are a listing of all active input checking options: \n');
for ith_option = 1:length(options)
    fprintf('\t"%s"\n',options(ith_option).name)
    fprintf('\t\t%s\n',options(ith_option).description)    
end
```

and it returns:

```Matlab
Here are a listing of all active input checking options: 
 "Mcolumn_of..."
  checks that the input type is K x M of ...
 "NorMcolumn..."
  checks that the input type is of minimum K x N to maximum K x M of ...
 "NorMorecolumn..."
  checks that the input type is of minimum K x N or maximum K x inf of ...
 "positive_..."
  checks that the input type is positive ...
 "strictlypositive_..."
  checks that the input type is strictlypositive ...
 "squarematrix_..."
  checks that the input has the same number of rows and columns ...
 "_of_numbers..."
  checks that the input type is numeric (uses isnumeric). With a column count (e.g. 1column_of_numbers) it also REFUSES NaN: use _of_mixed where NaN is expected...
 "_of_integers..."
  checks that the input type is of_integers...
 "_of_mixed..."
  checks that the input type is numeric but can include NaN (gaps, separators, 'no value' cells), e.g. 1column_of_mixed. Every other column type refuses NaN..
 "_of_chars..."
  checks that the input type is a char type (uses ischar)
 "_of_strings..."
  checks that the input type is a string type (uses isstring)
 "_of_char_strings..."
  checks that the input type is either a char or a string type (uses isstring and ischar)
 "DoesFileExist..."
  checks that the input type is an existing file
 "DoesDirectoryExist..."
  checks that the input type is an existing directory
 "likestructure..."
  checks that the input structure has same fields as a template structure, even if out of order
 "polytopes..."
  checks that the input type is a polytope type, e.g. a structure with fields: vertices, xv, yv, distances, mean, area, max_radius.
 "mixedset..."
  checks that the input type is a structure matching a given template..
 "1column_of_numbers"
  checks that the input type is N x 1. Optional input: an integer forcing the value of N, giving an error if the input variable does not have length N.
 "positive_1column_of_numbers"
  checks that the input type is N x 1 and is a strictly positive number. Optional input: an integer forcing the value of N, giving an error if the input variable does not have length N.
 "2column_of_numbers"
  checks that the input type is N x 2 and is a number. Optional input: an integer forcing the value of N, giving an error if the input variable does not have length N. Another optional input is a rwo vector [A B] where, if B is greater than A, then the vector must be A or longer. If B is less than A, then the vector must be A or shorter. If B = A, then the vector must be length A, and no shorter or greater.
 "4column_of_numbers"
  checks that the input type is N x 4 and is a number. Optional input: an integer forcing the value of N, giving an error if the input variable does not have length N. Another optional input is a rwo vector [A B] where, if B is greater than A, then the vector must be A or longer. If B is less than A, then the vector must be A or shorter. If B = A, then the vector must be length A, and no shorter or greater.
 "2or3column_of_numbers"
  checks that the input type is N x 2 or N x 3 and is a number. Optional input: an integer forcing the value of N, giving an error if the input variable does not have length N. Another optional input is a rwo vector [A B] where, if B is greater than A, then the vector must be A or longer. If B is less than A, then the vector must be A or shorter. If B = A, then the vector must be length A, and no shorter or greater.
 "2column_of_integers"
  checks that the input type is N x 2 and is an integer. Optional input: an integer forcing the value of N, giving an error if the input variable does not have length N. Another optional input is a rwo vector [A B] where, if B is greater than A, then the vector must be A or longer. If B is less than A, then the vector must be A or shorter. If B = A, then the vector must be length A, and no shorter or greater.
 "station"
  Path library type: checks that the station type is N x 1 and is a number.
 "stations"
  Path library type: checks that the station type is N x 1 and is a number, with N >= 2.
 "path"
  Path library type: checks that the path type is N x 2 with N>=2
 "path2or3D"
  Path library type: checks that the path type is N x 2 or N x 3, with N>=2
 "elevated_path"
  Path library type: checks that the elevated path type is N x 3 with N>=2
 "paths"
  Path library type: checks that the path type is N x 2 with N>=3
 "traversal (DEPRECATED)"
  Path library type: checks if a structure with X, Y, and Station, and that each has an N x 1 vector within all of same length. Further, the Station field must be strictly increasing.
 "traversals (DEPRECATED)"
  Path library type: checks if a structure containing a subfield that is a cell array of traveral{i}, e.g. "data.traversal{3}", with each traversal also meeting traversal requirements.
```

This listing is a copy of the function's own list; a test case (TEST 20038 in the function's test script) checks that every type the function lists appears here.

<a href="#debugtools">Back to top</a>

***

### Checking that MATLAB is new enough

The function fcn_DebugTools_checkMATLABRelease checks whether the MATLAB that is running is new enough for your code. You give the oldest release your code works on; that release, or any newer one, passes. By default it only returns true or false and prints nothing, so your code decides what to say. Asked to, it warns, or stops with an error, saying which release is needed and which one is running. The detailed levels also list the features of your code that are missing from the release running.

A real example: names longer than 63 characters (variables, functions, global flags) need R2025a or newer. MathWorks' page for `namelengthmax` says: "R2025a: Maximum MATLAB identifier length increased to 2048".

```Matlab
% True or false, nothing printed
isNewEnough = fcn_DebugTools_checkMATLABRelease('R2025a');

% A one-line warning when too old ('simpleError' stops the code instead)
fcn_DebugTools_checkMATLABRelease('R2025a', 'Report', 'simpleWarning');

% A warning of several lines that lists the features missing from the
% release running ('detailedError' stops the code instead). Each feature
% may give the release it first appeared in; only the missing ones are
% listed. A feature with no release is always listed.
fcn_DebugTools_checkMATLABRelease('R2025a', 'Report', 'detailedWarning', ...
    'BlockingFeatures', {'names longer than 63 characters', 'R2025a'; 'dictionary', 'R2022b'});
```

**Tested on R2019a, R2024b and R2025b.** It is written to run on releases older than R2019a too, but has not been run on one.

On R2024b, the last call warns:

```
This code needs MATLAB R2025a or newer, but MATLAB R2024b is running.
These features of the code are not in R2024b:
  - names longer than 63 characters (from R2025a)
Please use a newer MATLAB, or ask the code's owner for a version that works on R2024b.
```

Two things to know:

* The function is written in old MATLAB only, so that it can run on the old releases it reports on. Your file must be too: MATLAB reads a whole script or function file before running any of it, so a file with newer syntax anywhere in it (an `arguments` block, `Name=Value` calls, double-quoted text) stops on an old MATLAB before it reaches this check. Call it early, from a file in old syntax, with `'Name',value` pairs as above.
* The release can be written 'R2025a' or '2025a', in either case. A badly written release, an unknown Report level, or a detailed level with no BlockingFeatures stops with an error on every release, so a mistake shows up on your own computer, not only on an old one.

<a href="#debugtools">Back to top</a>

***

### Checking if strings partially match

The function: fcn_DebugTools_doStringsMatch checks to see a string entry, usually from a prompt to a human user, matches or partially matches a given set of inputs, for example if "y" matches "Yes". This function can also handle cases where the user must select from a set of choices (a through d, for example) and confirms that one and only one of those choices was selected:

```Matlab
%% simple string comparisons, student answer is part of correct answer so returns true, ignoring case
student_answer = 'A';
correct_answers = 'abc';
result = fcn_DebugTools_doStringsMatch(student_answer,correct_answers);
assert(result);

%% simple string comparisons, student answer is part of correct answer so true, checking to produce false result if student repeats (FALSE)
student_answer = 'aa';
correct_answers = 'abc';
result = fcn_DebugTools_doStringsMatch(student_answer,correct_answers);
assert(result==false);
```

<a href="#debugtools">Back to top</a>

***

### Extracting a numeric value embedded in a string

The function fcn_DebugTools_extractNumberFromStringCell takes a char type in a cell, and finds the first number within that is numeric, and then returns the string for this number. It is robust in that weird entries also work, such as '-0004.2'. This function is particularly useful to parse human-input numbers.

```Matlab
%% Decimal number, negative, in cell array with leading zeros and text
result = fcn_DebugTools_extractNumberFromStringCell({'My number is -0000.4'});
assert(isequal(result,{'-0.4'}));
```

<a href="#debugtools">Back to top</a>

***

### Parsing a comma separated string into cells

The function fcn_DebugTools_parseStringIntoCells parses a string containing comma-separated elements, parsing out the elements into cells.

```Matlab
%% Demonstrate fcn_DebugTools_parseStringIntoCells
% Choose a very Complex input
inputString = 'This,isatest,of';
result = fcn_DebugTools_parseStringIntoCells(inputString);
assert(isequal(result,[{'This'},{'isatest'},{'of'}]));
```

<a href="#debugtools">Back to top</a>

***

### Converting a mixed input cell array into comma separated string

The function fcn_DebugTools_parseStringIntoCells parses a string containing comma-separated elements, parsing out the elements into cells.

```Matlab
%% Demonstrate fcn_DebugTools_convertVariableToCellString
% Multiple mixed character, numeric in cell array ending in string with commas
result = fcn_DebugTools_convertVariableToCellString([{'D'},{2},'abc , 123']);
assert(isequal(result,{'D, 2, abc , 123'}));
```

<a href="#debugtools">Back to top</a>

***

### Query user to select index range

The function

fcn_DebugTools_queryNumberRange

queries the user to select a number based on a flag vector, and
optionally can confirm the selection is valid if user selects a number
range that overlaps indicies where a flag value is equal to 1

```Matlab
FORMAT:

     [flag_keepGoing, startingIndex, endingIndex] = fcn_DebugTools_queryNumberRange(flags_toCheck, (QueryEndString=...), (FlagConfirmOverwrite=...), (DirectoryFilelist=...), (FID=...))

     The older positional form, fcn_DebugTools_queryNumberRange(flags_toCheck,
     (queryEndString), (flag_confirmOverwrite), (directory_filelist), (fid)), still
     works. Giving one input both ways stops with the error
     DebugTools:queryNumberRange:bothForms.

INPUTS:

     flags_toCheck: a list of flags, either 1 or 0, that indicate that
     the number is either "done" (value = 1) or "not done" (value = 0).
     The query defaults to the first "not done" value (the first 0).
     Then, based on the user's entry, the query defaults to
     subsequent-to-start last "not done" or 0 value in flags_toCheck. For
     example, if flags_toCheck = [1 1 0 0 0 1 1 0 0 1], then the default start
     index will be 3 as this is the first index in flags_toCheck where a
     0 appears. If the user however selects a starting index of 6, then
     the prompt will give a default ending index of 9, as this is the
     last 0 value to appear after the 6 index.

     (OPTIONAL INPUTS)

     queryEndString: a string that appears at the end of the number query
     given at each prompt, filled in as the XXX in the form:
     "What is the starting numberXXXXX?". For example, if some enters:
     " of the file(s) to parse", then the prompt will be:
     "What is the starting number of the files to parse?". Default is
     empty.

     flag_confirmOverwrite: set to 1 to force the user to confirm
     "overwrite" if the user selects a number range such that it overlaps
     with one of the indicies where flags_toCheck is 1. Or, set to 0 to
     skip this checking.  Default is 1

     directory_filelist: a structure array that is the output of a
     "dir" command. This is used to show which files corresponding to
     flags_toCheck will be overwritten. A typical output can be generated
     using: directory_filelist =
     dir(fullfile(cd,'**','*.*'));

     fid: the fileID where to print. Default is 0, to NOT print results to
     the console. If set to -1, skips any input checking or debugging, no
     prints will be generated, and sets up code to maximize speed.

OUTPUTS:

     flag_keepGoing: outputs a 1 if user accepts, 0 otherwise

     startingIndex: the user-selected first index

     endingIndex: the user-selected first index
```

And here is an example usage:

```Matlab
rng(1);

% Create a directory filelist by querying the "Functions" folder for all .m
% files
directory_filelist = dir(fullfile(cd,'Functions','**','*.m'));

dirNames = {directory_filelist.name}';
dirScripts = contains(dirNames,'script');
celldirScripts = mat2cell(dirScripts,ones(1,length(dirNames)));
dirScriptYesNo = fcn_DebugTools_convertBinaryToYesNoStrings(dirScripts);

cellArrayHeaders = {'m-filename                                                         ', 'Script flag?   ', 'Script?   '};
cellArrayValues = [dirNames, celldirScripts, dirScriptYesNo];

% Print to screen
fcn_DebugTools_printNumeredDirectoryList(directory_filelist, cellArrayHeaders, cellArrayValues, ([]), (fid))


% Set up call to function
flags_toCheck = dirScripts;
queryEndString = ' function to change to script';
flag_confirmOverwrite = 1;
fid = 1;
[flag_keepGoing, startingIndex, endingIndex] = fcn_DebugTools_queryNumberRange(flags_toCheck, (queryEndString), (flag_confirmOverwrite), (directory_filelist), (fid));

assert(flag_keepGoing==1 || flag_keepGoing==0);
assert(startingIndex>0 && startingIndex<=length(flags_toCheck));
assert(endingIndex>=startingIndex && endingIndex<=length(flags_toCheck));
```

Scripted answers: every question (the S/E/P/A/Q choice, the starting and
ending numbers, and the Y/N overwrite check) is asked with
fcn_DebugTools_getTypedInput (see "Asking for typed input" below), so a
test can list the answers in order, for example
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','s|4|p') to start at 4 and
proceed. When the range covers a "done" index and the overwrite check is
on, a 'y' or 'n' follows ('s|6|p|y').

<a href="#debugtools">Back to top</a>

***

### Break column of data by NaN values using fcn_DebugTools_breakArrayByNans

The function

fcn_DebugTools_breakArrayByNans

breaks an Nx1 column of data into cell arrays using NaN values as separators

```Matlab
fcn_DebugTools_breakArrayByNans   

breaks data separated by nan into subdata organized into cell arrays. For
example, 
   test_data = [2; 3; 4; nan; 6; 7];
   indicies_cell_array = fcn_DebugTools_breakArrayByNans(test_data);
% Returns:
   indicies_cell_array{1} = [1; 2; 3];
   indicies_cell_array{2} = [5; 6];

FORMAT:

      indicies_cell_array = fcn_DebugTools_breakArrayByNans(input_array, (FigNum=...))

      The older positional form, fcn_DebugTools_breakArrayByNans(input_array,
      (figNum)), still works. Giving FigNum both ways stops with the error
      DebugTools:breakArrayByNans:bothForms.

INPUTS:

      input_array: an Nx1 matrix where some rows contain NaN values

     (OPTIONAL INPUTS)

     fig_num: a figure number to plot results. If set to -1, skips any
     input checking or debugging, no figures will be generated, and sets
     up code to maximize speed.

OUTPUTS:

      indicies_cell_array: a cell array of indicies, one array for each
      section of the matrix that is separated by NaN values

```

And here is an example usage:

```Matlab
test_data = [2; 3; 4; nan; 6; 7];
indicies_cell_array = fcn_DebugTools_breakArrayByNans(test_data, (fig_num));

% Check variable types
assert(iscell(indicies_cell_array))

% Check variable sizes
assert(size(indicies_cell_array,1)==1);
assert(size(indicies_cell_array,2)==2);

% Check variable values
assert(isequal(indicies_cell_array{1},[1; 2; 3]));
assert(isequal(indicies_cell_array{2},[5; 6]));

```

<a href="#debugtools">Back to top</a>

***

## Functions for Output Formatting

### Converting numbers to human friendly strings

The function: fcn_DebugTools_number2string.m prints a "pretty" version of a string, e.g avoiding weirdly odd numbers of decimal places or strangely formatted printing.

```Matlab
%% Basic case - example
stringNumber = fcn_DebugTools_number2string(2.333333333); % Empty result
assert(isequal(stringNumber,'2.33'));
fprintf(1,'%s\n',stringNumber);
```

Its one option, FigNum, may be given as FigNum=-1 (fast mode: no input
checks), as 'FigNum',-1, or in the older positional form,
fcn_DebugTools_number2string(2.333333333, -1). Giving it both ways stops
with the error DebugTools:number2string:bothForms.

Produces the following result:

```Matlab
2.33
```

<a href="#debugtools">Back to top</a>

***

### Appending arbitrary values to a string

The function: fcn_DebugTools_addStringToEnd.m appends a number, cell string, or string to the end of a string, producing a string.

```Matlab
input_string = 'test';
value_to_add = 2;
output_string = fcn_DebugTools_addStringToEnd(input_string,value_to_add);
assert(isequal(output_string,'test 2'));
```

When value_to_add is a cell array, Index=... picks which cell to add:

```Matlab
outputString = fcn_DebugTools_addStringToEnd('Speed is', {'slow','fast'}, Index=2);
assert(isequal(outputString,'Speed is fast'));
```

Index and FigNum may be given as Name=Value (Index=2), as 'Index',2, or in
the older positional form, fcn_DebugTools_addStringToEnd('Speed is',
{'slow','fast'}, 2). Giving one both ways stops with the error
DebugTools:addStringToEnd:bothForms.

Produces the following result:

```Matlab
test 2
```

<a href="#debugtools">Back to top</a>

***

### Converting flags into yes and no strings

The function: fcn_DebugTools_convertBinaryToYesNoStrings
Converts Nx1 of scalar 1 or 0 vectors into Nx1 cell arrays containing
'yes' or 'no' corresponding to the 1's or 0's respectively

```Matlab
FORMAT:

     cellArrrayYesNo = fcn_DebugTools_convertBinaryToYesNoStrings(flags_binary, (FID=...))

     The older positional form, fcn_DebugTools_convertBinaryToYesNoStrings(flags_binary,
     (fid)), still works. Giving FID both ways stops with the error
     DebugTools:convertBinaryToYesNoStrings:bothForms.

INPUTS:

     flags_binary: a column array, [N x 1], of 1's or 0's

     (OPTIONAL INPUTS)

     fid: the fileID where to print. Default is 0, to NOT print results to
     the console. If set to -1, skips any input checking or debugging, no
     prints will be generated, and sets up code to maximize speed.

OUTPUTS:

     cellArrrayYesNo: a cell array of N rows, 1 column, of 'yes' or 'no'
     strings
```

An example output is as follows:

```Matlab
flags_binary = [0; 1; 0];
cellArrrayYesNo = fcn_DebugTools_convertBinaryToYesNoStrings(flags_binary);

assert(isequal(cellArrrayYesNo,{'no';'yes';'no'}))
```

<a href="#debugtools">Back to top</a>

***

### Printing results to fixed length strings

The function: fcn_DebugTools_debugPrintStringToNCharacters converts strings into fixed-length forms, so that they print cleanly. For example, the following 2 basic examples:

```Matlab
% BASIC example 1 - string is too long
test_string = 'This is a really, really, really long string but we only want the first 10 characters';
fixed_length_string = fcn_DebugTools_debugPrintStringToNCharacters(test_string,10);
fprintf(1,'The string: %s\nwas converted to: "%s"\n',test_string,fixed_length_string);

% BASIC example 2 - string is too short
test_string = 'Tiny string but should be 40 chars';
fixed_length_string = fcn_DebugTools_debugPrintStringToNCharacters(test_string,40);
fprintf(1,'The string: %s\nwas converted to: "%s"\n',test_string,fixed_length_string);
```

Produces the following output:

```Matlab
The string: This is a really, really, really long string but we only want the first 10 characters
was converted to: "This is a "
The string: Tiny string but should be 40 chars
was converted to: "Tiny string but should be 40 chars      "
```

<a href="#debugtools">Back to top</a>

***

### Printing matrices to fixed length columns

The function: fcn_DebugTools_debugPrintTableToNCharacters, given a matrix of data, prints the data in user-specified width to the workspace.

```Matlab
%% Fill in test data
Npoints = 10;
point_IDs = (1:Npoints)';
intersection_points = rand(Npoints,2);
s_coordinates_in_traversal_1 = rand(Npoints,1);
s_coordinates_in_traversal_2 = 1000*rand(Npoints,1);
table_data = [point_IDs, intersection_points, s_coordinates_in_traversal_1, s_coordinates_in_traversal_2];

%% Basic test case - constant column widths
header_strings = [{'Data ID'}, {'Location X'},{'Location Y'},{'s-coord 1'},{'s-coord 2'}];
formatter_strings = [{'%.0d'},{'%.12f'},{'%.12f'},{'%.12f'},{'%.12f'}];
N_chars = 15; % All columns have same number of characters
fcn_DebugTools_debugPrintTableToNCharacters(table_data, header_strings, formatter_strings,N_chars);


%% Advanced test case - variable column widths
header_strings = [{'Data ID'}, {'Location X'},{'Location Y'},{'s-coord 1'},{'s-coord 2'}]; % Headers for each column
formatter_strings = [{'%.0d'},{'%.12f'},{'%.12f'},{'%.12f'},{'%.12f'}]; % How should each column be printed?
N_chars = [4, 15, 15, 5, 5]; % Specify spaces for each column
fcn_DebugTools_debugPrintTableToNCharacters(table_data, header_strings, formatter_strings,N_chars);
```

Produces the following output:

```Matlab
Data ID         Location X      Location Y      s-coord 1       s-coord 2       
1               0.083497561789  0.466512012381  0.872812993043  231.09536311113 
2               0.279828920000  0.498104487123  0.938002006920  527.43396277663 
3               0.447007309335  0.487430654415  0.139689278548  724.99196135723 
4               0.587571263995  0.229468774748  0.393900144851  607.41579114493 
5               0.877634138415  0.085552232409  0.980562829715  588.36644579525 
6               0.469100520229  0.067383313609  0.644794025985  433.43484003305 
7               0.437418475702  0.888390934805  0.896409779454  244.17289350702 
8               0.746184939975  0.233167685670  0.482230405437  428.96035377800 
9               0.467910465808  0.861595759984  0.014093075189  10.177455521777 
10              0.860827351058  0.711735093008  0.622880344435  608.82144904436 


Data Location X      Location Y      s-coo s-coo 
1    0.083497561789  0.466512012381  0.872 231.0 
2    0.279828920000  0.498104487123  0.938 527.4 
3    0.447007309335  0.487430654415  0.139 724.9 
4    0.587571263995  0.229468774748  0.393 607.4 
5    0.877634138415  0.085552232409  0.980 588.3 
6    0.469100520229  0.067383313609  0.644 433.4 
7    0.437418475702  0.888390934805  0.896 244.1 
8    0.746184939975  0.233167685670  0.482 428.9 
9    0.467910465808  0.861595759984  0.014 10.17 
10   0.860827351058  0.711735093008  0.622 608.8 
```

<a href="#debugtools">Back to top</a>

***

### Printing directory listings alongside flags and data

fcn_DebugTools_printNumeredDirectoryList
prints a directory file list alongside lists of flags and details.

```Matlab

FORMAT:

     fcn_DebugTools_printNumeredDirectoryList(directory_filelist, cellArrayHeaders, cellArrayValues, (DirectoryRoot=...), (FID=...))

     The older positional form, fcn_DebugTools_printNumeredDirectoryList(directory_filelist,
     cellArrayHeaders, cellArrayValues, (directoryRoot), (fid)), still works. Giving
     one input both ways stops with the error
     DebugTools:printNumeredDirectoryList:bothForms.

INPUTS:

     directory_filelist: a structure array that is the output of a
     "dir" command. A typical output can be generated using:
     directory_filelist = dir(fullfile(cd,'**','*.*'));

     cellArrayHeaders: a [Nx1] cell array of strings representing the
     headers. Note: the printing width of each column is inhereted by the
     length of each string.

     cellArrayValues: a cell array of the contents to be printed

     (OPTIONAL INPUTS)

     directoryRoot: a string representing the root of the directory
     listing. By default, this is empty. However, in some folder
     printings, the listing is intended for relative and not absolute
     folder locations. By entering a string for the "root" of the
     directory listing, the folders are printed in "relative to root"
     format which makes printing more simple.

     fid: -1 is fast mode: nothing is printed and no input is checked.
     With any other value, and with none, the list is printed to the
     console (it is not printed to a file).

OUTPUTS:

     (printing to console)

```

An example output is as follows:

```Matlab
rng(1);

% Create a directory filelist by querying the "Functions" folder for all .m
% files
directory_filelist = dir(fullfile(cd,'Functions','**','*.m'));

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
fcn_DebugTools_printNumeredDirectoryList(directory_filelist, cellArrayHeaders, cellArrayValues, ([]), (fid))
```

Produces the following output:

```Matlab

  m-filename                                                          bytes     big file?    Some yes or no   Some float    
Folder: D:\GitHubRepos\IVSG\Errata\Tutorials\DebugTools\Functions:
 1 class_DebugFlags.m                                                  7999      1            yes              4.5043e+05    
 2 fcn_DebugTools_addStringToEnd.m                                     4157      1            yes              3.1993e-06    
 3 fcn_DebugTools_addSubdirectoriesToPath.m                            4420      1            yes              3.2176e-06    
 4 fcn_DebugTools_checkInputsToFunctions.m                             33103     1            yes              3.9968e+05    
 5 fcn_DebugTools_confirmTimeToProcessDirectory.m                      7250      1            yes              5.2864e-12    
 6 fcn_DebugTools_convertBinaryToYesNoStrings.m                        5068      1            yes              3.2290e-05    
 7 fcn_DebugTools_convertVariableToCellString.m                        4804      1            yes              3.5981e-13    
 8 fcn_DebugTools_countBytesInDirectoryListing.m                       8954      1            yes              4.8157e-08    
 9 fcn_DebugTools_cprintf.m                                            30654     1            yes              7.2560e+08    
 10 fcn_DebugTools_debugPrintStringToNCharacters.m                      3916      1            yes              8.2165e-16    
 11 fcn_DebugTools_debugPrintTableToNCharacters.m                       5190      1            yes              1.1011e-06    
 12 fcn_DebugTools_doStringsMatch.m                                     5335      1            yes              0.3559        
 13 fcn_DebugTools_extractNumberFromStringCell.m                        8371      1            yes              3.5291e-16    
 14 fcn_DebugTools_installDependencies.m                                15752     1            yes              340.8413      
 15 fcn_DebugTools_listDirectoryContents.m                              8955      1            yes              1.7809e-22    
 16 fcn_DebugTools_makeDirectory.m                                      7135      1            yes              66.6470       
 17 fcn_DebugTools_number2string.m                                      4449      1            yes              7.5700e+03    
 18 fcn_DebugTools_parseStringIntoCells.m                               5510      1            yes              1.1136e-13    
 19 fcn_DebugTools_printDirectoryListing.m                              8152      1            yes              1.9731e-06    
 20 fcn_DebugTools_printNumeredDirectoryList.m                          8904      1            yes              1.7377e+05    
 21 fcn_DebugTools_sortDirectoryListingByTime.m                         6900      1            yes              0.0014        
 22 script_test_all_functions.m                                         5976      1            yes              2.5714e-19    
 23 script_test_class_DebugFlags.m                                      2855      1            yes              0.8006        
 24 script_test_fcn_DebugTools_addStringToEnd.m                         1058      1            yes              467.7462      
 25 script_test_fcn_DebugTools_addSubdirectoriesToPath.m                1278      1            yes              3.7871        
 26 script_test_fcn_DebugTools_checkInputsToFunctions.m                 47550     1            yes              1.9317e+04    
 27 script_test_fcn_DebugTools_confirmTimeToProcessDirectory.m          1340      1            yes              1.4396e+03    
 28 script_test_fcn_DebugTools_convertBinaryToYesNoStrings.m            658       0            no               3.8633e+11    
 29 script_test_fcn_DebugTools_convertVariableToCellString.m            1345      1            yes              5.3961e-12    
 30 script_test_fcn_DebugTools_countBytesInDirectoryListing.m           2545      1            yes              1.2007e-18    
 31 script_test_fcn_DebugTools_cprintf.m                                8027      1            yes              1.4230e+07    
 32 script_test_fcn_DebugTools_debugPrintStringToNCharacters.m          4388      1            yes              2.1994e-04    
 33 script_test_fcn_DebugTools_debugPrintTableToNCharacters.m           1953      1            yes              6.8495e-13    
 34 script_test_fcn_DebugTools_doStringsMatch.m                         3538      1            yes              7.0015e+10    
 35 script_test_fcn_DebugTools_extractNumberFromStringCell.m            3605      1            yes              5.8218e-06    
 36 script_test_fcn_DebugTools_installDependencies.m                    5804      1            yes              3.0643e+08    
 37 script_test_fcn_DebugTools_listDirectoryContents.m                  4969      1            yes              4.0625e+03    
 38 script_test_fcn_DebugTools_makeDirectory.m                          933       0            no               2.7887e+14    
 39 script_test_fcn_DebugTools_number2string.m                          2866      1            yes              539.0431      
 40 script_test_fcn_DebugTools_parseStringIntoCells.m                   1017      1            yes              2.1547e+06    
 41 script_test_fcn_DebugTools_printDirectoryListing.m                  1286      1            yes              5.7327e-07    
 42 script_test_fcn_DebugTools_printNumeredDirectoryList.m              2664      1            yes              8.3490e-07    
 43 script_test_fcn_DebugTools_sortDirectoryListingByTime.m             786       0            no               3.6398e+15    
```

<a href="#debugtools">Back to top</a>

***

### Printing in color

The function: fcn_DebugTools_cprintf prints text in color, bold or
underlined in the Command Window. It works like fprintf, with a style
first: a color name ('Red', 'Blue', 'Keywords', ...), '*' in front for
bold, '-' in front for underlined, or an RGB color. It wraps Yair Altman's
cprintf. Unlike most DebugTools functions, it has no -1 fast mode: a last
input of -1 is printed as a value.

```Matlab
fcn_DebugTools_cprintf('Red', 'This line is red.\n');
fcn_DebugTools_cprintf('*Blue', 'Bold blue, with a value: %d\n', 42);
fcn_DebugTools_cprintf('-Green', 'Underlined green.\n');
fcn_DebugTools_cprintf([1 0.5 0], 'Orange, given as an RGB color.\n');
```

Produces the four lines, each in its own style (the colors show in the
MATLAB desktop, not in plain text):

```Matlab
This line is red.
Bold blue, with a value: 42
Underlined green.
Orange, given as an RGB color.
```

Called with no inputs, fcn_DebugTools_cprintf shows a demo of its styles.

Without the MATLAB desktop (matlab -batch, a terminal, a compiled app),
colors cannot be shown, so the text is printed plainly with fprintf. All
of it goes to the normal output, in order, so a line made of several
colored pieces (a menu row, for example) reads correctly in a saved log
(in releases after DebugTools_2026_12_08c).

<a href="#debugtools">Back to top</a>

***

### Wrapping long text

The function: fcn_DebugTools_wrapLongText breaks text into lines no longer
than wrapLength, at the last space before that length. A word longer than
the line is cut, with '...' at the break.

```Matlab
originalText = 'This sentence is far too long to fit in a narrow column, so it gets wrapped.';
wrappedText = fcn_DebugTools_wrapLongText(originalText, 20);
fprintf(1, wrappedText);
fprintf(1, '\n');
```

Produces the following result:

```Matlab
This sentence is 
far too long to fit 
in a narrow column, 
so it gets wrapped.
```

<a href="#debugtools">Back to top</a>

***

### Printing a time in seconds as a readable string

The function: fcn_DebugTools_printTimeStringFromSeconds turns a number of
seconds into seconds, minutes, hours or days, whichever reads best, with
one decimal place.

```Matlab
for totalTimeInSeconds = [12.34, 754, 9000, 300000]
    timeString = fcn_DebugTools_printTimeStringFromSeconds(totalTimeInSeconds);
    fprintf(1,'%9.2f seconds is: %s\n', totalTimeInSeconds, timeString);
end
```

Produces the following result:

```Matlab
    12.34 seconds is: 12.3 seconds
   754.00 seconds is: 12.6 minutes
  9000.00 seconds is: 2.5 hours
300000.00 seconds is: 3.5 days
```

<a href="#debugtools">Back to top</a>

***

### Converting a time into a file-name string

The function: fcn_DebugTools_time2String turns a datetime (by default, now)
into the form YYYYMMDD_HHmmSS, which sorts by time and is safe in file
names.

```Matlab
timeString = fcn_DebugTools_time2String(datetime(2026,12,6,1,45,30));
fprintf(1,'%s\n', timeString);
```

Produces the following result:

```Matlab
20261206_014530
```

<a href="#debugtools">Back to top</a>

***

### Reading a plot format string

The function: fcn_DebugTools_extractPlotFormatFromString reads a MATLAB
plot format string such as 'r--' and returns a structure with its
LineStyle, Color (as RGB) and Marker, ready for set() or plot().

```Matlab
plotFormat = fcn_DebugTools_extractPlotFormatFromString('r--');
disp(plotFormat);
```

Produces the following result:

```Matlab
    LineStyle: '--'
        Color: [1 0 0]
```

A marker is read too: 'r--o' also gives Marker: 'o', and 'r-o' is a solid
line with circles. (Fixed 2026-12-07: before, every marker came back as
'.'.)

Any other character stops with an error that names it: 'r--q' gives
"The format string 'r--q' has characters that are not a MATLAB color,
line style or marker: 'q'." (error identifier
DebugTools:extractPlotFormatFromString:unknownCharacters). Before
2026-12-08 such strings passed silently.

<a href="#debugtools">Back to top</a>

***

### Stacking a cell array of matrices into one matrix

The function: fcn_DebugTools_stackCellArrayIntoMatrix stacks a column of
cells, each a matrix with the same number of columns, into one matrix, with
a row of NaN after each. The NaN rows let plot() draw each piece as a
separate line, and the result can be stacked onto other matrices the same
way.

```Matlab
cellArrayToStack = {[1 2; 3 4]; [5 6]};   % a column of cells
stackedMatrix = fcn_DebugTools_stackCellArrayIntoMatrix(cellArrayToStack);
disp(stackedMatrix);
```

Produces the following result:

```Matlab
     1     2
     3     4
   NaN   NaN
     5     6
   NaN   NaN
```

fcn_DebugTools_breakArrayByNans does the reverse.

<a href="#debugtools">Back to top</a>

***

## Functions for Internet and GitHub

### Checking for a ping reply

The function: fcn_DebugTools_isOnlineByPing sends one ping with the
operating system's own ping command and says whether a real reply came
back. It uses the right command on Windows, macOS and Linux, and on Windows
counts only a reply with "TTL=" (Windows ping can report success for
"Destination host unreachable"). Its inputs are Name=Value.

```Matlab
FORMAT:

     [isOnline, pingCommand, pingOutput] = fcn_DebugTools_isOnlineByPing(Address=..., TimeoutMs=..., FigNum=...)
```

```Matlab
[isOnline, pingCommand] = fcn_DebugTools_isOnlineByPing();
fprintf(1,'Online: %d   (command used: %s)\n', isOnline, pingCommand);

% Any address, and a shorter wait:
isOnline = fcn_DebugTools_isOnlineByPing(Address='1.1.1.1', TimeoutMs=500);
fprintf(1,'1.1.1.1 answers: %d\n', isOnline);
```

Produces the following result (on Windows, when online):

```Matlab
Online: 1   (command used: ping -n 1 -w 1000 8.8.8.8)
1.1.1.1 answers: 1
```

<a href="#debugtools">Back to top</a>

***

### Checking whether this computer is online

The function: fcn_DebugTools_isThisComputerOnline returns true if this
computer can reach the internet. It tries a secure web read, then a plain
(http) web read, then one ping (fcn_DebugTools_isOnlineByPing), and stops
at the first that works. The second output says what each check found and
how long it took, so a wrong answer can be traced. The installer uses the
same checks to decide whether to go to GitHub.

```Matlab
FORMAT:

     [isOnline, probeResults] = fcn_DebugTools_isThisComputerOnline((url), (timeout), (figNum))
```

```Matlab
[isOnline, probeResults] = fcn_DebugTools_isThisComputerOnline();
fprintf(1,'Online: %d, decided by: %s\n', isOnline, probeResults.DecidedBy);
```

Produces the following result (when online):

```Matlab
Online: 1, decided by: WebreadSecure
```

<a href="#debugtools">Back to top</a>

***

### Watching the internet connection

The function: fcn_DebugTools_monitorInternetConnection runs the online
check again and again and prints one line per check, with OFFLINE lines in
red. Left running while settings are changed one at a time (Wi-Fi, cable,
VPN, OneDrive), it shows which change fools the online check. With no
inputs it runs until STOP is clicked in its small window (or a key is
pressed in it, or Ctrl+C). Its inputs are Name=Value: URL, TimeoutMs,
PauseSeconds, MaxChecks, ShowCtrlCHint, FigNum (a plot of the results).
Called from inside another program (a menu, a quiz), where Ctrl+C would
end that program too, give ShowCtrlCHint=false: the stop advice then leaves
out "Ctrl+C also works."

```Matlab
% Three checks, one second apart, then stop by itself
results = fcn_DebugTools_monitorInternetConnection(MaxChecks=3, PauseSeconds=1);
```

Produces the following result (when online; the times will differ):

```Matlab
Checking the internet connection 3 times, every 1.0 s.
Each line: time, result, the check that decided, then what each check found
(1 online, 0 offline, - not run). Java is shown but never decides.
[01:47:26] check    1: ONLINE  (decided by WebreadSecure; Java 1, https 1, http -, ping -)
[01:47:27] check    2: ONLINE  (decided by WebreadSecure; Java 1, https 1, http -, ping -)
[01:47:28] check    3: ONLINE  (decided by WebreadSecure; Java 1, https 1, http -, ping -)
Stopped after 3 checks: 3 online, 0 offline.
```

<a href="#debugtools">Back to top</a>

***

### Finding the newest release of a GitHub repo

The function: fcn_DebugTools_findLatestGitHubRelease returns the newest
release of a GitHub repo. It reads the tag from the repo's releases web
page, which does not use up GitHub's limit of 60 API requests per hour;
only if that fails does it ask the API. Callers should use only the
tag_name field.

```Matlab
latestRelease = fcn_DebugTools_findLatestGitHubRelease('ivsg-psu', 'Errata_Tutorials_DebugTools');
fprintf(1,'Newest DebugTools release: %s (found by: %s)\n', latestRelease.tag_name, latestRelease.Source);
```

Produces the following result (on 2026-12-06):

```Matlab
Newest DebugTools release: DebugTools_2026_12_05 (found by: redirect)
```

<a href="#debugtools">Back to top</a>

***

### Counting the GitHub requests left this hour

The function: fcn_DebugTools_queryGitHubRateLimit asks GitHub how many API
requests are left this hour for this network address, and when the count
starts again. Every computer behind the same router (a whole classroom)
shares 60 per hour. Asking does not use one up. With no network it returns
NaN and never errors. The installer checks this before going to GitHub.

```Matlab
[remaining, resetTime, limit] = fcn_DebugTools_queryGitHubRateLimit();
fprintf(1,'%d of %d GitHub API requests left; the count starts again at %s\n', ...
    remaining, limit, string(resetTime));
```

Produces a result like:

```Matlab
60 of 60 GitHub API requests left; the count starts again at 06-Dec-2026 02:47:30
```

<a href="#debugtools">Back to top</a>

***

### Asking a time server for the time

The function: fcn_DebugTools_timeQueryNTPserver asks an internet time
server (NTP) for the time, in UTC. This does not depend on the computer's
own clock. Offline, it returns NaN.

```Matlab
FORMAT:

     UTCdatetime = fcn_DebugTools_timeQueryNTPserver(server, (Port=...), (TimeoutSecs=...), (FigNum=...))
```

Port (default 123), TimeoutSecs (default 3) and FigNum may also be given as
'Name',value pairs, or in the older positional form,
fcn_DebugTools_timeQueryNTPserver('pool.ntp.org', 123, 3). Giving one both
ways stops with the error DebugTools:timeQueryNTPserver:bothForms.

```Matlab
UTCdatetime = fcn_DebugTools_timeQueryNTPserver('pool.ntp.org');
fprintf(1,'Time from the NTP server (UTC): %s\n', string(UTCdatetime));
```

Produces a result like:

```Matlab
Time from the NTP server (UTC): 06-Dec-2026 06:47:30
```

<a href="#debugtools">Back to top</a>

***

## Functions for Menus, Grading and Hashing

### Running a menu of questions

The function: fcn_DebugTools_menuManageSelections runs a text menu in the
Command Window. Each element of the structure array "selections" is one
menu line; the user types its menu character to answer it or run it. It
waits for typed input, unless a test gives it its answers in advance (see
"Scripted answers" below).

```Matlab
FORMAT:

     [answers, timelog, screens, flagsScreenCleared] = fcn_DebugTools_menuManageSelections(selections, (FID=...), (ClearScreen=...))

     The older positional form, fcn_DebugTools_menuManageSelections(selections, (fid)),
     still works. Giving FID both ways stops with the error
     DebugTools:menuManageSelections:bothForms.
```

The outputs: answers holds one answer per line of selections; timelog the
time the answers were started, then one time after each menu choice; and
screens every screen the menu showed, each as a column of its lines in
plain text, exactly as they read on screen (without the colors). A test
checks the menu's layout with screens: it works the same in the MATLAB
desktop and under matlab -batch, where printed colored text cannot always
be read back. flagsScreenCleared says, for each screen, whether the Command
Window was cleared before it (with scripted answers, whether it would have
been).

ClearScreen sets when the Command Window is cleared:

* "afterFirst" (the default): not before the menu's first screen, so what a
  demo printed while it started (the installs, the path clean-up) can still
  be read above the menu; then before every later screen.
* "always": before every screen, the first included.
* "never": not at all; each screen prints below the last.

The fields of each element of selections, as used in the test script:

* MenuChar: the character typed to pick this line ('1', '2', ... for
  questions; letters such as 's' or 'q' for actions).
* Text: the text shown in the menu. The test script also gives each line
  a short tag, ProblemTagString; the menu does not read it, so the field
  name is the caller's own choice.
* AnswerDefault: what is shown before an answer is given.
* AnswerType, AnswerTypeOptions, AnswerConversionFunction,
  AnswerPrintFormat: how a typed answer is checked, converted (for example
  with 'str2double') and printed.
* FunctionMore, FunctionMoreInputs: what runs when the user asks for more
  about a line.
* FunctionSubmission, FunctionSubmissionOptions: the code run when the line
  is picked (text, or a cell array of lines of code).
* isAllowableMenuOption: false shows the line as inactive, and it cannot
  be picked. Once the first question has an answer, every line is allowed.
* FunctionPreMenu (optional): code run before the menu is shown.
* The first element may also hold AssignmentString, the name under which
  answers are saved.
* IsSubmit (optional): true on the line that submits. Picking it while a
  numbered question has no answer asks "Do you really want to submit
  this?". If selections has no IsSubmit field, the line typed as 's' is the
  submit line. A menu with the field but no line marked true, such as a
  menu of demos whose 's' means "start over", never asks.
* IsDefaultWhenDone (optional): true on the line that pressing Enter picks
  once every numbered question has an answer (for a menu of demos, 'q').
  If no line is marked, the IsSubmit line is used, or else 's'.
* MenuHeader, BreakBefore, BreakWrap (optional): header lines and question
  breaks, below.

Code strings (FunctionPreMenu, FunctionSubmission, FunctionMore) run inside
the menu, where the answers so far have two names with the same value:
answers, and responses. Older code that says answers{1} keeps working;
responses is a name that does not read as personal data. If one string
changes both, answers wins. Any field names a caller adds to selections,
and any variables its code strings make (the test script's grade line uses
submissionCodeString for the first answer), are the caller's own choice:
the menu does not read them. They are tags for problems and answers, not
personal data.

```Matlab
% A grade line: the same as fcn_DebugTools_gradeAnswers(selections,answers)
selections(5).FunctionSubmission = {
    'overallScore = fcn_DebugTools_gradeAnswers(selections,responses);';
    'fprintf(1,''Your score: %%.2f\\n'',overallScore);'};
```

Header lines and question breaks: three optional fields add text to a menu
without changing its questions. They are not menu lines, so answers{k}
still belongs to selections(k) and grading is unchanged; a menu without
them prints as before.

* MenuHeader (read from the first element only): lines printed between the
  calling script's name and the table. Text is one paragraph; a cell array
  is one line per entry ('' is a blank line). Long lines wrap to the
  table's width.
* BreakBefore (on the question the break comes before): true leaves a blank
  gap, which groups questions; text, or a cell array of lines printed in
  order, adds instructions about the questions above, the questions below,
  or both.
* BreakWrap (on the same question): 'question' (the default) wraps the
  break inside the question column; 'full' wraps it across the whole table.

```Matlab
selections(1).MenuHeader = {'Week 2 Quiz: kinematics review', ...
    'Answer every numbered question, then pick g to grade and s to submit.'};
selections(2).BreakBefore = true;     % a blank gap only
selections(4).BreakBefore = { ...
    'For the above questions, students are encouraged to use scratch paper to record their methods and intermediate steps', ...
    '', ...
    'For the following questions, assume a vehicle of length 2 meters and width of 1 meter:'};
selections(4).BreakWrap = 'question'; % or 'full'
selections(6).BreakBefore = true;     % sets the g, s, q lines apart
```

With BreakWrap = 'question' (as printed by the function; the first line is
the name of the script that opened the menu):

```
script_Week02_Quiz
Week 2 Quiz: kinematics review
Answer every numbered question, then pick g to grade and s to submit.

Selection  #  Question:                                           More Help?  Answer
-->        1  ) What is your Canvas number?                       Yes         -missing-

           2  ) A car travels 100 m in 5 s at a constant speed.   Yes         -missing-
                What is its speed, in m/s?
           3  ) From that speed, the car brakes at 4 m/s^2. How   Yes         -missing-
                far does it travel before it stops, in m?

              For the above questions, students are encouraged
              to use scratch paper to record their methods and
              intermediate steps

              For the following questions, assume a vehicle of
              length 2 meters and width of 1 meter:

           4  ) What area of the ground does the vehicle cover,   Yes         -missing-
                in m^2?
           5  ) How long is the diagonal of that area, in m?      Yes         -missing-
                Give 2 decimals.

           g  (G)rade this assignment.                                        -unsubmitted-
           s  (S)ubmit this assignment.                                       -unsubmitted-
           q  (Q)uit this menu.
What option do you want to choose? [default = 1]:
```

With BreakWrap = 'full', only the break changes:

```
           3  ) From that speed, the car brakes at 4 m/s^2. How   Yes         -missing-
                far does it travel before it stops, in m?

For the above questions, students are encouraged to use scratch paper to record their methods
and intermediate steps

For the following questions, assume a vehicle of length 2 meters and width of 1 meter:

           4  ) What area of the ground does the vehicle cover,   Yes         -missing-
                in m^2?
```

On screen, header and break text are blue. As in a question's Text, '\n'
typed in header or break text starts a new line. Any other text, '%' and
'\' included, prints as typed.

Scripted answers: to run a menu with no person (a test, or matlab -batch),
list its answers first, separated by '|', and clear the list afterwards:

```Matlab
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','1|7|q');  % pick 1, answer 7, quit
answers = fcn_DebugTools_menuManageSelections(selections);
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');
```

Each prompt takes the next answer, including the prompts of a menu opened
by one of the menu's own lines; an empty answer ('1||q') is the same as
pressing Enter. While the list is set, the screen is not cleared, pause
does not wait, and answers are neither loaded from nor saved to the Data
folder. Running out of answers stops with an error, and so does matlab
-batch with no list set, instead of waiting.

A full working example, with questions, a submit line and a quit line, is
in script_test_fcn_DebugTools_menuManageSelections; every case there runs
with scripted answers.

<a href="#debugtools">Back to top</a>

***

### Asking for typed input

The function: fcn_DebugTools_getTypedInput is the one place DebugTools
functions ask a person to type an answer. It works like MATLAB's
input(promptText,'s'), with one addition: a test can answer in place of
the person, from the same scripted list that
fcn_DebugTools_menuManageSelections reads (MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES,
answers separated by '|'). So a menu and the questions it leads to can be
answered from one list.

```Matlab
FORMAT:

     userText = fcn_DebugTools_getTypedInput(promptText, CallerName=..., FID=...)
```

* CallerName (optional): a short name used in the error identifiers, usually
  the calling function's name. Default 'getTypedInput'.
* FID (optional): where a scripted answer is printed. Default 1 (the
  Command Window); -1 is fast mode (no checks, no prints).
* The options may also be written 'CallerName','myScript', and in any case
  (callername=...). The older positional form,
  fcn_DebugTools_getTypedInput(promptText, callerName, fid), still works.
  Giving one input both ways stops with the error
  DebugTools:getTypedInput:bothForms.

* List set: the next answer is taken, printed after the prompt as a person
  would see it, and removed from the list. An empty answer ('y||n') is the
  same as pressing Enter.
* List not set: a person types, as with input(). Under matlab -batch,
  where nobody can type, it stops at once with the error
  DebugTools:<callerName>:needsPerson instead of waiting.
* List used up: the error DebugTools:<callerName>:outOfResponses.

```Matlab
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','y');
answer = fcn_DebugTools_getTypedInput('Continue? Y/N [N]:', CallerName='myScript');
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');
```

Produces the following result (answer is 'y'):

```Matlab
Continue? Y/N [N]:y   (scripted answer)
```

fcn_DebugTools_confirmTimeToProcessDirectory,
fcn_DebugTools_queryNumberRange, fcn_DebugTools_replaceStringInDirectory
and fcn_DebugTools_imagesAddLabelsInteractive all ask through it. See
script_test_fcn_DebugTools_getTypedInput.

<a href="#debugtools">Back to top</a>

***

### Copying selected items between structure arrays

The function: fcn_DebugTools_copyStructureSelections appends chosen
elements of one structure array to the end of another. The elements may be
a range, a number picked from that range, and in random order.

```Matlab
FORMAT:

     toStructureAfterCopy = fcn_DebugTools_copyStructureSelections(toStructure, fromStructure, (RangeToPickFrom=...), (NumToPick=...), (FlagRandomizeSelections=...), (FigNum=...))
```

The options may also be given as 'Name',value pairs, or in the older
positional form, fcn_DebugTools_copyStructureSelections(toStructure,
fromStructure, 2:4, 2, true). Giving one both ways stops with the error
DebugTools:copyStructureSelections:bothForms.

```Matlab
fromStructure = struct('Name', {'a','b','c','d'});
toStructure = struct('Name', {'start'});

% Copy items 2 to 4, in order
toStructureAfterCopy = fcn_DebugTools_copyStructureSelections(toStructure, fromStructure, RangeToPickFrom=2:4);
fprintf(1,'In order:   %s\n', strjoin({toStructureAfterCopy.Name}, ' '));

% Copy 2 of items 2 to 4, picked at random
rng(1);
toStructureAfterCopy = fcn_DebugTools_copyStructureSelections(toStructure, fromStructure, RangeToPickFrom=2:4, NumToPick=2, FlagRandomizeSelections=true);
fprintf(1,'Random two: %s\n', strjoin({toStructureAfterCopy.Name}, ' '));
```

Produces the following result:

```Matlab
In order:   start b c d
Random two: start c b
```

<a href="#debugtools">Back to top</a>

***

### Grading answers

The function: fcn_DebugTools_gradeAnswers grades a list of answers against
the correct answers stored in the same "selections" structure the menu
uses. Only the elements whose MenuChar is a number ('1', '2', ...) are
graded. Each has four grading fields:

* AnswerGradingCorrect: the correct answer.
* AnswerGradingPoints: the points it is worth.
* AnswerGradingType: 'not empty' (any answer), 'exact match', 'contains
  word' (the answer contains the correct word), or 'within range'.
* AnswerGradingOptions: {'IgnoreCase'} for 'contains word', or {[low high]}
  for 'within range'; {[]} otherwise.

The grader reads only these fields, MenuChar, and Text (for its printout).
Any other fields, and the
names of the caller's own variables, are the caller's choice: tags for
problems and answers, not personal data.

```Matlab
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
```

Produces the following result (the last answer, 7, is outside 2 to 5):

```Matlab
Score: 0.67   points earned: [0 1 1 0]   possible: [0 1 1 1]
```

Notes on the grading types: 'exact match' ignores case ('b' matches 'B');
'contains word' counts case unless the option is {'IgnoreCase'}; 'within
range' includes both ends. An unknown type, or 'within range' with no
range, gives a warning and 0 points.

A third input, fid, prints each problem with its correct and given answer,
then the totals: 1 prints to the console, or give a file's fid. With no
fid nothing is printed; -1 is fast mode (no checks, no printing).

The test script, script_test_fcn_DebugTools_gradeAnswers, also shows how
to make the grade code a student enters in Canvas, and runs a quiz
through the menu with scripted answers, so it needs no person at the
keyboard.

<a href="#debugtools">Back to top</a>

***

### Scrambling strings with a seed

The function: fcn_DebugTools_hashStrings scrambles a string with the MD5
hash of a seed string (an exclusive-or, byte by byte), and returns the
result as hexadecimal text, two characters per input character. The same
seed and string always give the same result, and the seed is needed to
undo it. The test script uses it to turn an assignment name and a score
into a code a student pastes into Canvas. With a 3rd input of 1 the result
is given as characters instead of hexadecimal.

```Matlab
outHashes = fcn_DebugTools_hashStrings('Week01_Quiz01', '9000000001.00');
fprintf(1,'%s\n', outHashes);
```

Produces the following result:

```Matlab
5A0407040706080506531A5454
```

<a href="#debugtools">Back to top</a>

***

### MD5 hashes of strings

The function: fcn_DebugTools_md5ForStrings returns the MD5 hash of each
string given, as 32 lowercase hexadecimal characters.

```Matlab
outHashes = fcn_DebugTools_md5ForStrings({"a","b","test"});
fprintf(1,'%s\n', outHashes);
```

Produces the following result:

```Matlab
0cc175b9c0f1b6a831c399e269772661
92eb5ffee6ae2fec3ad71c777531578f
098f6bcd4621d373cade4e832627b4f6
```

<a href="#debugtools">Back to top</a>

***

### A random seed for this computer and user

The function: fcn_DebugTools_seedFromThisComputerAndUser makes a whole
number from this computer's name and the user's name. Used with rng(), it
gives each student, on their own computer, their own random numbers, the
same every time they run the code.

```Matlab
seed = fcn_DebugTools_seedFromThisComputerAndUser();
rng(seed);   % random numbers now depend on who runs this, and where
fprintf(1,'Same seed twice: %d\n', isequal(seed, fcn_DebugTools_seedFromThisComputerAndUser()));
```

Produces the following result:

```Matlab
Same seed twice: 1
```

<a href="#debugtools">Back to top</a>

***

## Functions for Images

### Converting images to JPG

The function: fcn_DebugTools_imagesConvertToJPG reads every image in a
folder that MATLAB's imread can read (JPG, PNG, GIF, TIFF, BMP, ...),
resizes it, and saves it as a JPG in another folder, made if needed.
Transparent areas become white. Other files are skipped.

```Matlab
FORMAT:

     fcn_DebugTools_imagesConvertToJPG(sourceDirectory, destinationDirectory, imageSize, (FigNum=...))

     The older positional form, fcn_DebugTools_imagesConvertToJPG(sourceDirectory,
     destinationDirectory, imageSize, (figNum)), still works. Giving FigNum both
     ways stops with the error DebugTools:imagesConvertToJPG:bothForms.
```

```Matlab
sourceDirectory      = fullfile(tempdir,'DebugTools_imagesSource');
destinationDirectory = fullfile(tempdir,'DebugTools_imagesJPG');
if ~isfolder(sourceDirectory)
    mkdir(sourceDirectory);
end
imwrite(uint8(255*rand(100,150,3)), fullfile(sourceDirectory,'example.png'));

fcn_DebugTools_imagesConvertToJPG(sourceDirectory, destinationDirectory, [64 64]);

convertedFiles = dir(fullfile(destinationDirectory,'*.jpg'));
info = imfinfo(fullfile(destinationDirectory, convertedFiles(1).name));
fprintf(1,'%s is %d by %d pixels\n', convertedFiles(1).name, info.Height, info.Width);
```

Produces the following result:

```Matlab
example.jpg is 64 by 64 pixels
```

<a href="#debugtools">Back to top</a>

***

### Labeling images by hand

The function: fcn_DebugTools_imagesAddLabelsInteractive goes through each
image in a folder (not its subfolders; unreadable files are skipped) and
asks the user to describe it. Earlier
labels can be given as starting values; pressing Enter keeps the earlier
description. Each description is asked with fcn_DebugTools_getTypedInput
(see "Asking for typed input" below), so a test can give one description
per image, for example
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','a red car|a dry road');
while that list is set, the figure is made hidden and the Command Window
is not cleared.

```Matlab
FORMAT:

     labels = fcn_DebugTools_imagesAddLabelsInteractive(sourceDirectory, oldLabels, (FigNum=...))

     The older positional form, fcn_DebugTools_imagesAddLabelsInteractive(sourceDirectory,
     oldLabels, (figNum)), still works. Giving FigNum both ways stops with the
     error DebugTools:imagesAddLabelsInteractive:bothForms.
```

The output, labels, is a cell array with one row per image: {filename,
image, description, isVehicle}. See
script_test_fcn_DebugTools_imagesAddLabelsInteractive.

<a href="#debugtools">Back to top</a>

***

## Functions for Testing and Releases

### Checking a repo before a release

The function: fcn_DebugTools_testRepoForRelease checks a repo before a
release. Run it from the repo's root folder, with the repo's short name
(its name between underscores). It checks the folders and files a repo must
have; that each function has its test script; that each function holds the
required text (REVISION HISTORY, TO-DO, the debug flags) and none of the
forbidden commands (clc, clear all); warns about old names such as fig_num
and about the repo's dependencies.json; and then runs every test script.
It takes a long time on a large repo.

```Matlab
fcn_DebugTools_testRepoForRelease('_DebugTools_');
```

The dependencies.json warnings compare the list with the code in the
Functions folder, the main demo and DemoScripts. Comments are skipped. A
listed library counts as used when the code calls one of its fcn_ functions
or uses one of its classes; the class names come from the library's
installed copy in Utilities. The main demo's bootstrap block and its section
"Check if repo is ready for release" are left out.

It also warns when the main demo's REVISION HISTORY still holds the full
notes of a past release: an entry dated on or before the last release, with
more than 6 lines below its date line. The last entry is never reported,
since it may be the release in progress. Cut the full notes into the
README's release notes, and leave a short summary. The date of the last
release comes from GitHub or, with no internet, from the README's release
notes. A README with no release notes gives a warning too.

The last thing printed is the count of test sections that ran, passed and
did not pass, then PASSED, or FAILED with the names of the sections that did
not pass:

```
TEST RESULTS: 2 test sections run, 1 passed, 1 did not pass. FAILED. These did not pass:
	script_test_fcn_Tiny_one/BadSection
```

The check runs each section (each part that starts with %%) with its own
variables. A section that uses a variable made in an earlier section
therefore fails here with "Unrecognized function or variable", even when
the whole script runs without an error. To fix it, set the variable again
inside the section that uses it. If most sections use it, set it once above
the first %% title of the script instead: MATLAB runs that part before
every section. (The script's own first line must then start with one %,
not two.)

A failed test section does not stop the check with an error. To get both
lists of warnings as cell arrays, and MATLAB's test results, call the
function with outputs; an automatic run can then stop on a failure:

```Matlab
[dependencyWarnings, historyWarnings, testResults] = fcn_DebugTools_testRepoForRelease('_DebugTools_');
assert(~isempty(testResults) && all([testResults.Passed]));
```

<a href="#debugtools">Back to top</a>

***

### Naming the current code section

The function: fcn_DebugTools_currentSectionName returns the title of the
code section (the text after %%) where the cursor is, in the file open in
MATLAB's Editor. Without an
Editor (for example under matlab -batch) it returns '' and does not error.

```Matlab
%% Load the data
sectionName = fcn_DebugTools_currentSectionName();
fprintf(1,'Section name: "%s"\n', sectionName);
```

Run section by section in the Editor, this prints Section name: "Load the
data". Run without an Editor, it prints Section name: "".

<a href="#debugtools">Back to top</a>

***

### Checking a folder is safe for private output

The function: fcn_DebugTools_checkPrivateFolder is a guard line for any
script that writes private output (grades, rosters, access codes, student
work). Before the first write, it asks git itself, rather than trusting a
guess, that the folder is safe: git ignores it, nothing in it is already
tracked (a tracked file is committed even in an ignored folder), and the
repo's CLAUDE.md lists it under "## Never open". The folder need not exist
yet. A folder outside any git repository is safe, since git cannot commit
it. Without git on the path the folder is reported as not safe: "cannot
verify" never counts as safe.

```Matlab
FORMAT:

     [isSafe, problems] = fcn_DebugTools_checkPrivateFolder(folderPath, (FigNum=figNum))
```

Called with no outputs, it stops the script with the error
DebugTools:checkPrivateFolder:notSafe when the folder is not safe:

```Matlab
outputFolder = fullfile(pwd, 'PrivateOutput');
fcn_DebugTools_checkPrivateFolder(outputFolder);   % stops here if not safe
% ... write the private files ...
```

With outputs, it returns the result and a plain-language line per
problem; FigNum (any value but -1) prints them. Run in this repo, on its
Utilities folder, which git ignores but CLAUDE.md does not list:

```Matlab
[isSafe, problems] = fcn_DebugTools_checkPrivateFolder(fullfile(pwd,'Utilities'), FigNum=1);
```

Produces the following result:

```Matlab
Private folder check: C:\...\DebugTools\Utilities -> safe=0
  problem: Utilities (or a folder above it) is not listed under "## Never open" in CLAUDE.md: add a line for it.
```

See script_test_fcn_DebugTools_checkPrivateFolder.

<a href="#debugtools">Back to top</a>

***

<!-- USAGE EXAMPLES -->
## Usage
<!-- Use this space to show useful examples of how a project can be used.
Additional screenshots, code examples and demos work well in this space. You may
also link to more resources. -->

<a href="#debugtools">Back to top</a>

<!-- LICENSE -->
## License

Distributed under the MIT License. See `LICENSE` for more information.

<a href="#debugtools">Back to top</a>

## Major release versions

This code is still in development (alpha testing).
The 2026-12-24 release includes the following changes, asked for by the Templates project and decided by Sean Brennan (2026-12-24). The work was done by Claude (Anthropic's AI assistant), with Sean Brennan. Existing calls still work:

* In fcn_DebugTools_testRepoForRelease
  * New: the last thing printed is the count of test sections that ran, passed and did not pass, then PASSED, or FAILED with the names of the sections that did not pass. Before, a failure was printed only where it happened, and the check ended as if all tests had passed
  * New optional third output, testResults: MATLAB's test results, so that an automatic run can stop on a failure. A failed test section still does not stop the check with an error
  * A repo may now see FAILED for sections that always failed unnoticed: the check gives each section its own variables, so a section that uses a variable from an earlier section fails, though the whole script runs. DebugTools has 158 such sections of 1153 itself; every one of its test scripts passes when run whole
* fcn_DebugTools_checkMATLABRelease is now tested on R2019a and R2024b as well as R2025b. No change to its code
* Tests: new test cases for the count, with a failed section, with none failed, and with no test scripts

The 2026-12-23c release includes the following changes, decided by Sean Brennan (2026-12-12): tools that search or change folders do not belong in a public repo. The work was done by Claude (Anthropic's AI assistant), with Sean Brennan. **Calls of three functions now stop with an error:**

* fcn_DebugTools_listDirectoryContents, fcn_DebugTools_directoryStringQuery and fcn_DebugTools_replaceStringInDirectory moved to RepoCensus, a private IVSG repo
  * A call stops with an error that names the RepoCensus function and gives a replacement in MATLAB's own functions, for users with no access to RepoCensus. The replacements were compared with the old functions and gave the same results
  * An old copy of script_test_all_functions.m calls two of them: run fcn_DebugTools_testRepoForRelease instead
* fcn_DebugTools_testRepoForRelease, fcn_DebugTools_countBytesInDirectoryListing and script_test_all_functions work as before; they no longer need the three
* The demo menu has three demos less, so the numbers after them changed
* Tests: new test cases for the three errors, and for the release check's search for forbidden texts

The 2026-12-23b release includes the following changes, decided by Sean Brennan (2026-12-23) from a report on which functions other repos use. The work was done by Claude (Anthropic's AI assistant), with Sean Brennan:

* In fcn_DebugTools_printNumeredDirectoryList, fcn_DebugTools_printDirectoryListing and fcn_DebugTools_debugPrintTableToNCharacters
  * Fixed bug where fast mode (FID=-1) still printed. It now prints nothing, as in the other functions. Every other call prints as before
* In fcn_DebugTools_installDependencies
  * Marked "not for new code": use fcn_DebugTools_autoInstallRepos. The function works as before
* New section in this README, "Using MATLAB's own functions instead": replacements for the most-used DebugTools calls, each compared with the real function
* Tests: new fast-mode test cases for the three printing functions

The 2026-12-23 release includes the following changes, asked for by Sean Brennan and by the VDClass and Templates projects (2026-12-12 to 2026-12-23). The work was done by Claude (Anthropic's AI assistant), with Sean Brennan. Existing calls still work:

* In fcn_DebugTools_autoInstallRepos
  * Fixed bug where a second repo's install stopped with "Unable to add directory" when another repo had just installed the same library release in the same MATLAB. Repos whose demo clears the global flags first, as the template's does, were not affected
  * What is installed is now read from the repo's own Utilities folder every time. The "already installed" quick exit is gone: it never happened, since nothing set its flag
  * The input flagForceInstalls is still accepted but no longer does anything. To install a repo again from scratch, delete its folder in Utilities first
* In fcn_DebugTools_testRepoForRelease (warnings only; nothing new stops the check)
  * New: warns when the main demo's revision history still holds the full notes of a past release (more than 6 lines below its date line), or when the README has no release notes. New optional second output, historyWarnings
  * New: warns when the code calls DebugTools but dependencies.json does not list DebugTools. Newer templates install DebugTools only when a repo lists something, so such a repo could fail on a student's computer
* CHANGED RULE for dependencies.json: a repo that calls DebugTools lists it like any other library (before, DebugTools was never listed)
* Tests: new test cases for each of these

The 2026-12-22 release includes the following changes, asked for by Sean Brennan and by the PlotRoad and VDCore projects (2026-12-12 to 2026-12-22). The work was done by Claude (Anthropic's AI assistant), with Sean Brennan. Existing calls still work:

* New: fcn_DebugTools_checkMATLABRelease
  * Checks whether the MATLAB that is running is new enough for your code. Returns true or false; asked to, it warns or stops with a message saying which release is needed, which one is running, and which features are missing
  * Tested on R2025b only so far, not yet on an older release
* In fcn_DebugTools_testRepoForRelease, the warnings about dependencies.json
  * Fixed bug where a function named only in a comment counted as a call
  * Fixed bug where a library used only through its classes (for example GPS(...) of GPSClass) was reported as never used
  * The demos in DemoScripts are now read too, so a library called only from a demo must be listed. A repo may see a new warning for this
  * New optional output, dependencyWarnings: the warnings as a cell array
* In fcn_DebugTools_menuManageSelections
  * The question "Do you really want to submit this?" now starts on its own line, after the warning that not all answers are filled out
* In fcn_DebugTools_checkInputsToFunctions
  * Marked "not for new code": new functions should use MATLAB's own checks. The function works as before
* Tests: new test cases for the two dependency fixes and the menu's line break

The 2026-12-14 release includes the following changes, asked for by the VertexSkeleton and RepoCensus projects and decided by Sean Brennan (2026-12-13 and 2026-12-14). The work was done by Claude (Anthropic's AI assistant), with Sean Brennan. Existing calls still work:

* In fcn_DebugTools_autoInstallRepos
  * Fixed bug where the installer stopped with "Invalid use of operator" when the repo's folder name has a hyphen in it. A plain `git clone` of an IVSG repo whose GitHub name has hyphens makes such a folder, so every fresh clone of those repos failed on its first run
* In fcn_DebugTools_installDependencies
  * The same fix, so it and the installer's internal copy stay the same
* In the test scripts
  * Took out commented-out code and notes copied from other libraries' tests, which named those libraries' functions. Two input-check cases for the traversal types now run on made-up data

The 2026-12-12b release includes the following change, decided by Sean Brennan (2026-12-12). The work was done by Claude (Anthropic's AI assistant), with Sean Brennan. No function changed what it does:

* Removed a reference document from the Documents folder that does not belong in this toolbox. No function used it

The 2026-12-12 release includes the following changes, asked for by the VDClass project and decided by Sean Brennan (2026-12-11 and 2026-12-12). The work was done by Claude (Anthropic's AI assistant), with Sean Brennan. Existing calls still work; what two functions do by default changed, as marked:

* In fcn_DebugTools_cleanPath
  * Fixed bug where another repo's folders stayed on the path if none of its functions had the same name as one of this repo's. Every folder of another repo now comes off, for that MATLAB session only, also when the repo was downloaded as a zip
  * Fixed bug where a library with a digit in its name (CarMesh3D), or a release name with an ending (2026_12_11_alpha), was not recognized as a library, so old copies of it stayed on the path
  * New option Report="none", "oneLine", "summary" or "everyFolder" sets how much is printed, with the same wording in every repo
  * CHANGED DEFAULT: nothing is printed unless Report is given (the folders removed were printed before). To see the clean-up in a demo, call fcn_DebugTools_cleanPath(Report="oneLine")
* In fcn_DebugTools_menuManageSelections
  * New option ClearScreen="afterFirst", "always" or "never" sets when the Command Window is cleared
  * CHANGED DEFAULT: the Command Window is no longer cleared before a menu's first screen, so what a demo printed before its menu can still be read. ClearScreen="always" gives the old behavior
  * New fourth output, flagsScreenCleared, for tests
* In fcn_DebugTools_checkInputsToFunctions
  * A type text with a part that no rule reads now gives a warning (DebugTools:checkInputsToFunctions:unknownTypePart) naming that part, for example the "s" in '1columns_of_numbers' (which checks no column count) or 'nonzero_' (which checks nothing). The part is still ignored, as before; the warning only says so. It is given once per type text in a MATLAB session, and never in fast mode (figNum -1). Fix the call by using the type text the warning suggests; the list of types is printed by fcn_DebugTools_checkInputsToFunctions([], '')
* Code Analyzer messages cleared in 6 functions and 1 test script, with no change to what they do (for example, fcn_DebugTools_timeQueryNTPserver names its Java classes in full instead of importing them mid-function)
* Tests: new test cases for the path clean-up (made-up repos, each report, both bugs), for ClearScreen and for the type-text warning

The 2026-12-11 release includes the following changes, asked for by the VDClass project and decided by Sean Brennan (2026-12-10). The work was done by Claude (Anthropic's AI assistant), with Sean Brennan. No input or output of any function changed, and the same inputs pass and fail as before:

* In fcn_DebugTools_checkInputsToFunctions
  * The NaN error now says how to fix it: it names the first row holding a NaN and the type text that allows NaN, for example "The withNaN input must have no NaN values, but row 2 holds one. If NaN is expected here (gaps, separators, 'no value' cells), use the '_of_mixed' form of this type: '1column_of_mixed'." A prefix such as positive_ is kept in the suggested text
  * The help text, the list of types and this README say plainly that every column type ('1column_of_numbers', '2orMorecolumn_of_numbers', ...) refuses NaN, except the '_of_mixed' form. This stays the rule (Sean Brennan, 2026-12-10)
  * This README's list of input types now matches the function's own list: it was missing NorMorecolumn, strictlypositive_, squarematrix_, _of_char_strings and likestructure, and gave a wrong description for '1column_of_numbers'
* Tests: new checkInputsToFunctions test cases for the NaN message, and one that checks every type the function lists appears in this README

The 2026-12-09 release includes the following changes, asked for by Sean Brennan (2026-12-08). Most of the work was done by Claude (Anthropic's AI assistant), with Sean Brennan. No input or output of any function changed:

* In fcn_DebugTools_cprintf
  * With no desktop (matlab -batch, a terminal, a deployed app), the text now prints plainly, in order, to the normal output. cprintf sent red and error-styled text to the error stream, so in a saved log those pieces could land out of place (for example a menu answer at the start of the next line). Colors were never shown there
  * A style that is neither text nor a number (for example a cell array) stops with the error DebugTools:cprintf:badStyle
* In fcn_DebugTools_checkInputsToFunctions: when the input checked is a value or an expression rather than a named variable, the error message says "The given input must ..." (the name was left blank: "The  input must ...")
* In fcn_DebugTools_isOnlineByPing: the check of OSName is skipped in fast mode (FigNum=-1), like every other input check
* Nine functions follow the IVSG function template (title line, input checks, plot section, template version line): autoInstallRepos, installDependencies, queryGitHubRateLimit, breakArrayByNans, cleanPath, cprintf, extractPlotFormatFromString, isOnlineByPing, readDependencyList. Every function in the toolbox now carries the template version line
* Help text that disagreed with the code: listDirectoryContents prints nothing by default (fid 0); debugPrintStringToNCharacters takes a char ('abc'), not a string ("abc"); this README's makeDirectory and sortDirectoryListingByTime sections now give their real default (print nothing)
* Tests: directoryStringQuery's first test checks known files; checkInputsToFunctions and cprintf have new test cases

The 2026-12-08c release includes the following changes, asked for by Sean Brennan (2026-12-08). Most of the work was done by Claude (Anthropic's AI assistant), with Sean Brennan. No existing call needs to change, except the call that lists the input types:

* In fcn_DebugTools_checkInputsToFunctions
  * Optional inputs by name: RequiredLength=... (a row count, N or [A B]), LikeStructure=... (the template for 'likestructure') and FigNum=... The old positional calls work as before: they were replayed against the previous copy in 35,904 cases, with no difference
  * About 2.7 times faster per check (86 to 32 µs), with the same checks and messages: the error stack is read only when an error is thrown, the type text is read with regexp, and the default flags are kept between calls
  * The list of input types needs two inputs now: fcn_DebugTools_checkInputsToFunctions([], ''). The call with no inputs stops with "Function requires 2 more input(s)"
  * Fixed: a row count given as the 3rd input was ignored when a 4th input followed
  * A misspelled option name (for example RequiredLenght=3) now stops with a message that says so

The 2026-12-08b release includes the following changes, asked for by Sean Brennan (2026-12-08). Most of the work was done by Claude (Anthropic's AI assistant), with Sean Brennan. No existing call needs to change:

* Name=Value options for 31 more functions. Each takes its optional inputs as Name=Value (FID=1), as 'Name',value pairs ('FID',1), in any case (fid=1), or by a short start of the name (F=1), as well as in the old positional form, so no existing call breaks. Giving one input both ways stops with a ...:bothForms error. Each test script has sections for every form, fast mode, and wrong calls
  * FigNum only: breakArrayByNans, convertVariableToCellString, currentSectionName, doStringsMatch, extractNumberFromStringCell, extractPlotFormatFromString, imagesAddLabelsInteractive, imagesConvertToJPG, parseStringIntoCells, seedFromThisComputerAndUser, stackCellArrayIntoMatrix
  * FID only: convertBinaryToYesNoStrings, debugPrintTableToNCharacters, fileTouch, makeDirectory, menuManageSelections, printTimeStringFromSeconds, sortDirectoryListingByTime, wrapLongText
  * More options: compareDirectoryListings (FlagMatchingType, TypeExtension, FID), confirmTimeToProcessDirectory (IndexRange, FID), copyStructureSelections (RangeToPickFrom, NumToPick, FlagRandomizeSelections, FigNum), countBytesInDirectoryListing (Indices, FID), filenameForTestCase (NdigitsInCount, FileExtensionString, FID), hashStrings (FlagOutputs), md5ForStrings (FlagOutputs), printDirectoryListing (TitleString, RootDirectoryString, FID), printNumeredDirectoryList (DirectoryRoot, FID), queryNumberRange (QueryEndString, FlagConfirmOverwrite, DirectoryFilelist, FID), time2String (TimeInput, FigNum), timeQueryNTPserver (Port, TimeoutSecs, FigNum)
  * Where the first optional input is text (printDirectoryListing, printNumeredDirectoryList), a lone option name stops with ...:nameWithoutValue, and a root folder found in none of the listed folders gives a warning
* In fcn_DebugTools_menuManageSelections
  * Code strings run by the menu see the answers as responses as well as answers (the same value; answers keeps working)
  * The help and README examples use the tag field ProblemTagString (was Name) and the variable submissionCodeString (was studentNumberString). Neither the menu nor gradeAnswers reads these names, so each caller keeps its own; they are tags, not personal data
* Fixed
  * fcn_DebugTools_hashStrings: fast mode (-1) stopped at a leftover check; it now scrambles as 0 does
  * fcn_DebugTools_sortDirectoryListingByTime: any FID above 0 stopped with an error
  * fcn_DebugTools_filenameForTestCase: a double-quoted extension or prefix ("txt") now works
* Help text corrected where it misdescribed fid (makeDirectory prints nothing by default; menuManageSelections does not use fid)
* Test scripts
  * gradeAnswers' test runs with no person, as the other four tests that ask for typed input already did
  * 19 older test scripts now follow the template layout (DEMO, TEST, FAST, BUG and fail sections; every case numbered and titled); installDependencies' test installs into a temporary folder and checks the result in code instead of pausing
  * Repeated figure numbers fixed; internal functions end with "end % Ends fcn_INTERNAL_<name>"; 43 functions and all 53 test scripts carry the template's "IVSG template:" version line
* Known, not changed: with fid = -1, printDirectoryListing and debugPrintTableToNCharacters still print, and printNumeredDirectoryList prints to whatever fid is given

The 2026-12-08 release includes the following changes, asked for by Sean Brennan (2026-12-07 and 2026-12-08) and by the Claude kit (its request for checkPrivateFolder). Most of the work was done by Claude (Anthropic's AI assistant), with Sean Brennan:

* Name=Value options, as examples for new code. Each function below takes its options as Name=Value (FigNum=5), as 'Name',value pairs ('FigNum',5), and in any case (fignum=5); each test script has one labeled section per form
  * fcn_DebugTools_number2string and fcn_DebugTools_addStringToEnd accept FigNum=... (and addStringToEnd Index=...) as well as their old positional inputs, so no existing call breaks. Giving one input both ways stops with a ...:bothForms error
  * fcn_DebugTools_checkPrivateFolder, fcn_DebugTools_cleanPath, fcn_DebugTools_isOnlineByPing, fcn_DebugTools_monitorInternetConnection and fcn_DebugTools_readDependencyList (already Name=Value): new test sections for the 'Name',value form and any case
* New fcn_DebugTools_getTypedInput: asks a person for typed text, or takes the answer from the scripted list in the environment variable MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES (the same list the menus read). Under matlab -batch with no list it stops at once with a clear error instead of waiting for a person who is not there. Options CallerName=... and FID=...; the positional form (promptText, callerName, fid) also works
* In fcn_DebugTools_monitorInternetConnection
  * New option ShowCtrlCHint (default true): false leaves "Ctrl+C also works." out of the stop advice, for callers that run the monitor inside a menu or quiz, where Ctrl+C would end that program too (asked for by VDCore)
* fcn_DebugTools_confirmTimeToProcessDirectory, fcn_DebugTools_queryNumberRange, fcn_DebugTools_replaceStringInDirectory and fcn_DebugTools_imagesAddLabelsInteractive ask through getTypedInput, so they can be driven by a script. Their test scripts were rewritten with made-up data and run with no person. imagesAddLabelsInteractive keeps its figure hidden while a scripted list is set
* New fcn_DebugTools_checkPrivateFolder: one guard line for scripts that write private output. It asks git that the folder is ignored, holds no tracked file, and is on the repo's CLAUDE.md "Never open" list, and stops with an error if not
* In fcn_DebugTools_extractPlotFormatFromString
  * A format string with characters that are not a color, line style or marker (for example 'r--q') now stops with an error naming them; before, it was quietly misread
* In fcn_DebugTools_queryNumberRange
  * Fixed: called with three inputs, it stopped with an error
* In fcn_DebugTools_stackCellArrayIntoMatrix
  * Fixed: it read another repo's debug flags instead of DebugTools' own (MATLABFLAG_DEBUGTOOLS_...)
* In fcn_DebugTools_fileTouch
  * Fixed: touching an existing file whose path has a space, '&' or an apostrophe failed
* In script_demo_DebugTools
  * Demos for getTypedInput and checkPrivateFolder (48 demos run with no person)
* Test scripts: the DEMO cases of the new and rewritten test scripts show each call exactly as a student would type it, ready to copy, with each input explained (getTypedInput, checkPrivateFolder, menuManageSelections, replaceStringInDirectory, readDependencyList, confirmTimeToProcessDirectory, queryNumberRange, number2string, addStringToEnd). A line that gives an answer in advance, so the tests run with nobody typing, is marked "for automatic testing only"

The 2026-12-07b release includes the following changes, asked for by Sean Brennan (2026-12-07). Most of the work was done by Claude (Anthropic's AI assistant), with Sean Brennan:

* Release zips no longer include Claude's working files (CLAUDE.md, the .claude folder and Documents/Claude). A new .gitattributes file leaves them out of the zips GitHub makes, so they no longer land in each repo's Utilities folder. They stay in this repo; no function uses them
* In fcn_DebugTools_debugPrintTableToNCharacters
  * Fixed: a '%' in a colored cell cut the printed line off there, and '\' could be read as an escape; both now print as typed
* In fcn_DebugTools_extractPlotFormatFromString
  * Fixed: every marker was read as '.'; 'o', 'x', '+', '*', '^' and the other markers are now found, alone or after a color and line style such as 'r--o'
* In fcn_DebugTools_time2String
  * Fixed: called with no inputs, as its help allows, it stopped with "Output argument not assigned"; it now gives the time now, as 'YYYYMMDD_HHmmSS'
* Help text corrected to match what the functions do: md5ForStrings, hashStrings, fileTouch, filenameForTestCase, time2String, wrapLongText and extractPlotFormatFromString
* Test scripts
  * script_test_fcn_DebugTools_cprintf checks the same things in the MATLAB desktop as under matlab -batch, with nothing skipped
  * script_test_fcn_DebugTools_menuManageSelections: a stray "scriclear" that went out in the 2026-12-07 release (line 208) is removed, so the script runs to the end again
  * New tests for each fix above; the speed comparisons in the extractPlotFormatFromString test are printed, no longer asserted

The 2026-12-07 release includes the following changes, asked for by Sean Brennan (2026-12-07). Most of the work was done by Claude (Anthropic's AI assistant), with Sean Brennan:

* In fcn_DebugTools_menuManageSelections
  * New optional fields: MenuHeader adds lines between the calling script's name and the table; BreakBefore puts a blank gap, or instructions about the questions above, below or both, before a question; BreakWrap says whether that text wraps in the question column ('question', the default) or across the whole table ('full'). They are not menu lines, so answers and grading are unchanged, and a menu without them prints exactly as before
  * New third output, screens: every screen the menu showed, as plain text lines. Tests check the menu's layout with it, the same way in the MATLAB desktop and under matlab -batch
  * Fixed: a '%' in a question's text cut the printed line off there; '%' and '\' now print as typed
  * Its test script checks headers, both kinds of break, mistakes in the new fields and '%' in text, with nothing skipped in the desktop
* In script_demo_DebugTools
  * The demo menu has a heading over each group of demos (Workspace and files, Input checking, Internet and GitHub, ...), and the quiz demo shows a header and both kinds of break

The 2026-12-06 release includes the following changes, asked for by Sean Brennan (2026-12-05 and 2026-12-06) and by the Templates repo (its request C, 2026-12-06). Most of the work was done by Claude (Anthropic's AI assistant), with Sean Brennan:

* In script_demo_DebugTools
  * The demo is now a menu: type a demo's number to run it, a to run every demo that needs no typing, s to start over, q to quit. Every fcn_DebugTools_ function has a demo (52 in all), each working in a temporary folder of its own
  * demosToRun (EDIT HERE): [] opens the menu, 'all' runs every demo that needs no typing and is not slow, with no prompts, ending with a count of passed and failed demos, and a list of keys, e.g. {'time2String','cprintf'}, runs just those
  * The setup now calls fcn_DebugTools_cleanPath after putting this repo's folders on the path, as other repos are asked to
* README: every function now has a section, and every example in them was run and its printed output pasted from that run
* In fcn_DebugTools_menuManageSelections
  * New optional fields: IsSubmit marks the line that asks "Do you really want to submit this?" when a question has no answer, and IsDefaultWhenDone marks the line Enter picks once every question has an answer. A menu without them works as before, with 's' as the submit line. A menu of demos, whose 's' means "start over", no longer asks about submitting
  * Scripted answers for tests: setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','1|7|q') gives the menu its answers in advance, also for menus it opens. While set, the screen is not cleared, pause does not wait, and no answers file is read or written. Running out of answers, or matlab -batch with none given, stops with a clear error instead of waiting
  * Its test script now runs with no person
* In fcn_DebugTools_readDependencyList (and its copy in the installer)
  * The rules of dependencies.json, settled by test files: an empty file lists nothing; a byte-order mark is skipped; Subfolders must be plain folder names; one Name given to two different repos stops, naming both; URLs are compared as the installer does; unknown fields are ignored. Data/dependencies_example.json is a file to copy
* In fcn_DebugTools_autoInstallRepos
  * A library from outside github.com/ivsg-psu is installed with a "use it with caution" note
  * When GitHub gives no release for a repo, the error names it, who needs it, and the likely causes (misspelled, no release yet, or private: IVSG libraries must be public repos)
* In fcn_DebugTools_testRepoForRelease
  * Fixed: a dependencies.json of [] (the file a repo with no dependencies ships) stopped the whole check with "Index exceeds array bounds"

The 2026-12-05 release includes the following changes, asked for by Sean Brennan (2026-12-04): libraries that need other libraries, and fixes found by running every test script on its own. Most of the work was done by Claude (Anthropic's AI assistant), with Sean Brennan:

* New: dependencies.json, in each repo's root folder
  * Lists only the repos the repo's own code calls (Name, URL, Subfolders, and an optional Prefix when the repo's functions are not named fcn_Name_...). A repo that needs nothing but DebugTools ships just []. DebugTools ships [] itself
* New: fcn_DebugTools_readDependencyList
  * Reads a repo's dependencies.json. No file gives an empty list (releases made before this have none); a broken file stops with the file's name
* In fcn_DebugTools_autoInstallRepos
  * After installing (or finding) each repo, it reads that repo's dependencies.json and adds the repos named there, so installing a library also installs what it needs. Each one added is printed with "(needed by ...)"
  * A repo is never added twice (a shared library installs once; a loop stops), the repo being set up is never installed into its own Utilities folder, and a chain deeper than 10 stops with the chain printed
  * With no internet (or near GitHub's hourly limit), the whole list is checked first; if libraries are missing, one error names all of them and which repo needs each, nothing is added to the path, and it gives both ways out: connect and run again, or copy the whole Utilities folder from a computer that has run the demo
  * Works with a mix of old and new releases: a library without the file simply adds nothing
* In fcn_DebugTools_testRepoForRelease
  * Warns when dependencies.json is missing or cannot be read, when the code calls fcn_Prefix_ functions of a repo the file does not list, and when a listed repo is never called (warnings for now)
* For repos that use DebugTools: the walk works once a repo's installer is this release's (an older Installer copy hands off to it after installing it); libraries gain their own dependencies.json one at a time, by change request
* In fcn_DebugTools_cprintf
  * Fixed: the values after the format were dropped, so a call like fcn_DebugTools_cprintf('*blue','Checking %s\n',folder) printed "%s" instead of the folder (seen in other repos' release scripts). Every input now reaches cprintf, as fprintf would use it. With no inputs it shows cprintf's demo, and it returns the count when asked
  * A last input of -1 is now printed like any value; it is no longer read as "fast mode" (which only turned off debug prints)
* In fcn_DebugTools_currentSectionName
  * Returns empty, never an error, when there is no Editor (matlab -batch, -nodesktop). Its test now opens a small temporary Editor document of its own, so it passes when run as a whole script
* In fcn_DebugTools_imagesConvertToJPG
  * Fixed: with input checks on, a destination folder that did not exist yet was refused, though the help says it is created
  * The half-second pause after each image now happens only when plotting
  * Its test makes its own small images, so it runs on any computer

The 2026-12-04b release includes the following changes, asked for by VDCore (2026-12-03). Most of the work was done by Claude (Anthropic's AI assistant), with Sean Brennan:

* New: fcn_DebugTools_cleanPath
  * Takes off the MATLAB path, for this session only, the folders that could hide a repo's own functions: other repos' copies of installed libraries, older releases, and any folder holding a function with the same name as one of the repo's. Prints each folder removed and why; never calls savepath, so restarting MATLAB gives back the usual path
  * Meant to be called by each repo's demo right after its folders are added to the path (a change to the IVSG template's bootstrap has been requested)
* In fcn_DebugTools_autoInstallRepos
  * Fixed (Mac and Linux): when clearing old installs, the path was split on ';' only, so on those systems no Utilities folder was taken off the path. The same fix is in this repo's demo and the installer's test script

The 2026-12-04 release includes the following changes, all about GitHub's limit of 60 requests per hour per network address (shared by every computer on the same network, for example a whole classroom). Most of the work was done by Claude (Anthropic's AI assistant), with Sean Brennan testing it:

* In fcn_DebugTools_findLatestGitHubRelease
  * The newest release is read from the releases web page (github.com/owner/repo/releases/latest), which does not count against the limit; GitHub's API is asked only if that fails. New output field Source ('redirect' or 'api')
* In fcn_DebugTools_autoInstallRepos
  * A normal install now uses none of the 60 requests (the same change, in its internal copy)
  * New guard: when fewer than 20 requests are left (rateLimitThreshold, an EDIT HERE value), the installer does not contact GitHub and uses the libraries already installed. Its message says what happened, when to try again, and that it is not the user's fault. With nothing installed it stops with that message. To contact GitHub anyway for one run (experts only), set the environment variable MATLABFLAG_DEBUGTOOLS_FORCE_GITHUB_UNDER_LIMIT to 1; it is cleared when read
  * Each installed library folder gets an installedFrom.txt file naming its repo, so offline runs can find it (also added to older installs at their next online run)
  * Fixed: offline, every library after DebugTools still asked GitHub for its release, so the install stopped
* New: fcn_DebugTools_queryGitHubRateLimit
  * How many requests are left this hour and when the count starts again (asking uses none)
* For repos that use DebugTools: these fixes reach a repo once its Installer folder holds this release's installer (an older installer copy hands off to this release after installing it)

The 2026-12-03 release includes the following changes. Most of the work was done by Claude (Anthropic's AI assistant), with Sean Brennan testing it by hand:

* New: fcn_DebugTools_monitorInternetConnection
  * Checks again and again whether this computer is online and prints one line per check: the time, ONLINE or OFFLINE (in red), which check decided, and what each check found
  * Runs until STOP is clicked in its small window in the middle of the screen (a click anywhere in that window, a key press, closing it, or Ctrl+C also stop it)
  * For finding which settings (Wi-Fi, VPN, OneDrive) fool the online check: leave it running and change one setting at a time
* New: fcn_DebugTools_isOnlineByPing
  * One ping with each system's own command (Windows, macOS, Linux); counts as online only for a real reply
* In fcn_DebugTools_isThisComputerOnline
  * Fixed: every offline Mac was reported online (the Windows ping command was used on macOS)
  * Java's isReachable no longer decides: it could say "online" with no network
  * Fixed: long waits when offline. The web-check timeout was read as seconds instead of milliseconds (up to 44 s per check), and a connection kept open from the check before made the first check after the network dropped wait about 20 s. An offline check now takes about 3 s
  * New second output, probeResults: what each check found, which check decided, and how long each check took
* In fcn_DebugTools_autoInstallRepos
  * New hand-off: when it installs a DebugTools release newer than itself, it hands the rest of the install to that newer installer at once, so the newer fixes work on the first run (and it refreshes the repo's Installer folder first)
  * The same online-check fixes as in fcn_DebugTools_isThisComputerOnline
  * Fixed: the newest installed DebugTools is picked by the date in its name; an old DebugTools_v2023_... folder used to win
  * Asks GitHub for the newest DebugTools release once per run instead of twice (GitHub allows 60 requests per hour per network address)
  * Fixed: removing old releases could also delete another library whose name starts with the same letters
  * Fixed: finding an earlier install likely failed on Mac and Linux
  * Fixed: run inside the DebugTools repo, it made an Installer folder there
  * Fixed: release names shorter than 10 characters caused an error
* In fcn_DebugTools_installDependencies
  * Fixed: release names shorter than 10 characters caused an error
* In fcn_DebugTools_testRepoForRelease
  * Searches all subfolders of Functions, not just the top level
  * Skips reference copies of old code (DEPRECATED, OLD and ToAddFromOld folders and files)
  * Forbidden and warning strings are checked in .m files only (Simulink models gave false alarms)
* In script_demo_DebugTools
  * Moved to the IVSG template v1.2 layout (settings in "EDIT HERE" sections)
  * "Package installs from GitHub URLs" asks GitHub for the newest release; the old fixed zip link no longer worked
  * Fixed a call to fcn_DebugTools_timeQueryNTPserver (wrong capitalization)
* README.md: install steps, folder list and file names corrected; release notes since 2023 added
* Tests: new and extended test scripts for every function changed above
* For repos that use DebugTools: installer copies from before this release do not hand off. The first run after this release may still run the old installer; the new one runs once the repo's Installer folder holds this release's copy
* Known limits: not tested by hand on Mac or Linux this release (the macOS and Linux ping results are tested with recorded outputs). GitHub's limit of 60 requests per hour still applies

The 2026-11-17 release includes the following addition:

* In fcn_DebugTools_isThisComputerOnline
  * Added a multi-tier test to work across system OS installs including
  * Webread with secure URL
  * Webread with unsecure URL
  * Ping to googles DNS
* In script_test_fcn_DebugTools_isThisComputerOnline
  * Added more test cases since the ping method works even with bad URLs
* In fcn_DebugTools_autoInstallRepos
  * Updated fcn_INTERNAL_isThisComputerOnline
  * Same change as in external function

The 2026-11-16 release includes the following addition:

* In script_test_fcn_DebugTools_isThisComputerOnline
  * Fixed bug where seed variable was used instead of isOnline
* In fcn_DebugTools_isThisComputerOnline
  * Changed default URL to Google's DNS to avoid issues with MacOS
* In fcn_DebugTools_autoInstallRepos
  * Changed default URL to Google's DNS to avoid issues with MacOS, within fcn_INTERNAL_isThisComputerOnline (same change as in external function)

The 2026-11-16 release includes the following addition:

* In fcn_DebugTools_autoInstallRepos
  * Moved fcn_INTERNAL_addSubdirectoriesToPath internally to avoid issues with unrecognized function calls
  * Fixed several other exposed DebugTool calls with INTERNAL copies

The 2026-11-14c release includes the following addition:

* In fcn_DebugTools_autoInstallRepos
  * Moved fcn_INTERNAL_addSubdirectoriesToPath internally to avoid issues with unrecognized function calls
  * Fixed several other exposed DebugTool calls with INTERNAL copies

The 2026-11-14b release includes the following addition:

* In fcn_DebugTools_autoInstallRepos
  * Fixed bug where dependency_name was not updated correctly

The 2026-11-14 release includes the following addition:

* In fcn_DebugTools_autoInstallRepos
  * Major restructuring and rewrite to avoid internet usage
  * Automatically recovers previously installed packages if no internet
  * Confirms current packages are up-to-date if there is internet
  * If current package is up-to-date, does not install

The 2026-11-03 release includes the following addition:

* In fcn_DebugTools_menuManageSelections
  * Fixed bug where answers were not initializing to defaults in menu
  * Fixed issue where missing or blank answers were not counted as empty

The 2026-10-19b release includes the following addition:

* In fcn_DebugTools_menuManageSelections
  * Another bug fix to avoid situation where editor is included in path

The 2026-10-19 release includes the following addition:

* In fcn_DebugTools_menuManageSelections
  * Fixed bug where calling path might be from Functions folder
  * Do not want to shift into this subfolder
* In script_test_fcn_DebugTools_copyStructureSelections
  * First write of the script
  * Used script_test_fcn_DebugTools_timeQueryNTPserver as starter
* In fcn_DebugTools_copyStructureSelections
  * First write of the script
  * Used fcn_DebugTools_addStringToEnd as starter

The 2026-10-13 release includes the following addition:

* In fcn_DebugTools_gradeAnswers
  * Cleaned up grading structure for clarity
  * Added outputs for debugging

The 2026-10-12 release includes the following addition:

* In fcn_DebugTools_timeQueryNTPserver
  * Added test to see if computer is connected to internet
  * Avoids crashes if no connection
* In script_test_fcn_DebugTools_timeQueryNTPserver
  * Updated test case to check for internet off condition

The 2026-10-09c release includes the following addition:

* In fcn_DebugTools_menuManageSelections
  * Added answers and timelog as outputs

The 2026-10-09b release includes the following addition:

* In fcn_DebugTools_menuManageSelections
  * Added flag_initializeAnswers to check if starting correctly

The 2026-10-09 release includes the following addition:

* In fcn_DebugTools_menuManageSelections
  * Improved the try-catch statements to increase verbosity

The 2026-10-07 release includes the following addition:

* In script_test_fcn_DebugTools_seedFromThisComputerAndUser
  * Wrote the code originally
  * Used script_test_fcn_VD_derivativesKinematicBicycleModel as starter
* In fcn_DebugTools_seedFromThisComputerAndUser
  * Wrote the code originally
  * Used fcn_DebugTools_doStringsMatch as starter
* In script_test_fcn_DebugTools_isThisComputerOnline
  * Wrote the code originally
  * Used script_test_fcn_DebugTools_isOnlineFromThisComputerAndUser as starter
* In fcn_DebugTools_isThisComputerOnline
  * Wrote the code originally
  * Used fcn_DebugTools_isOnlineFromThisComputerAndUser as starter

The 2026-10-02 release includes the following addition:

* In fcn_DebugTools_menuManageSelections
  * Added print of calling function to top

The 2026-10-01 release includes the following addition:

* In fcn_DebugTools_installDependencies
  * Copied edits from autoInstall subfunction (installDependencies) back into this function - they were out of sync
  * Updated flags to allow Linux/Unix usage
* In fcn_DebugTools_autoInstallRepos
  * Updated flags to allow Linux/Unix usage
  * Updated default installer to current version
* In script_test_fcn_DebugTools_installDependencies
  * Updated URLs to match recent versions. Old versions no longer exist
  * Updated global flag settings to more clearly enter/exit test cases
* In script_test_fcn_DebugTools_autoInstallRepos
  * Verified that the script still works with edits to function

The 2026-09-25 release includes the following addition:

* In fcn_DebugTools_menuManageSelections
  * Fixed bug where command to eval being empty causes crashed code

The 2026-09-24c release includes the following addition:

* In fcn_DebugTools_menuManageSelections
  * Added ability to check which directory we are working out of, and switch to this

The 2026-09-24b release includes the following addition:

* In fcn_DebugTools_menuManageSelections
  * Minor bug fixes

The 2026-09-24 release includes the following addition:

* In script_test_fcn_DebugTools_currentSectionName
  * First write of the function
  * Used script_test_fcn_DebugTools_addStringToEnd as starter
* In fcn_DebugTools_currentSectionName
  * First write of the function
  * Used fcn_DebugTools_addStringToEnd as starter
* In fcn_DebugTools_menuManageSelections
  * Added pre-menu options

The 2026-09-04 release includes the following addition:

* In script_test_fcn_DebugTools_gradeAnswers
  * Added 'within range' grading option
  * Added outputs to allow individual problem scores to be seen
* In fcn_DebugTools_gradeAnswers
  * Added 'within range' grading option
  * Added outputs to allow individual problem scores to be seen

The 2026-08-28 release includes the following addition:

* In fcn_DebugTools_menuManageSelections
  * Updated outputs, especially help, to allow selection grading via "help" option

The 2026-08-25 release includes the following addition:

* In script_test_fcn_DebugTools_hashStrings
  * Wrote the code originally
* In fcn_DebugTools_hashStrings
  * Wrote the code originally
* In script_test_fcn_DebugTools_md5ForStrings
  * Wrote the code originally
* In fcn_DebugTools_md5ForStrings
  * Wrote the code originally
* In script_test_fcn_DebugTools_gradeAnswers
  * Wrote the code originally
* In fcn_DebugTools_gradeAnswers
  * Wrote the code originally

The 2026-04-18 release includes the following addition:

* In script_test_fcn_DebugTools_stackCellArrayIntoMatrix
  * Wrote the code originally copying out of PennDOTSHP library
* In fcn_DebugTools_stackCellArrayIntoMatrix
  * Wrote the code originally copying out of PennDOTSHP library

The 2026-04-11 release includes the following addition:

* In script_test_fcn_DebugTools_printTimeStringFromSeconds
  * wrote the code originally, using fcn_DebugTools_parseStringIntoCells as a starter
* In fcn_DebugTools_printTimeStringFromSeconds
  * wrote the code originally, using fcn_DebugTools_parseStringIntoCells as a starter

The 2026-03-24 release includes the following addition:

* In fcn_DebugTools_autoInstallRepos
  * Updated version of DebugTools so it will auto-install correctly

The 2026-02-02 release includes the following addition:

* In fcn_DebugTools_menuManageSelections
  * Fixed incorrect capitalization in fcn_DebugTools_wrapLongText

The 2026-02-02 release includes the following addition:

* In script_test_fcn_DebugTools_imagesAddLabelsInteractive
  * Wrote the code originally, using breakDataIntoLaps as starter
* In script_test_fcn_DebugTools_imagesConvertToJPG
  * Wrote the code originally, using breakDataIntoLaps as starter
* In fcn_DebugTools_imagesAddLabelsInteractive
  * First write of the code. used Copilot as starter.
* In fcn_DebugTools_imagesConvertToJPG
  * First write of the code. used Copilot as starter.

The 2026-02-01 release includes the following addition:

* In script_test_fcn_DebugTools_timeQueryNTPserver
  * Fixed wrong capitalization in function name
* In fcn_DebugTools_timeQueryNTPserver
  * Fixed wrong capitalization in function name
* In script_test_fcn_DebugTools_wrapLongText
  * Fixed wrong capitalization in function name
* In fcn_DebugTools_wrapLongText
  * Fixed wrong capitalization in function name
* In script_test_all_functions and testRepoForRelease
  * Removed fignum and clc explicit calls

The 2026-01-27 release includes the following addition:

* In fcn_DebugTools_menuManageSelections
  * Updated the previous answers datafile naming to avoid prior assignments putting data into future assignments.

The 2026-01-25 release includes the following addition:

* In fcn_DebugTools_autoInstallRepos
  * Fixed bug on line 343 where utilities_dir variable called but not defined. Now directoryPath variable used
  * Added input checking

The 2026-01-21 release includes the following addition:

* In fcn_DebugTools_autoInstallRepos
  * Modified a few lines to make Installer compatible for MAC
  * Main difference: Macs require * as query instead of *.* because the finder keeps files that have only extensions but no name, like ".something". Similarly, all rmdir commands require 's' for sequential removes because MAC folders may contain subfolders
* Created fcn_DebugTools_testRepoForRelease Automatically checks repos to determine if they are ready for release. This includes a number of tests including:
  * Makes sure there is only one .m file in main folder
  * Checks that "script_demo_(reponame).m" exists
  * Checks that "README.md" exists
  * Checks existence of key folders {'Functions', 'Data', 'Documents', 'Installer', 'Images'}
  * Checks that main file contains required strings {'REVISION HISTORY', 'TO-DO','FLAG_CHECK_INPUTS','FLAG_DO_DEBUG'}
  * Checks that function folder does not contain forbiddenStrings: 'cl'+'c') and 'clear'+' all'
  * Warns if poorly named variables or comments used in funtions fig_num %-- type comments
  * Makes sure all functions are matched to test scripts
  * Checks that all functions contain required strings {'REVISION HISTORY', 'TO-DO','FLAG_CHECK_INPUTS','FLAG_DO_DEBUG'}
  * Checks that all functions do not contain forbiddenStrings: 'cl'+'c') and 'clear'+' all'
  * Loops through all the test scripts to make sure they run
  * OPTIONAL: search/replaces for key strings in all functions

The 2026-01-19 release includes the following addition:

* In script_test_fcn_DebugTools_cprintf
  * Made bold and underlined formats more clear in the examples
* In fcn_DebugTools_menuManageSelections
  * Now checks for empty entries prior to submitting
  * Now allows cell array of eval commands instead of one string
  * Now saves answers thus far into a holding "answers" data file
  * Saves the timeLog now

The 2026-01-19 release includes the following addition:

* In main script, fixed missing figNum field that threw errors
* First write of the code fcn_debugTools_timeQueryNTPserver
  * given a server location, gets UTC time from NTP server
  * allos specificaiton of the server name
  * allos specificaiton of the port to use
  * allos specificaiton of the timeout in seconds
* In script_test_fcn_DebugTools_convertVariableToCellString
  * Fixed bad calls to AutoExam
* In script_test_fcn_DebugTools_wrapLongText
  * Renamed to standard form
  * From script_test_fcn_debugTools_wrapLongText
  * Fixed fastMode tests that were not yet updated
* In script_test_fcn_DebugTools_cprintf
  * Fixed formatted print statements that were causing function to fail near end
* In script_test_fcn_DebugTools_menuManageSelections
  * Updated options so that the menu system works with recent edits
* In fcn_DebugTools_printNumeredDirectoryList
  * Updated cprintf formatting to be compatible with new version
* Deleted Releases folder as it is not used any longer

The 2026-01-18 release includes the following addition:

* first write of the code fcn_debugTools_wrapLongText
  * given an input character array, originalText, and an allowable wrapLength, saves the original text as wrapped characters
  * insertsg the '\n' to break the text up at the first space before the wrapLength.
  * If there is no space, the text has a '...\n' added instead of '\n'
* In fcn_DebugTools_menuManageSelections
  * Reset bad input counter if good input detected
  * Allow multi-line questions if wrap-around needed for long text
  * Fixed bug where only part of line is being highlighted bold

The 2026-01-11 release includes the following addition:

* In fcn_DebugTools_cprintf
  * Updated to new version to retain color printing into MATLAB v2025b
* In fcn_DebugTools_debugPrintTableToNCharacters
  * Updated the N_chars input to be numChars for better readability
  * Allow negative values for numChars to auto-calculate spacing needed
  * Allow autoalign at decimal points for floats, e.g. '%10.2fa' format
  * Allow cell array inputs to allow printing of strings alongside numeric
  * Fixed bug where fcn_DebugTools_cprintf was missing sprintf within, causing it not to print when color specifiers given
* Added fcn_DebugTools_menuManageSelections
  * A powerful menu tool that allows user to define menu options that auto-execute code

The 2026-01-09 release includes the following addition:

* In script_test_all_functions
  * Updated ignore flags to prevent processing of .p and .asv files
* Added fcn_DebugTools_time2String
  * Converts current time into a string format of YYYYMMDD_HHMMSS
  * Useful for creating files based on current time

The 2025-12-18 release includes the following addition:

* Wrote script_test_fcn_DebugTools_filenameForTestCase and fcn_DebugTools_filenameForTestCase
  * Auto-generates save file names that do not overlap with other files in given directory.
* In fcn_DebugTools_checkInputsToFunctions
  * Added char_string format checks
  * Added squarematrix format checks
  * Fixed bug in integer checking where not all elements were tested
* In script_test_fcn_DebugTools_checkInputsToFunctions
  * Added char_string format check cases
* In fcn_DebugTools_fileTouch
  * first write of the function used fcn_DebugTools_debugPrintStringToNCharacters as a starter

The 2025-12-17 release includes the following addition:

* In fcn_DebugTools_debugPrintTableToNCharacters
  * Changed figNum input to FID, to allow prints to files
  * Fixed issue where extra line feeds were being added above table
  * Allow empty headers and table data, causing these prints to be skipped
  * Allow multi-type formatting, specified by row memberships
* In script_test_fcn_DebugTools_debugPrintStringToNCharacters
  * Changed figNum input to FID, to allow prints to files
  * Created many more test cases to demo new features

The 2025-11-23 release includes the following addition:

* In fcn_DebugTools_findLatestGitHubRelease
  * Made error handling more verbose
  * Added warnings with 'backtrace' option on
* In fcn_DebugTools_replaceStringInDirectory
  * Added flag option to specify skip or no-skip on lines for replacements
* In script_test_all_functions
  * Updated example call to fcn_DebugTools_replaceStringInDirectory to have correct directory and filename inputs
  * added checks for required strings to functions

The 2025-11-20 release includes the following addition:

* Formatted revision lists to Markdown format
* Formatted revision lists to Markdown format
* In fcn_DebugTools_replaceStringInDirectory
  * Added verification for changing input
* In fcn_DebugTools_replaceStringInDirectory
  * Checks for warning, forbidden, and required strings
  * Added commented out section to allow rapid serch for strings and replacement.
* Retested all scripts, updated confirmation checklist for this repo
* Updated README.md

The 2025-11-16 release includes the following addition:

* In fcn_DebugTools_autoInstallRepos
  * Added even more output and formatting for error catching (for debugging)

The 2025-11-14 release includes the following addition:

* In fcn_DebugTools_replaceStringInDirectory
  * Added a usage example
* In fcn_DebugTools_autoInstallRepos
  * Added more output and formatting for error catching (for debugging)
  * Minor bug fix where the "which" command doesn't always work
  * Fixed bug where dependencies that were previously installed not added to the path

The 2025-11-13 release includes the following addition:

* In script_test_all_functions
  * Minor bug fix where filepath was not defined before first usage

The 2025-11-13 release includes the following addition:

* modified fcn_DebugTools_replaceStringInDirectory to allow separate file search parameters and replacement strings

The 2025-11-13 release includes the following addition:

* Added top-of-script command to make sure script starts in root dir
  * Found that if calling main scripts repeatedly, sometimes this does not update correctly. This change should fix this.
* Updated script_test_all_functions to perform nearly all repo tests.
* Fixed global variables not being correctly used in many scripts

The 2025-11-12 release includes the following addition:

* Updated global flag checking and header docstrings in:
  * fcn_DebugTools_findLatestGitHubRelease
  * fcn_DebugTools_installDependencies
* Fixed minor clc and related issues

The 2025-11-11 release includes the following addition:

* Added directory utilities
* Added directory comparison and query tools, cleaned up README.md
* Inside: checkInputsToFunctions
* Added NorMorecolumn_of_numbers type and tests
* Added structure comparison to see if bug with structure testing
* commented out traversal and traversals type to deprecate Path library usage of these
* Added numeric testing
* Updated output options listing
* Added positive and strictly positive variable checking to checkInputsToFunctions
* In fcn_DebugTools_listDirectoryContents
* Fixed bug where string hash being checked but queries may not be long enough to do hash check during a debug test
* In fcn_DebugTools_breakArrayByNans
* Added this function from the PlotRoad library
* Added global variables for DEBUGTOOLS libary
* Updated README.md
* Fixed bug in this main script in fcn_DebugTools_queryNumberRange, where old output specification was used
* Added function fcn_DebugTools_directoryStringQuery
* Updated script_test_all_functions
* In script_test_fcn_DebugTools_checkInputsToFunctions
  * added 'column_of_mixed' example to demonstrate nan inputs on 2_column_of_numbers
* In fcn_DebugTools_checkInputsToFunctions
  * Updated header and input checking to current format
  * Updated plotting flag name, for consistency
    * from flag_do_plot
    * to flag_do_plots
  * changed input variable name for consistency
    * from variable_type_string
    * to variableTypeString
* Added script_test_fcn_DebugTools_findLatestGitHubRelease
  * checks for latest releases
* In script_test_fcn_DebugTools_findLatestGitHubRelease
  * Updated incorrect function calls, added fastmode testing
* Added fcn_DebugTools_autoInstallRepos
  * Automatically checks if repo installs are latest

The 2023-01-25 release includes the following addition:

* Updated README
* Added fcn_DebugTools_installDependencies to support automated URL-referenced install of code packages

The 2023-01-18 release includes the following addition:

* Updated README
* Adding directory and file queries for input checking
* String output functions (fixed-length printing)
* Input functions (string parsing)
* Table formatted fixed-column-width output

<a href="#debugtools">Back to top</a>

<!-- CONTACT -->
## Contact

Sean Brennan - <sbrennan@psu.edu>

Project Link: [https://github.com/ivsg-psu/Errata_Tutorials_DebugTools](https://github.com/ivsg-psu/Errata_Tutorials_DebugTools)

<a href="#debugtools">Back to top</a>

<!-- MARKDOWN LINKS & IMAGES -->
<!-- https://www.markdownguide.org/basic-syntax/#reference-style-links -->
