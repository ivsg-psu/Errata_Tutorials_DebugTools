Taken: W022 (2026-12-06 15:06).
Done: released in DebugTools_2026_12_06 (2026-12-06 3:41 PM; PR #14, 1ab4b42; release prep PR #15, 1d2070a). Templates can now set `IsSubmit` / `IsDefaultWhenDone` on its demo menu and drive it in tests with `MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES`.
In branch (2026-12-06 15:17, not yet released): the names are the selection fields `IsSubmit` and `IsDefaultWhenDone`, and the environment variable `MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES` (answers separated by `|`; '' between bars = Enter); errors `DebugTools:menuManageSelections:outOfResponses` and `:needsPerson`. Details: README, "Running a menu of questions". Copied here by the DebugTools session from `C:\Users\snb10\Desktop\Claude\Project_Templates\requests_out\from_Templates_2026-12-06_c.md` (Sean Brennan, 15:05: "Before I do a commit, see: ..."); the text below is unchanged.

# Change request from Templates, 2026-12-06 (C): menu "s" key, and scripted answers for testing
**For:** DebugTools (`ivsg-psu/Errata_Tutorials_DebugTools`), its own session. Goes in `<DebugTools repo>\Documents\Claude\requests\` (KIT-D049).
**Function:** `fcn_DebugTools_menuManageSelections` (line numbers below: DebugTools_2026_12_05, as installed in Templates' `Utilities/`).
**Who asked and when:** Sean Brennan, 2026-12-06 12:09, in the Templates session: "Please create a feature request for debug tools to fix item 5 and to set up the menu in a way that allows scripts to debug the menu options automatically without user input". Written by Claude in the Templates session (Templates W011).

## Why it came up
Template v1.4 (Templates W009) gives every repo's main demo a menu of demo scripts, built the same way as VDClass's `script_demo_VD` menu, and run by `fcn_DebugTools_menuManageSelections`. Its entries are: one numbered entry per demo, `s` "Start over: clear the shown marks", and `q` "Quit the menu". So this function's menu will soon be in every IVSG repo's demo.

## 1. The "s" key is always "submit"
**What is wrong:** the function treats the menu character `s` as "submit" no matter what the caller's `s` entry does:
- Lines 394-414: when the choice is `s` and an integer question has no answer yet, it prints "WARNING: not all answers have been filled out…" and asks "Do you really want to submit this? [default = 'n']". In a demo menu, `s` is "Start over", so choosing it before every demo has been shown asks a question about submitting that makes no sense there. VDClass's menu does the same.
- Lines 347-352: when every integer question has an answer, the default choice becomes `s`. In a demo menu, once every demo has been shown, pressing Enter clears the marks instead of, for example, quitting.

**Wanted:** the submit check and the "all answered" default are chosen by the caller, not tied to the letter `s`. For example:
- an optional field per entry, `IsSubmit` (true only on the entry that submits), and the warning runs only for that entry;
- an optional field or input for the default choice once every question is answered (for a demo menu: `q`, or the first demo).

**Must not break:** class repos whose menus use `s` to submit today. If no entry has `IsSubmit`, keep today's behavior. Callers: DebugTools' usage file (`Documents/Documentation_DebugTools_usageAcrossRepos.md`); Templates' `script_demo_Templates` and VDClass's `script_demo_VD` are two of them.

## 2. Scripted answers, so a test can drive the menu without a person
**What is wrong:** a test cannot run the menu without a person:
- line 371 (`input` for the choice) and line 400 (`input` for "really submit?") wait for the keyboard, and under `matlab -batch` they fail (DebugTools' own `CLAUDE.md`, Gotchas, notes this for this function's test script);
- `pause` at lines 255, 388, 408 and in the entries' own commands waits for a key;
- `clc` (line 362) clears whatever a test printed;
- the answers file is saved in the repo's `Data/` folder (lines 263-267, 455), so a test run changes the user's saved menu state.

**What Templates does now:** under `-batch`, `script_demo_Templates` builds its menu but does not call this function; its test (`Project_Templates\scratch\claudeRun_testDemoScriptsTemplates.m`) runs each entry's `FunctionSubmission` text with `eval`, as line 426-428 does. That checks each entry's command, but not the menu itself: choosing, defaults, bad input, the `s`/`q` handling, the saved answers.

**Wanted:** a way to give the menu its answers in advance, for example:
- an optional input, such as `Responses={'1','2','q'}` (each string answers the next `input` in turn, including the "really submit?" question), or an environment variable such as `MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES` that a test sets and clears;
- while responses are given: no `clc`, no `pause`, answers not saved to (or not loaded from) the repo's `Data/` folder, for example kept in `tempdir`, or an option for where;
- running out of responses ends the menu with a clear error, not a wait;
- under `matlab -batch` with no responses given: a clear error ("this menu needs a person, or Responses for a test") instead of an `input` failure;
- the outputs `answers` and `timelog` (already returned) are enough for a test to check what happened.

With that, the function's own test script could run its menu cases under `-batch`, and each repo's test could drive its demo menu end to end, for example `Responses={'1','2','s','q'}`.

## Evidence
- `fcn_DebugTools_menuManageSelections.m`, DebugTools_2026_12_05: lines 347-352, 362, 371, 388, 394-414, 455.
- Templates commit `e53b0a9` (branch `claude/2026-12-06-records`, merged into Templates' `main` as template v1.4, PR #11, 2026-12-06): the demo menu in `script_demo_Templates.m` and its test.

## Fix tried and where
None in DebugTools. Templates works around item 2 as described above.

## What Templates needs back
- A DebugTools release with both changes, and the names of the new field or inputs. Templates then sets `IsSubmit` (or the default choice) on its demo menu, changes its test to drive the real menu with scripted answers, and writes the menu section of `Documents/Documentation_Templates_DemoScripts.md` (Templates W010).
