# DebugTools   (project code KT)
<!-- Kit v0.9 (DRAFT), roles per KIT-D029. Made from Claude_BrennanStarterKit profiles: core, matlab on 2026-12-02. Filled in by Claude on 2026-12-02 from README.md, script_demo_DebugTools.m, the Functions folder and the usage scan (Documents/Documentation_DebugTools_usageAcrossRepos.md). Keep under ~100 lines: this file loads in every session in this repo. -->

**Owner: Sean Brennan (sbrennan@psu.edu)**   <!-- The repo owner (KIT-D029): creates branches, merges into main, approves exceptions, deletions and copies between repos. -->

**Session marker: 😵 DebugTools**   <!-- KIT-D022. A second session at the same time adds its role: 😵 DebugTools·UI. -->

**This file and `Documents/Claude/` are this project's rules and record.** Nothing else holds project rules (no copies in a Claude app project, no stray how-we-work files). If another document disagrees with this one, say so to the user.

## Never open   <!-- KIT-D042. Each line here ALSO gets "Read(/<path>)" and "Edit(/<path>)" deny rules in .claude/settings.json. -->
- (none so far: no private files in the repo, 2026-12-02. `fcn_DebugTools_gradeAnswers` grades answers but holds no student data itself; any answer or roster file it is pointed at in this repo must be added here.)

## Git
- **Git mode: branch mode**   <!-- Details: skill git-workflow. -->
- File sizes: under 20 MB may be committed; over 20 MB goes to `LargeData/` (never committed) unless the repo owner approves an exception, recorded in `Documents/Claude/style_exceptions.md` (KIT-D030). This repo has no large data.
- `Utilities/` is git-ignored: packages installed by the installers, never edited here.
- Release tags: the recent ones are named `DebugTools_YYYY_MM_DD`, with a letter suffix for a second release on the same day. Older tags use `DebugTools_vYYYY_MM_DD` or `vYYYY.MM.DD` (usage file, section 6). Which style is the rule has not been decided yet. Only the repo owner tags.

## Purpose
DebugTools holds the helper functions that the other IVSG MATLAB repos share: basic input/output and input checking, installing a repo's dependencies (other IVSG repos) into its `Utilities/` folder, simple menu interfaces, and the checks run before a release. 52 of the 120 IVSG repos on Sean's computer use it (scan of 2026-12-02), so a change here reaches all of them at their next install.

**State of the repo (2026-12-02):** it was maintained for years by many students and Sean, and it has many internal bugs, inconsistencies, missing test cases and code errors. Claude's work here is to bring it up to the IVSG rules, one item at a time, without breaking the repos that depend on it.

