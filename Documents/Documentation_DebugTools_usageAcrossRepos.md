# Reference: how IVSG repos use DebugTools (scan of this computer's repos)

*Layout from `Documents/Documentation_DebugTools_template.md` (Kit v0.9, KIT-D017).*

**Status:** REFERENCE, scan 1 of 2026-12-02 (about 23:50 Eastern), by Claude, asked by Sean Brennan at 23:42 (goal G1). The scan will be repeated once the new skills are installed; then work items will be made from it. **No work items are made from this scan** (Sean, 23:42).

## Review now

(Claude to user)
- Section 3 (summary) and section 7 (inconsistencies) are the parts that matter for the `CLAUDE.md` rewrite (Q002/Q006).
- Section 4 is the per-repo table: is any repo missing that should be here, or listed that is not in active use?

## 1. What it is for

A record of which IVSG repos on this computer use DebugTools, how (setup style, functions called), which DebugTools version each has installed, and where usage is out of date or inconsistent. It shows what a change to DebugTools reaches, and is the starting point for the next scan, which will turn findings into work items.

## 2. How the scan was done

- **Where:** every git repository under the IVSG root folder on Sean's computer (its path is in `CLAUDE.local.md`; Sean approved it for read-only scanning, 2026-12-02 23:42). 120 repos found; installed copies under any `Utilities/` folder were not counted as repos.
- **How:** a read-only Python script, `scan_debugtools_usage.py`, then `make_usage_table.py`, both in Claude's work folder (`%USERPROFILE%\Desktop\Claude\Project_DebugTools\scratch\`, not in this repo). Nothing in the scanned repos was changed, and no git command was run in them (the branch is read from `.git/HEAD`).
- **What counts as a call:** any text `fcn_DebugTools_<name>` in a repo's own `.m` files. This includes comments, so counts are "mentions", not exact calls. Text split on purpose (`fcn_DebugTools_is+Online…`, used so searches skip it) is ignored.
- **Boilerplate kept apart:** mentions inside files copied in from DebugTools or the template (`Installer/*`, `fcn_DebugTools_*.m` copies, `script_test_all*`, `script_test_fcn_DebugTools_*`) are not counted as the repo's own use.
- **Latest release used for "Status":** tag `DebugTools_2026_11_17`, the newest tag in this repo's git (section 6). The 2026-12-02 changes (online check, release check) are merged into `main` but not yet tagged as a release.
- **Status column, defined:**
  - *current*: the repo calls `fcn_DebugTools_autoInstallRepos` and its own `Installer/` copy has the 2026_11_17 revision.
  - *installer behind*: it uses autoInstallRepos, but its `Installer/` copy is older.
  - *installed DT older*: (added to either of the above) the DebugTools copy in its `Utilities/` is older than 2026_11_17 (it updates at the next online run of the demo, if the installer works).
  - *old setup*: no autoInstallRepos; the repo uses `installDependencies` (zip URL) or only `addSubdirectoriesToPath`.

## 3. Summary

- **52 other repos use DebugTools** (53 of 120 counting DebugTools itself; 67 do not: mostly root/index repos, web pages, hardware, ROS and publication repos; list in Sources).
- **Status of the 52:** 8 current · 27 use autoInstallRepos with an older installer copy (16 of them also have an older DebugTools installed) · 17 use the old setup (`installDependencies` or path only).
- The 8 current repos are the ones already on the template's **IVSG BOOTSTRAP v1.2** block (2026Fall, VDCore, Templates, BreakDataIntoLaps, PlotRoad, VDClass) plus AnimateCar3D and CarMesh3D. **DebugTools itself has no bootstrap block**: its demo uses the old `addpath(genpath(...))` setup.
- **Most-used functions** (repos, own code): addSubdirectoriesToPath 51, checkInputsToFunctions 42, autoInstallRepos 33, testRepoForRelease 20, cprintf 18, installDependencies 18, debugPrintStringToNCharacters 14 (full list in section 5).
- **DebugTools versions installed** in other repos' `Utilities/`: 11 different ones, from `DebugTools_v2023_04_22` to `DebugTools_2026_11_17` (section 6).

