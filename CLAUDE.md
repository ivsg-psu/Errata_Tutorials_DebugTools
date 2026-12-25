# DebugTools   (project code DEBUG)
<!-- Kit v0.9 (DRAFT), roles per KIT-D029. Made from Claude_BrennanStarterKit profiles: core, matlab on 2026-12-02. Filled in by Claude on 2026-12-02 from README.md, script_demo_DebugTools.m, the Functions folder and a usage scan of 2026-12-02. Keep under ~100 lines: this file loads in every session in this repo. -->

**Owner: Sean Brennan (sbrennan@psu.edu)**   <!-- The repo owner (KIT-D029): creates branches, merges into main, approves exceptions, deletions and copies between repos. -->

**Session marker: 😵 DebugTools**   <!-- KIT-D022. A second session at the same time adds its role: 😵 DebugTools·UI. -->

**This file and `Documents/Claude/` are this project's rules and record.** Nothing else holds project rules (no copies in a Claude app project, no stray how-we-work files). If another document disagrees with this one, say so to the user.

## Never open   <!-- KIT-D042. Each line here ALSO gets "Read(/<path>)" and "Edit(/<path>)" deny rules in .claude/settings.json. -->
- (none so far: no private files in the repo, 2026-12-02. `fcn_DebugTools_gradeAnswers` grades answers but holds no student data itself; any answer or roster file it is pointed at in this repo must be added here.)

## Git
- **Git mode: branch mode**   <!-- Details: skill git-workflow. Owner commits from 2026-12-03 02:41 (Q021: A, D021); back to branch mode 2026-12-08 (kit Q212 A, merged e3d9210; this text D063 ← Q090: A). -->
  In plain words: **Claude makes its own `claude/<date>-<topic>` branches from `origin/main`, commits on them and pushes them; Sean Brennan reviews and merges into `main`, makes releases and tags.** Claude never touches `main`, merges, tags or deletes branches. Enforced by the allow and deny rules in `.claude/settings.json`. (Owner commits, 2026-12-03 to 2026-12-08: "Sean handles Git operations".)
