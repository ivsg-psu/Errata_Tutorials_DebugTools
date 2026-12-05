Taken: W011 (2026-12-03 23:25)
Done: release DebugTools_2026_12_04b (2026-12-04 21:29; merge 8fb9ebc, PR #10): fcn_DebugTools_cleanPath, and the installer splits the path with pathsep. VDCore can move to this release and drop its own copies of cleanPath, isThisComputerOnline and isOnlineByPing.

# Change request from VDCore, 2026-12-03

**Who asked and when:** Sean Brennan, in the VDCore session, 2026-12-03 23:00 ("seems like we should be 'cleaning' the path at the start of each script_demo_XXXX launch. This is a huge latent bug… not knowing which function is being called, among many of the same name, is an error that trips up even expert programmers… so dangerous that we need to wall off the possibility."). Decision in VDCore: Q119 A (23:17), work item VDCore W088. Written by Claude (VDCore session).

## What is wrong or wanted
1. **Path clean-up at demo start, for every IVSG repo.** MATLAB keeps every folder any project put on the path for the whole session. After running several repos' demos in one MATLAB (Sean's 2026-12-03: 2026Fall, VDClass, CarMesh3D, BreakDataIntoLaps, PlotRoad, VisualizingFieldData, Templates), a demo's own functions can be hidden by same-named copies from other repos, and nothing says which copy runs. Restarting MATLAB fixes it but can hang offline on the license check; `restoredefaultpath` + `rehash toolboxcache` is slow and drops add-ons. Wanted: the installer (or a DebugTools function the bootstrap calls) removes, for this session only, (a) every `...\Utilities\<Name>_<release>\...` folder not belonging to the calling repo's current releases, and (b) any other folder outside `matlabroot` holding a function with the same name as one of the repo's; prints what it removed; never calls `savepath`.
2. **Bug (Mac): `fcn_INTERNAL_clearUtilitiesFromPathAndFolders`** in `Functions/fcn_DebugTools_autoInstallRepos.m` (line 1227 on 2026-12-03) splits the path with `regexp(path,'[;]','split')`. On macOS and Linux the path separator is `:`, so the split returns one long string and no Utilities folder is removed. Fix: `strsplit(path, pathsep)`. (Line 630 already uses `pathsep`.)
3. Also noted: both existing cleaners only remove the calling repo's own `Utilities` folders; they cannot help with item 1.

## Evidence
- Sean's screenshots, VDCore chat 2026-12-03 21:55: VDCore's install check listed 27 library folders from 7 other repos on the path, still there after deleting `Utilities` and reinstalling.
- VDCore's working version: `VDCore/Functions/fcn_VDCore_cleanPath.m` and its test `script_test_fcn_VDCore_cleanPath.m` (made-up paths; one real add/remove). Real-path check: `C:\Users\snb10\Desktop\Claude\Project_VDCore\scratch\T004run\claudeRun_W088_W089.m` puts 2026Fall's and VDClass's libraries (and VDClass's own `Functions`) ahead of VDCore's; the clean-up removes 92 folders, after which VDCore's install check passes with no problems or warnings (PASSED 2026-12-03 by 23:23).

## The fix tried, and where
- `fcn_VDCore_cleanPath` (VDCore, uncommitted on branch `sean-claude/2026-12-03-W081-exam-retake`): MATLAB built-ins only, ~150 lines, Name=Value options (`RepoRoot`, `PathList`, `ListFunctions` for tests, `FlagApply`, `FlagVerbose`). It could move into DebugTools nearly as is (rename to `fcn_DebugTools_cleanPath`), with the bootstrap calling it right after the repo's folders go on the path.

## What VDCore needs back
- A DebugTools release with the clean-up (and the Mac fix in item 2). VDCore then drops its own copy and calls the library's; until then VDCore calls `fcn_VDCore_cleanPath` from `script_demo_VDCore.m`, after the bootstrap block.