## 4. Per-repo table

"Files calling DT" counts the repo's own files only (boilerplate excluded, section 2). "Functions called" gives each function and its number of mentions, in the repo's own code. "Setup style" is read from all files, so "+ installDependencies" is usually only the call inside the repo's `Installer/` copy; whether the repo's own code still calls `installDependencies` shows in the last column.

| Repo (under IVSG root) | Branch | Files calling DT | Setup style | DebugTools in `Utilities/` | Own `Installer` copy of autoInstallRepos (latest rev) | Status | Functions called (mentions) |
|---|---|---|---|---|---|---|---|
| Classes/Grading/AutoExamGenerator | main | 30 | autoInstallRepos + installDependencies | none | Installer (2025_11_20) | installer behind | addStringToEnd (1), addSubdirectoriesToPath (7), autoInstallRepos (2), checkInputsToFunctions (106), convertVariableToCellString (1), doStringsMatch (1), extractNumberFromStringCell (1), number2string (1), parseStringIntoCells (1) |
| Classes/Grading/CollectStudentSubmissions | main | 14 | autoInstallRepos + installDependencies | DebugTools_2026_10_13 | Installer (2026_10_01) | installer behind; installed DT older | addSubdirectoriesToPath (2), autoInstallRepos (2), checkInputsToFunctions (86), cprintf (2), fileTouch (10), gradeAnswers (4), hashStrings (1), isThisComputerOnline (1), makeDirectory (7), menuManageSelections (2), replaceStringInDirectory (1), seedFromThisComputerAndUser (1), testRepoForRelease (2), time2String (4) |
| Classes/Grading/LoadRoster | main | 4 | autoInstallRepos + installDependencies | DebugTools_v2026_01_11 | Installer (2025_11_20) | installer behind; installed DT older | addSubdirectoriesToPath (1), autoInstallRepos (1), checkInputsToFunctions (5), makeDirectory (1), parseStringIntoCells (1) |
| Classes/Grading/PrepareSubmission | main | 3 | autoInstallRepos + installDependencies | DebugTools_2026_09_04 | Installer (2026_03_24) | installer behind; installed DT older | addSubdirectoriesToPath (1), autoInstallRepos (1), checkInputsToFunctions (14), makeDirectory (1), timeQueryNTPserver (1) |
| Classes/Mechatronics/OLDAutoExamGen | main | 28 | path only | none | none | old setup | addSubdirectoriesToPath (6), checkInputsToFunctions (105) |
| Classes/VehicleDynamics/2026Fall | sean-claude/2026-12-02-W010-grade-hashes | 3 | autoInstallRepos (bootstrap v1.2) | DebugTools_2026_11_17 | Installer (2026_11_17) | current | addSubdirectoriesToPath (2), autoInstallRepos (2), checkInputsToFunctions (1), copyStructureSelections (1), cprintf (6), isThisComputerOnline (1), menuManageSelections (1), testRepoForRelease (1) |
| Classes/VehicleDynamics/2026Spring | main | 8 | autoInstallRepos + installDependencies | DebugTools_v2026_02_02d | Installer (2026_01_25) | installer behind; installed DT older | addSubdirectoriesToPath (1), autoInstallRepos (1), checkInputsToFunctions (32), cprintf (3) |
| Classes/VehicleDynamics/2026VDLibrary | main | 18 | autoInstallRepos + installDependencies | DebugTools_2026_08_28 | Installer (2026_03_24) | installer behind; installed DT older | addSubdirectoriesToPath (1), autoInstallRepos (1), checkInputsToFunctions (67), testRepoForRelease (1) |
| Classes/VehicleDynamics/VDCore | sean-claude/2026-12-02-W010-grade-hashes | 134 | autoInstallRepos (bootstrap v1.2) | DebugTools_2026_11_17 | Installer (2026_11_17); also own copies of isOnlineByPing, isThisComputerOnline (temporary, VDCore W072) | current | addSubdirectoriesToPath (2), autoInstallRepos (2), breakArrayByNans (14), checkInputsToFunctions (40), copyStructureSelections (1), cprintf (107), gradeAnswers (59), hashStrings (54), imagesAddLabelsInteractive (24), imagesConvertToJPG (24), isThisComputerOnline (13), menuManageSelections (52), replaceStringInDirectory (3), seedFromThisComputerAndUser (32), testRepoForRelease (4), wrapLongText (5) |
| Errata/MATLAB/Templates | main | 2 | autoInstallRepos (bootstrap v1.2) | DebugTools_2026_11_17 | Installer (2026_11_17) | current | addSubdirectoriesToPath (2), autoInstallRepos (2), checkInputsToFunctions (2), cprintf (4), isThisComputerOnline (1), testRepoForRelease (1) |
| Errata/Tutorials/CodeExercises | main | 41 | installDependencies | none | none | old setup | addStringToEnd (4), addSubdirectoriesToPath (29), checkInputsToFunctions (32), cprintf (13), debugPrintStringToNCharacters (19), installDependencies (21), parseStringIntoCells (29) |
| Errata/Tutorials/DebugTools (this repo) | claude/2026-12-02-kit-setup | 1 (demo) | own `Functions/` (old `addpath(genpath)` setup, no bootstrap) | none | Functions/ (2026_11_17) | source | demo mentions every function |
| Errata/Tutorials/MATLABPlotLib | main | 10 | path only | none | none | old setup | addSubdirectoriesToPath (5), checkInputsToFunctions (23), debugPrintStringToNCharacters (61) |
| FeatureExtraction/DataClean/BreakDataIntoLaps | main | 10 | autoInstallRepos (bootstrap v1.2) | DebugTools_2026_11_17 | Installer (2026_11_17) | current | addSubdirectoriesToPath (2), autoInstallRepos (3), checkInputsToFunctions (24), cprintf (4), debugPrintStringToNCharacters (36), isThisComputerOnline (1), testRepoForRelease (1) |
| FeatureExtraction/DataClean/DataCleanClassLibrary | main | 59 | installDependencies | none | none | old setup | addSubdirectoriesToPath (18), checkInputsToFunctions (55), compareDirectoryListings (7), confirmTimeToProcessDirectory (1), convertBinaryToYesNoStrings (3), countBytesInDirectoryListing (3), cprintf (8), debugPrintStringToNCharacters (113), debugPrintTableToNCharacters (9), installDependencies (9), listDirectoryContents (4), makeDirectory (4), printDirectoryListing (4), printNumeredDirectoryList (1), queryNumberRange (1) |
| FeatureExtraction/LaneBoundary/ExtractCL | main | 2 | installDependencies | none | none | old setup | addSubdirectoriesToPath (4), checkInputsToFunctions (1), installDependencies (3) |
| FeatureExtraction/LaneBoundary/ExtremaRoadEdge | main | 52 | autoInstallRepos + installDependencies | none | Installer (2026_01_25) | installer behind | addSubdirectoriesToPath (17), autoInstallRepos (1), checkInputsToFunctions (221), installDependencies (12) |
| FeatureExtraction/LaneBoundary/FindEdge | main | 20 | installDependencies | none | none | old setup | addSubdirectoriesToPath (4), checkInputsToFunctions (53), installDependencies (3) |
| FeatureExtraction/LaneBoundary/HandTrace | main | 3 | autoInstallRepos + installDependencies | DebugTools_v2026_04_18 | Installer (2026_03_24) | installer behind; installed DT older | addSubdirectoriesToPath (1), autoInstallRepos (1), breakArrayByNans (1), checkInputsToFunctions (2), debugPrintStringToNCharacters (1), testRepoForRelease (1) |
| FeatureExtraction/SafetyMetrics/CollisionDetectionFromCircularGeometry | main | 10 | installDependencies | none | none | old setup | addSubdirectoriesToPath (9), checkInputsToFunctions (23), debugPrintStringToNCharacters (61), installDependencies (3) |
| FeatureExtraction/SafetyMetrics/SafetyMetricsClass | main | 18 | autoInstallRepos + installDependencies | DebugTools_v2026_02_02d | Installer (2026_01_25) | installer behind; installed DT older | addSubdirectoriesToPath (13), autoInstallRepos (1), checkInputsToFunctions (47), installDependencies (9), testRepoForRelease (1) |
| FieldDataCollection/DataCollectionProcedures/DataPipe | main | 23 | autoInstallRepos + installDependencies | none | Installer (2025_11_20) | installer behind | addSubdirectoriesToPath (1), autoInstallRepos (1), checkInputsToFunctions (47), compareDirectoryListings (1), confirmTimeToProcessDirectory (1), convertBinaryToYesNoStrings (6), countBytesInDirectoryListing (2), cprintf (8), debugPrintStringToNCharacters (6), listDirectoryContents (23), printDirectoryListing (8), printNumeredDirectoryList (6), queryNumberRange (6), sortDirectoryListingByTime (1) |
| FieldDataCollection/DataCollectionProcedures/LoadRawDataToMATLAB | main | 22 | autoInstallRepos + installDependencies | none | Installer (2025_11_20) | installer behind | addSubdirectoriesToPath (1), autoInstallRepos (1), checkInputsToFunctions (34), cprintf (4), debugPrintStringToNCharacters (18), listDirectoryContents (2), makeDirectory (4) |
| FieldDataCollection/DataCollectionProcedures/MetricsCheck | main | 10 | path only | none | none | old setup | addSubdirectoriesToPath (5), checkInputsToFunctions (23), debugPrintStringToNCharacters (61) |
| FieldDataCollection/DataCollectionProcedures/ParseRawDataToDatabase | main | 7 | installDependencies | none | none | old setup | addSubdirectoriesToPath (4), checkInputsToFunctions (9), compareDirectoryListings (1), confirmTimeToProcessDirectory (1), convertBinaryToYesNoStrings (4), countBytesInDirectoryListing (2), cprintf (11), debugPrintStringToNCharacters (5), installDependencies (3), listDirectoryContents (11), makeDirectory (3), printDirectoryListing (9), printNumeredDirectoryList (4), queryNumberRange (4), sortDirectoryListingByTime (2) |
| FieldDataCollection/DataCollectionProcedures/TimeClean | main | 38 | autoInstallRepos + installDependencies | none | Installer (2025_11_20) | installer behind | addSubdirectoriesToPath (1), autoInstallRepos (1), checkInputsToFunctions (35), compareDirectoryListings (7), confirmTimeToProcessDirectory (1), convertBinaryToYesNoStrings (3), countBytesInDirectoryListing (3), cprintf (8), debugPrintStringToNCharacters (92), debugPrintTableToNCharacters (13), listDirectoryContents (2), makeDirectory (1), printDirectoryListing (4), printNumeredDirectoryList (1), queryNumberRange (1) |
| FieldDataCollection/GPSRelatedCodes/CV2XGPSCalibration | main | 6 | autoInstallRepos + installDependencies | none | Installer (2026_01_25) | installer behind | addSubdirectoriesToPath (17), autoInstallRepos (2), debugPrintTableToNCharacters (2), installDependencies (12), testRepoForRelease (1) |
| FieldDataCollection/GPSRelatedCodes/GPSClass | main | 1 | installDependencies | none | none | old setup | addSubdirectoriesToPath (4), installDependencies (3) |
| FieldDataCollection/RoadSegments/DEMImport | main | 28 | autoInstallRepos + installDependencies | DebugTools_2026_04_11 | Installer (2026_03_24) | installer behind; installed DT older | addSubdirectoriesToPath (1), autoInstallRepos (1), breakArrayByNans (1), checkInputsToFunctions (36), debugPrintTableToNCharacters (1), fileTouch (2), makeDirectory (24), number2string (5), printTimeStringFromSeconds (1), stackCellArrayIntoMatrix (1), testRepoForRelease (1) |
| FieldDataCollection/RoadSegments/OSM2SHP | main | 2 | autoInstallRepos + installDependencies | DebugTools_v2026_02_02d | Installer (2026_03_24) | installer behind; installed DT older | addSubdirectoriesToPath (1), autoInstallRepos (1), breakArrayByNans (2), checkInputsToFunctions (2), testRepoForRelease (1) |
| FieldDataCollection/RoadSegments/ParseXODR | main | 1 | installDependencies | none | none | old setup | addSubdirectoriesToPath (4), installDependencies (3) |
| FieldDataCollection/RoadSegments/PennDOTSHP | main | 6 | autoInstallRepos + installDependencies | DebugTools_2026_04_11 | Installer (2026_03_24) | installer behind; installed DT older | addSubdirectoriesToPath (1), autoInstallRepos (1), breakArrayByNans (3), checkInputsToFunctions (10), stackCellArrayIntoMatrix (1), testRepoForRelease (1) |
| FieldDataCollection/VisualizingFieldData/LoadWorkZone | main | 9 | installDependencies | DebugTools_v2023_04_22 (also nested inside its GeometryClass utility) | none | old setup; installed DT older | addSubdirectoriesToPath (4), checkInputsToFunctions (4), cprintf (2), debugPrintStringToNCharacters (34), debugPrintTableToNCharacters (4), installDependencies (3) |
| FieldDataCollection/VisualizingFieldData/PlotCV2X | main | 6 | installDependencies | none | none | old setup | addSubdirectoriesToPath (20), debugPrintTableToNCharacters (2), installDependencies (15) |
| FieldDataCollection/VisualizingFieldData/PlotRoad | main | 20 | autoInstallRepos (bootstrap v1.2) | DebugTools_2026_11_17 | Installer (2026_11_17) | current | addSubdirectoriesToPath (2), autoInstallRepos (2), breakArrayByNans (3), checkInputsToFunctions (31), cprintf (4), extractPlotFormatFromString (10), isThisComputerOnline (1), replaceStringInDirectory (1), testRepoForRelease (2); also one text mention of a non-existent `fcn_DebugTools_plotRoad_breakArrayByNans` (section 7) |
| FieldDataCollection/VisualizingFieldData/PlotTestTrack | main | 10 | installDependencies | none | none | old setup | addSubdirectoriesToPath (4), checkInputsToFunctions (27), installDependencies (3) |
| FieldDataCollection/VisualizingFieldData/PlotWorkZone | main | 20 | installDependencies | none | none | old setup | addSubdirectoriesToPath (8), checkInputsToFunctions (42), installDependencies (6) |
| FieldDataCollection/VisualizingFieldData/PlotZoom | main | 4 | autoInstallRepos + installDependencies | DebugTools_v2026_02_02d | Installer (2026_01_25) | installer behind; installed DT older | addSubdirectoriesToPath (1), autoInstallRepos (1), breakArrayByNans (1), checkInputsToFunctions (4), extractPlotFormatFromString (1), testRepoForRelease (1) |
| Hardware/CV2X/TrackBoxes | main | 0 | autoInstallRepos + installDependencies (installer only) | none | Installer (2025_11_20) | installer behind | (none in own code) |
| PathPlanning/GridFreePathPlanners/BoundedAStar | main | 24 | autoInstallRepos + installDependencies | none | Installer (2026_03_24) | installer behind | addSubdirectoriesToPath (2), autoInstallRepos (2), checkInputsToFunctions (66), replaceStringInDirectory (4) |
| PathPlanning/PathTools/GetUserInputPath | main | 2 | autoInstallRepos + installDependencies | DebugTools_v2026_04_18 | Installer (2026_03_24) | installer behind; installed DT older | addSubdirectoriesToPath (2), autoInstallRepos (2), breakArrayByNans (1), cprintf (4), isThisComputerOnline (1), testRepoForRelease (1) |
| PathPlanning/PathTools/PathClassLibrary | main | 62 | autoInstallRepos + installDependencies | DebugTools_v2025_06_24 | Installer (2026_03_24) | installer behind; installed DT older | addSubdirectoriesToPath (1), autoInstallRepos (1), checkInputsToFunctions (156), debugPrintStringToNCharacters (20), replaceStringInDirectory (2), testRepoForRelease (1) |
| Projects/RAMP/AStarEnergyOptimization | main | 61 | autoInstallRepos + installDependencies | DebugTools_v2026_02_02d | Installer (2026_03_24) | installer behind; installed DT older | addSubdirectoriesToPath (5), autoInstallRepos (1), checkInputsToFunctions (158), installDependencies (3) |
| Publications/Conferences/2025MECC_CV2XPerformanceInWorkZones | main | 15 | autoInstallRepos + installDependencies | none | Installer (2025_11_20) | installer behind | addSubdirectoriesToPath (20), checkInputsToFunctions (24), debugPrintStringToNCharacters (61), debugPrintTableToNCharacters (2), installDependencies (15) |
| Publications/Journals/2025_JAVS_Cao_ExtrinsicCalibration | main | 5 | installDependencies | none | none | old setup | addSubdirectoriesToPath (4), checkInputsToFunctions (8), installDependencies (3) |
| Publications/Theses/2026BatchuPhD | main | 1 | autoInstallRepos + installDependencies | none | Installer (2025_11_20) | installer behind | addSubdirectoriesToPath (1), autoInstallRepos (2) |
| VehicleSimulations/ChassisModels/VDClass | sean-claude/2026-12-02-W019-controllers | 113 | autoInstallRepos (bootstrap v1.2) | DebugTools_2026_11_17 | Installer (2026_11_17) | current | addSubdirectoriesToPath (3), autoInstallRepos (3), breakArrayByNans (1), checkInputsToFunctions (241), cprintf (4), isThisComputerOnline (1), menuManageSelections (1), stackCellArrayIntoMatrix (10), testRepoForRelease (49) |
| VehicleSimulations/ChassisModels/VDClassOLD | main | 4 | autoInstallRepos + installDependencies | none | Installer (2025_11_20) | installer behind | addSubdirectoriesToPath (1), autoInstallRepos (1), checkInputsToFunctions (14) |
| VehicleSimulations/VehiclePlotting/3DVehiclePlotting | main | 1 | path only | none | none | old setup | addSubdirectoriesToPath (5) |
| VehicleSimulations/VehiclePlotting/AnimateCar3D | main | 1 | autoInstallRepos | DebugTools_2026_11_17 | Installer (2026_11_17) | current | addSubdirectoriesToPath (2), autoInstallRepos (2), cprintf (4), isThisComputerOnline (1), testRepoForRelease (1) |
| VehicleSimulations/VehiclePlotting/CarMesh3D | main | 5 | autoInstallRepos | DebugTools_2026_11_17 | Installer (2026_11_17) | current | addSubdirectoriesToPath (1), autoInstallRepos (4), cprintf (9), isThisComputerOnline (1), menuManageSelections (11) |
| VehicleSimulations/VehiclePlotting/PlotTire | main | 10 | autoInstallRepos + installDependencies | DebugTools_v2026_02_02d | Installer (2026_10_01) | installer behind; installed DT older | addSubdirectoriesToPath (1), autoInstallRepos (1), checkInputsToFunctions (14), testRepoForRelease (1) |
| VehicleSimulations/VehiclePlotting/PlotVehicle | main | 7 | autoInstallRepos + installDependencies | DebugTools_v2026_02_02d | Installer (2026_01_25) | installer behind; installed DT older | addSubdirectoriesToPath (1), autoInstallRepos (1), checkInputsToFunctions (10), menuManageSelections (1), testRepoForRelease (1) |