- **Merge requests only when a major task is complete** (Sean Brennan, 2026-12-08 3:51 AM, L015: "Try to use merges for completion of major tasks, not every step of the way. Otherwise, Sean can't help with getting the tasks done."). Records, notes and small fixes are committed and pushed on the open `claude/` branch and ride along; small related fixes share one branch (e.g. B012 with B013). Never two merge requests back to back. A merge request is posted only when the branch's work is finished and tested, or when Sean needs something on `main` (e.g. a settings change).
- **Commit messages: a box only when Sean is asked to act** (D109, L031, Sean Brennan, 2026-12-14: "it seems as a passive request for Sean to do the commit himself ... Sean reviews commits at the merge step, typically"): Claude's own commits on its `claude/` branch are reported in one line (hash, branch, file count), with no commit message in the chat. The copy/paste box (summary line first, then the description) goes out only when Sean must act: a merge request (MRG), release notes, or a commit only Sean can make. (This replaces the owner-commits rule of 2026-12-03, a box at every commit.) The message file in `Project_DebugTools\commits\DebugTools\` stays as the backup (L002). After each of Claude's commits the kit's hook renames the used file `COMMITTED_<name>` in place; Claude never renames, moves or recycles these files by hand, and never asks Sean to (Kit W078/W030, Sean's Kit Q245 A and Q251 A, 2026-12-11; D095). Files already in the old `pushed\` and `superseded\` subfolders stay there. (L003/L011, moving used files to `pushed\`, are retired.)
- **Never run a command only to wait** (`Start-Sleep`, `sleep`; L030): each one asks Sean for permission. Fetch at the start of the work, before the edits, and push at the end; the time in between is gap enough (confirmed by the Kit, KIT-D055, 2026-12-14; W059). A failed push is retried once, after other work or at Sean's next message.
- File sizes: under 20 MB may be committed; over 20 MB goes to `LargeData/` (never committed) unless the repo owner approves an exception, recorded in `Documents/Claude/style_exceptions.md` (KIT-D030). This repo has no large data.
- `Utilities/` is git-ignored: packages installed by the installers, never edited here.
- Release tags: `DebugTools_YYYY_MM_DD`, with a letter suffix for a second release on the same day (`DebugTools_2026_12_07b`); the tag must equal `thisInstallerRelease` in the installer, and the release title is exactly the tag, nothing added (L029). Release notes are in Markdown (L028). Decided 2026-12-08 (Q088: A, D062). Older tags use `DebugTools_vYYYY_MM_DD` or `vYYYY.MM.DD`; the installer ranks all three by the date in the name. Only the repo owner tags.

## Purpose
DebugTools holds the helper functions that the other IVSG MATLAB repos share: basic input/output and input checking, installing a repo's dependencies (other IVSG repos) into its `Utilities/` folder, simple menu interfaces, and the checks run before a release. 52 of the 120 IVSG repos on Sean's computer use it (scan of 2026-12-02), so a change here reaches all of them at their next install.

**State of the repo (2026-12-02):** it was maintained for years by many students and Sean, and it has many internal bugs, inconsistencies, missing test cases and code errors. Claude's work here is to bring it up to the IVSG rules, one item at a time, without breaking the repos that depend on it.

## Start here
- State: `Documents/Claude/handoff.md`, `work_queue.md`, `decisions.md` (the top of the handoff and queue are printed at session start by the kit's own hook, in the user-level settings).
- **Who uses what:** ask RepoCensus (a request in its mailbox, naming the function) before changing any function's name, inputs or outputs. No list of other repos is kept in this public repo (D098, D099).
- Paths on this computer (this repo, Claude's work folder `Project_DebugTools`, approved folders): `CLAUDE.local.md`, not committed.
- User-facing docs: `README.md`, one section per function, read by students on GitHub. Keep its layout and voice; change its content only (D012, KIT-D050). Some functions have no section yet.
- Release history: past releases one line each in the REVISION HISTORY of `script_demo_DebugTools.m`, full notes in `README.md`, "Major release versions"; the release in progress is written in full in the demo (newest last).
- Approved exceptions to the IVSG style rules: `Documents/Claude/style_exceptions.md`.
- Using the Claude app instead of Claude Code: paste `Documents/Claude/claude_app_project_instructions.md` into the app project's instructions.

## Commands   (MATLAB runs: skill matlab-from-claude first)
- Demo: `script_demo_DebugTools` from the repo root. It `cd`s to its own folder, then follows the template's main demo v1.2 layout (EDIT HERE settings) but with a short setup of its own in place of the IVSG BOOTSTRAP block: it puts `Functions` and `Data` on the path with its own `fcn_DebugTools_addSubdirectoriesToPath` and sets the environment flags below. DebugTools is the source of the bootstrap, not a user of it: the one recorded exception (D014).
- One function's tests: `script_test_fcn_DebugTools_<name>`, from the root, after the demo's path setup.
- Full suite and release check: `fcn_DebugTools_testRepoForRelease('_DebugTools_')` from the root. It checks the layout, required and forbidden strings, and the function↔test pairing, then runs every test script. `Functions/script_test_all_functions.m` is an older script version of the same check; it pauses after each script.
- Environment flags (set in the demo): `MATLABFLAG_DEBUGTOOLS_FLAG_CHECK_INPUTS` (1 = check inputs) and `MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG` (1 = debug prints).

## Layout (only what differs from the profile's standard)
- `Classes/`: a tutorial on MATLAB classes, using debugging tools as its example (`class_DebugFlags` and its test script). Teaching material: not part of the toolbox, not on the path, not checked by the release check (D028, Q037: A).
- `Example Code Snippets/`: teaching examples (classes, env vars, unit tests, logging) copied from other repos; not part of the toolbox.
- `Documents/`: release checklists (.xlsx), and IVSG teaching slides (.pptx).
- `Functions/script_DebugTools_changeNames.m`: a one-off utility script with no matching function.
- No `Installer/` folder, though the release check expects one (recorded exception, D015): DebugTools' own `fcn_DebugTools_autoInstallRepos.m` sits in `Functions/` and is the source; every other repo carries a copy in its `Installer/`.
- `.gitattributes`: marks `CLAUDE.md`, `.claude/` and `Documents/Claude/` `export-ignore`, so release zips (and so every user repo's `Utilities/`) leave Claude's working files out; they stay in the repo (W021, D058 ← Q078: A). A new tracked file or folder of Claude's outside those paths gets a line there too.

## Single sources ("one list in one place")
- Input-check types: `fcn_DebugTools_checkInputsToFunctions`; any call with an output returns the list, e.g. `fcn_DebugTools_checkInputsToFunctions([], '')` (its first two inputs are required since W026 C, D086). The README listing is a copy.
- Release-check rules (expected folders; required, forbidden and warning strings): `fcn_DebugTools_testRepoForRelease`.
- Which repos use which functions: RepoCensus, on request (D098); never kept here.

## Conventions for this repo
- **No searches over other repos** (Sean Brennan, 2026-12-12, D098, L027): DebugTools is public, and such a search can turn up private material by accident. No function here searches other repos, and Claude runs no such search from this session. The three general folder tools (`listDirectoryContents`, `directoryStringQuery`, `replaceStringInDirectory`) moved to RepoCensus (W055): their functions here only stop with an error that says what to use; never call them in this repo. Ask RepoCensus through its requests mailbox; it passes on only the results.
- Units and coordinates: none (no physical quantities).
- Every function's last optional input is `figNum` or `fid`; `-1` means fast mode (no input checks, no plots or prints). Arguments are positional today; adding name-value arguments is a planned change, to be discussed function by function.
- `clc` and `clear all` are forbidden in `Functions/`; `fig_num` is a warning string (use `figNum`). The release check enforces both.
- Every `fcn_DebugTools_*` has a `script_test_fcn_DebugTools_*` beside it in `Functions/`.
- A MATLAB file path given to Sean in the chat is the full path WITH its extension, in a code block ready for `edit('...')`: MATLAB opens a file by full path only with the `.m`, and by bare name it may open an installed `Utilities\` copy instead (L017, Sean Brennan, 2026-12-08 11:46 AM).

## Related repos
- Change requests to any repo go to the shared folder `%USERPROFILE%\Desktop\Claude\Requests\<that repo>\`, never into that repo (skill `change-requests`, KIT-D052).   <!-- kit line: update_repo_kit.ps1 keeps it current -->
- **All IVSG MATLAB repos that use DebugTools:** renaming a function or changing its inputs or outputs breaks them: ask RepoCensus for the callers first. Their change requests come to this repo's mailbox, `%USERPROFILE%\Desktop\Claude\Requests\DebugTools\` (KIT-D052; the start-up hook lists new ones): each is answered with a receipt and becomes a W-item of this repo. Older requests in `Documents/Claude/requests/` (KIT-D049) are all answered.
- **Errata/MATLAB/Templates:** the template that new repos start from (IVSG BOOTSTRAP v1.2, `Installer/` folder). DebugTools follows its demo layout without the bootstrap block or `Installer/` (D014, D015). VDCore is an up-to-date example of a repo that uses the bootstrap (Sean, 2026-12-03).
- **VDCore:** holds temporary copies of `fcn_DebugTools_isThisComputerOnline` and `fcn_DebugTools_isOnlineByPing` until this repo's next release (VDCore W072).

## Glossary
- Utility: a package installed into a repo's `Utilities/` folder and used as-is; fixes go to its source repo.
- Installer copy: the `Installer/fcn_DebugTools_autoInstallRepos.m` each repo carries, so it can install DebugTools before DebugTools is on the path.
- Fast mode: calling with `figNum`/`fid` = -1.
- Short name: `'_DebugTools_'`, the repo name with underscores, used by the release check.

## Gotchas
- `fcn_DebugTools_autoInstallRepos` contains INTERNAL copies of other DebugTools functions (installDependencies, addSubdirectoriesToPath, isThisComputerOnline), because it must run before DebugTools is on the path. A fix to one of those functions must be copied there too, and it reaches other repos only when their `Installer/` copy is replaced. An old copy replaces itself in one online run of that repo's demo (tested 2026-12-23 with six releases from 2025_11_16 on, W072); the repo's owner then commits the changed file.
- Two installers exist: `fcn_DebugTools_autoInstallRepos` (current; latest GitHub release) and `fcn_DebugTools_installDependencies` (older; a zip URL). RepoCensus's report of 2026-12-13 found no call of the older one in the 79 public repos it searched, only comments (204 private or unchecked repos were not searched).
- The release check runs each `%%` section of a test script with its own variables, so a section must set what it uses; what most sections use stands above the first `%%` title, which MATLAB runs before every section (the script's first line then starts with one `%`). Since W077 (2026-12-25) all 1150 sections pass under `matlab -batch`: any failure is new. menuManageSelections' tests run under `-batch` since W022 (2026-12-06): they give the menu scripted answers in `MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES`; any menu, the demo's included, can be driven that way.
- Branch names may carry other projects' item IDs (e.g. VDCore's W063, W068): those are not this repo's IDs.