## Start here
- State: `Documents/Claude/handoff.md`, `work_queue.md`, `decisions.md` (handoff and queue are printed at session start by the hook in `.claude/settings.json`).
- **Who uses what:** `Documents/Documentation_DebugTools_usageAcrossRepos.md`: every repo that uses DebugTools, its setup style, installed version and the functions it calls. Check it before changing any function's name, inputs or outputs.
- Paths on this computer (this repo, Claude's work folder `Project_DebugTools`, approved folders): `CLAUDE.local.md`, not committed.
- User-facing docs: `README.md`, one section per function. It is out of date in places (it still describes the 2023 zip-file install); rewriting it is a later task, so leave it alone until then.
- Release history: the REVISION HISTORY block at the top of `script_demo_DebugTools.m` (newest last).
- Using the Claude app instead of Claude Code: paste `Documents/Claude/claude_app_project_instructions.md` into the app project's instructions.

## Commands   (MATLAB runs: skill matlab-from-claude first)
- Demo: `script_demo_DebugTools` from the repo root. It `cd`s to its own folder, adds `Functions`, `Data`, `Utilities` to the path (old `addpath(genpath(...))` setup, not the IVSG BOOTSTRAP block), and sets the environment flags below.
- One function's tests: `script_test_fcn_DebugTools_<name>`, from the root, after the demo's path setup.
- Full suite and release check: `fcn_DebugTools_testRepoForRelease('_DebugTools_')` from the root. It checks the layout, required and forbidden strings, and the function↔test pairing, then runs every test script. `Functions/script_test_all_functions.m` is an older script version of the same check; it pauses after each script.
- Environment flags (set in the demo): `MATLABFLAG_DEBUGTOOLS_FLAG_CHECK_INPUTS` (1 = check inputs) and `MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG` (1 = debug prints).

## Layout (only what differs from the profile's standard)
- `Classes/`: `class_DebugFlags` and its test script.
- `Example Code Snippets/`: teaching examples (classes, env vars, unit tests, logging) copied from other repos; not part of the toolbox.
- `Documents/`: release checklists (.xlsx), IVSG teaching slides (.pptx), and the usage file.
- `Functions/script_DebugTools_changeNames.m`: a one-off utility script with no matching function.
- No `Installer/` folder, though the release check expects one; DebugTools' own `fcn_DebugTools_autoInstallRepos.m` sits in `Functions/`, and every other repo carries a copy in its `Installer/`.

## Single sources ("one list in one place")
- Input-check types: `fcn_DebugTools_checkInputsToFunctions`; called with no inputs, it returns the list. The README listing is a copy.
- Release-check rules (expected folders; required, forbidden and warning strings): `fcn_DebugTools_testRepoForRelease`.
- Which repos use which functions: the usage file (`Documents/Documentation_DebugTools_usageAcrossRepos.md`), rebuilt by a rescan, not edited by hand.

## Conventions for this repo
- Units and coordinates: none (no physical quantities).
- Every function's last optional input is `figNum` or `fid`; `-1` means fast mode (no input checks, no plots or prints). Arguments are positional today; adding name-value arguments is a planned change, to be discussed function by function.
- `clc` and `clear all` are forbidden in `Functions/`; `fig_num` is a warning string (use `figNum`). The release check enforces both.
- Every `fcn_DebugTools_*` has a `script_test_fcn_DebugTools_*` beside it in `Functions/`.

## Related repos
- **All IVSG MATLAB repos that use DebugTools:** listed in the usage file, by their path under the IVSG root folder (where that folder is on this computer, and that Claude may only read it: CLAUDE.local.md). Renaming a function or changing its inputs or outputs breaks them: list their callers first. Change requests come here, as files in `Documents/Claude/requests/` (KIT-D049): at session start, each without a `Taken:` line becomes a W-item of this repo.
- **Errata/MATLAB/Templates:** the template that new repos start from (IVSG BOOTSTRAP v1.2, `Installer/` folder). DebugTools does not follow it yet.
- **VDCore:** holds temporary copies of `fcn_DebugTools_isThisComputerOnline` and `fcn_DebugTools_isOnlineByPing` until this repo's next release (VDCore W072).

## Glossary
- Utility: a package installed into a repo's `Utilities/` folder and used as-is; fixes go to its source repo.
- Installer copy: the `Installer/fcn_DebugTools_autoInstallRepos.m` each repo carries, so it can install DebugTools before DebugTools is on the path.
- Fast mode: calling with `figNum`/`fid` = -1.
- Short name: `'_DebugTools_'`, the repo name with underscores, used by the release check.

## Gotchas
- `fcn_DebugTools_autoInstallRepos` contains INTERNAL copies of other DebugTools functions (installDependencies, addSubdirectoriesToPath, isThisComputerOnline), because it must run before DebugTools is on the path. A fix to one of those functions must be copied there too, and it reaches other repos only when their `Installer/` copy is replaced (27 repos had an older copy on 2026-12-02).
- Two installers exist: `fcn_DebugTools_autoInstallRepos` (current; latest GitHub release) and `fcn_DebugTools_installDependencies` (older; a zip URL). 18 repos still call the older one in their own code.
- Under `matlab -batch`, test sections that call `input()` fail (confirmTimeToProcessDirectory, gradeAnswers, menuManageSelections, queryNumberRange), as do sections that need earlier sections' variables and those needing image data not on this computer. These are known failures, not new ones (2026-12-02 run).
- Branch names may carry other projects' item IDs (e.g. VDCore's W063, W068): those are not this repo's IDs.