## 5. Functions: how many other repos use each

Count of repos (DebugTools itself excluded) whose own code mentions the function.

| Repos | Functions |
|---|---|
| 51 | addSubdirectoriesToPath |
| 42 | checkInputsToFunctions |
| 33 | autoInstallRepos |
| 20 | testRepoForRelease |
| 18 | cprintf, installDependencies |
| 14 | debugPrintStringToNCharacters |
| 10 | isThisComputerOnline |
| 9 | breakArrayByNans |
| 8 | makeDirectory |
| 7 | debugPrintTableToNCharacters |
| 6 | menuManageSelections |
| 5 | listDirectoryContents, replaceStringInDirectory |
| 4 | compareDirectoryListings, confirmTimeToProcessDirectory, convertBinaryToYesNoStrings, countBytesInDirectoryListing, printDirectoryListing, printNumeredDirectoryList, queryNumberRange |
| 3 | parseStringIntoCells, stackCellArrayIntoMatrix |
| 2 | addStringToEnd, copyStructureSelections, extractPlotFormatFromString, fileTouch, gradeAnswers, hashStrings, number2string, seedFromThisComputerAndUser, sortDirectoryListingByTime |
| 1 | convertVariableToCellString, doStringsMatch, extractNumberFromStringCell, imagesAddLabelsInteractive, imagesConvertToJPG, printTimeStringFromSeconds, time2String, timeQueryNTPserver, wrapLongText |
| 0 (direct) | currentSectionName, filenameForTestCase, md5ForStrings; and directoryStringQuery, findLatestGitHubRelease, isOnlineByPing, which are used only from inside other DebugTools functions (testRepoForRelease, autoInstallRepos, isThisComputerOnline) and their copies |

