# Decisions: DebugTools
<!-- Kit v0.9. Append-only: add entries at the bottom; never edit an old one. To change a decision, add a new entry that says "supersedes D###". Decisions in the words of the person who made them. -->

## Entry format

```
## D### · YYYY-MM-DD HH:MM ET · <who decided>
<What was decided.>  ← <Q-ID or S-ID it answers, if any>
Why: <reason>
Affects: <W-IDs, files, skills>
```

---

## D001 · 2026-12-02 · Sean Brennan (sbrennan@psu.edu)
Set up this repo from Claude_BrennanStarterKit with profiles core, matlab.
Why: uniform behavior across projects.
Affects: CLAUDE.md, .claude/, Documents/Claude/.

## D002 · 2026-12-02 23:42 ET · Sean Brennan
Goals for the night and after, in Sean's words (shortened):
- G1: "scan, noting which ones use DebugTools, how it is used, which versions were used in other repos, and inconsistencies, versioning, etc. ... in the Documentation folder, ... a list of all repos scanned thus far that use DebugTools ... Once this is done, we can revisit Q002 with a goal to update CLAUDE.md to where there's less confusion and inconsistency at each session start." "Do not yet make any tasking items from the scan, other than updating the CLAUDE.md. We'll repeat the scan once skills are installed ..." "Do not update the README yet; this is part of a later task."
- G2: "quickly check the files brought over in the last commit" (testRepoForRelease, isThisComputerOnline and its test, isOnlineByPing and its test).
- G3: "pause, commit/merge, and start a new branch. There's some skills we need to install ... and as well a template to install for README formatting." (staged in another session)
- Near-term, after skills: "rescan folders, this time to identify work items"; "bring the repo into consistent usage with the rulesets ... creating test cases, formatting, etc."; "redo argument handling in all functions to allow either positional arguments (current approach) or name-value arguments. This may require discussion on how/where to do this, as this change may not be suited for all functions."
Purpose, in Sean's words: "helper functions that are commonly used for other repos ... handling basic I/O, installing utilities within repos, and hosting basic menu interfaces". The repo "was maintained by many students and Sean Brennan (professor), and so there are a large number of internal bugs, inconsistencies, lack of test cases, and code errors that require correction."
Why: set up DebugTools for work with Claude.
Affects: CLAUDE.md, Documents/Documentation_DebugTools_usageAcrossRepos.md, the order of work.

## D003 · 2026-12-02 23:42 ET · Sean Brennan
The IVSG root folder on this computer (path in CLAUDE.local.md, KIT-D010) approved for read-only scanning ("The root folder for repos to scan on this computer is here"). ← Q003
Why: to see where and how DebugTools is used.
Affects: CLAUDE.local.md (Approved folders).

## D004 · 2026-12-02 22:52 ET · Sean Brennan
First work in this repo: fill in CLAUDE.md. ← Q001: A
Why: it was the next step in the setup handoff.
Affects: CLAUDE.md.

## D005 · 2026-12-02 22:55–22:59 ET · Sean Brennan
Kit-setup branch named `claude/2026-12-02-kit-setup`, made by Sean, then "Updated branch from main" so it starts at origin/main (f03309b). ← Q004: A, Q005: B
Why: the kit starts each batch from the newest origin/main.
Affects: git history.

## D006 · 2026-12-02 23:03 ET · Sean Brennan
The first CLAUDE.md draft: "C" (rewrite parts); then superseded at 23:42 by D002: rewrite it from the usage scan. ← Q002: C, Q006 (superseded)
Affects: CLAUDE.md.

## D007 · 2026-12-03 00:02 ET · Sean Brennan
The rewritten CLAUDE.md is approved; commit and push the kit-setup branch. ← Q007: A
Affects: CLAUDE.md, branch claude/2026-12-02-kit-setup (commit 4241424).

## D008 · 2026-12-03 00:02 ET · Sean Brennan
Leave the old online check inside `fcn_DebugTools_autoInstallRepos` (Java decides; Windows-only ping) for now: "The fixes with the skills catch this and fix. It's staged for fix next." ← Q008: C
Why: the staged skill fixes (G3 and after) cover it.
Affects: Functions/fcn_DebugTools_autoInstallRepos.m (fcn_INTERNAL_isThisComputerOnline), every repo's Installer/ copy.

## D009 · 2026-12-03 00:02 ET · Sean Brennan
On `fcn_DebugTools_isOnlineByPing` being the first DebugTools function with name-value arguments (needs R2021a or later; README says R2020b): "Yes, it was the first. And we'll need to update the versioning documentation also. (don't add this as a task yet)".
Why: to be taken up with the README and name-value work, after the skills.
Affects: README.md (MATLAB version), the name-value goal in D002. No W-item yet.

## D010 · 2026-12-03 00:06 ET · Sean Brennan
Merge the kit-setup branch by pull request on GitHub. ← Q009: A
Done 00:21: PR #5, merged as a merge commit (19100a5), with Sean's follow-up commit ffe0a45 (handoff.md, work_queue.md).
Affects: main.

## D011 · 2026-12-03 00:23 ET · Sean Brennan
Sean makes the G3 branch himself in GitHub Desktop, then starts G3 (skills and README template from his other session). ← Q010: B
Affects: the next session's branch.