What this means for changes: a change to the inputs or outputs of addSubdirectoriesToPath, checkInputsToFunctions or autoInstallRepos reaches most IVSG repos. The directory/file-listing group (listDirectoryContents … sortDirectoryListingByTime) is used mainly by the data-pipeline repos (DataPipe, TimeClean, ParseRawDataToDatabase, DataCleanClassLibrary). The menu, grading, hash and image functions are used mainly by the class repos (VDCore, CollectStudentSubmissions, 2026Fall, CarMesh3D).

## 6. Versions and release tags

- **Installed in other repos (top-level `Utilities/DebugTools*` folder → repos):** DebugTools_2026_11_17 → 8 · DebugTools_v2026_02_02d → 7 · DebugTools_2026_04_11 → 2 · DebugTools_v2026_04_18 → 2 · DebugTools_2026_08_28, DebugTools_2026_09_04, DebugTools_2026_10_13, DebugTools_v2026_01_11, DebugTools_v2025_06_24, DebugTools_v2023_04_22 → 1 each · none installed → 27 (those install on their next online run, or use the old setup).
- **Installer copies** (`Installer/fcn_DebugTools_autoInstallRepos.m`, latest revision date): 2026_11_17 → 8 · 2026_10_01 → 2 · 2026_03_24 → 10 · 2026_01_25 → 6 · 2025_11_20 → 9 (35 repos in all).
- **Release tags in this repo's git:** 77 tags, from `v2023.01.18` to `DebugTools_2026_11_17`. Three naming styles: `v2023.01.18` (early), `DebugTools_v2025_11_04` (2023–2026-04), `DebugTools_2026_11_17` (from 2026-01-19b on, with some `v` tags still made after that). Duplicates that point at the same commit: `DebugTools_v2023.04.20` = `DebugTools_v2023_04_20`; `DebugTools_2026_02_02b` = `DebugTools_v2026_02_02`; `DebugTools_v2026_02_02b` = `DebugTools_v2026_02_02c`; `DebugTools_2026_04_18` = `DebugTools_v2026_04_18`; `DebugTools_v2026_11_09` = `DebugTools_v2026_01_09` (looks like a typo for 01_09).
- **Not yet released:** the 2026-12-02 changes on `main` (section 3, "Status").

## 7. Inconsistencies seen (observations only; work items come after the next scan)

(Claude to user)
- 7.1 **Two installers in parallel.** 18 repos still call `fcn_DebugTools_installDependencies` in their own code: 13 of the 17 old-setup repos, and 5 that also use `autoInstallRepos` (ExtremaRoadEdge, SafetyMetricsClass, CV2XGPSCalibration, AStarEnergyOptimization, 2025MECC_CV2XPerformanceInWorkZones). The other 4 old-setup repos use bare path setup only. The README still documents `installDependencies` with a 2023 zip URL from a `Releases/` folder that this repo no longer has.
- 7.2 **Installer copies drift.** Each repo carries its own `Installer/fcn_DebugTools_autoInstallRepos.m`; 27 are older than DebugTools' own copy, and five different revisions are in use (section 6). The installer copy also holds INTERNAL copies of other DebugTools functions (CLAUDE.md, Gotchas), so a fix reaches a repo only when its `Installer/` copy is replaced.
- 7.3 **Release names are not consistent** (with and without `v`, letter suffixes, duplicate tags, one probable typo tag; section 6). Installed folder names inherit this (`DebugTools_v2026_02_02d` beside `DebugTools_2026_11_17`).
- 7.4 **DebugTools does not follow its own template.** The current repos (6 of the 8) use the IVSG BOOTSTRAP v1.2 block; DebugTools' demo uses the old `addpath(genpath(...))` setup and has no `Installer/` folder, although its own release check expects one.
- 7.5 **Copies outside DebugTools:** VDCore holds temporary copies of `fcn_DebugTools_isThisComputerOnline` and `fcn_DebugTools_isOnlineByPing` (VDCore W072); LoadWorkZone has a 2023 DebugTools nested inside another utility.
- 7.6 **Wrong name in another repo's message:** PlotRoad's demo tells users to use `fcn_DebugTools_plotRoad_breakArrayByNansinstead`; the real name is `fcn_DebugTools_breakArrayByNans` (and a space is missing before "instead").
- 7.7 **Unused functions:** `currentSectionName`, `filenameForTestCase` and `md5ForStrings` are called by no scanned repo (`md5ForStrings` may be used by `hashStrings`; not checked).
- 7.8 **Five repos are on Claude branches** named with other projects' item numbers (2026Fall, VDCore: `sean-claude/2026-12-02-W010-grade-hashes`; VDClass: `…-W019-controllers`). Not a problem; noted because the same pattern confused this repo's first session.

## 8. Plan

1. After the new skills are installed (goal G3), repeat this scan with the same scripts, then make work items from section 7 (Sean, 2026-12-02 23:42).
2. Keep this file as the record of which repos a DebugTools change reaches; update section 4 at each rescan.

## Tests for the user

(none: this is a reference file)

## Open questions

### Question list

(none in this file; Q002/Q006 about CLAUDE.md are in the work queue)

## Change log

- 2026-12-02 ~23:55, Claude: first version, from scan 1 (Sean's request at 23:42, goal G1).

## Sources

- Scan scripts and raw output (Claude's work folder, not in the repo): `scan_debugtools_usage.py`, `make_usage_table.py`, `scan_results.json`, `usage_table.md` in `%USERPROFILE%\Desktop\Claude\Project_DebugTools\scratch\`.
- Release tags: this repo's `.git/packed-refs` and `.git/refs/tags/`.
- Repos that do not use DebugTools (67): the 0_*Root index repos; Errata: AutoWeb, Claude/AnswerGUI, ConnectedVehicles/Webpage, FunStuff (2), IVSG_Webpage, Tutorials/FuncEGen, PuttingTestTrackImageInAPlot, ReadmeTemplate; FeatureExtraction: AllanVariance (7), LaneBoundary/Average_Lane_Features, LIDAR_Intensity_and_Height_BodyCentricToENU; FieldDataCollection: 11 DataCollectionProcedures repos, 6 RoadSegments repos, 6 VisualizingFieldData repos; Hardware/CV2X/Commsignia; PathPlanning: FindCircleRadius, FindPathSXYSegmentContainingGivenSBounds, PathParametricPlanningAndControl, PlotPath, SnapQueryPointToPath; PositionPostings; Publications (9); VehicleSimulations: AveragePassengerVehicleChassisParameters, FlatPlottingExample. Full names in `scan_results.json`.
